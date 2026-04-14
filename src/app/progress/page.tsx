'use client'
import { useEffect, useState } from 'react'
import { createClient } from '@/lib/supabase/client'
import { getAllProgress, getStreak } from '@/lib/db'
import Link from 'next/link'

export default function ProgressPage() {
  const [progress, setProgress] = useState<any[]>([])
  const [streak, setStreak]     = useState<any>(null)

  useEffect(() => {
    const sb = createClient()
    sb.auth.getSession().then(async ({ data: { session } }) => {
      if (!session) { window.location.href = '/auth'; return }
      const [p, s] = await Promise.all([getAllProgress(session.user.id), getStreak(session.user.id)])
      setProgress(p)
      setStreak(s)
    })
  }, [])

  const completed = progress.filter(p => p.completed).length
  const totalXP   = progress.reduce((sum, p) => sum + (p.score ?? 0), 0)

  return (
    <div className="min-h-screen flex flex-col bg-gray-50">
      <div className="bg-white px-5 pt-14 pb-4 border-b border-gray-100">
        <h1 className="text-2xl font-black text-gray-800">📊 Progress</h1>
      </div>

      <div className="flex-1 px-4 py-5 space-y-4">
        <div className="grid grid-cols-3 gap-3">
          {[
            { v: completed, l: 'Lessons done', bg: 'bg-emerald-50', t: 'text-emerald-700' },
            { v: totalXP,   l: 'Total XP',     bg: 'bg-yellow-50',  t: 'text-yellow-700'  },
            { v: streak?.current_streak ?? 0, l: '🔥 Streak', bg: 'bg-orange-50', t: 'text-orange-700' },
          ].map(c => (
            <div key={c.l} className={`${c.bg} rounded-2xl p-3 text-center`}>
              <p className={`text-2xl font-black ${c.t}`}>{c.v}</p>
              <p className={`text-xs ${c.t} opacity-70 mt-1`}>{c.l}</p>
            </div>
          ))}
        </div>

        <div className="bg-white rounded-2xl p-5 border border-gray-100">
          <h2 className="font-black text-gray-800 mb-3">🔥 Streak</h2>
          <div className="grid grid-cols-2 gap-3">
            <div className="bg-orange-50 rounded-xl p-4 text-center">
              <p className="text-3xl font-black text-orange-500">{streak?.current_streak ?? 0}</p>
              <p className="text-xs text-orange-400 mt-1">Current</p>
            </div>
            <div className="bg-yellow-50 rounded-xl p-4 text-center">
              <p className="text-3xl font-black text-yellow-500">{streak?.longest_streak ?? 0}</p>
              <p className="text-xs text-yellow-400 mt-1">Best ever</p>
            </div>
          </div>
        </div>

        {progress.length === 0 && (
          <div className="text-center py-10">
            <p className="text-3xl mb-3">📭</p>
            <p className="text-gray-500 text-sm">No lessons completed yet.</p>
            <p className="text-gray-400 text-xs mt-1">Start learning to see your progress!</p>
          </div>
        )}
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
              className={`flex-1 flex flex-col items-center py-3 ${n.href==='/progress'?'text-emerald-500':'text-gray-400'}`}>
              <span className="text-xl">{n.icon}</span>
              <span className="text-xs mt-0.5 font-medium">{n.label}</span>
            </Link>
          ))}
        </div>
      </nav>
    </div>
  )
}
