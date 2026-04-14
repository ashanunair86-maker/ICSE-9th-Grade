export interface Profile {
  id: string
  name: string
  phone: string
  created_at: string
}

export interface Streak {
  user_id: string
  current_streak: number
  longest_streak: number
  last_completed_date: string | null
}

export interface Chapter {
  id: string
  subject: string
  quarter: string
  title: string
  description: string
  order_index: number
}

export interface Lesson {
  id: string
  chapter_id: string
  title: string
  quarter: string
  order_index: number
  real_life_hook: string
  explanation: string
  key_points: string[]
  smart_tricks: string[]
  gk_questions: { question: string; answer: string; fun_fact: string }[]
}

export interface Question {
  id: string
  lesson_id: string
  text: string
  hook: string
  options: string[]
  correct_index: number
  explanation: string
  difficulty: 1 | 2 | 3 | 4 | 5
  xp: number
}

export interface Progress {
  id: string
  user_id: string
  lesson_id: string
  completed: boolean
  score: number
  max_score: number
  highest_difficulty_reached: number
  completed_at: string
}

export interface DailyTask {
  id: string
  user_id: string
  lesson_id: string
  date: string
  completed: boolean
  lesson?: Lesson
}

// Quiz engine
export interface QuizSession {
  lessonId: string
  queue: Question[]          // all questions sorted by difficulty
  currentIndex: number       // pointer into queue
  missed: Question[]         // wrong answers → retry at end
  retryQueue: Question[]     // active retry list
  isRetryPhase: boolean
  results: { questionId: string; correct: boolean; isRetry: boolean }[]
  diffPointer: number        // adaptive pointer
  xpEarned: number
  startedAt: number
}
