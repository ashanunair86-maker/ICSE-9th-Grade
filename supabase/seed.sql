-- ============================================================
--  ICSE Learn — Seed Data
--  Run AFTER schema.sql
-- ============================================================

-- Chapter
insert into public.chapters (id, subject, quarter, title, description, order_index)
values
  ('aaaaaaaa-0000-0000-0000-000000000001', 'maths', 'Q1', 'Number Systems',    'Rational, irrational and real numbers', 1),
  ('aaaaaaaa-0000-0000-0000-000000000002', 'maths', 'Q1', 'Exponents & Powers','Laws of exponents and surds',           2)
on conflict do nothing;

-- ── LESSON 1: Rational vs Irrational ─────────────────────────
insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions)
values ('bbbbbbbb-0000-0000-0000-000000000001', 'aaaaaaaa-0000-0000-0000-000000000001',
  'What even are numbers? (Rational vs Irrational)', 'Q1', 1,
  'You split a pizza equally among 3 friends. Each gets 1/3. But write 1/3 as a decimal: 0.333... it never stops! Welcome to the world of irrational numbers.',
  'Numbers are Rational (p/q form) or Irrational (never-ending, never-repeating decimals). Together they are Real Numbers.',
  '√2 = 1.41421... → Irrational. 3/4 = 0.75 → Rational.',
  '["Every integer is rational: 5 = 5/1", "√4 = 2 is rational, √2 is irrational", "π is irrational — 22/7 is just an approximation", "Repeating decimals are always rational"]',
  '["To check √n: is n a perfect square?", "0.333... = 1/3 — repeating = rational!", "22/7 ≠ π — classic exam trap!"]',
  '[{"question":"Who first proved √2 is irrational?","answer":"Ancient Greek Hippasus, around 500 BC","fun_fact":"Legend says he was thrown into the sea for this discovery!"}]'
) on conflict do nothing;

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('bbbbbbbb-0000-0000-0000-000000000001','Which of these is a rational number?','💰 Which can be written as p/q exactly?','["√3","π","0.75","√5"]',2,'0.75 = 3/4 — exact fraction, q≠0. Rational!',1,5,1),
('bbbbbbbb-0000-0000-0000-000000000001','Is √9 rational or irrational?','🧮 Your friend says √9 is irrational because of the root sign. Right?','["Irrational","Rational","Neither","Both"]',1,'√9 = 3 = 3/1. Whole number = rational. Not all roots are irrational!',1,5,2),
('bbbbbbbb-0000-0000-0000-000000000001','Which decimal is irrational?','📱 Which goes on forever WITHOUT repeating?','["0.5","0.333...","0.142857...","1.41421356..."]',3,'1.41421... = √2 — never ends, never repeats. That is irrational!',2,8,3),
('bbbbbbbb-0000-0000-0000-000000000001','0.777... (7 repeating) is:','💡 Repeating decimals have a trick to convert to p/q.','["Irrational","Rational = 7/9","Rational = 7/10","Neither"]',1,'x = 0.777..., 10x = 7.777..., 9x = 7, x = 7/9. Repeating = always rational!',2,8,4),
('bbbbbbbb-0000-0000-0000-000000000001','Between √2 and √3, how many rational numbers exist?','🔢 On the number line between any two real points...','["None","One","Two","Infinitely many"]',3,'Between any two real numbers there are infinitely many rationals. The line is dense!',3,12,5),
('bbbbbbbb-0000-0000-0000-000000000001','What is (3 + √2)(3 − √2)?','⚙️ Use (a+b)(a−b) = a²−b²','["7","11","6","3"]',0,'3² − (√2)² = 9 − 2 = 7. Irrational parts cancel → rational result!',3,12,6),
('bbbbbbbb-0000-0000-0000-000000000001','Rationalise the denominator: 1/√5','📐 Multiply top and bottom by √5.','["√5/5","1/5","√5","5/√5"]',0,'1/√5 × √5/√5 = √5/5. Denominator becomes 5. Done!',4,15,7),
('bbbbbbbb-0000-0000-0000-000000000001','If p is rational and q is irrational, p+q is:','🧠 Can adding rational to irrational ever give rational?','["Always rational","Always irrational","Sometimes rational","Depends on p"]',1,'Always irrational (unless p=0, but 0+q=q, still irrational). Rational + irrational = irrational.',4,15,8),
('bbbbbbbb-0000-0000-0000-000000000001','Is 22/7 = π?','🎯 Classic exam trap — appears in almost every board exam!','["Yes exactly","No — they differ from the 3rd decimal place","Yes because π ≈ 3.14","Only for calculations"]',1,'22/7 = 3.142857... and π = 3.141592... They differ! 22/7 is rational, π is irrational.',4,15,9),
('bbbbbbbb-0000-0000-0000-000000000001','If x = √3+1/√3−1, find x + 1/x','🏆 Classic ICSE board question.','["4","2√3","√3+1","3"]',0,'Rationalise: x = (√3+1)²/2 = 2+√3. 1/x = 2−√3. x+1/x = 4.',5,25,10);

