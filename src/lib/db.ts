import { createClient } from './supabase/client'

const sb = () => createClient()

export async function ensureProfile(userId: string, name: string, email: string) {
  await sb().from('profiles').upsert(
    { id: userId, name, phone: email },
    { onConflict: 'id' }
  )
  await sb().from('streaks').upsert(
    { user_id: userId, current_streak: 0, longest_streak: 0 },
    { onConflict: 'user_id' }
  )
}

export async function getStreak(userId: string) {
  const { data } = await sb().from('streaks').select('*').eq('user_id', userId).single()
  return data
}

export async function getChapters(subject: string) {
  const { data } = await sb().from('chapters').select('*').eq('subject', subject).order('order_index')
  return data ?? []
}

export async function getLessons(chapterId: string) {
  const { data } = await sb().from('lessons').select('*').eq('chapter_id', chapterId).order('order_index')
  return data ?? []
}

export async function getLesson(lessonId: string) {
  const { data } = await sb().from('lessons').select('*').eq('id', lessonId).single()
  return data
}

export async function getQuestions(lessonId: string) {
  const { data } = await sb().from('questions').select('*').eq('lesson_id', lessonId).order('difficulty')
  return data ?? []
}

export async function getAllProgress(userId: string) {
  const { data } = await sb().from('progress').select('*').eq('user_id', userId)
  return data ?? []
}

export async function saveProgress(userId: string, lessonId: string, score: number, maxScore: number, highestDiff: number) {
  await sb().from('progress').upsert({
    user_id: userId, lesson_id: lessonId,
    completed: true, score, max_score: maxScore,
    highest_difficulty_reached: highestDiff,
    completed_at: new Date().toISOString(),
  }, { onConflict: 'user_id,lesson_id' })
}

export async function getDailyTasks(userId: string, date: string) {
  const { data } = await sb().from('daily_tasks').select('*, lessons(*)').eq('user_id', userId).eq('date', date)
  return data ?? []
}

export async function markTaskDone(taskId: string) {
  await sb().from('daily_tasks').update({ completed: true }).eq('id', taskId)
}

export async function updateStreak(userId: string) {
  await sb().rpc('update_streak', { p_user_id: userId })
}
