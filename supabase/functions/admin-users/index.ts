// supabase/functions/admin-users/index.ts
//
// The one place the secret key lives. The caller is checked with the
// caller's own token before the secret client is built, in that order,
// because the order is the security.

import { createClient } from 'npm:@supabase/supabase-js@2';

const url = Deno.env.get('SUPABASE_URL')!;
const publishable = Deno.env.get('SUPABASE_ANON_KEY') ??
  Deno.env.get('SUPABASE_PUBLISHABLE_KEYS')!;
const secret = Deno.env.get('SUPABASE_SERVICE_ROLE_KEY') ??
  Deno.env.get('SUPABASE_SECRET_KEYS')!;

const json = (body: unknown, status = 200) =>
  new Response(JSON.stringify(body), {
    status,
    headers: { 'Content-Type': 'application/json' },
  });

type Body = {
  action: 'create' | 'set_password' | 'set_active';
  email?: string;
  password?: string;
  fullName?: string;
  phone?: string | null;
  userId?: string;
  isActive?: boolean;
};

const MIN_PASSWORD = 12;

Deno.serve(async (req) => {
  if (req.method !== 'POST') return json({ error: 'method not allowed' }, 405);

  const token = req.headers.get('Authorization')?.replace('Bearer ', '');
  if (!token) return json({ error: 'no token' }, 401);

  // 1. who is calling, with their own rights
  const asCaller = createClient(url, publishable, {
    global: { headers: { Authorization: `Bearer ${token}` } },
    auth: { persistSession: false, autoRefreshToken: false },
  });

  const { data: who, error: whoError } = await asCaller.auth.getUser(token);
  if (whoError || !who.user) return json({ error: 'no token' }, 401);

  const { data: role, error: roleError } = await asCaller
    .from('user_roles')
    .select('role')
    .eq('user_id', who.user.id)
    .maybeSingle();

  if (roleError) return json({ error: 'role lookup failed' }, 500);
  if (role?.role !== 'admin') return json({ error: 'forbidden' }, 403);

  // 2. only now, the secret key
  const admin = createClient(url, secret, {
    auth: { persistSession: false, autoRefreshToken: false },
  });

  let body: Body;
  try {
    body = await req.json();
  } catch {
    return json({ error: 'bad json' }, 400);
  }

  if (body.action === 'create') {
    if (!body.email || !body.password) {
      return json({ error: 'email and password are required' }, 400);
    }
    if (body.password.length < MIN_PASSWORD) {
      return json({ error: `password must be at least ${MIN_PASSWORD} characters` }, 400);
    }

    const { data, error } = await admin.auth.admin.createUser({
      email: body.email,
      password: body.password,
      email_confirm: true,          // no mail server in v1
      user_metadata: {
        full_name: body.fullName ?? body.email.split('@')[0],
        phone: body.phone ?? null,
      },
    });

    if (error) return json({ error: error.message }, 400);
    return json({ id: data.user?.id });
  }

  if (body.action === 'set_password') {
    if (!body.userId || !body.password) {
      return json({ error: 'userId and password are required' }, 400);
    }
    if (body.password.length < MIN_PASSWORD) {
      return json({ error: `password must be at least ${MIN_PASSWORD} characters` }, 400);
    }

    const { error } = await admin.auth.admin.updateUserById(body.userId, {
      password: body.password,
    });
    if (error) return json({ error: error.message }, 400);
    return json({ ok: true });
  }

  if (body.action === 'set_active') {
    if (!body.userId || typeof body.isActive !== 'boolean') {
      return json({ error: 'userId and isActive are required' }, 400);
    }

    // The profile row is the switch the token hook reads. A token that
    // is already signed keeps its claim until it expires: the admin API
    // can revoke the caller's own session, not another user's, so the
    // window is closed by a short JWT expiry (900s, set per project)
    // rather than by pretending we can revoke. Every table still
    // refuses once the claim is gone.
    const { error } = await admin
      .from('profiles')
      .update({ is_active: body.isActive, updated_at: new Date().toISOString() })
      .eq('id', body.userId);

    if (error) return json({ error: error.message }, 400);
    return json({ ok: true, claimWindowSeconds: 900 });
  }

  return json({ error: 'unknown action' }, 400);
});
