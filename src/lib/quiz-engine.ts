import { Question, QuizSession } from '@/types'

export function initSession(lessonId: string, questions: Question[]): QuizSession {
  const sorted = [...questions].sort((a, b) => a.difficulty - b.difficulty)
  return {
    lessonId,
    queue: sorted,
    currentIndex: 0,
    missed: [],
    retryQueue: [],
    isRetryPhase: false,
    results: [],
    diffPointer: 0,
    xpEarned: 0,
    startedAt: Date.now(),
  }
}

export function currentQuestion(s: QuizSession): Question | null {
  if (s.isRetryPhase) return s.retryQueue[0] ?? null
  return s.queue[s.currentIndex] ?? null
}

// Step 1: Check the answer — does NOT advance to next question
export function checkAnswer(s: QuizSession, chosen: number): { isCorrect: boolean; xp: number } {
  const q = currentQuestion(s)
  if (!q) return { isCorrect: false, xp: 0 }
  const isCorrect = chosen === q.correct_index
  const xp = isCorrect ? (s.isRetryPhase ? Math.floor(q.xp / 2) : q.xp) : 0
  return { isCorrect, xp }
}

// Step 2: Advance to next question — called only when user clicks Continue
export function advanceSession(s: QuizSession, chosen: number): QuizSession {
  const q = currentQuestion(s)
  if (!q) return s

  const isCorrect = chosen === q.correct_index
  const xp = isCorrect ? (s.isRetryPhase ? Math.floor(q.xp / 2) : q.xp) : 0

  const result = { questionId: q.id, correct: isCorrect, isRetry: s.isRetryPhase, difficulty: q.difficulty }

  if (s.isRetryPhase) {
    return {
      ...s,
      results: [...s.results, result],
      xpEarned: s.xpEarned + xp,
      retryQueue: s.retryQueue.slice(1),
    }
  }

  const newPointer = isCorrect
    ? Math.min(s.diffPointer + 1, s.queue.length - 1)
    : Math.max(s.diffPointer - 1, 0)

  const newMissed = isCorrect ? s.missed : [...s.missed, q]
  const newIndex  = s.currentIndex + 1
  let updated: QuizSession = {
    ...s,
    results:      [...s.results, result],
    currentIndex: newIndex,
    diffPointer:  newPointer,
    xpEarned:     s.xpEarned + xp,
    missed:       newMissed,
  }

  // Start retry phase if main questions done and there are missed ones
  if (newIndex >= updated.queue.length && updated.missed.length > 0) {
    updated = { ...updated, isRetryPhase: true, retryQueue: [...updated.missed] }
  }

  return updated
}

// Keep submitAnswer for compatibility but it now just calls advanceSession
export function submitAnswer(s: QuizSession, chosen: number): { session: QuizSession; isCorrect: boolean } {
  const isCorrect = chosen === (currentQuestion(s)?.correct_index ?? -1)
  return { session: advanceSession(s, chosen), isCorrect }
}

export function isComplete(s: QuizSession): boolean {
  if (!s.isRetryPhase) return s.currentIndex >= s.queue.length && s.missed.length === 0
  return s.retryQueue.length === 0
}

export function progress(s: QuizSession): number {
  const total = s.queue.length + s.missed.length
  if (!s.isRetryPhase) return s.currentIndex / total
  return (s.queue.length + (s.missed.length - s.retryQueue.length)) / total
}

export function questionLabel(s: QuizSession): string {
  const total = s.queue.length + s.missed.length
  if (!s.isRetryPhase) return `${s.currentIndex + 1} / ${total}`
  const done = s.queue.length + (s.missed.length - s.retryQueue.length)
  return `${done + 1} / ${total}`
}

export function summary(s: QuizSession) {
  const main  = s.results.filter(r => !r.isRetry)
  const retry = s.results.filter(r => r.isRetry)
  return {
    correct:        main.filter(r => r.correct).length,
    total:          main.length,
    retried:        retry.length,
    retriedCorrect: retry.filter(r => r.correct).length,
    xp:             s.xpEarned,
    seconds:        Math.floor((Date.now() - s.startedAt) / 1000),
  }
}
