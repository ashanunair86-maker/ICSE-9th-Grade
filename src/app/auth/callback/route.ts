import { createServerClient } from '@supabase/ssr'
import { cookies } from 'next/headers'
import { NextResponse, type NextRequest } from 'next/server'

export async function GET(request: NextRequest) {
  const url  = new URL(request.url)
  const code = url.searchParams.get('code')

  if (code) {
    const cookieStore = cookies()
    const sb = createServerClient(
      process.env.NEXT_PUBLIC_SUPABASE_URL!,
      process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!,
      {
        cookies: {
          getAll()          { return cookieStore.getAll() },
          setAll(toSet) {
            toSet.forEach(({ name, value, options }) =>
              cookieStore.set(name, value, options))
          },
        },
      }
    )
    const { data, error } = await sb.auth.exchangeCodeForSession(code)
    if (!error && data.session) {
      // Auto-create profile for Google users
      const u = data.session.user
      await sb.from('profiles').upsert({
        id:    u.id,
        name:  u.user_metadata?.full_name ?? u.email?.split('@')[0] ?? 'Student',
        phone: '',
      }, { onConflict: 'id' })

      await sb.from('streaks').upsert({
        user_id:        u.id,
        current_streak: 0,
        longest_streak: 0,
      }, { onConflict: 'user_id' })

      return NextResponse.redirect(new URL('/dashboard', url.origin))
    }
  }

  return NextResponse.redirect(new URL('/auth?error=login-failed', url.origin))
}
