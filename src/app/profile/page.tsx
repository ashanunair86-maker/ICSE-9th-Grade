'use client'
import { useEffect, useState } from 'react'
import { createClient } from '@/lib/supabase/client'
import { getStreak, getAllProgress } from '@/lib/db'
import Link from 'next/link'

export default function ProfilePage() {
  const [user, setUser]     = useState<any>(null)
  const [streak, setStreak] = useState<any>(null)
  const [xp, setXp]         = useState(0)

  useEffect(() => {
    const sb = createClient()
    sb.auth.getSession().then(async ({ data: { session } }) => {
      if (!session) { window.location.href = '/auth'; return }
      setUser(session.user)
      const [s, p] = await Promise.all([getStreak(session.user.id), getAllProgress(session.user.id)])
      setStreak(s)
      setXp(p.reduce((sum: number, pr: any) => sum + (pr.score ?? 0), 0))
    })
  }, [])

  async function signOut() {
    await createClient().auth.signOut()
    window.location.href = '/auth'
  }

  const phone = user?.phone?.replace('+91', '') ?? ''

  return (
    <div className="min-h-screen flex flex-col bg-gray-50">
      <div className="bg-white px-5 pt-14 pb-6 border-b border-gray-100 text-center">
        <div className="w-20 h-20 rounded-full bg-emerald-500 flex items-center justify-center mx-auto mb-3 text-3xl shadow-lg shadow-emerald-200">
          🧑‍🎓
        </div>
        <h1 className="text-xl font-black text-gray-800">Student</h1>
        <p className="text-sm text-gray-400">+91 {phone}</p>
        <div className="flex gap-3 justify-center mt-4">
          <span className="bg-yellow-50 text-yellow-700 font-bold text-sm px-4 py-2 rounded-full">⭐ {xp} XP</span>
          <span className="bg-orange-50 text-orange-600 font-bold text-sm px-4 py-2 rounded-full">🔥 {streak?.current_streak ?? 0} days</span>
        </div>
      </div>

      <div className="flex-1 px-4 py-5 space-y-3">
        <div className="bg-white rounded-2xl border border-gray-100">
          {[
            { label:'Current streak',  val:`${streak?.current_streak ?? 0} days`,  icon:'🔥' },
            { label:'Best streak',     val:`${streak?.longest_streak ?? 0} days`,  icon:'🏆' },
            { label:'Total XP',        val:`${xp} XP`,                             icon:'⭐' },
            { label:'Last active',     val:streak?.last_completed_date ?? 'Never', icon:'📅' },
          ].map((s, i, arr) => (
            <div key={s.label} className={`flex items-center justify-between px-5 py-4 ${i<arr.length-1?'border-b border-gray-50':''}`}>
              <span className="text-sm text-gray-600 flex items-center gap-2"><span>{s.icon}</span>{s.label}</span>
              <span className="text-sm font-bold text-gray-800">{s.val}</span>
            </div>
          ))}
        </div>

        <button onClick={signOut}
          className="w-full py-4 bg-red-50 text-red-600 font-bold text-sm rounded-2xl border border-red-100 active:scale-95 transition-all">
          Sign out
        </button>
      </div>

      <nav className="bg-white border-t border-gray-100">
        <div className="flex">
          {[
            { icon:'🏠', label:'Home',     href:'/dashboard'   },
            { icon:'📚', label:'Learn',    href:'/learn/maths' },
            { icon:'📊', label:'Progress', href:'/progress'    },
            { icon:'👤', label:'Profile',  href:'/profile'     },
          ].map(n => (
            <Link key={n.label} href={n.href}
              className={`flex-1 flex flex-col items-center py-3 ${n.href==='/profile'?'text-emerald-500':'text-gray-400'}`}>
              <span className="text-xl">{n.icon}</span>
              <span className="text-xs mt-0.5 font-medium">{n.label}</span>
            </Link>
          ))}
        </div>
      </nav>
    </div>
  )
}