-- ── LESSON 2: Powers & Exponents ─────────────────────────────
insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions)
values ('bbbbbbbb-0000-0000-0000-000000000002', 'aaaaaaaa-0000-0000-0000-000000000002',
  'Powers & Exponents — Shortcut magic', 'Q1', 1,
  'Bacteria doubles every 30 min. Start with 1 at 9 AM. By 11 AM you have 2⁴ = 16. Writing 2×2×2×2 every time is painful — exponents are the shortcut!',
  'aⁿ = multiply a by itself n times. Laws: aᵐ×aⁿ=aᵐ⁺ⁿ, aᵐ÷aⁿ=aᵐ⁻ⁿ, (aᵐ)ⁿ=aᵐⁿ, a⁰=1, a⁻ⁿ=1/aⁿ',
  '2³ × 2⁴ = 2⁷ = 128. (3²)³ = 3⁶ = 729. 5⁰ = 1.',
  '["Same base → add powers when multiplying","Same base → subtract when dividing","a⁰ = 1 for any a ≠ 0","Negative exponent = reciprocal"]',
  '["Convert to same base before applying laws","2¹⁰ = 1024 ≈ 1000 (computer trick!)","If bases equal, powers equal: 2ˣ=2⁵ → x=5"]',
  '[{"question":"How many bytes in 1 GB?","answer":"2³⁰ = 1,073,741,824 bytes","fun_fact":"Your phone RAM literally runs on exponents!"}]'
) on conflict do nothing;

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('bbbbbbbb-0000-0000-0000-000000000002','What does 2³ mean?','📦 Boxes stacked in a cube — 2 along each edge.','["2+3=5","2×3=6","2×2×2=8","3×3=6"]',2,'2³ = 2×2×2 = 8. The exponent tells you how many times to multiply the base.',1,5,1),
('bbbbbbbb-0000-0000-0000-000000000002','What is 5⁰?','🤯 Any number to power zero...','["0","5","1","Undefined"]',2,'Any non-zero number to power 0 = 1. Proof: 5²÷5² = 5⁰ = 1.',1,5,2),
('bbbbbbbb-0000-0000-0000-000000000002','Simplify: 3² × 3³','🧮 Same base — use the law!','["9⁵","3⁶","3⁵","9⁶"]',2,'aᵐ×aⁿ = aᵐ⁺ⁿ. So 3²×3³ = 3⁵ = 243. Add powers, keep base!',2,8,3),
('bbbbbbbb-0000-0000-0000-000000000002','Bacteria doubles every 30 min. Start 1, after 2 hours?','🔬 2 hours = 4 doublings = 2⁴','["8","16","32","4"]',1,'2⁴ = 16. Same formula used in finance and biology!',2,8,4),
('bbbbbbbb-0000-0000-0000-000000000002','What is 2⁻³?','💡 Negative exponent = flip it!','["−8","1/8","−1/8","8"]',1,'a⁻ⁿ = 1/aⁿ. So 2⁻³ = 1/8.',3,12,5),
('bbbbbbbb-0000-0000-0000-000000000002','Simplify: (2³)²','⚙️ Power of a power — multiply the exponents.','["2⁵","2⁶","4⁶","8²"]',1,'(aᵐ)ⁿ = aᵐⁿ. So (2³)² = 2⁶ = 64.',3,12,6),
('bbbbbbbb-0000-0000-0000-000000000002','Simplify: (2³ × 4²) ÷ 2⁵','🎯 Convert 4² to power of 2 first.','["4","2","8","1"]',0,'4=2², so 4²=(2²)²=2⁴. Then 2³×2⁴÷2⁵ = 2⁷÷2⁵ = 2² = 4.',4,15,7),
('bbbbbbbb-0000-0000-0000-000000000002','₹1000 at 10% compound interest 2 years: A=1000×(1.1)²?','🏦 Exponents in finance!','["₹1200","₹1210","₹1100","₹1020"]',1,'(1.1)² = 1.21. A = 1000×1.21 = ₹1210.',4,15,8),
('bbbbbbbb-0000-0000-0000-000000000002','If 3ˣ = 81, find x.','🔍 Express 81 as power of 3.','["3","4","5","2"]',1,'81 = 3⁴. So 3ˣ = 3⁴ → x = 4.',4,15,9),
('bbbbbbbb-0000-0000-0000-000000000002','If 2ˣ × 8 = 2⁶, find x.','🏆 Grade 10 exam question.','["2","3","4","6"]',1,'8 = 2³. So 2ˣ×2³ = 2⁶ → x+3=6 → x=3.',5,25,10);

