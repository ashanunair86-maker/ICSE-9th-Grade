# 📚 ICSE Learn — Fresh Repository

Duolingo-style learning app for Grade 9 ICSE students.
Phone number + OTP login. No passwords, no email.

---

## ⚡ Quick Start (5 steps)

### Step 1 — Install dependencies
```bash
cd icse-learn
npm install
```

### Step 2 — Create `.env.local`
Copy `.env.example` to `.env.local` and fill in your Supabase details:
```
NEXT_PUBLIC_SUPABASE_URL=https://your-project.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=your-anon-key
```

### Step 3 — Enable Phone Auth in Supabase
1. Go to Supabase → Authentication → Providers
2. Enable **Phone** provider
3. For testing: enable **"Confirm OTP"** and set provider to **Twilio** OR use test OTPs

> **For testing without Twilio:**
> Go to Authentication → Phone → enable "Enable phone confirmations"
> Then in SQL Editor run:
> `select * from auth.config;`
> Set `sms_provider` to `twilio` or use the test number feature.

### Step 4 — Run the database
In Supabase → SQL Editor:
1. Paste `supabase/schema.sql` → Run
2. Paste `supabase/seed.sql` → Run

### Step 5 — Start the app
```bash
npm run dev
```
Open `http://localhost:3000`

---

## 📱 Phone OTP Flow

1. Student enters 10-digit mobile number
2. App sends OTP via SMS (Supabase + Twilio)
3. Student enters 6-digit OTP
4. Auto-verifies and lands on dashboard
5. Profile created automatically on first login

---

## 🧠 Adaptive Engine

Questions silently get harder as the student answers correctly:
- Correct → next question is harder (pointer +1)
- Wrong → next question is easier (pointer -1) + question added to retry queue

After all 10 questions, missed ones are re-asked once (Duolingo-style).

---

## 🗂️ Folder Structure

```
src/
  app/
    auth/          → Phone + OTP login
    dashboard/     → Home screen
    learn/[subject]→ Chapters + lessons
    quiz/[lessonId]→ Full quiz engine
    progress/      → Progress tracker
    profile/       → Profile + sign out
  lib/
    quiz-engine.ts → Adaptive difficulty + retry logic
    db.ts          → All Supabase queries
    supabase/      → Browser client
  types/           → TypeScript types
supabase/
  schema.sql       → Full DB schema + RLS
  seed.sql         → 3 Maths Q1 lessons, 30 questions
```

---

## 🧪 Testing OTP without Twilio

Supabase allows test phone numbers for development:
1. Supabase → Authentication → Phone → Test OTPs
2. Add number: `+919999999999` with OTP `123456`
3. Use that number to test login locally

---

## 📅 Assigning Daily Tasks

In Supabase SQL Editor:
```sql
-- Find user ID
select id, phone from auth.users;

-- Find lesson IDs  
select id, title from public.lessons;

-- Assign tasks
insert into public.daily_tasks (user_id, lesson_id, date)
values
  ('user-id-here', 'lesson-id-here', '2025-06-10'),
  ('user-id-here', 'lesson-id-here-2', '2025-06-10');
```
