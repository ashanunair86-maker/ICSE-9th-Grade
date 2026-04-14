'use client'
import { useEffect, useState } from 'react'
import { useParams } from 'next/navigation'
import { createClient } from '@/lib/supabase/client'
import { getChapters, getLessons, getAllProgress } from '@/lib/db'
import { colorClass } from '@/lib/subjects'
import Link from 'next/link'

export default function LearnPage() {
  const { subject } = useParams() as { subject: string }

  const [subjects, setSubjects]     = useState<any[]>([])
  const [currentSub, setCurrentSub] = useState<any>(null)
  const [chapters, setChapters]     = useState<any[]>([])
  const [lessonMap, setLessonMap]   = useState<Record<string, any[]>>({})
  const [progressMap, setProgressMap] = useState<Record<string, any>>({})
  const [loading, setLoading]       = useState(true)

  useEffect(() => {
    const sb = createClient()
    sb.auth.getSession().then(async ({ data: { session } }) => {
      if (!session) { window.location.href = '/auth'; return }

      // Load subjects from DB — fully dynamic
      const { data: subs } = await sb.from('subjects').select('*').order('order_index')
      const allSubs = subs ?? []
      setSubjects(allSubs)
      setCurrentSub(allSubs.find((s: any) => s.slug === subject) ?? allSubs[0])

      const [chaps, prog] = await Promise.all([
        getChapters(subject),
        getAllProgress(session.user.id),
      ])
      setChapters(chaps)

      const pm: Record<string, any> = {}
      prog.forEach((p: any) => { pm[p.lesson_id] = p })
      setProgressMap(pm)

      const lm: Record<string, any[]> = {}
      await Promise.all(chaps.map(async (c: any) => {
        lm[c.id] = await getLessons(c.id)
      }))
      setLessonMap(lm)
      setLoading(false)
    })
  }, [subject])

  function status(lesson: any, index: number, all: any[]): 'done' | 'current' | 'locked' {
    if (progressMap[lesson.id]?.completed) return 'done'
    const prevDone = index === 0 || all.slice(0, index).every(l => progressMap[l.id]?.completed)
    return prevDone ? 'current' : 'locked'
  }

  if (loading) return (
    <div className="min-h-screen flex items-center justify-center bg-gray-50">
      <div className="text-5xl animate-bounce">📚</div>
    </div>
  )

  const bgColor = currentSub ? colorClass(currentSub.color) : 'bg-emerald-500'

  return (
    <div className="min-h-screen flex flex-col bg-gray-50">
      {/* Header */}
      <div className="bg-white px-5 pt-14 pb-4 border-b border-gray-100">
        <Link href="/dashboard" className="text-gray-400 text-sm mb-3 block">← Dashboard</Link>
        <h1 className="text-2xl font-black text-gray-800">
          {currentSub?.emoji} {currentSub?.title}
        </h1>
        <p className="text-xs text-gray-400 mt-1">ICSE Class 9 · Full Syllabus</p>
      </div>

      {/* Subject tabs — fully dynamic from DB */}
      <div className="bg-white border-b border-gray-100 px-4 py-3">
        <div className="flex gap-2 overflow-x-auto">
          {subjects.map((s: any) => (
            <Link key={s.slug} href={`/learn/${s.slug}`}
              className={`flex-shrink-0 px-4 py-2 rounded-full text-sm font-bold transition-all ${
                s.slug === subject
                  ? `${colorClass(s.color)} text-white`
                  : 'bg-gray-100 text-gray-500'
              }`}>
              {s.emoji} {s.title.split(' ')[0]}
            </Link>
          ))}
        </div>
      </div>

      {/* Chapters + Lessons */}
      <div className="flex-1 px-4 py-5 space-y-5 overflow-y-auto">
        {chapters.length === 0 && (
          <div className="text-center py-12">
            <p className="text-3xl mb-3">📭</p>
            <p className="text-gray-500 text-sm">No chapters yet for this subject.</p>
            <p className="text-gray-400 text-xs mt-1">Content coming soon!</p>
          </div>
        )}
        {chapters.map((chapter: any) => {
          const lessons = lessonMap[chapter.id] ?? []
          return (
            <div key={chapter.id}>
              <p className="text-xs font-black text-gray-400 uppercase tracking-wider mb-2 px-1">
                Ch {chapter.order_index}. {chapter.title}
              </p>
              {lessons.length === 0 ? (
                <div className="bg-white rounded-2xl p-4 border border-gray-100 text-center">
                  <p className="text-xs text-gray-400">Lessons coming soon</p>
                </div>
              ) : (
                <div className="space-y-2">
                  {lessons.map((lesson: any, i: number) => {
                    const s = status(lesson, i, lessons)
                    const prog = progressMap[lesson.id]
                    return (
                      <Link key={lesson.id}
                        href={s === 'locked' ? '#' : `/quiz/${lesson.id}`}
                        className={`flex items-center gap-3 bg-white rounded-2xl p-4 border transition-all ${
                          s === 'locked'  ? 'border-gray-100 opacity-50 cursor-not-allowed' :
                          s === 'current' ? 'border-emerald-300 shadow-md shadow-emerald-100 active:scale-98' :
                                            'border-gray-100 active:scale-98'
                        }`}>
                        <div className={`w-12 h-12 rounded-xl flex items-center justify-center text-xl flex-shrink-0 ${
                          s === 'done'    ? 'bg-emerald-50 text-emerald-600' :
                          s === 'current' ? `${bgColor} text-white` :
                                            'bg-gray-100 text-gray-400'
                        }`}>
                          {s === 'done' ? '✓' : s === 'current' ? '▶' : '🔒'}
                        </div>
                        <div className="flex-1 min-w-0">
                          <p className="font-bold text-gray-800 text-sm leading-tight">{lesson.title}</p>
                          <p className="text-xs text-gray-400 mt-0.5">
                            {s === 'done'
                              ? `Score ${prog?.score ?? 0} · Level ${prog?.highest_difficulty_reached ?? 1} reached`
                              : s === 'current' ? '10 questions · adaptive difficulty'
                              : 'Complete previous lesson first'}
                          </p>
                        </div>
                        {s === 'current' && (
                          <span className={`text-xs font-bold text-white ${bgColor} px-2.5 py-1 rounded-full`}>Start</span>
                        )}
                        {s === 'done' && (
                          <span className="text-xs font-bold text-emerald-700 bg-emerald-50 px-2.5 py-1 rounded-full">✓ Done</span>
                        )}
                      </Link>
                    )
                  })}
                </div>
              )}
            </div>
          )
        })}
      </div>
    </div>
  )
}