-- ── LESSON 3: Surds ──────────────────────────────────────────
insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions)
values ('bbbbbbbb-0000-0000-0000-000000000003', 'aaaaaaaa-0000-0000-0000-000000000001',
  'Surds — Square roots gone wild', 'Q1', 2,
  'An architect needs a tile with area 2 m². Each side = √2 m. But √2 = 1.41421... never ends! They leave it as √2 — that is a surd.',
  'A surd is an irrational root that cannot be simplified to a rational number. √2, √3, ∛5 are surds. √4=2 is NOT a surd.',
  'Simplify √48 = √(16×3) = 4√3. Rationalise 1/√3 = √3/3.',
  '["√(a×b) = √a × √b","To rationalise a+√b, multiply by conjugate a−√b","Like surds add like like terms: 3√2+5√2=8√2"]',
  '["Find largest perfect square factor to simplify","Conjugate of (a+√b) is (a−√b)","√a × √a = a always"]',
  '[{"question":"Why do architects use surds?","answer":"Surds are exact — decimals are approximations that cause errors","fun_fact":"Pythagoras theorem constantly produces surds in construction!"}]'
) on conflict do nothing;

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('bbbbbbbb-0000-0000-0000-000000000003','Which is a surd?','🏗️ Which cannot be simplified to a whole number?','["√4","√9","√7","√25"]',2,'√7 ≈ 2.6457... never ends = surd. √4=2, √9=3, √25=5 are whole numbers.',1,5,1),
('bbbbbbbb-0000-0000-0000-000000000003','Simplify √12','🎨 Find largest perfect square dividing 12.','["2√3","3√2","4√3","6√2"]',0,'12=4×3. √12 = √4×√3 = 2√3. Always factor out largest perfect square!',1,5,2),
('bbbbbbbb-0000-0000-0000-000000000003','Add: 2√3 + 5√3','➕ Like terms — same rule as algebra.','["7√3","7√6","10√3","7√9"]',0,'2√3+5√3 = 7√3. √3 is like a common variable.',2,8,3),
('bbbbbbbb-0000-0000-0000-000000000003','Simplify: √2 × √8','🔢 Use product rule.','["4","2√4","8","4√2"]',0,'√2×√8 = √16 = 4.',2,8,4),
('bbbbbbbb-0000-0000-0000-000000000003','Rationalise: 1/√5','📐 Multiply top and bottom by √5.','["√5","√5/5","1/5","5"]',1,'1/√5 × √5/√5 = √5/5.',3,12,5),
('bbbbbbbb-0000-0000-0000-000000000003','Simplify: √50 − √18','🧹 Simplify each surd first.','["√32","2√2","4√2","√(50−18)"]',1,'√50=5√2, √18=3√2. 5√2−3√2 = 2√2.',3,12,6),
('bbbbbbbb-0000-0000-0000-000000000003','Rationalise: 1/(3+√2)','🎯 Use conjugate (3−√2).','["(3−√2)/7","(3+√2)/7","(3−√2)/11","1/(3−√2)"]',0,'Multiply by (3−√2)/(3−√2): denominator = 9−2=7. Result: (3−√2)/7.',4,15,7),
('bbbbbbbb-0000-0000-0000-000000000003','If √2=1.414, find √200','💡 Avoid recalculating — use what you know.','["14.14","141.4","1414","1.414"]',0,'√200 = √(100×2) = 10√2 = 14.14.',4,15,8),
('bbbbbbbb-0000-0000-0000-000000000003','Simplify: (√5+√3)(√5−√3)','⚡ Use (a+b)(a−b)=a²−b²','["2","√2","8","2√15"]',0,'(√5)²−(√3)² = 5−3 = 2.',4,15,9),
('bbbbbbbb-0000-0000-0000-000000000003','If x=(√3+1)/(√3−1), find x+1/x','🏆 Classic board exam question.','["4","2√3","√3+1","3"]',0,'Rationalise: x = 2+√3. 1/x = 2−√3. x+1/x = 4.',5,25,10);
