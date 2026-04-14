'use client'
import { useEffect, useState } from 'react'
import { useRouter } from 'next/navigation'
import { createClient } from '@/lib/supabase/client'
import { getDailyTasks, getAllProgress } from '@/lib/db'
import { colorClass } from '@/lib/subjects'
import { format } from 'date-fns'
import Link from 'next/link'

export default function Dashboard() {
  const router = useRouter()

  const [user, setUser]         = useState<any>(null)
  const [profile, setProfile]   = useState<any>(null)
  const [streak, setStreak]     = useState<any>(null)
  const [tasks, setTasks]       = useState<any[]>([])
  const [progress, setProgress] = useState<any[]>([])
  const [subjects, setSubjects] = useState<any[]>([])
  const [subject, setSubject]   = useState('maths')
  const [loading, setLoading]   = useState(true)

  useEffect(() => {
    const sb = createClient()
    sb.auth.getSession().then(async ({ data: { session } }) => {
      if (!session) { router.push('/auth'); return }
      const uid = session.user.id
      setUser(session.user)

      const today = format(new Date(), 'yyyy-MM-dd')
      const [profileRes, streakRes, taskRes, progRes, subsRes] = await Promise.all([
        sb.from('profiles').select('*').eq('id', uid).single(),
        sb.from('streaks').select('*').eq('user_id', uid).single(),
        getDailyTasks(uid, today),
        getAllProgress(uid),
        sb.from('subjects').select('*').order('order_index'),
      ])

      setProfile(profileRes.data)
      setStreak(streakRes.data)
      setTasks(taskRes ?? [])
      setProgress(progRes ?? [])
      const allSubs = subsRes.data ?? []
      setSubjects(allSubs)
      if (allSubs.length > 0) setSubject(allSubs[0].slug)
      setLoading(false)
    })
  }, [])

  const completedLessons = progress.filter((p: any) => p.completed).length
  const totalXP = progress.reduce((sum: number, p: any) => sum + (p.score ?? 0), 0)
  const todayDone = tasks.filter((t: any) => t.completed).length
  const currentSub = subjects.find(s => s.slug === subject)
  const bgColor = currentSub ? colorClass(currentSub.color) : 'bg-emerald-500'

  if (loading) return (
    <div className="min-h-screen flex items-center justify-center bg-gray-50">
      <div className="text-5xl animate-bounce">📚</div>
    </div>
  )

  return (
    <div className="min-h-screen flex flex-col bg-gray-50">
      {/* Top bar */}
      <div className="bg-white px-5 pt-14 pb-4 border-b border-gray-100">
        <div className="flex items-center justify-between">
          <div>
            <p className="text-xs text-gray-400">Good {getGreeting()}!</p>
            <h1 className="text-xl font-black text-gray-800 mt-0.5">
              {profile?.name ?? 'Student'} 👋
            </h1>
          </div>
          <Link href="/profile"
            className="w-10 h-10 rounded-full bg-emerald-100 flex items-center justify-center text-emerald-700 font-black text-sm">
            {(profile?.name ?? 'S')[0].toUpperCase()}
          </Link>
        </div>
      </div>

      <div className="flex-1 overflow-y-auto px-4 py-5 space-y-5">

        {/* Stats row */}
        <div className="grid grid-cols-3 gap-3">
          {[
            { v: streak?.current_streak ?? 0, l: 'Day streak', emoji: '🔥' },
            { v: completedLessons,             l: 'Lessons done', emoji: '✅' },
            { v: totalXP,                      l: 'Total XP', emoji: '⭐' },
          ].map(x => (
            <div key={x.l} className="bg-white rounded-2xl p-3 text-center border border-gray-100 shadow-sm">
              <p className="text-lg">{x.emoji}</p>
              <p className="text-xl font-black text-gray-800">{x.v}</p>
              <p className="text-xs text-gray-400 mt-0.5">{x.l}</p>
            </div>
          ))}
        </div>

        {/* Today's tasks */}
        {tasks.length > 0 && (
          <div className="bg-white rounded-2xl border border-gray-100 shadow-sm overflow-hidden">
            <div className="px-4 pt-4 pb-2 flex items-center justify-between">
              <p className="text-sm font-black text-gray-800">📋 Today's tasks</p>
              <span className="text-xs font-bold text-emerald-600 bg-emerald-50 px-2 py-1 rounded-full">
                {todayDone}/{tasks.length}
              </span>
            </div>
            {tasks.map((t: any) => (
              <div key={t.id} className="px-4 py-3 border-t border-gray-50 flex items-center gap-3">
                <div className={`w-6 h-6 rounded-full flex items-center justify-center text-xs ${
                  t.completed ? 'bg-emerald-500 text-white' : 'bg-gray-100 text-gray-400'
                }`}>
                  {t.completed ? '✓' : '○'}
                </div>
                <div className="flex-1">
                  <p className="text-sm font-bold text-gray-700">{t.lessons?.title ?? 'Lesson'}</p>
                </div>
                {!t.completed && (
                  <Link href={`/quiz/${t.lesson_id}`}
                    className="text-xs font-bold text-white bg-emerald-500 px-3 py-1.5 rounded-full">
                    Start
                  </Link>
                )}
              </div>
            ))}
          </div>
        )}

        {/* Subject selector — fully dynamic from DB */}
        <div>
          <p className="text-xs font-black text-gray-400 uppercase tracking-wider mb-3">Subjects</p>
          <div className="flex gap-2 overflow-x-auto pb-1">
            {subjects.map((s: any) => (
              <button key={s.slug} onClick={() => setSubject(s.slug)}
                className={`flex-shrink-0 px-4 py-2 rounded-full text-sm font-bold transition-all ${
                  subject === s.slug
                    ? `${colorClass(s.color)} text-white shadow-md`
                    : 'bg-white text-gray-500 border border-gray-200'
                }`}>
                {s.emoji} {s.title.split(' ')[0]}
              </button>
            ))}
          </div>
        </div>

        {/* Go to subject */}
        <Link href={`/learn/${subject}`}>
          <div className={`${bgColor} rounded-2xl p-5 text-white active:scale-98 transition-all`}>
            <div className="flex items-center justify-between">
              <div>
                <p className="text-xs font-bold opacity-80 uppercase tracking-wide mb-1">Continue learning</p>
                <p className="text-xl font-black">
                  {currentSub?.emoji} {currentSub?.title}
                </p>
                <p className="text-xs opacity-75 mt-1">Tap to browse all chapters →</p>
              </div>
              <div className="text-4xl opacity-80">{currentSub?.emoji}</div>
            </div>
          </div>
        </Link>

        {/* Bottom nav */}
        <div className="bg-white rounded-2xl border border-gray-100 shadow-sm">
          {[
            { icon: '📚', label: 'Learn',    href: `/learn/${subject}` },
            { icon: '📊', label: 'Progress', href: '/progress'         },
            { icon: '👤', label: 'Profile',  href: '/profile'          },
          ].map(item => (
            <Link key={item.label} href={item.href}
              className="flex items-center gap-3 px-4 py-4 border-b border-gray-50 last:border-0 active:bg-gray-50">
              <span className="text-xl">{item.icon}</span>
              <span className="font-bold text-gray-700 text-sm">{item.label}</span>
              <span className="ml-auto text-gray-300">›</span>
            </Link>
          ))}
        </div>

      </div>
    </div>
  )
}

function getGreeting() {
  const h = new Date().getHours()
  if (h < 12) return 'morning'
  if (h < 17) return 'afternoon'
  return 'evening'
}
