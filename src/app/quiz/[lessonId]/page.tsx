'use client'
import InteractiveModules from '@/components/InteractiveModules'
import { ALL_MODULES } from '@/components/InteractiveModules'
import { useEffect, useState } from 'react'
import { useParams, useRouter } from 'next/navigation'
import { createClient } from '@/lib/supabase/client'
import { getLesson, getQuestions, saveProgress, getDailyTasks, markTaskDone, updateStreak } from '@/lib/db'
import { initSession, currentQuestion, checkAnswer, advanceSession, isComplete, progress, questionLabel, summary } from '@/lib/quiz-engine'
import { QuizSession } from '@/types'
import { format } from 'date-fns'
import clsx from 'clsx'

export default function QuizPage() {
  const { lessonId } = useParams() as { lessonId: string }
  const router = useRouter()

  const [lesson, setLesson]     = useState<any>(null)
  const [session, setSession]   = useState<QuizSession | null>(null)
  const [screen, setScreen]     = useState<'loading'|'intro'|'modules'|'quiz'|'complete'>('loading')
  const [chosen, setChosen]     = useState<number | null>(null)   // null = not answered yet
  const [correct, setCorrect]   = useState(false)
  const [userId, setUserId]     = useState('')

  useEffect(() => {
    createClient().auth.getSession().then(async ({ data: { session: s } }) => {
      if (!s) { router.push('/auth'); return }
      setUserId(s.user.id)
      const [l, qs] = await Promise.all([getLesson(lessonId), getQuestions(lessonId)])
      if (!l) { router.push('/dashboard'); return }
      setLesson(l)
      setSession(initSession(lessonId, qs))
      setScreen('intro')
    })
  }, [lessonId])

  // STEP 1 — user picks an option: just record the choice, do NOT advance session
  function pick(index: number) {
    if (chosen !== null || !session) return
    const { isCorrect } = checkAnswer(session, index)
    setChosen(index)
    setCorrect(isCorrect)
  }

  // STEP 2 — user clicks Continue: NOW advance the session
  async function next() {
    if (!session || chosen === null) return
    const advanced = advanceSession(session, chosen)
    setSession(advanced)
    setChosen(null)   // clear choice for new question

    if (isComplete(advanced)) {
      const s = summary(advanced)
      await saveProgress(userId, lessonId, s.xp, advanced.queue.reduce((a, q) => a + q.xp, 0), 5)
      const today = format(new Date(), 'yyyy-MM-dd')
      const tasks = await getDailyTasks(userId, today)
      const task  = tasks.find((t: any) => t.lesson_id === lessonId)
      if (task) {
        await markTaskDone(task.id)
        const allDone = tasks.every((t: any) => t.completed || t.lesson_id === lessonId)
        if (allDone) await updateStreak(userId)
      }
      setScreen('complete')
    }
  }

  if (screen === 'loading' || !lesson) return (
    <div className="min-h-screen flex items-center justify-center">
      <div className="text-5xl animate-bounce">📚</div>
    </div>
  )

  if (screen === 'intro') return (
    <div className="min-h-screen flex flex-col px-5 py-12 bg-gray-50">
      <button onClick={() => router.back()} className="text-gray-400 text-sm mb-8">← Back</button>
      <div className="flex-1 flex flex-col justify-center">
        <div className="text-4xl mb-4">🚀</div>
        <h1 className="text-2xl font-black text-gray-800 mb-4">{lesson.title}</h1>
        <div className="bg-emerald-50 rounded-2xl p-4 mb-4 border-l-4 border-emerald-500">
          <p className="text-xs font-black text-emerald-700 uppercase mb-1">Real life</p>
          <p className="text-sm text-gray-700 leading-relaxed">{lesson.real_life_hook}</p>
        </div>
        {(lesson.key_points ?? []).slice(0, 3).map((kp: string, i: number) => (
          <div key={i} className="flex gap-2 mb-2 text-sm text-gray-600">
            <span className="text-emerald-500 font-black">✓</span><span>{kp}</span>
          </div>
        ))}
        {lesson.smart_tricks?.[0] && (
          <div className="bg-yellow-50 rounded-2xl p-4 mt-4 border border-yellow-100">
            <p className="text-xs font-black text-yellow-700 uppercase mb-1">💡 Smart trick</p>
            <p className="text-sm text-yellow-800">{lesson.smart_tricks[0]}</p>
          </div>
        )}
      </div>
      <button onClick={() => setScreen(lesson?.chapter_id && ALL_MODULES[lesson.chapter_id] ? 'modules' : 'quiz')}
        className="w-full py-4 bg-emerald-500 text-white font-black text-lg rounded-2xl shadow-lg active:scale-95 transition-all">
        Start questions →
      </button>
    </div>
  )
  if (screen === 'modules' && lesson?.chapter_id && ALL_MODULES[lesson.chapter_id]) return (
    <InteractiveModules
      moduleData={{ chapterId: lesson.chapter_id, ...ALL_MODULES[lesson.chapter_id] }}
      onComplete={() => setScreen('quiz')}
      standalone={false}
    />
  )
  if (screen === 'complete' && session) {
    const s = summary(session)
    const pct = Math.round(s.correct / Math.max(s.total, 1) * 100)
    return (
      <div className="min-h-screen flex flex-col px-5 py-12 bg-gray-50">
        <div className="flex-1 flex flex-col items-center justify-center text-center">
          <div className="text-6xl mb-4">{pct >= 80 ? '🏆' : pct >= 50 ? '⭐' : '💪'}</div>
          <h1 className="text-2xl font-black text-gray-800 mb-1">
            {pct >= 80 ? 'Outstanding!' : pct >= 50 ? 'Good effort!' : 'Keep going!'}
          </h1>
          <p className="text-gray-400 text-sm mb-8">{lesson.title}</p>
          <div className="grid grid-cols-3 gap-3 w-full mb-6">
            {[
              { v:`${s.correct}/${s.total}`, l:'Correct',  bg:'bg-green-50',  t:'text-green-700'  },
              { v:`+${s.xp}`,               l:'XP',        bg:'bg-yellow-50', t:'text-yellow-700' },
              { v:`${s.seconds}s`,           l:'Time',      bg:'bg-blue-50',   t:'text-blue-700'   },
            ].map(x => (
              <div key={x.l} className={`${x.bg} rounded-2xl p-3 text-center`}>
                <p className={`text-xl font-black ${x.t}`}>{x.v}</p>
                <p className={`text-xs ${x.t} opacity-70 mt-1`}>{x.l}</p>
              </div>
            ))}
          </div>
          {s.retried > 0 && (
            <div className="bg-blue-50 rounded-2xl p-4 w-full mb-4 text-left border border-blue-100">
              <p className="text-xs font-black text-blue-700 uppercase mb-1">🔁 Retry round</p>
              <p className="text-sm text-blue-700">{s.retried} missed · {s.retriedCorrect}/{s.retried} correct!</p>
            </div>
          )}
          {lesson.smart_tricks?.[0] && (
            <div className="bg-yellow-50 rounded-2xl p-4 w-full text-left border border-yellow-100">
              <p className="text-xs font-black text-yellow-700 uppercase mb-1">💡 Remember</p>
              <p className="text-sm text-yellow-800">{lesson.smart_tricks[0]}</p>
            </div>
          )}
        </div>
        <div className="space-y-3 mt-6">
          <button onClick={() => router.push('/dashboard')}
            className="w-full py-4 bg-emerald-500 text-white font-black rounded-2xl shadow-lg active:scale-95 transition-all">
            Back to home 🏠
          </button>
          <button onClick={() => router.back()}
            className="w-full py-3 border border-gray-200 text-gray-600 font-bold text-sm rounded-2xl active:scale-95 transition-all">
            Next lesson →
          </button>
        </div>
      </div>
    )
  }

  const q = session ? currentQuestion(session) : null
  if (!q || !session) return null

  const answered = chosen !== null

  return (
    <div className="min-h-screen flex flex-col bg-gray-50">
      <div className="bg-white px-4 pt-14 pb-3 border-b border-gray-100">
        <div className="flex items-center gap-3">
          <button onClick={() => router.back()} className="text-gray-400 text-lg">✕</button>
          <div className="flex-1 h-3 bg-gray-100 rounded-full overflow-hidden">
            <div className="h-3 bg-emerald-500 rounded-full transition-all duration-500"
              style={{ width: `${Math.round(progress(session) * 100)}%` }} />
          </div>
          <span className="text-xs font-bold text-gray-400">{questionLabel(session)}</span>
        </div>
        {session.isRetryPhase && (
          <div className="mt-2 bg-blue-50 border border-blue-100 rounded-xl px-3 py-2 flex items-center gap-2">
            <span>🔁</span>
            <span className="text-xs font-bold text-blue-700">Retry — missed questions are back!</span>
          </div>
        )}
      </div>

      <div className="flex-1 overflow-y-auto px-5 py-5">
        <div className="bg-gray-100 rounded-2xl p-4 mb-5 border-l-4 border-emerald-500">
          <p className="text-sm text-gray-600 leading-relaxed">{q.hook}</p>
        </div>
        <p className="text-lg font-black text-gray-800 leading-snug mb-6">{q.text}</p>

        <div className="space-y-3">
          {q.options.map((opt: string, i: number) => {
            const isCorrectOpt = i === q.correct_index
            const isChosen     = i === chosen
            return (
              <button key={i} onClick={() => pick(i)} disabled={answered}
                className={clsx(
                  'w-full text-left px-4 py-4 rounded-2xl border-2 font-bold text-sm transition-all',
                  !answered && 'border-gray-200 text-gray-700 bg-white hover:border-emerald-400',
                  answered && isCorrectOpt && 'border-green-400 bg-green-50 text-green-800',
                  answered && isChosen && !isCorrectOpt && 'border-red-400 bg-red-50 text-red-700',
                  answered && !isChosen && !isCorrectOpt && 'border-gray-100 bg-gray-50 text-gray-400 opacity-50',
                )}>
                <span className="flex items-center gap-3">
                  <span className={clsx(
                    'w-7 h-7 rounded-full flex items-center justify-center text-xs font-black flex-shrink-0',
                    !answered && 'bg-gray-100 text-gray-500',
                    answered && isCorrectOpt && 'bg-green-500 text-white',
                    answered && isChosen && !isCorrectOpt && 'bg-red-400 text-white',
                    answered && !isChosen && !isCorrectOpt && 'bg-gray-200 text-gray-400',
                  )}>
                    {answered ? (isCorrectOpt ? '✓' : isChosen ? '✕' : String.fromCharCode(65+i)) : String.fromCharCode(65+i)}
                  </span>
                  {opt}
                </span>
              </button>
            )
          })}
        </div>

        {answered && (
          <div className={clsx('mt-5 rounded-2xl p-4',
            correct ? 'bg-green-50 border border-green-200' : 'bg-red-50 border border-red-200')}>
            <p className={clsx('text-xs font-black uppercase tracking-wide mb-1.5',
              correct ? 'text-green-700' : 'text-red-700')}>
              {correct ? '✅ CORRECT!' : '❌ Not quite'}
            </p>
            <p className={clsx('text-sm leading-relaxed', correct ? 'text-green-800' : 'text-red-800')}>
              {q.explanation}
            </p>
            {!correct && !session.isRetryPhase && (
              <p className="text-xs text-red-500 font-bold mt-2 opacity-75">
                🔁 This will come back at the end!
              </p>
            )}
          </div>
        )}
      </div>

      {answered && (
        <div className="px-5 pb-8 pt-4 bg-white border-t border-gray-100">
          <button onClick={next}
            className={clsx('w-full py-4 font-black text-base rounded-2xl shadow-md active:scale-95 transition-all',
              correct ? 'bg-emerald-500 text-white' : 'bg-gray-800 text-white')}>
            Continue →
          </button>
        </div>
      )}
    </div>
  )
}
