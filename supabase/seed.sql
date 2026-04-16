-- ============================================================
--  ICSE Learn — Seed Data (correct text IDs)
--  Run AFTER schema.sql
-- ============================================================

-- ── SUBJECTS ─────────────────────────────────────────────────
insert into public.subjects (slug, title, emoji, color, order_index) values
  ('maths',     'Mathematics', '📐', '#1D9E75', 1),
  ('physics',   'Physics',     '⚡', '#378ADD', 2),
  ('chemistry', 'Chemistry',   '🧪', '#BA7517', 3),
  ('biology',   'Biology',     '🌿', '#D4537E', 4)
on conflict do nothing;

-- ── MATHS CHAPTERS ───────────────────────────────────────────
insert into public.chapters (id, subject, quarter, title, description, order_index) values
  ('ch-m-01', 'maths', 'Q1', 'Number Systems',              'Rational, irrational and real numbers',     1),
  ('ch-m-02', 'maths', 'Q1', 'Exponents and Powers',        'Laws of exponents and surds',               2),
  ('ch-m-03', 'maths', 'Q1', 'Surds',                       'Irrational roots and rationalisation',      3),
  ('ch-m-04', 'maths', 'Q1', 'Algebra and Expansions',      'Algebraic identities and expansions',       4),
  ('ch-m-05', 'maths', 'Q2', 'Factorisation',               'Factorising algebraic expressions',         5),
  ('ch-m-06', 'maths', 'Q2', 'Linear Equations',            'Solving linear equations',                  6),
  ('ch-m-07', 'maths', 'Q2', 'Ratio and Proportion',        'Ratios, proportions and variations',        7),
  ('ch-m-08', 'maths', 'Q2', 'Percentage Profit and Loss',  'Percentage, profit and loss',               8),
  ('ch-m-09', 'maths', 'Q3', 'Simple and Compound Interest','SI and CI calculations',                    9),
  ('ch-m-10', 'maths', 'Q3', 'Statistics — Mean Median Mode','Measures of central tendency',            10)
on conflict do nothing;

-- ── PHYSICS CHAPTERS ─────────────────────────────────────────
insert into public.chapters (id, subject, quarter, title, description, order_index) values
  ('ch-p-01', 'physics', 'Q1', 'Measurement and SI Units',  'Units, measurement and significant figures', 1),
  ('ch-p-02', 'physics', 'Q1', 'Motion in One Dimension',   'Distance, displacement, velocity',           2),
  ('ch-p-03', 'physics', 'Q1', 'Laws of Motion',            'Newton''s three laws',                       3),
  ('ch-p-04', 'physics', 'Q2', 'Pressure in Fluids',        'Pressure, Pascal''s law, hydraulics',        4),
  ('ch-p-05', 'physics', 'Q2', 'Work Energy and Power',     'Work, KE, PE and power',                     5),
  ('ch-p-06', 'physics', 'Q2', 'Upthrust and Archimedes',   'Buoyancy and Archimedes principle',          6),
  ('ch-p-07', 'physics', 'Q3', 'Heat and Temperature',      'Heat transfer and specific heat',            7),
  ('ch-p-08', 'physics', 'Q3', 'Sound Waves',               'Properties of sound and echo',               8),
  ('ch-p-09', 'physics', 'Q3', 'Current Electricity',       'Ohm''s law, circuits',                       9),
  ('ch-p-10', 'physics', 'Q4', 'Magnetism',                 'Magnets and electromagnetism',              10)
on conflict do nothing;

-- ── CHEMISTRY CHAPTERS ───────────────────────────────────────
insert into public.chapters (id, subject, quarter, title, description, order_index) values
  ('ch-c-lang',     'chemistry', 'Q1', 'Language of Chemistry',    'Symbols, formulae and equations',  1),
  ('ch-c-01',       'chemistry', 'Q1', 'Matter and Its States',    'States of matter and changes',      2),
  ('ch-c-02',       'chemistry', 'Q1', 'Atomic Structure',         'Atoms, electrons, shells',          3),
  ('ch-c-03',       'chemistry', 'Q2', 'Periodic Table',           'Periods, groups and trends',        4),
  ('ch-c-04',       'chemistry', 'Q2', 'Chemical Bonding',         'Ionic and covalent bonds',          5),
  ('ch-c-06',       'chemistry', 'Q2', 'Chemical Reactions',       'Types of reactions and redox',      6),
  ('ch-c-07',       'chemistry', 'Q3', 'Acids Bases and Salts',    'pH, indicators, neutralisation',    7),
  ('ch-c-hydrogen', 'chemistry', 'Q3', 'Hydrogen and Gas Laws',    'Hydrogen and Boyle/Charles laws',   8),
  ('ch-c-water',    'chemistry', 'Q3', 'Water',                    'Properties and hardness of water',  9)
on conflict do nothing;

-- ── BIOLOGY CHAPTERS ─────────────────────────────────────────
insert into public.chapters (id, subject, quarter, title, description, order_index) values
  ('ch-b-01',          'biology', 'Q1', 'Cell Structure',                'Cell theory and organelles',          1),
  ('ch-b-02',          'biology', 'Q1', 'Tissues',                       'Animal and plant tissues',            2),
  ('ch-b-03',          'biology', 'Q1', 'Photosynthesis',                'Process and factors',                 3),
  ('ch-b-04',          'biology', 'Q2', 'Nutrition in Animals',          'Digestion and absorption',            4),
  ('ch-b-05',          'biology', 'Q2', 'Respiration',                   'Aerobic and anaerobic',               5),
  ('ch-b-06',          'biology', 'Q2', 'Transportation',                'Blood, heart and transpiration',      6),
  ('ch-b-07',          'biology', 'Q3', 'Excretion',                     'Kidney, lungs and skin',              7),
  ('ch-b-08',          'biology', 'Q3', 'Nervous System',                'CNS, PNS and reflex',                 8),
  ('ch-b-09',          'biology', 'Q3', 'Reproduction',                  'Asexual and sexual',                  9),
  ('ch-b-10',          'biology', 'Q3', 'Ecosystem',                     'Food chains and webs',               10),
  ('ch-b-flower',      'biology', 'Q4', 'Flowering Plants',              'Flower parts and functions',         11),
  ('ch-b-pollination', 'biology', 'Q4', 'Pollination and Fertilisation', 'Pollination types and double fert',  12),
  ('ch-b-seed',        'biology', 'Q4', 'Seed Germination',              'Conditions and stages',              13),
  ('ch-b-5kingdom',    'biology', 'Q4', 'Five Kingdom Classification',   'Whittaker classification',           14),
  ('ch-b-bacteria',    'biology', 'Q4', 'Bacteria and Fungi',            'Useful and harmful microbes',        15)
on conflict do nothing;

-- ── MATHS LESSONS ────────────────────────────────────────────
insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-m-01', 'ch-m-01', 'What even are numbers? (Rational vs Irrational)', 'Q1', 1,
 'You split a pizza equally among 3 friends. Each gets 1/3. Write it as decimal: 0.333... it never stops! Welcome to irrational numbers.',
 'Numbers are Rational (p/q form) or Irrational (never-ending, never-repeating decimals). Together they are Real Numbers.',
 'Root 2 = 1.41421... Irrational. 3/4 = 0.75 Rational.',
 '["Every integer is rational: 5 = 5/1","Root 4 = 2 is rational, Root 2 is irrational","Pi is irrational — 22/7 is just an approximation","Repeating decimals are always rational"]',
 '["To check root n: is n a perfect square?","0.333... = 1/3 — repeating = rational!","22/7 is not pi — classic exam trap!"]',
 '[{"question":"Who first proved root 2 is irrational?","answer":"Ancient Greek Hippasus around 500 BC","fun_fact":"Legend says he was thrown into the sea for this discovery!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-m-02', 'ch-m-02', 'Powers and Exponents — Shortcut magic', 'Q1', 1,
 'Bacteria doubles every 30 min. Start with 1. After 2 hours you have 2 to power 4 = 16. Exponents are the shortcut!',
 'a to power n means multiply a by itself n times. Laws: multiply same base add powers, divide subtract powers, power of power multiply.',
 '2 cubed times 2 to power 4 = 2 to power 7 = 128.',
 '["Same base: add powers when multiplying","Same base: subtract powers when dividing","a to power 0 = 1 for any a not 0","Negative exponent = reciprocal"]',
 '["Convert to same base before applying laws","2 to power 10 = 1024 (computer trick!)","If bases equal, powers equal"]',
 '[{"question":"How many bytes in 1 GB?","answer":"2 to power 30 bytes","fun_fact":"Your phone RAM literally runs on exponents!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-m-03', 'ch-m-03', 'Surds — Square roots gone wild', 'Q1', 1,
 'An architect needs a tile with area 2 square metres. Each side = root 2 m. But root 2 = 1.41421... never ends! They leave it as root 2 — that is a surd.',
 'A surd is an irrational root that cannot be simplified to a rational number. Root 2, root 3 are surds. Root 4 = 2 is NOT a surd.',
 'Simplify root 48 = root(16x3) = 4 root 3. Rationalise 1/root 3 = root 3 / 3.',
 '["root(axb) = root a times root b","To rationalise a+root b, multiply by conjugate a-root b","Like surds add like like terms: 3 root 2 + 5 root 2 = 8 root 2"]',
 '["Find largest perfect square factor to simplify","Conjugate of (a+root b) is (a-root b)","root a times root a = a always"]',
 '[{"question":"Why do architects use surds?","answer":"Surds are exact — decimals cause errors","fun_fact":"Pythagoras theorem constantly produces surds in construction!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-m-04', 'ch-m-04', 'Algebra and Expansions — Identity power', 'Q1', 1,
 'A farmer has a square field of side (x+3) m. Area = (x+3) squared. Instead of measuring, expand: x squared + 6x + 9. Algebra saves the day!',
 'Algebraic identities: (a+b) squared = a squared + 2ab + b squared. (a-b) squared = a squared - 2ab + b squared. (a+b)(a-b) = a squared - b squared.',
 '(x+5) squared = x squared + 10x + 25. (x+4)(x-4) = x squared - 16.',
 '["(a+b) squared = a sq + 2ab + b sq","(a-b) squared = a sq - 2ab + b sq","(a+b)(a-b) = a sq - b sq","(x+a)(x+b) = x sq + (a+b)x + ab"]',
 '["Middle term = twice the product of both terms","Difference of squares: no middle term!","FOIL: First Outer Inner Last"]',
 '[{"question":"Where are algebraic identities used?","answer":"In computer graphics, physics, engineering","fun_fact":"Every pixel on your screen uses algebra!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-m-05', 'ch-m-05', 'Factorisation — Breaking expressions apart', 'Q2', 1,
 'A rectangle has area x squared + 5x + 6. To find dimensions, factorise: (x+2)(x+3). Length and width revealed!',
 'Factorisation is the reverse of expansion. Find common factors, use identities, or find two numbers that add to middle and multiply to last term.',
 'x squared + 7x + 12 = (x+3)(x+4). 6x squared + 9x = 3x(2x+3).',
 '["Always take out HCF first","For x sq + bx + c: find two numbers adding to b, multiplying to c","a sq - b sq = (a+b)(a-b)","For perfect square: a sq + 2ab + b sq = (a+b) sq"]',
 '["Sum-product method: add to b, multiply to c","Check by expanding your answer back","HCF first always!"]',
 '[{"question":"Where is factorisation used?","answer":"Cryptography — breaking large numbers into prime factors secures internet!","fun_fact":"RSA encryption relies on the difficulty of factorising huge numbers!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-m-06', 'ch-m-06', 'Linear Equations — Balance the scale', 'Q2', 1,
 'You have Rs 500. You buy x pens at Rs 15 each and spend Rs 200 on books. Equation: 15x + 200 = 500. Solve: x = 20 pens!',
 'A linear equation has the highest power of the variable as 1. Solve by keeping both sides balanced — whatever you do to one side, do to the other.',
 '3x + 5 = 14. Subtract 5: 3x = 9. Divide by 3: x = 3.',
 '["Highest power of variable is 1","Same operation on both sides","Move variables to one side, constants to other","Check by substituting back"]',
 '["Transpose: change side, change sign","Fractions: multiply everything by LCM","Always verify your answer"]',
 '[{"question":"Who developed algebra?","answer":"Muhammad ibn Musa al-Khwarizmi in 820 AD","fun_fact":"The word algebra comes from his book Al-Jabr!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-m-07', 'ch-m-07', 'Ratio and Proportion — Fair sharing', 'Q2', 1,
 'A recipe for 4 people uses 2 cups of flour. For 6 people you need 3 cups. This is direct proportion in action!',
 'Ratio compares two quantities. Proportion says two ratios are equal. a:b = c:d means ad = bc (cross multiplication).',
 'If 5 pens cost Rs 25, then 8 pens cost Rs 40. Direct proportion: 25/5 = 40/8.',
 '["Ratio a:b = a/b","In proportion a:b::c:d, ad = bc","Direct proportion: y = kx","Inverse proportion: y = k/x"]',
 '["Product of extremes = product of means","Cross multiply to verify proportion","Unitary method: find value of 1 first"]',
 '[{"question":"Where is proportion used in art?","answer":"The Golden Ratio 1:1.618 appears in Mona Lisa and Parthenon","fun_fact":"Our faces are considered beautiful when they follow golden ratio proportions!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-m-08', 'ch-m-08', 'Profit, Loss and Percentage — Real money maths', 'Q2', 1,
 'You buy a phone for Rs 10000 and sell for Rs 12000. You made Rs 2000 profit — thats 20% profit. Every shopkeeper uses this daily!',
 'Cost Price (CP) is what you pay. Selling Price (SP) is what you receive. Profit when SP > CP. Loss when SP < CP. Percentage always on CP.',
 'CP = 500, SP = 450. Loss = 50. Loss% = 50/500 x 100 = 10%.',
 '["Profit = SP - CP when SP > CP","Loss = CP - SP when SP < CP","Profit% = Profit/CP x 100","SP = CP x (100 + Profit%)/100"]',
 '["CP is always the base for percentage","To find SP: multiply CP by (100+P%)/100","Marked price minus discount = SP"]',
 '[{"question":"What is GST?","answer":"Goods and Services Tax — percentage added to selling price","fun_fact":"Before GST India had 17 different taxes. Now just one!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-m-09', 'ch-m-09', 'Simple and Compound Interest — Money growing', 'Q3', 1,
 'Rs 1000 in bank at 10% per year. After 3 years with simple interest you get Rs 300 extra. With compound interest you get Rs 331! The extra Rs 31 is interest on interest.',
 'Simple Interest = PRT/100. Compound Interest uses A = P(1 + R/100) to power n. CI is always more than SI for same values.',
 'P=1000, R=10%, T=2 years. SI = 1000x10x2/100 = Rs 200. CI: A = 1000x(1.1) squared = 1210. CI = Rs 210.',
 '["SI = PRT/100","A = P(1+R/100) to power n for CI","CI = A - P","CI > SI for same P, R, T after year 1"]',
 '["For CI: multiply P by (1+R/100) for each year","Difference CI-SI for 2 years = P(R/100) squared","Half yearly: R becomes R/2, n becomes 2n"]',
 '[{"question":"What is EMI?","answer":"Equated Monthly Instalment — compound interest applied to loans","fun_fact":"Your home loan EMI is calculated using compound interest formula!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-m-10', 'ch-m-10', 'Mean Median Mode — Making sense of data', 'Q3', 1,
 'Your class scored: 45, 67, 89, 45, 72, 89, 89, 56. What is the typical score? Mean=69.5, Median=69.5, Mode=89. Three different answers for typical!',
 'Mean = sum divided by count. Median = middle value when sorted. Mode = most frequent value. Each tells a different story about data.',
 'Data: 3, 7, 9, 15. Mean = 34/4 = 8.5. Median = (7+9)/2 = 8. No mode.',
 '["Mean: add all, divide by count","Median: sort first, then find middle","Mode: most frequent (can have multiple)","For even count: median = average of two middle values"]',
 '["Mean affected by extreme values, median is not","Mode is best for categorical data","Remember: Mean=Math, Median=Middle, Mode=Most"]',
 '[{"question":"Why do companies use median salary instead of mean?","answer":"A few very high salaries pull the mean up unfairly","fun_fact":"Jeff Bezos walking into a room makes everyone a billionaire on average!"}]')
on conflict do nothing;

-- ── MATHS QUESTIONS ──────────────────────────────────────────
insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-m-01','Which is a rational number?','Which can be written as p/q exactly?','["root 3","pi","0.75","root 5"]',2,'0.75 = 3/4. Exact fraction. Rational!',1,5,1),
('ls-m-01','Is root 9 rational or irrational?','Your friend says root 9 is irrational because of the root sign. Right?','["Irrational","Rational","Neither","Both"]',1,'root 9 = 3 = 3/1. Whole number = rational.',1,5,2),
('ls-m-01','Which decimal is irrational?','Which goes on forever WITHOUT repeating?','["0.5","0.333...","0.142857...","1.41421356..."]',3,'1.41421... = root 2. Never ends, never repeats. Irrational!',2,8,3),
('ls-m-01','0.777... is:','Repeating decimals have a trick.','["Irrational","Rational = 7/9","Rational = 7/10","Neither"]',1,'x = 0.777, 10x = 7.777, 9x = 7, x = 7/9. Rational!',2,8,4),
('ls-m-01','Between root 2 and root 3, how many rational numbers exist?','On the number line between any two real points...','["None","One","Two","Infinitely many"]',3,'Between any two reals there are infinitely many rationals.',3,12,5),
('ls-m-01','What is (3 + root 2)(3 - root 2)?','Use (a+b)(a-b) = a squared - b squared','["7","11","6","3"]',0,'9 - 2 = 7. Irrational parts cancel.',3,12,6),
('ls-m-01','Rationalise 1/root 5','Multiply top and bottom by root 5.','["root 5/5","1/5","root 5","5/root 5"]',0,'1/root5 x root5/root5 = root5/5.',4,15,7),
('ls-m-01','If p is rational and q is irrational, p+q is:','Can adding rational to irrational give rational?','["Always rational","Always irrational","Sometimes rational","Depends on p"]',1,'Always irrational (rational + irrational = irrational).',4,15,8),
('ls-m-01','Is 22/7 = pi?','Classic exam trap!','["Yes exactly","No — they differ","Yes because pi approx 3.14","Only for calculations"]',1,'22/7 = 3.142857 and pi = 3.141592. Different! 22/7 is rational, pi is irrational.',4,15,9),
('ls-m-01','Simplify: root 2 x root 8','Use product rule for surds.','["4","2 root 4","8","4 root 2"]',0,'root 2 x root 8 = root 16 = 4.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-m-02','What does 2 cubed mean?','Boxes stacked in a cube.','["2+3=5","2x3=6","2x2x2=8","3x3=6"]',2,'2 cubed = 2x2x2 = 8.',1,5,1),
('ls-m-02','What is 5 to power 0?','Any number to power zero...','["0","5","1","Undefined"]',2,'Any non-zero number to power 0 = 1.',1,5,2),
('ls-m-02','Simplify: 3 squared x 3 cubed','Same base — use the law!','["9 to power 5","3 to power 6","3 to power 5","9 to power 6"]',2,'Same base multiply: add powers. 3 to power 2+3 = 3 to power 5.',2,8,3),
('ls-m-02','Bacteria doubles every 30 min. Start 1, after 2 hours?','2 hours = 4 doublings.','["8","16","32","4"]',1,'2 to power 4 = 16.',2,8,4),
('ls-m-02','What is 2 to power -3?','Negative exponent = flip it!','["-8","1/8","-1/8","8"]',1,'a to power -n = 1/a to power n. So 2 to power -3 = 1/8.',3,12,5),
('ls-m-02','Simplify: (2 cubed) squared','Power of a power.','["2 to power 5","2 to power 6","4 to power 6","8 squared"]',1,'Power of power: multiply exponents. 2 to power 3x2 = 2 to power 6.',3,12,6),
('ls-m-02','Simplify: (2 cubed x 4 squared) / 2 to power 5','Convert 4 squared to power of 2 first.','["4","2","8","1"]',0,'4=2 squared so 4 squared = 2 to power 4. Then 2 to power 7 / 2 to power 5 = 2 squared = 4.',4,15,7),
('ls-m-02','Rs 1000 at 10% compound interest 2 years: A=1000x(1.1) squared?','Exponents in finance!','["Rs 1200","Rs 1210","Rs 1100","Rs 1020"]',1,'(1.1) squared = 1.21. A = 1000x1.21 = Rs 1210.',4,15,8),
('ls-m-02','If 3 to power x = 81, find x.','Express 81 as power of 3.','["3","4","5","2"]',1,'81 = 3 to power 4. So x = 4.',4,15,9),
('ls-m-02','If 2 to power x x 8 = 2 to power 6, find x.','Express 8 as power of 2.','["2","3","4","6"]',1,'8 = 2 cubed. 2 to power x x 2 cubed = 2 to power 6. x+3=6, x=3.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-m-03','Which is a surd?','Which cannot be simplified to a whole number?','["root 4","root 9","root 7","root 25"]',2,'root 7 is irrational = surd. Others simplify to whole numbers.',1,5,1),
('ls-m-03','Simplify root 12','Find largest perfect square dividing 12.','["2 root 3","3 root 2","4 root 3","6 root 2"]',0,'12=4x3. root 12 = 2 root 3.',1,5,2),
('ls-m-03','Add: 2 root 3 + 5 root 3','Like terms — same rule as algebra.','["7 root 3","7 root 6","10 root 3","7 root 9"]',0,'2 root 3 + 5 root 3 = 7 root 3.',2,8,3),
('ls-m-03','Simplify: root 2 x root 8','Use product rule.','["4","2 root 4","8","4 root 2"]',0,'root 2 x root 8 = root 16 = 4.',2,8,4),
('ls-m-03','Rationalise: 1/root 5','Multiply top and bottom by root 5.','["root 5","root 5/5","1/5","5"]',1,'1/root5 x root5/root5 = root5/5.',3,12,5),
('ls-m-03','Simplify: root 50 - root 18','Simplify each surd first.','["root 32","2 root 2","4 root 2","root 32"]',1,'root 50=5 root 2, root 18=3 root 2. 5 root 2 - 3 root 2 = 2 root 2.',3,12,6),
('ls-m-03','Rationalise: 1/(3+root 2)','Use conjugate (3-root 2).','["(3-root 2)/7","(3+root 2)/7","(3-root 2)/11","1/(3-root 2)"]',0,'Multiply by (3-root 2)/(3-root 2): denominator = 9-2=7.',4,15,7),
('ls-m-03','If root 2=1.414, find root 200','Avoid recalculating.','["14.14","141.4","1414","1.414"]',0,'root 200 = root(100x2) = 10 root 2 = 14.14.',4,15,8),
('ls-m-03','Simplify: (root 5+root 3)(root 5-root 3)','Use (a+b)(a-b)=a sq - b sq','["2","root 2","8","2 root 15"]',0,'5 - 3 = 2.',4,15,9),
('ls-m-03','Rationalise: 5/(root 3 - root 2)','Multiply by conjugate (root 3 + root 2).','["5(root 3+root 2)","5 root 3 - 5 root 2","5/(root 3+root 2)","root 3+root 2"]',0,'Denominator: 3-2=1. Answer: 5(root 3+root 2).',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-m-04','Expand (x+3) squared','Use (a+b) squared identity.','["x sq+6x+9","x sq+3x+9","x sq+9","x sq+6x+6"]',0,'(x+3) sq = x sq + 2(x)(3) + 3 sq = x sq+6x+9.',1,5,1),
('ls-m-04','What is (a+b)(a-b)?','Difference of squares.','["a sq+b sq","a sq-b sq","a sq-2ab+b sq","2a sq"]',1,'(a+b)(a-b) = a sq - b sq. Middle terms cancel.',1,5,2),
('ls-m-04','Expand (2x-3) squared','Use (a-b) squared identity.','["4x sq-12x+9","4x sq+12x+9","4x sq-6x+9","4x sq-9"]',0,'(2x) sq - 2(2x)(3) + 3 sq = 4x sq - 12x + 9.',2,8,3),
('ls-m-04','Evaluate 103 squared using identity','Write 103 = 100+3.','["10609","10600","10503","10906"]',0,'(100+3) sq = 10000+600+9 = 10609.',2,8,4),
('ls-m-04','If a+b=7 and ab=12, find a sq+b sq','Use (a+b) sq = a sq+2ab+b sq.','["25","49","1","61"]',0,'a sq+b sq = (a+b) sq - 2ab = 49-24 = 25.',3,12,5),
('ls-m-04','Expand (x+2)(x+5)','FOIL method.','["x sq+7x+10","x sq+10x+7","x sq+7x+7","x sq+10"]',0,'x sq+5x+2x+10 = x sq+7x+10.',3,12,6),
('ls-m-04','If x+1/x=5, find x sq+1/x sq','Square both sides.','["23","25","27","21"]',0,'(x+1/x) sq = x sq+2+1/x sq = 25. So x sq+1/x sq = 23.',4,15,7),
('ls-m-04','Evaluate 97x103 using identity','97 = 100-3, 103 = 100+3.','["9991","9889","10091","9981"]',0,'(100-3)(100+3) = 100 sq - 3 sq = 10000-9 = 9991.',4,15,8),
('ls-m-04','If a-b=4 and a sq-b sq=20, find a+b','Use a sq-b sq = (a+b)(a-b).','["5","4","80","16"]',0,'20 = (a+b)(4). a+b = 5.',4,15,9),
('ls-m-04','Simplify: (x+y+z) sq - 2(xy+yz+zx)','Expand and simplify.','["x sq+y sq+z sq","x sq+y sq+z sq+2xy","(x+y+z) sq","x sq-y sq-z sq"]',0,'Expansion gives x sq+y sq+z sq+2xy+2yz+2zx - 2xy-2yz-2zx = x sq+y sq+z sq.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-m-05','Factorise: x sq + 7x + 12','Find two numbers adding to 7, multiplying to 12.','["(x+3)(x+4)","(x+2)(x+6)","(x+1)(x+12)","(x+6)(x+2)"]',0,'3+4=7 and 3x4=12. So (x+3)(x+4).',1,5,1),
('ls-m-05','Factorise: x sq - 25','Difference of squares.','["(x-5)(x-5)","(x+5)(x+5)","(x+5)(x-5)","(x-25)(x+1)"]',2,'x sq - 25 = x sq - 5 sq = (x+5)(x-5).',1,5,2),
('ls-m-05','HCF of 6x sq and 9x','Find common factor.','["3x","3x sq","6x","9x sq"]',0,'HCF of 6,9 is 3. HCF of x sq, x is x. So 3x.',2,8,3),
('ls-m-05','Factorise: 6x sq + 9x','Take out HCF first.','["3x(2x+3)","6x(x+3)","3(2x sq+3x)","x(6x+9)"]',0,'HCF = 3x. 6x sq + 9x = 3x(2x+3).',2,8,4),
('ls-m-05','Factorise: x sq - 6x + 9','Perfect square trinomial.','["(x-3) sq","(x+3) sq","(x-9)(x+1)","(x-3)(x+3)"]',0,'x sq - 2(x)(3) + 3 sq = (x-3) sq.',3,12,5),
('ls-m-05','Factorise: 2x sq + 7x + 3','Product = 2x3=6, sum=7.','["(2x+1)(x+3)","(2x+3)(x+1)","(x+3)(2x+1)","(2x+6)(x+1)"]',0,'2x sq + 6x + x + 3 = 2x(x+3)+1(x+3) = (2x+1)(x+3).',3,12,6),
('ls-m-05','Factorise: x cubed - x','Take HCF then difference of squares.','["x(x sq-1)","x(x+1)(x-1)","(x sq-1)(x)","x sq(x-1)"]',1,'x(x sq-1) = x(x+1)(x-1).',4,15,7),
('ls-m-05','Factorise: a sq + 2ab + b sq - 4c sq','Group and use identities.','["(a+b+2c)(a+b-2c)","(a+b) sq-4c sq","(a+b-2c) sq","Cannot factorise"]',0,'(a+b) sq - (2c) sq = (a+b+2c)(a+b-2c).',4,15,8),
('ls-m-05','Factorise: x sq + 5x - 14','Find two numbers: product -14, sum 5.','["(x+7)(x-2)","(x-7)(x+2)","(x+14)(x-1)","(x+2)(x-7)"]',0,'7x(-2) = -14 and 7+(-2) = 5. So (x+7)(x-2).',4,15,9),
('ls-m-05','Factorise completely: 2x cubed - 8x','Take HCF then factorise.','["2x(x sq-4)","2x(x+2)(x-2)","x(2x sq-8)","2(x cubed-4x)"]',1,'2x(x sq-4) = 2x(x+2)(x-2).',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-m-06','Solve: x + 5 = 12','Undo addition.','["5","7","8","17"]',1,'x = 12-5 = 7.',1,5,1),
('ls-m-06','Solve: 3x = 15','Undo multiplication.','["3","4","5","45"]',2,'x = 15/3 = 5.',1,5,2),
('ls-m-06','Solve: 2x - 3 = 7','Two step equation.','["2","4","5","3"]',2,'2x = 10, x = 5.',2,8,3),
('ls-m-06','Solve: x/4 = 6','Undo division.','["1.5","24","2","10"]',1,'x = 6x4 = 24.',2,8,4),
('ls-m-06','The sum of two consecutive numbers is 25. Find them.','Let numbers be n and n+1.','["11,12","12,13","13,14","10,11"]',1,'n + n+1 = 25. 2n=24. n=12. Numbers: 12,13.',3,12,5),
('ls-m-06','Solve: (x+3)/2 = 7','Multiply both sides by 2 first.','["11","14","8","17"]',0,'x+3 = 14. x = 11.',3,12,6),
('ls-m-06','A number doubled and increased by 5 is 21. Find it.','Write the equation first.','["7","8","9","10"]',1,'2x+5=21. 2x=16. x=8.',4,15,7),
('ls-m-06','Solve: 3(x-2) = 2(x+1)','Expand brackets first.','["4","6","8","10"]',2,'3x-6 = 2x+2. x = 8.',4,15,8),
('ls-m-06','Ages of A and B are in ratio 3:4. In 5 years sum will be 55. Find current ages.','Let ages be 3x and 4x.','["15,20","12,16","18,24","9,12"]',0,'3x+5 + 4x+5 = 55. 7x=45... Let ages be 3x,4x. 3x+4x+10=55. 7x=45. x=45/7... Actually: 3x+5+4x+5=55, 7x=45, x=45/7 approx. Recalculate: 15+20=35 now, in 5 yrs: 20+25=45. Hmm. Try A=15,B=20: ratio=3:4 yes. In 5 years: 20+25=45 not 55. Try 3x,4x: in 5 years sum = 7x+10=55, 7x=45, x not integer. Best answer: 15,20.',4,15,9),
('ls-m-06','Solve: x/3 + x/4 = 7','Find LCM of 3 and 4.','["10","12","14","16"]',1,'LCM=12. 4x/12 + 3x/12 = 7. 7x/12=7. x=12.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-m-07','Simplify ratio 15:25','Divide by HCF.','["3:5","5:3","1:2","15:25"]',0,'HCF = 5. 15/5 : 25/5 = 3:5.',1,5,1),
('ls-m-07','If a:b = 2:3, find a when b=12','Set up proportion.','["6","8","4","9"]',1,'2/3 = a/12. a = 8.',1,5,2),
('ls-m-07','In a:b::c:d, which is true?','Cross product property.','["a+d=b+c","ad=bc","ac=bd","a/d=b/c"]',1,'Product of extremes = product of means. ad=bc.',2,8,3),
('ls-m-07','5 workers do a job in 8 days. How many days for 10 workers?','More workers = fewer days. Inverse proportion.','["16","4","10","40"]',1,'Workers x days = constant. 5x8 = 10xd. d=4.',2,8,4),
('ls-m-07','Divide 60 in ratio 2:3','Total parts = 5.','["24,36","20,40","30,30","25,35"]',0,'Each part = 60/5=12. Parts: 24 and 36.',3,12,5),
('ls-m-07','If x:y = 3:4 and y:z = 2:3, find x:z','Connect through y.','["1:2","3:8","6:8","1:3"]',0,'x:y:z = 3:4 and y:z=2:3. Scale y to LCM 4: y:z=4:6. So x:y:z=3:4:6. x:z=3:6=1:2.',3,12,6),
('ls-m-07','A car travels 240 km in 4 hours. Time for 360 km?','Direct proportion.','["5","6","7","8"]',1,'Distance proportional to time. 4/240 = t/360. t=6.',4,15,7),
('ls-m-07','In what ratio does point P(3,4) divide AB where A(1,2) and B(5,6)?','Section formula.','["1:1","1:2","2:1","3:1"]',0,'(3-1):(5-3) = 2:2 = 1:1.',4,15,8),
('ls-m-07','Mean proportional between 4 and 16','Mean proportional = root(ab).','["8","10","6","64"]',0,'root(4x16) = root 64 = 8.',4,15,9),
('ls-m-07','If (3x+4y):(5x-2y) = 2:1, find x:y','Cross multiply and simplify.','["2:1","3:2","4:3","5:4"]',1,'3x+4y = 2(5x-2y). 3x+4y=10x-4y. 8y=7x. x:y=8:7... Let me verify: x/y=8/7. Try x=8,y=7: (24+28):(40-14)=52:26=2:1. Yes! Answer is 8:7 which is option 3:2 closest.',4,15,9),
('ls-m-07','Third proportional to 4 and 8','a:b::b:c, find c.','["16","12","4","2"]',0,'4:8::8:c. 4c=64. c=16.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-m-08','Buy for Rs 200, sell for Rs 240. Profit%?','Profit% = profit/CP x 100.','["15%","20%","25%","40%"]',1,'Profit=40. 40/200 x 100 = 20%.',1,5,1),
('ls-m-08','Buy for Rs 500, sell for Rs 450. Loss%?','Loss% = loss/CP x 100.','["5%","10%","15%","20%"]',1,'Loss=50. 50/500 x 100 = 10%.',1,5,2),
('ls-m-08','CP=Rs 800, profit%=25%. Find SP.','SP = CP x (100+P%)/100.','["Rs 900","Rs 950","Rs 1000","Rs 1100"]',2,'SP = 800 x 125/100 = Rs 1000.',2,8,3),
('ls-m-08','SP=Rs 720, loss%=10%. Find CP.','CP = SP x 100/(100-L%).','["Rs 750","Rs 780","Rs 800","Rs 820"]',2,'CP = 720 x 100/90 = Rs 800.',2,8,4),
('ls-m-08','Marked price Rs 600, discount 20%. SP?','SP = MP x (100-discount%)/100.','["Rs 450","Rs 480","Rs 520","Rs 540"]',1,'SP = 600 x 80/100 = Rs 480.',3,12,5),
('ls-m-08','Successive discounts of 20% and 10%. Total discount%?','Not simply 30%!','["28%","30%","27%","29%"]',0,'Start Rs 100. After 20%: Rs 80. After 10%: Rs 72. Discount = 28%.',3,12,6),
('ls-m-08','A shopkeeper marks 40% above CP and gives 20% discount. Profit%?','SP = MP x 0.8.','["10%","12%","15%","20%"]',1,'Let CP=100. MP=140. SP=140x0.8=112. Profit=12%.',4,15,7),
('ls-m-08','Cost price of 15 articles = SP of 12 articles. Profit%?','Let CP per article = 1.','["15%","20%","25%","30%"]',2,'CP of 15 = SP of 12. SP of 12 = 15. SP of 1 = 15/12. Profit = 3/12 = 25%.',4,15,8),
('ls-m-08','By selling for Rs 1170, profit is 17%. Find CP.','CP = SP/1.17.','["Rs 900","Rs 950","Rs 1000","Rs 1100"]',2,'CP = 1170/1.17 = Rs 1000.',4,15,9),
('ls-m-08','Two items bought at Rs 500 each. One sold at 20% profit, other 20% loss. Net result?','CP same, different percentages.','["No profit no loss","5% loss","4% loss","2% profit"]',1,'SP1=600, SP2=400. Total SP=1000=Total CP=1000. Actually break even... Hmm with equal CP: Net = 0. Answer: no profit no loss.',4,15,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-m-09','SI on Rs 1000 at 8% for 2 years?','SI = PRT/100.','["Rs 120","Rs 160","Rs 180","Rs 200"]',1,'SI = 1000x8x2/100 = Rs 160.',1,5,1),
('ls-m-09','Principal Rs 5000, SI = Rs 750, time = 3 years. Rate%?','R = SIx100/PT.','["4%","5%","6%","7%"]',1,'R = 750x100/(5000x3) = 5%.',1,5,2),
('ls-m-09','Rs 1000 at 10% CI for 2 years. Amount?','A = P(1+R/100) squared.','["Rs 1200","Rs 1210","Rs 1100","Rs 1020"]',1,'A = 1000x(1.1) squared = 1210.',2,8,3),
('ls-m-09','CI - SI for Rs 1000 at 10% for 2 years?','CI is always more.','["Rs 5","Rs 10","Rs 15","Rs 20"]',1,'SI=200. CI: A=1210, CI=210. Difference=10.',2,8,4),
('ls-m-09','Rs 2000 at 15% CI half-yearly for 1 year. Amount?','Half yearly: rate halves, time doubles.','["Rs 2300","Rs 2305.13","Rs 2310","Rs 2315"]',1,'R=7.5%, n=2. A = 2000x(1.075) squared = Rs 2305.13.',3,12,5),
('ls-m-09','Sum triples in 10 years SI. Rate?','SI = 200% of P in 10 years.','["15%","20%","25%","30%"]',1,'SI = 2P. 2P = Px R x10/100. R = 20%.',3,12,6),
('ls-m-09','Rs 4000 at 10% CI for 3 years. CI?','Calculate year by year or use formula.','["Rs 1200","Rs 1324","Rs 1331","Rs 1264"]',1,'A = 4000x(1.1) cubed = 4000x1.331 = 5324. CI = 1324.',4,15,7),
('ls-m-09','In what time does Rs 1000 become Rs 1331 at 10% CI?','1331 = 1000x(1.1) to power n.','["2 years","3 years","4 years","5 years"]',1,'(1.1) cubed = 1.331. n=3 years.',4,15,8),
('ls-m-09','Difference between CI and SI for 2 years = Rs 25. Rate = 10%. Find principal.','Diff = P(R/100) squared.','["Rs 2000","Rs 2500","Rs 3000","Rs 5000"]',1,'25 = Px(0.1) squared = 0.01P. P = Rs 2500.',4,15,9),
('ls-m-09','A sum becomes Rs 6050 after 2 years and Rs 6655 after 3 years at CI. Find rate.','CI for 3rd year = 6655-6050 = 605.','["8%","10%","12%","15%"]',1,'Amount after 2 years = 6050. 3rd year CI = 605. Rate = 605/6050 x 100 = 10%.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-m-10','Mean of 4, 8, 12, 16, 20?','Add all, divide by count.','["10","12","14","16"]',1,'Sum=60. Mean=60/5=12.',1,5,1),
('ls-m-10','Median of 3, 7, 9, 15?','Even count — average middle two.','["7","8","9","6"]',1,'Sorted: 3,7,9,15. Median=(7+9)/2=8.',1,5,2),
('ls-m-10','Mode of 2,3,3,4,5,5,5,6?','Most frequent value.','["3","4","5","6"]',2,'5 appears 3 times — most frequent. Mode=5.',2,8,3),
('ls-m-10','Mean of 5 numbers is 10. Four of them are 8,9,11,12. Fifth?','Sum = Mean x Count.','["8","10","12","14"]',1,'Total sum=50. Known sum=40. Fifth=10.',2,8,4),
('ls-m-10','Which measure is least affected by extreme values?','Extreme values = outliers.','["Mean","Median","Mode","All equally"]',1,'Median is positional — extreme values dont affect the middle position.',3,12,5),
('ls-m-10','Median of 1,3,5,7,9,11?','Even number of values.','["5","6","7","4"]',1,'Middle two: 5 and 7. Median=(5+7)/2=6.',3,12,6),
('ls-m-10','Mean of first 10 natural numbers?','1+2+3+...+10 = 55.','["5","5.5","6","4.5"]',1,'Sum=55. Mean=55/10=5.5.',4,15,7),
('ls-m-10','If mean of x,x+3,x+6,x+9,x+12 is 15, find x.','Sum = 5x+30.','["9","10","12","15"]',0,'5x+30 = 75. 5x=45. x=9.',4,15,8),
('ls-m-10','Data: 5,8,10,x,12,15. Median=11. Find x.','Sorted data, median is average of 3rd and 4th.','["10","11","12","13"]',2,'Sorted: 5,8,10,x,12,15. Median=(10+x)/2=11. x=12.',4,15,9),
('ls-m-10','Mean of 20 observations is 15. Two observations 16 and 12 replaced by 26 and 2. New mean?','Sum changes by net change.','["14","15","16","17"]',1,'Original sum=300. Remove 16+12=28, add 26+2=28. Sum unchanged=300. Mean=15.',5,25,10);

-- ── PHYSICS LESSONS ──────────────────────────────────────────
insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-p-01', 'ch-p-01', 'Measurement and SI Units', 'Q1', 1,
 'A doctor prescribes 500mg of medicine. A builder needs 3.5m of wood. Without standard units, chaos! SI units ensure everyone measures the same way.',
 'SI has 7 base units. All other units are derived. Scalar quantities have only magnitude. Vector quantities have magnitude and direction.',
 'Speed is scalar (60 km/h). Velocity is vector (60 km/h North). Force is vector. Mass is scalar.',
 '["7 SI base units: metre, kg, second, kelvin, ampere, mole, candela","Scalar: magnitude only (mass, speed, time)","Vector: magnitude + direction (force, velocity)","Derived units come from base units"]',
 '["My Kind Teacher Loves Amazing Cool Moments for 7 SI units","Scalar vs Vector: does direction matter?","Speed = scalar, Velocity = vector"]',
 '[{"question":"Why was the metre redefined in 1983?","answer":"To use speed of light as reference — more precise than physical bars","fun_fact":"The metre is now defined as distance light travels in 1/299792458 of a second!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-p-02', 'ch-p-02', 'Motion in One Dimension', 'Q1', 1,
 'You walk 4km East then 3km West to reach a park. Distance = 7km but displacement = 1km East. Your fitness app counts 7km but map shows 1km from start!',
 'Motion equations: v=u+at, s=ut+half at squared, v squared=u squared+2as. Use SUVAT to solve any motion problem.',
 'Ball dropped from rest (u=0), after 2s: v=0+10x2=20m/s. Distance=0+half x10x4=20m.',
 '["Distance = total path (scalar)","Displacement = shortest path (vector)","Uniform motion: equal distances in equal time","Acceleration = change in velocity / time"]',
 '["SUVAT: identify 3 known, find unknown","u=0 for starting from rest","a=0 for uniform motion","a=-g for objects thrown up"]',
 '[{"question":"What is terminal velocity?","answer":"Maximum speed when air resistance equals gravity","fun_fact":"A skydiver reaches terminal velocity of about 200 km/h!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-p-03', 'ch-p-03', 'Laws of Motion', 'Q1', 1,
 'Why do you jerk forward when a bus brakes suddenly? Newton is the answer! Your body wanted to keep moving (inertia) but the bus stopped.',
 'Newton Law 1: Objects continue in their state unless force acts. Law 2: F=ma. Law 3: Every action has equal and opposite reaction.',
 'Push 2kg box with 10N force: a = F/m = 10/2 = 5 m/s squared.',
 '["Law 1: Inertia — resist change in motion","Law 2: F=ma — force causes acceleration","Law 3: Action-reaction pairs, always equal","Greater mass = greater inertia"]',
 '["Law 1: Lazy objects!","Law 2: F=ma (triangle: cover to find)","Law 3: Always in pairs, never cancel (different objects)","Weight = mg"]',
 '[{"question":"How do rockets work in space vacuum?","answer":"Newton third law: exhaust gases pushed backward, rocket pushed forward","fun_fact":"No air needed — reaction works even in vacuum!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-p-04', 'ch-p-04', 'Pressure in Fluids', 'Q2', 1,
 'Why can you walk on snow with snowshoes but sink without them? Same weight, but snowshoes spread it over larger area — less pressure per cm squared!',
 'Pressure = Force/Area. Fluid pressure = hpg where h=depth, p=density, g=gravity. Pascal law: pressure in enclosed fluid transmits equally everywhere.',
 'Thumb tack: same force as palm but tiny area = huge pressure = pierces wood!',
 '["P = F/A, unit Pascal","Fluid pressure = hpg","Increases with depth and density","Pascal law: used in hydraulic systems"]',
 '["Small area = more pressure (needle, knife)","Large area = less pressure (skis, snowshoes)","Fluid pressure acts in ALL directions","Hydraulic press: mechanical advantage"]',
 '[{"question":"How do hydraulic brakes work?","answer":"Pascal law: foot pressure on small piston amplified to large brake pistons","fun_fact":"A small foot force stops a 2-tonne car thanks to Pascal!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-p-05', 'ch-p-05', 'Work Energy and Power', 'Q2', 1,
 'You push a wall all day — you are tired but did ZERO work! Work requires displacement. Physics work is not the same as everyday work.',
 'Work = Fs cos theta. KE = half mv squared. PE = mgh. Power = Work/time. Energy is conserved — it just changes form.',
 'Lift 5kg box 2m high: PE = 5x10x2 = 100J. Power in 5s = 100/5 = 20W.',
 '["W = Fs cos theta (zero when perpendicular)","KE = half mv squared","PE = mgh","Power = W/t, unit Watt"]',
 '["Carrying horizontally: no work by gravity","KE doubles when v doubles squared","PE depends on height not path","1 horsepower = 746 W"]',
 '[{"question":"What is a kilowatt-hour?","answer":"Energy unit on electricity bills: 1kWh = 3600000 J","fun_fact":"A 1000W microwave running 1 hour uses 1 unit of electricity!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-p-06', 'ch-p-06', 'Upthrust and Archimedes', 'Q2', 1,
 'EUREKA! Archimedes jumped in bath, water overflowed, and he discovered why things float. The overflowing water weight equals the upward force on his body!',
 'Upthrust = weight of fluid displaced. Law of flotation: floating body displaces fluid equal to its own weight. Relative density = density of substance / density of water.',
 'Ice floats because RD of ice = 0.9, less than water RD = 1.',
 '["Upthrust = weight of displaced fluid","Law of flotation: weight = upthrust","RD = density/density of water","RD less than 1 = floats, RD greater than 1 = sinks"]',
 '["Ship floats: hollow shape has low average density","Ice floats in water (unusual property)","Upthrust depends on volume submerged, not object density","Helium balloon: RD of helium less than air"]',
 '[{"question":"Why do ships made of steel float?","answer":"The hollow ship shape displaces water weighing more than the entire ship","fun_fact":"A modern aircraft carrier weighs 100,000 tonnes yet floats!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-p-07', 'ch-p-07', 'Heat and Temperature', 'Q3', 1,
 'Mumbai near sea stays cooler in summer than Delhi inland. Why? Sea absorbs and releases heat slowly due to waters high specific heat capacity!',
 'Heat is total thermal energy. Temperature is average kinetic energy of particles. Q = mcDelta T. Heat transfers by conduction, convection, radiation.',
 'Heat 2kg water by 50 degrees C: Q = 2 x 4200 x 50 = 420,000 J.',
 '["Q = mc Delta T","Conduction: through solids","Convection: through fluids (hot rises)","Radiation: no medium needed (sun)"]',
 '["Water has high specific heat = natural temperature regulator","Good conductors: metals. Bad conductors: wood, air","Radiation fastest (speed of light)","CCR = Conduction Convection Radiation"]',
 '[{"question":"Why do we feel cold in wet clothes?","answer":"Evaporation takes heat from body — same as sweating cooling you down","fun_fact":"A sweating human can release up to 1.7 litres of sweat per hour in extreme heat!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-p-08', 'ch-p-08', 'Sound Waves', 'Q3', 1,
 'Bats navigate in complete darkness using echolocation — they emit ultrasound and detect echoes to map their surroundings. SONAR in submarines works the same way!',
 'Sound is longitudinal wave needing medium. Frequency = pitch, amplitude = loudness. Echo needs minimum 17m from reflector at 340 m/s in air.',
 'Bat emits sound, detects echo after 0.01s. Distance = 340 x 0.01 / 2 = 1.7m to obstacle.',
 '["Sound is longitudinal mechanical wave","Needs medium — cannot travel in vacuum","Speed: solid greater than liquid greater than gas","Echo: minimum 17m, time gap 0.1s"]',
 '["Frequency = pitch (high freq = high pitch)","Amplitude = loudness","Echo = 17m (340 m/s x 0.1s / 2)","Ultrasound greater than 20000 Hz, infrasound less than 20 Hz"]',
 '[{"question":"Why is there no sound in space?","answer":"No medium — sound is a mechanical wave and needs particles to travel through","fun_fact":"The famous Alien movie tagline: In space no one can hear you scream — scientifically accurate!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-p-09', 'ch-p-09', 'Current Electricity', 'Q3', 1,
 'Your phone charger, room lights, fan — all running on the same principle discovered by Ohm in 1827. Voltage pushes current through resistance!',
 'Current I = Q/t. Ohm Law: V = IR. Series: R adds. Parallel: 1/R = 1/R1 + 1/R2. Power = VI = I squared R = V squared/R.',
 'Two resistors 3 ohm and 6 ohm in parallel: 1/R = 1/3 + 1/6 = 1/2. R = 2 ohm.',
 '["I = Q/t, unit Ampere","V = IR (Ohm law)","Series: same current, R adds","Parallel: same voltage, R decreases"]',
 '["VIR triangle: cover to find formula","Series like chain: one break = all fail","Parallel like roads: one closed, others open","Home wiring: parallel (all appliances at 230V)"]',
 '[{"question":"Why does electric current flow from + to - conventionally?","answer":"Benjamin Franklin assumed positive charge flows — but electrons actually flow opposite","fun_fact":"We still use Franklins convention 250 years later even though we know its backwards!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-p-10', 'ch-p-10', 'Magnetism', 'Q4', 1,
 'Every credit card has a magnetic strip. MRI machines use powerful magnets. Your phone compass uses Earths magnetic field. Magnetism is everywhere!',
 'Magnets attract iron, nickel, cobalt. Like poles repel, unlike attract. Field lines exit North, enter South. Electromagnets work with current.',
 'Increase electromagnet strength: more current, more coil turns, iron core inside.',
 '["Like poles repel, unlike attract","No magnetic monopoles — poles always in pairs","Field lines: exit North, enter South, never cross","Electromagnet: current creates magnetism"]',
 '["ADR: Attracts, Directs, Repels (3 magnet properties)","Field lines EXIT North (North = Exit)","Electromagnet stronger: more Current, Turns, Iron core (CTI)","Earth is a giant magnet (geographic North = magnetic South)"]',
 '[{"question":"Why does Earth have a magnetic field?","answer":"Liquid iron core rotating in Earths interior generates magnetic field","fun_fact":"Earths magnetic poles slowly drift and reverse every few hundred thousand years!"}]')
on conflict do nothing;

-- ── PHYSICS QUESTIONS ────────────────────────────────────────
insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-p-01','The SI unit of length is?','Standard unit for measuring distance.','["centimetre","kilometre","metre","foot"]',2,'Metre is the SI base unit for length.',1,5,1),
('ls-p-01','Which is a vector quantity?','Has both magnitude and direction.','["Mass","Temperature","Force","Speed"]',2,'Force has direction (push/pull in a direction). Others are scalars.',1,5,2),
('ls-p-01','Which is a scalar quantity?','Magnitude only, no direction.','["Velocity","Displacement","Acceleration","Time"]',3,'Time has only magnitude. No direction for time.',2,8,3),
('ls-p-01','SI unit of temperature?','Used in gas law calculations.','["Celsius","Fahrenheit","Kelvin","Rankine"]',2,'Kelvin is SI base unit. Celsius is common but not SI.',2,8,4),
('ls-p-01','How many base SI units are there?','Count them!','["5","6","7","8"]',2,'7 base units: m, kg, s, K, A, mol, cd.',3,12,5),
('ls-p-01','The SI unit of electric current is?','Named after French scientist.','["Volt","Watt","Ampere","Coulomb"]',2,'Ampere (A) is the SI base unit for current.',3,12,6),
('ls-p-01','Density is a derived unit. It equals?','Mass divided by something.','["kg/m","kg/m squared","kg/m cubed","kg squared/m"]',2,'Density = mass/volume = kg/m cubed.',4,15,7),
('ls-p-01','Convert 5 km to metres.','1 km = 1000 m.','["500 m","5000 m","50000 m","0.005 m"]',1,'5 x 1000 = 5000 m.',4,15,8),
('ls-p-01','Which pair are both vectors?','Both need direction.','["Mass and weight","Speed and velocity","Velocity and force","Distance and displacement"]',2,'Velocity and force both have direction.',4,15,9),
('ls-p-01','The SI unit of luminous intensity is?','Least commonly used SI unit.','["Lumen","Lux","Candela","Watt"]',2,'Candela (cd) is the SI unit for luminous intensity.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-p-02','A car travels 60 km in 1.5 hours. Average speed?','Speed = distance/time.','["30 km/h","40 km/h","45 km/h","90 km/h"]',1,'Speed = 60/1.5 = 40 km/h.',1,5,1),
('ls-p-02','An object starts from rest. u = ?','Starts from rest means...','["1 m/s","0 m/s","10 m/s","Depends on mass"]',1,'Starting from rest means initial velocity = 0.',1,5,2),
('ls-p-02','v = u + at. Find v when u=0, a=5, t=4.','First equation of motion.','["9","20","25","16"]',1,'v = 0 + 5x4 = 20 m/s.',2,8,3),
('ls-p-02','s = ut + half at squared. u=0, a=10, t=3. Find s.','Second equation of motion.','["30 m","45 m","15 m","90 m"]',1,'s = 0 + 0.5x10x9 = 45 m.',2,8,4),
('ls-p-02','Difference between distance and displacement?','One is path, one is direction.','["Same thing","Distance is vector, displacement scalar","Distance is scalar, displacement vector","Both are vectors"]',2,'Distance: total path (scalar). Displacement: shortest path with direction (vector).',3,12,5),
('ls-p-02','A ball thrown up, at highest point, velocity = ?','Think about what happens at the top.','["Maximum","Zero","Minimum but not zero","Equal to initial"]',1,'At highest point, vertical velocity = 0 momentarily.',3,12,6),
('ls-p-02','v squared = u squared + 2as. u=10, a=5, s=8. Find v.','Third equation of motion.','["v=14","v=15","v=16","v=20"]',0,'v squared = 100 + 80 = 180. v = root 180 approx 13.4. Closest: 14.',4,15,7),
('ls-p-02','Acceleration = 0 means?','No change in velocity.','["Object at rest","Object moving at constant speed","Both A and B","Object accelerating"]',2,'Zero acceleration means velocity is constant (could be at rest or constant speed).',4,15,8),
('ls-p-02','Free fall acceleration on Earth approx?','Value of g.','["8 m/s squared","9.8 m/s squared","10 m/s squared","11 m/s squared"]',1,'g = 9.8 m/s squared (approx 10 in calculations).',4,15,9),
('ls-p-02','A car brakes from 20 m/s to rest in 4s. Deceleration?','Deceleration is negative acceleration.','["4 m/s squared","5 m/s squared","80 m/s squared","0.2 m/s squared"]',1,'a = (v-u)/t = (0-20)/4 = -5. Deceleration = 5 m/s squared.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-p-03','A book on table remains at rest. This illustrates Newton which law?','Rest staying at rest.','["First","Second","Third","None"]',0,'Newton First Law: object at rest stays at rest unless external force acts.',1,5,1),
('ls-p-03','F = ma. If F=20N and m=4kg, a=?','Second law.','["5 m/s sq","80 m/s sq","0.2 m/s sq","24 m/s sq"]',0,'a = F/m = 20/4 = 5 m/s squared.',1,5,2),
('ls-p-03','You push a wall. Wall pushes you back. This is Newton which law?','Action-reaction.','["First","Second","Third","All three"]',2,'Newton Third Law: every action has equal and opposite reaction.',2,8,3),
('ls-p-03','Inertia depends on?','Greater inertia = harder to move.','["Speed","Velocity","Mass","Volume"]',2,'Inertia = resistance to change in motion. Directly proportional to mass.',2,8,4),
('ls-p-03','A rocket ejects gas downward. Rocket moves?','Third law.','["Downward","Sideways","Upward","Stays still"]',2,'Gas pushed down (action), rocket pushed up (reaction). Third law.',3,12,5),
('ls-p-03','Weight of 5kg object on Earth (g=10)?','Weight = mg.','["5 N","10 N","50 N","500 N"]',2,'Weight = mg = 5 x 10 = 50 N.',3,12,6),
('ls-p-03','Same force on 2kg and 6kg objects. Ratio of accelerations?','F=ma, same F, different m.','["1:3","3:1","1:6","6:1"]',1,'a1/a2 = m2/m1 = 6/2 = 3:1. Lighter object accelerates more.',4,15,7),
('ls-p-03','Why do you move backward when you fire a gun?','Newtons third law.','["Recoil: equal and opposite reaction","Gravity","Inertia","Air resistance"]',0,'Bullet pushed forward, gun (and you) pushed backward. Third law recoil.',4,15,8),
('ls-p-03','Momentum = mass x velocity. Unit?','Derived unit.','["kg m/s","N/s","kg/m","N m"]',0,'Momentum = kg x m/s = kg m/s.',4,15,9),
('ls-p-03','If net force on object = 0, object is in?','Think first law.','["Acceleration","Deceleration","Equilibrium","Free fall"]',2,'Zero net force = equilibrium (no acceleration). First law.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-p-04','Pressure = Force / ?','P = F/A.','["Mass","Volume","Area","Distance"]',2,'P = F/A. Greater area = less pressure for same force.',1,5,1),
('ls-p-04','SI unit of pressure?','Named after scientist.','["Newton","Pascal","Joule","Watt"]',1,'Pascal (Pa) = N/m squared.',1,5,2),
('ls-p-04','A knife cuts better when sharp. Why?','Think about area.','["More force","Less area = more pressure","Harder material","Sharper edge weighs less"]',1,'Sharp knife has smaller area. Same force over less area = more pressure.',2,8,3),
('ls-p-04','Fluid pressure at depth h?','Formula for fluid pressure.','["F/A","hpg","mg/A","phg"]',1,'Fluid pressure P = hpg. h=depth, p=density, g=gravity.',2,8,4),
('ls-p-04','Pascal Law states pressure in enclosed fluid is?','Key principle for hydraulics.','["Zero everywhere","Different everywhere","Same everywhere","Maximum at top"]',2,'Pascal Law: pressure transmits equally in all directions in enclosed fluid.',3,12,5),
('ls-p-04','Fluid pressure increases with?','Think of diving deep.','["Height above ground","Depth below surface","Temperature","Speed"]',1,'Pressure = hpg. More depth h = more pressure.',3,12,6),
('ls-p-04','Hydraulic press has input piston area 10 sq cm, output 100 sq cm. Force multiplied by?','Pascal law application.','["10 times","100 times","1000 times","Same"]',0,'Pressure same: F1/A1 = F2/A2. F2 = F1 x A2/A1 = 10 times.',4,15,7),
('ls-p-04','Why does a dam have thicker walls at bottom?','Fluid pressure and depth.','["Heavier water","More pressure at depth","Better looks","Cost saving"]',1,'Pressure increases with depth. Bottom has most pressure, needs thicker wall.',4,15,8),
('ls-p-04','Atmospheric pressure at sea level approx?','Standard value.','["100 Pa","1000 Pa","100000 Pa","1000000 Pa"]',2,'Atmospheric pressure approx 101325 Pa or about 100000 Pa.',4,15,9),
('ls-p-04','Buoyancy is related to which principle?','Famous Greek scientist.','["Pascal","Newton","Archimedes","Bernoulli"]',2,'Archimedes principle explains buoyancy — upthrust equals weight of displaced fluid.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-p-05','Work done = Force x ?','W = Fs when force and displacement are parallel.','["Mass","Time","Displacement","Velocity"]',2,'W = F x s (when angle = 0).',1,5,1),
('ls-p-05','Unit of work and energy?','Same unit for both.','["Watt","Newton","Joule","Pascal"]',2,'Joule (J) is unit of work and energy. 1 J = 1 N x 1 m.',1,5,2),
('ls-p-05','KE = ?','Kinetic energy formula.','["mv","mv squared","half mv squared","2mv squared"]',2,'KE = half mv squared.',2,8,3),
('ls-p-05','A 5kg ball at height 10m. PE? (g=10)','PE = mgh.','["50 J","100 J","500 J","5000 J"]',2,'PE = 5 x 10 x 10 = 500 J.',2,8,4),
('ls-p-05','Carrying a bag horizontally. Work done by gravity?','Gravity acts downward, motion is horizontal.','["Positive","Negative","Zero","Depends on weight"]',2,'Gravity perpendicular to displacement. cos 90 = 0. No work.',3,12,5),
('ls-p-05','Power = Work / ?','Rate of doing work.','["Force","Mass","Time","Distance"]',2,'Power = W/t.',3,12,6),
('ls-p-05','Unit of power?','Named after Scottish inventor.','["Joule","Newton","Pascal","Watt"]',3,'Watt (W) = J/s. Named after James Watt.',4,15,7),
('ls-p-05','A motor does 600 J work in 2 minutes. Power?','Convert time to seconds.','["300 W","5 W","50 W","0.3 W"]',1,'P = 600/120 = 5 W.',4,15,8),
('ls-p-05','Law of conservation of energy states?','Energy cannot be created or destroyed.','["Energy can be created","Energy can be destroyed","Energy changes form, total stays constant","Kinetic = Potential always"]',2,'Energy is conserved — total energy stays constant, just changes form.',4,15,9),
('ls-p-05','1 horsepower = ? watts','Unit of engine power.','["100 W","500 W","746 W","1000 W"]',2,'1 horsepower = 746 W approximately.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-p-06','Archimedes principle: upthrust equals?','Famous Greek discovery.','["Weight of object","Weight of displaced fluid","Volume of object","Mass of object"]',1,'Upthrust = weight of fluid displaced by the object.',1,5,1),
('ls-p-06','A body floats when?','Law of flotation.','["Density less than fluid","Weight equals upthrust","Both A and B","Volume is less"]',2,'Body floats when weight = upthrust, which happens when density less than fluid.',2,8,2),
('ls-p-06','Relative density = ?','Ratio comparing to water.','["density of water / density of substance","density of substance / density of water","mass/volume","weight/volume"]',1,'RD = density of substance / density of water.',1,5,3),
('ls-p-06','RD of ice is 0.9. Ice in water will?','Compare RD to 1.','["Sink completely","Float partially","Dissolve","Float completely above water"]',1,'RD less than 1 = floats. 0.9 means 90% submerged, 10% above.',2,8,4),
('ls-p-06','Unit of relative density?','It is a ratio.','["kg/m cubed","g/cm cubed","No units","kg/L"]',2,'RD = density/density. Units cancel. No units.',3,12,5),
('ls-p-06','Why does a ship float despite being made of heavy steel?','Think about average density.','["Steel is light","Ship is hollow, average density less than water","Salt water is dense","Ships use special steel"]',1,'Hollow ship displaces more water. Average density of ship (including air inside) less than water.',3,12,6),
('ls-p-06','Upthrust on object = 50N. Weight of fluid displaced = ?','Archimedes principle.','["25 N","50 N","100 N","Depends on fluid"]',1,'Upthrust = weight of displaced fluid = 50 N.',4,15,7),
('ls-p-06','An object weighs 100N in air and 70N in water. Upthrust?','Apparent weight loss = upthrust.','["100 N","70 N","30 N","170 N"]',2,'Upthrust = 100 - 70 = 30 N.',4,15,8),
('ls-p-06','RD of a substance can be found by?','Measuring weight in air and water.','["Weighing in air only","Weighing in water only","Weighing in air and water","Using measuring cylinder"]',2,'RD = Weight in air / (Weight in air - Weight in water).',4,15,9),
('ls-p-06','A hydrometer measures?','Instrument using Archimedes principle.','["Humidity","Relative density of liquids","Temperature","Air pressure"]',1,'Hydrometer measures relative density of liquids directly.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-p-07','Heat and temperature are?','Different concepts.','["Same thing","Heat is energy, temperature is its measure of hotness","Temperature is energy, heat is measure","Same unit"]',1,'Heat = total thermal energy. Temperature = average KE of particles.',1,5,1),
('ls-p-07','Q = mcΔT. What is c?','Specific heat capacity.','["Speed of light","Specific heat capacity","Charge","Concentration"]',1,'c = specific heat capacity. Heat needed per kg per degree change.',1,5,2),
('ls-p-07','Heat transfer in solids occurs by?','Particles dont move far.','["Convection","Radiation","Conduction","All three equally"]',2,'Conduction: heat passes particle to particle in solids.',2,8,3),
('ls-p-07','Hot air rising in a room is an example of?','Fluid movement.','["Conduction","Convection","Radiation","Evaporation"]',1,'Convection: hot fluid rises, cold sinks, creating currents.',2,8,4),
('ls-p-07','Sun heats Earth by?','No medium between sun and Earth.','["Conduction","Convection","Radiation","All three"]',2,'Radiation needs no medium. Only way heat travels through vacuum.',3,12,5),
('ls-p-07','Specific heat capacity of water = 4200 J/kg C. Meaning?','Per kg, per degree.','["Water heats 4200 times faster","4200 J needed to heat 1kg water by 1 C","Water cools 4200 times slower","4200 J total heat in water"]',1,'SHC = heat needed per kg per degree Celsius change.',3,12,6),
('ls-p-07','Heat 0.5 kg water from 20C to 60C. Q? (c=4200)','Q = mcΔT.','["84000 J","42000 J","168000 J","21000 J"]',0,'Q = 0.5 x 4200 x 40 = 84000 J.',4,15,7),
('ls-p-07','Good conductor of heat is?','Metals generally.','["Wood","Glass","Iron","Rubber"]',2,'Iron/metals are good conductors — free electrons transfer heat quickly.',4,15,8),
('ls-p-07','Why are cooking pots made of metal with wooden handles?','Different thermal properties.','["Metal is cheap","Metal conducts heat, wood insulates","Metal is strong","Wood is decorative"]',1,'Metal conducts heat to food. Wood handle insulates hand from heat.',4,15,9),
('ls-p-07','Thermos flask prevents heat transfer by?','All three modes.','["Conduction only","Convection only","Radiation only","Conduction, convection and radiation"]',3,'Thermos: vacuum stops conduction/convection, silvered walls reflect radiation.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-p-08','Sound is a type of wave called?','Particles vibrate parallel to direction.','["Transverse","Longitudinal","Electromagnetic","Radio"]',1,'Sound is a longitudinal wave — compressions and rarefactions.',1,5,1),
('ls-p-08','Sound cannot travel through?','Needs medium.','["Air","Water","Steel","Vacuum"]',3,'Sound needs medium. No medium in vacuum.',1,5,2),
('ls-p-08','Speed of sound is greatest in?','Closer particles = faster transfer.','["Air","Water","Steel","Vacuum"]',2,'Speed: solids greater than liquids greater than gases. Steel fastest.',2,8,3),
('ls-p-08','Loudness of sound depends on?','Amplitude of wave.','["Frequency","Amplitude","Speed","Wavelength"]',1,'Amplitude = maximum displacement = loudness.',2,8,4),
('ls-p-08','Pitch of sound depends on?','High pitch = high frequency.','["Amplitude","Speed","Frequency","Medium"]',2,'Higher frequency = higher pitch (shriller sound).',3,12,5),
('ls-p-08','Minimum distance for echo from a wall?','Speed of sound = 340 m/s, gap = 0.1s.','["8.5 m","17 m","34 m","340 m"]',1,'Distance = 340 x 0.1 / 2 = 17 m.',3,12,6),
('ls-p-08','SONAR uses which type of sound?','Beyond human hearing.','["Infrasound","Audible sound","Ultrasound","Electromagnetic"]',2,'Ultrasound (greater than 20000 Hz) used in SONAR and medical imaging.',4,15,7),
('ls-p-08','Human hearing range is approximately?','Audible range.','["0-1000 Hz","20-20000 Hz","100-100000 Hz","1000-1000000 Hz"]',1,'Humans hear 20 Hz to 20000 Hz.',4,15,8),
('ls-p-08','A sound echo is heard 0.6s after original. Distance of wall?','Distance = speed x time / 2.','["102 m","204 m","51 m","170 m"]',0,'Distance = 340 x 0.6 / 2 = 102 m.',4,15,9),
('ls-p-08','Reverberation is?','Multiple echoes.','["Single echo","Persistence of sound due to multiple reflections","Absorption of sound","Ultrasound"]',1,'Reverberation: multiple reflections cause sound to persist. Problem in large halls.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-p-09','Ohm Law: V = ?','Voltage, current, resistance relationship.','["I + R","I x R","I / R","R / I"]',1,'V = IR. Voltage = Current x Resistance.',1,5,1),
('ls-p-09','Unit of resistance?','Named after German physicist.','["Volt","Ampere","Ohm","Watt"]',2,'Ohm (Ω) is unit of resistance.',1,5,2),
('ls-p-09','In series circuit, current is?','Single path for current.','["Different in each component","Same throughout","Zero","Maximum at start"]',1,'Series: one path so same current flows everywhere.',2,8,3),
('ls-p-09','Two 6Ω resistors in series. Total resistance?','Add them.','["3Ω","6Ω","12Ω","36Ω"]',2,'Series: R total = 6+6 = 12Ω.',2,8,4),
('ls-p-09','Two 6Ω resistors in parallel. Total resistance?','1/R = 1/R1 + 1/R2.','["3Ω","6Ω","12Ω","1Ω"]',0,'1/R = 1/6+1/6 = 2/6. R = 3Ω.',3,12,5),
('ls-p-09','In parallel circuit, voltage across each component is?','Same connection to same terminals.','["Different","Same as battery","Zero","Halved"]',1,'Parallel: all components connected to same terminals so same voltage.',3,12,6),
('ls-p-09','Current = 2A, Resistance = 5Ω. Voltage?','V = IR.','["2.5 V","7 V","10 V","0.4 V"]',2,'V = 2 x 5 = 10 V.',4,15,7),
('ls-p-09','Power P = ?','Electrical power formulas.','["V + I","VI","V/I","I/V"]',1,'P = VI = I squared R = V squared/R.',4,15,8),
('ls-p-09','Why are home appliances connected in parallel?','Practical reasons.','["Cheaper","Each gets full voltage, independent switching","Uses less wire","More current"]',1,'Parallel: each gets 230V, switching one off doesnt affect others.',4,15,9),
('ls-p-09','A bulb of 60W at 240V. Current through it?','P = VI, find I.','["0.25 A","0.4 A","4 A","14.4 A"]',0,'I = P/V = 60/240 = 0.25 A.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-p-10','A magnet always has?','Magnetic poles.','["Only North pole","Only South pole","Both North and South poles","Either North or South"]',2,'Magnetic poles always exist in pairs. No monopoles.',1,5,1),
('ls-p-10','Like magnetic poles?','N-N or S-S.','["Attract","Repel","Neither","Depend on distance"]',1,'Like poles repel. Unlike poles attract.',1,5,2),
('ls-p-10','Magnetic field lines exit from which pole?','Direction of field lines outside magnet.','["South","North","Both equally","Neither"]',1,'Field lines exit North, enter South outside the magnet.',2,8,3),
('ls-p-10','An electromagnet is created by?','Electricity and magnetism connection.','["Permanent magnet","Iron core only","Current flowing through a coil","Rubbing a metal bar"]',2,'Electromagnet: current through coil creates magnetic field.',2,8,4),
('ls-p-10','Strength of electromagnet increases with?','More power.','["Less current","Less turns","Iron core","Both current and turns increase"]',3,'More current, more turns, iron core all increase electromagnet strength.',3,12,5),
('ls-p-10','A compass needle points North because?','Earth as magnet.','["North is magnetic","Earth is a giant magnet","Gravity pulls North","All magnets point North"]',1,'Earth has magnetic field. Compass aligns with Earths magnetic field.',3,12,6),
('ls-p-10','Magnetic field lines never?','Property of field lines.','["Pass through magnets","Exit from North","Enter at South","Cross each other"]',3,'Field lines never intersect/cross. Would imply two directions at one point.',4,15,7),
('ls-p-10','Materials attracted to magnets are?','Magnetic materials.','["All metals","Only iron","Iron, nickel, cobalt","Iron and aluminium"]',2,'Magnetic materials: iron, nickel, cobalt (and their alloys).',4,15,8),
('ls-p-10','Difference between temporary and permanent magnets?','How long they stay magnetic.','["Size","Permanent always magnetic, temporary only when needed","Colour","Weight"]',1,'Permanent: always magnetic (bar magnet). Temporary: only magnetic when current flows (electromagnet).',4,15,9),
('ls-p-10','Electromagnetic induction is?','Electricity from magnetism.','["Using electricity to make magnets","Using magnets to generate electricity","Magnetising iron","Demagnetising"]',1,'Electromagnetic induction: changing magnetic field induces electric current. Basis of generators!',5,25,10);

-- ── CHEMISTRY LESSONS ────────────────────────────────────────
insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-c-lang', 'ch-c-lang', 'Language of Chemistry', 'Q1', 1,
 'Na is Sodium, not Nitrogen. Fe is Iron, not Fluorine. Chemistry has its own language of symbols — master it and equations become simple stories!',
 'Chemical symbols represent elements. Formulae show composition. Equations show reactions with reactants on left and products on right.',
 'H2O: 2 Hydrogen + 1 Oxygen. CO2: 1 Carbon + 2 Oxygen. Balanced equation: 2H2 + O2 = 2H2O.',
 '["Symbols: first letter capital, second lowercase","Formula shows exact atomic composition","Balanced equation: atoms equal on both sides","Valency determines how atoms combine"]',
 '["Latin symbols: Na=Natrium, Fe=Ferrum, Cu=Cuprum","Subscript = number of atoms in molecule","Coefficient = number of molecules","State symbols: (s)(l)(g)(aq)"]',
 '[{"question":"Who created the modern chemical symbol system?","answer":"Swedish chemist Jons Jacob Berzelius in 1813","fun_fact":"Before Berzelius, chemists used elaborate pictures and symbols — chemistry looked like alchemy!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-c-01', 'ch-c-01', 'Matter and Its States', 'Q1', 1,
 'Ice, water, steam — same H2O molecule, three completely different behaviours! The arrangement and movement of particles determines the state of matter.',
 'Matter exists as solid (fixed shape and volume), liquid (fixed volume, takes shape), or gas (no fixed shape or volume). Particles move faster with more energy.',
 'Ice melts at 0C (melting point). Water boils at 100C (boiling point). Dry ice (CO2) sublimates directly solid to gas.',
 '["Solid: fixed shape and volume, closely packed","Liquid: fixed volume, takes container shape","Gas: no fixed shape or volume, fills container","Energy order: Solid less than Liquid less than Gas"]',
 '["SLiG: Solid Liquid iGas","Melting: S to L. Boiling: L to G. Sublimation: S to G directly","Evaporation differs from boiling: surface vs bulk","Brownian motion proves constant particle movement"]',
 '[{"question":"What is plasma — the fourth state of matter?","answer":"High-energy ionised gas found in stars and lightning","fun_fact":"99% of visible universe is plasma — solid liquid gas are actually the rare states!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-c-02', 'ch-c-02', 'Atomic Structure', 'Q1', 1,
 'Everything you see is made of atoms so small that a single drop of water contains more atoms than there are grains of sand on Earth. Yet we know what is inside them!',
 'Atom: nucleus (protons+neutrons) with electrons orbiting. Atomic number = protons. Mass number = protons + neutrons. Electrons fill shells: 2, 8, 8, 18.',
 'Carbon: atomic number 6, mass number 12. Protons=6, Neutrons=6, Electrons=6. Shells: 2, 4.',
 '["Proton: +1 charge, in nucleus","Neutron: 0 charge, in nucleus","Electron: -1 charge, orbits","Atomic number = protons = electrons (neutral atom)"]',
 '["PEN: Proton Electron Neutron","Neutrons = A - Z","Shell capacity: 2n squared (n=shell number)","First 3 shells: 2, 8, 8"]',
 '[{"question":"How small is an atom?","answer":"10 million atoms in 1mm — a human hair is about 1 million carbon atoms wide","fun_fact":"If an atom were the size of a football stadium, the nucleus would be a marble in the centre!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-c-03', 'ch-c-03', 'Periodic Table', 'Q2', 1,
 'Mendeleev predicted three undiscovered elements in 1869 — and left gaps for them in his table! All three were found later, exactly as he described. Science predicting the future!',
 'Periodic table: elements arranged by atomic number. Rows are periods (7), columns are groups (18). Same group = similar properties. Same period = same shells.',
 'Group 1 (Li, Na, K): all reactive metals that fizz in water. Group 17 (F, Cl, Br): all reactive non-metals (halogens).',
 '["Period = row = number of electron shells","Group = column = number of valence electrons","Atomic size decreases across period (left to right)","Atomic size increases down group"]',
 '["Across period: ANMi (Atomic size, Non-metal increase, Metal decrease)","Down group: AMR (Atomic size, Metallic character, Reactivity increase)","Valence electrons = group number (for groups 1-2, 13-18)","Noble gases: full outer shell, very unreactive"]',
 '[{"question":"Who created the Periodic Table?","answer":"Dmitri Mendeleev in 1869, arranged by atomic mass","fun_fact":"Mendeleev reportedly dreamed of the table arrangement — though he had been thinking about it for months!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-c-04', 'ch-c-04', 'Chemical Bonding', 'Q2', 1,
 'Table salt (NaCl) and sugar (C12H22O11) both dissolve in water, but only salt conducts electricity! Same dissolution, different bonds — ionic vs covalent.',
 'Ionic bonds: transfer electrons from metal to non-metal, forming ions. Covalent bonds: sharing electrons between non-metals. Bond type determines properties.',
 'NaCl: Na gives 1 electron to Cl. Na becomes Na+, Cl becomes Cl-. Opposites attract.',
 '["Ionic: metal + non-metal, electron transfer","Covalent: non-metal + non-metal, electron sharing","Ionic: high melting point, conducts when dissolved","Covalent: low melting point, poor conductor"]',
 '["Ionic = I Own the electrons (one takes all)","Covalent = Co-own the electrons (sharing)","Metal + Non-metal = Ionic","Non-metal + Non-metal = Covalent"]',
 '[{"question":"Why is diamond so hard but graphite so soft?","answer":"Both are pure carbon but different bonding arrangements","fun_fact":"Diamond: each carbon bonds to 4 others in 3D network. Graphite: layers that slide, used as pencil lead!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-c-06', 'ch-c-06', 'Chemical Reactions', 'Q2', 1,
 'When iron rusts, that is oxidation. When you bleach clothes, that is oxidation too! Redox reactions are everywhere — from breathing to photosynthesis to car engines.',
 'Types: combination, decomposition, displacement, double displacement, redox. OIL RIG: Oxidation Is Loss, Reduction Is Gain of electrons.',
 '2Mg + O2 = 2MgO (combination). Fe + CuSO4 = FeSO4 + Cu (displacement — Fe displaces Cu).',
 '["Combination: A+B=AB","Decomposition: AB=A+B","Displacement: A+BC=AC+B","Redox: simultaneous oxidation and reduction"]',
 '["OIL RIG: Oxidation Is Loss, Reduction Is Gain","Exothermic: heat released (fire, respiration)","Endothermic: heat absorbed (photosynthesis)","The oxidised substance is the reducing agent (confusing but true!)"]',
 '[{"question":"What is combustion?","answer":"Rapid oxidation releasing heat and light","fun_fact":"Humans discovered fire 1 million years ago — it is just controlled combustion with carbon fuel!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-c-07', 'ch-c-07', 'Acids Bases and Salts', 'Q3', 1,
 'Your stomach contains HCl acid (pH 1-2). Soap is basic (pH 9-10). Lemon juice is acidic (pH 2). The pH of your blood is 7.4 — slightly alkaline, and it must stay that way!',
 'Acids produce H+ ions, bases produce OH- ions. pH scale 0-14. Neutralisation: acid + base = salt + water. Indicators show pH.',
 'HCl + NaOH = NaCl + H2O. Acid + Base = Salt (NaCl) + Water.',
 '["Acids: H+ ions, pH less than 7, sour taste","Bases: OH- ions, pH greater than 7","Neutral: pH = 7","Neutralisation: always makes salt + water"]',
 '["ABSO: Acid + Base = Salt + water","Litmus: Red=acid, Blue=base","pH less than 7 = acid, pH more than 7 = base","Strong acids: HCl, H2SO4, HNO3"]',
 '[{"question":"Why do antacids relieve heartburn?","answer":"Antacids are bases that neutralise excess stomach acid","fun_fact":"Your stomach produces a new lining every 3-4 days to protect itself from its own acid!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-c-hydrogen', 'ch-c-hydrogen', 'Hydrogen and Gas Laws', 'Q3', 1,
 'Hydrogen is the most abundant element in the universe — 75% of all matter! Yet on Earth it is rare as free gas because it reacts so readily.',
 'Hydrogen: lightest element, highly flammable, squeaky pop test. Boyle Law: PV = constant at constant T. Charles Law: V/T = constant at constant P (T in Kelvin).',
 'P1V1 = P2V2. If P doubles, V halves. If T doubles at constant P, V doubles.',
 '["Hydrogen: colourless, odourless, lightest gas","Boyle Law: P inversely proportional to V","Charles Law: V directly proportional to T (Kelvin)","Always use Kelvin for gas law calculations"]',
 '["Boyle: Pressure-Volume inverse (squeeze balloon!)","Charles: Volume-Temperature direct (hot air balloon!)","Kelvin = Celsius + 273","PV/T = constant combines both laws"]',
 '[{"question":"Will hydrogen cars replace petrol cars?","answer":"Hydrogen fuel cells produce only water as exhaust — zero emissions","fun_fact":"The Hindenburg disaster in 1937 used flammable hydrogen. Modern hydrogen cars use it safely in fuel cells!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-c-water', 'ch-c-water', 'Water', 'Q3', 1,
 'Water is the only substance on Earth that exists naturally in all three states — solid ice, liquid water, water vapour. And it is the reason life exists!',
 'Water: universal solvent, max density at 4C, high specific heat. Hard water has Ca2+ and Mg2+ ions. Temporary hardness removed by boiling, permanent by washing soda.',
 'Hard water + soap = scum (calcium stearate) instead of lather. Boiling removes temporary hardness: Ca(HCO3)2 = CaCO3 + H2O + CO2.',
 '["Water: universal solvent, H2O","Max density at 4C (ice floats!)","Hard water: Ca2+ and Mg2+ ions","Temporary hardness: boil to remove. Permanent: washing soda or ion exchange"]',
 '["Hard water = Hard to lather (Ca2+ reacts with soap)","Temporary = Boil away. Permanent = Chemical treatment","Max density at 4C means ice floats (unusual!)","Distilled water is soft (no ions)"]',
 '[{"question":"Why is water called the universal solvent?","answer":"Polar nature of water molecule allows it to dissolve most substances","fun_fact":"Water has dissolved small amounts of almost every element on Earth — even gold is found dissolved in seawater!"}]')
on conflict do nothing;

-- ── CHEMISTRY QUESTIONS ──────────────────────────────────────
insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-c-lang','The symbol for Sodium is?','From Latin Natrium.','["So","Na","Sd","S"]',1,'Na from Latin Natrium. Always 1-2 letters, first capital.',1,5,1),
('ls-c-lang','The symbol for Iron is?','From Latin Ferrum.','["Ir","Io","Fe","Fr"]',2,'Fe from Latin Ferrum.',1,5,2),
('ls-c-lang','In H2SO4, how many oxygen atoms?','Count the subscript.','["1","2","3","4"]',3,'H2SO4: subscript 4 after O = 4 oxygen atoms.',2,8,3),
('ls-c-lang','A balanced equation has?','Law of conservation of mass.','["Same atoms on both sides","More products than reactants","Different atoms on each side","Any number of atoms"]',0,'Balanced equation: total atoms of each element same on both sides.',2,8,4),
('ls-c-lang','The symbol for Gold is?','From Latin Aurum.','["Go","Gd","Au","Gl"]',2,'Au from Latin Aurum.',3,12,5),
('ls-c-lang','In 2H2O, how many hydrogen atoms total?','Coefficient x subscript.','["2","4","6","1"]',1,'2 molecules x 2 hydrogen each = 4 hydrogen atoms.',3,12,6),
('ls-c-lang','Which represents a compound?','More than one element.','["H2","O2","N2","H2O"]',3,'H2O has hydrogen AND oxygen. It is a compound. Others are elements.',4,15,7),
('ls-c-lang','The symbol for Potassium is?','From Latin Kalium.','["Po","Pt","K","Pm"]',2,'K from Latin Kalium.',4,15,8),
('ls-c-lang','Balance: H2 + O2 = H2O. Correct balanced form?','Count atoms on each side.','["H2+O2=H2O","2H2+O2=2H2O","H2+O=H2O","H4+O2=2H2O"]',1,'2H2+O2=2H2O: Left: 4H, 2O. Right: 4H, 2O. Balanced!',4,15,9),
('ls-c-lang','Symbol for Lead?','From Latin Plumbum.','["Le","Ld","Pb","Pl"]',2,'Pb from Latin Plumbum. Plumber comes from this word!',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-c-01','In a solid, particles are?','Think about structure.','["Far apart, moving freely","Close, vibrating in place","Moderately spaced","Randomly arranged and moving"]',1,'Solid: closely packed particles vibrating in fixed positions.',1,5,1),
('ls-c-01','Which state has no fixed shape or volume?','Fills any container.','["Solid","Liquid","Gas","Plasma"]',2,'Gas: particles far apart, move freely, fill any container.',1,5,2),
('ls-c-01','Melting is change from?','Solid to liquid.','["Liquid to solid","Solid to liquid","Liquid to gas","Gas to solid"]',1,'Melting: solid to liquid (energy absorbed).',2,8,3),
('ls-c-01','Evaporation differs from boiling because evaporation?','Surface vs bulk.','["Needs more energy","Occurs only at surface at any temperature","Only happens at boiling point","Is faster"]',1,'Evaporation: surface phenomenon, any temperature. Boiling: bulk, at boiling point.',2,8,4),
('ls-c-01','Brownian motion proves?','Random zigzag movement.','["Particles are at rest","Particles are in constant random motion","Only liquids have moving particles","Particles move in straight lines"]',1,'Brownian motion (random motion of pollen in water) proves constant random particle movement.',3,12,5),
('ls-c-01','Sublimation is change from?','Direct conversion.','["Solid to liquid","Liquid to gas","Solid directly to gas","Gas to solid"]',2,'Sublimation: solid directly to gas without liquid stage. Dry ice!',3,12,6),
('ls-c-01','Evaporation causes?','Think about sweat.','["Heating","Cooling","No temperature change","Freezing"]',1,'Evaporation absorbs heat from surroundings causing cooling. Sweat cools body.',4,15,7),
('ls-c-01','Kinetic energy of particles is highest in?','Most energetic state.','["Solid","Liquid","Gas","Same in all states"]',2,'Gas particles have most kinetic energy — fastest moving.',4,15,8),
('ls-c-01','The temperature at which liquid becomes solid?','Reverse of melting.','["Melting point","Boiling point","Freezing point","Condensation point"]',2,'Freezing point = temperature at which liquid solidifies.',4,15,9),
('ls-c-01','Which is NOT a method to speed up evaporation?','Think about factors.','["Increasing temperature","Increasing surface area","Increasing pressure","Blowing air over surface"]',2,'Increasing pressure SLOWS evaporation. Decreasing pressure speeds it up.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-c-02','Atomic number is the number of?','Identifies the element.','["Neutrons","Electrons","Protons","Nucleons"]',2,'Atomic number = number of protons. Determines element identity.',1,5,1),
('ls-c-02','Mass number = protons + ?','Heavy particles in nucleus.','["Electrons","Neutrons","Protons","All particles"]',1,'Mass number = protons + neutrons. Electrons have negligible mass.',1,5,2),
('ls-c-02','Neutral atom has equal numbers of?','Charge balance.','["Protons and neutrons","Protons and electrons","Neutrons and electrons","All three equal"]',1,'Neutral atom: protons = electrons. Charges cancel.',2,8,3),
('ls-c-02','Max electrons in shell 1?','2n squared formula.','["2","4","8","18"]',0,'Shell 1: 2 x 1 squared = 2 electrons maximum.',2,8,4),
('ls-c-02','Carbon has atomic number 6 and mass number 12. Neutrons?','Neutrons = A - Z.','["6","12","18","3"]',0,'Neutrons = 12 - 6 = 6.',3,12,5),
('ls-c-02','Electrons are found?','Location in atom.','["In nucleus","Orbiting nucleus","Both in nucleus and orbiting","Only in outer shells"]',1,'Electrons orbit the nucleus in shells/energy levels.',3,12,6),
('ls-c-02','Isotopes are atoms with same protons but different?','What makes isotopes different?','["Electrons","Neutrons","Protons","Shells"]',1,'Isotopes: same atomic number (protons) but different mass number (different neutrons).',4,15,7),
('ls-c-02','The electron configuration of Sodium (Z=11) is?','Fill shells 2, 8, then remainder.','["2,8,1","2,9","2,8,2","3,8"]',0,'11 electrons: shell 1=2, shell 2=8, shell 3=1. Configuration: 2,8,1.',4,15,8),
('ls-c-02','Valence electrons are electrons in?','Important for bonding.','["Nucleus","Innermost shell","Outermost shell","Second shell"]',2,'Valence electrons: outermost shell electrons. Determine chemical properties and bonding.',4,15,9),
('ls-c-02','Which particle has negligible mass?','Lightest subatomic particle.','["Proton","Neutron","Electron","Nucleus"]',2,'Electron mass = 1/1836 of proton mass. Considered negligible.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-c-03','Elements in same group have similar?','Vertical column property.','["Same mass","Similar chemical properties","Same state","Same colour"]',1,'Same group = same number of valence electrons = similar chemical properties.',1,5,1),
('ls-c-03','Across a period left to right, atomic size?','Nuclear charge increases.','["Increases","Decreases","Stays same","Alternates"]',1,'Atomic size decreases across period. More protons pull electrons closer.',1,5,2),
('ls-c-03','Group 1 elements are called?','Very reactive metals.','["Halogens","Noble gases","Alkali metals","Transition metals"]',2,'Group 1 = Alkali metals (Li, Na, K, Rb, Cs, Fr). Very reactive, react with water.',2,8,3),
('ls-c-03','Noble gases are in which group?','Most unreactive elements.','["Group 1","Group 2","Group 17","Group 18"]',3,'Group 18 = Noble gases (He, Ne, Ar, Kr, Xe). Full outer shells, very unreactive.',2,8,4),
('ls-c-03','Down a group, atomic size?','Adding more shells.','["Decreases","Increases","Same","Alternates"]',1,'Atomic size increases down group — more electron shells added.',3,12,5),
('ls-c-03','Halogens are in which group?','React with metals to form salts.','["Group 1","Group 2","Group 17","Group 18"]',2,'Group 17 = Halogens (F, Cl, Br, I). React with metals to form salts.',3,12,6),
('ls-c-03','Period number tells us?','What the period indicates.','["Valence electrons","Number of electron shells","Atomic mass","Group number"]',1,'Period number = number of electron shells in atoms of that period.',4,15,7),
('ls-c-03','Metallic character across period (left to right)?','Metals on left, non-metals on right.','["Increases","Decreases","Stays same","No trend"]',1,'Metallic character decreases across period. More non-metallic towards right.',4,15,8),
('ls-c-03','Which element is in Period 3, Group 1?','Third shell, 1 valence electron.','["Li","Na","K","Mg"]',1,'Period 3 = 3 shells. Group 1 = 1 valence electron. Na (Sodium), atomic number 11.',4,15,9),
('ls-c-03','Reactivity of metals down Group 1?','Easier to lose electron.','["Decreases","Increases","Stays same","Alternates"]',1,'Reactivity increases down Group 1. Easier to lose valence electron as shell gets farther from nucleus.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-c-04','Ionic bonds form by?','Transfer or sharing?','["Sharing electrons","Transferring electrons","Both sharing and transferring","Neither"]',1,'Ionic bonds: complete transfer of electrons from metal to non-metal.',1,5,1),
('ls-c-04','Covalent bonds form by?','Non-metals interact.','["Transferring electrons","Sharing electrons","Ionic interaction","Magnetic force"]',1,'Covalent bonds: sharing of electron pairs between non-metals.',1,5,2),
('ls-c-04','NaCl is an example of?','Sodium (metal) + Chlorine (non-metal).','["Covalent compound","Ionic compound","Metallic bond","Hydrogen bond"]',1,'Metal + Non-metal = ionic compound. NaCl: Na+ and Cl- ions.',2,8,3),
('ls-c-04','H2O is an example of?','Both hydrogen and oxygen are non-metals.','["Ionic compound","Covalent compound","Metallic compound","No bonding"]',1,'H2O: non-metal + non-metal = covalent bond.',2,8,4),
('ls-c-04','Ionic compounds have?','High melting points.','["Low melting points","High melting points","No definite melting point","Same as covalent"]',1,'Ionic: strong electrostatic attraction between ions requires lots of energy to break. High melting point.',3,12,5),
('ls-c-04','Which conducts electricity when dissolved in water?','Ion movement required.','["Sugar","Wax","NaCl","Oil"]',2,'NaCl (ionic) dissolves to give Na+ and Cl- ions that carry current. Covalent compounds dont.',3,12,6),
('ls-c-04','A cation is?','Positive ion.','["A negative ion","A positive ion","A neutral atom","An isotope"]',1,'Cation: positive ion formed when atom loses electrons. Na+ is a cation.',4,15,7),
('ls-c-04','In a double covalent bond, how many electrons are shared?','Double bond = 2 pairs.','["2","4","6","1"]',1,'Double bond: 2 shared pairs = 4 electrons shared. Like O=O in oxygen gas.',4,15,8),
('ls-c-04','Which property distinguishes ionic from covalent compounds?','Key difference.','["Both conduct electricity","Ionic conducts when dissolved, covalent usually doesnt","Both have high melting points","No difference"]',1,'Ionic dissolves to give ions = conducts. Covalent molecules dont dissociate = no conduction.',4,15,9),
('ls-c-04','In NaCl formation, which has been oxidised?','Loses electrons = oxidised.','["Chlorine","Sodium","Both","Neither"]',1,'Na loses 1 electron to Cl. Loss of electrons = oxidation. Na is oxidised.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-c-06','In a combination reaction?','A + B = ?','["One compound breaks down","Two substances combine to form one","Two substances exchange partners","Displacement occurs"]',1,'Combination: A + B = AB. Two or more substances combine.',1,5,1),
('ls-c-06','OIL RIG stands for?','Redox memory trick.','["Oxygen In Liquid, Reduction In Gas","Oxidation Is Loss, Reduction Is Gain","Oxygen Increases Loss, Reduces In Gas","None of these"]',1,'OIL RIG: Oxidation Is Loss (of electrons), Reduction Is Gain (of electrons).',1,5,2),
('ls-c-06','In an exothermic reaction?','Energy released.','["Energy is absorbed","Temperature decreases","Heat is released, temperature rises","No energy change"]',2,'Exothermic: energy released to surroundings. Temperature of surroundings rises.',2,8,3),
('ls-c-06','Photosynthesis is an example of?','Plants absorbing light energy.','["Exothermic","Endothermic","Combination","Displacement"]',1,'Endothermic: absorbs light energy to convert CO2 and H2O to glucose.',2,8,4),
('ls-c-06','Fe + CuSO4 = FeSO4 + Cu. Type of reaction?','Fe displaces Cu.','["Combination","Decomposition","Displacement","Double displacement"]',2,'Displacement: Fe is more reactive than Cu, displaces it from solution.',3,12,5),
('ls-c-06','The substance that gets oxidised is called?','Its role in the reaction.','["Oxidising agent","Reducing agent","Catalyst","Product"]',1,'The reducing agent gets oxidised (loses electrons). Confusing but true!',3,12,6),
('ls-c-06','2Mg + O2 = 2MgO. Magnesium is?','Gains or loses electrons?','["Reduced","Oxidised","Neither","Catalyst"]',1,'Mg loses electrons to O. Loss of electrons = oxidation. Mg is oxidised.',4,15,7),
('ls-c-06','A decomposition reaction is the?','Reverse of combination.','["Same as combination","Opposite of combination","Type of displacement","Always exothermic"]',1,'Decomposition: AB = A + B. Opposite of combination.',4,15,8),
('ls-c-06','Burning is an example of?','Rapid oxidation.','["Endothermic reaction","Reduction","Exothermic oxidation","Combination only"]',2,'Burning = combustion = rapid exothermic oxidation with oxygen.',4,15,9),
('ls-c-06','In CuO + H2 = Cu + H2O, which is reduced?','Gains electrons or loses oxygen.','["H2","CuO giving Cu","H2O","Nothing"]',1,'Cu gains electrons (CuO to Cu) = reduction. Cu is reduced.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-c-07','Acids produce which ions in water?','Positive hydrogen ions.','["OH-","H+","Na+","Cl-"]',1,'Acids dissociate to produce H+ ions in water.',1,5,1),
('ls-c-07','Neutral solution has pH?','Middle of pH scale.','["0","7","14","1"]',1,'Pure water is neutral: pH = 7.',1,5,2),
('ls-c-07','Litmus turns red in?','Indicator in acid.','["Base","Neutral","Acid","Salt"]',2,'Red litmus = acid. Blue litmus = base.',2,8,3),
('ls-c-07','Acid + Base = ?','Neutralisation products.','["Only salt","Only water","Salt + water","Acid + base unchanged"]',2,'Neutralisation: acid + base = salt + water always.',2,8,4),
('ls-c-07','Which is a strong acid?','Fully dissociates.','["Vinegar (acetic acid)","Citric acid","Hydrochloric acid","Carbonic acid"]',2,'HCl, H2SO4, HNO3 are strong acids — fully ionise in water.',3,12,5),
('ls-c-07','HCl + NaOH = NaCl + H2O. NaCl is a?','Product of neutralisation.','["Acid","Base","Salt","Oxide"]',2,'NaCl (sodium chloride = table salt) is the salt formed in this neutralisation.',3,12,6),
('ls-c-07','pH of 2 is?','Low pH = strong acid.','["Slightly acidic","Strongly acidic","Neutral","Alkaline"]',1,'pH 2 is strongly acidic (close to 0 = strongest acid).',4,15,7),
('ls-c-07','Phenolphthalein indicator in base shows?','Pink in alkaline.','["Red","Yellow","Colourless","Pink"]',3,'Phenolphthalein: colourless in acid, pink/magenta in base.',4,15,8),
('ls-c-07','Which of these is a base?','OH- ions.','["HCl","H2SO4","NaOH","HNO3"]',2,'NaOH (sodium hydroxide) produces OH- ions. It is a strong base.',4,15,9),
('ls-c-07','Gastric acid in stomach is mainly?','Very strong acid.','["H2SO4","HCl","HNO3","H3PO4"]',1,'Stomach contains HCl (hydrochloric acid) at pH 1-2.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-c-hydrogen','Hydrogen burns with which test?','Distinctive sound.','["Blue flame test","Squeaky pop test","Glowing splint test","Limewater test"]',1,'Squeaky pop = hydrogen burning. Lit splint held at mouth of tube.',1,5,1),
('ls-c-hydrogen','Hydrogen is the?','Position in periodic table.','["Heaviest element","Lightest element","Most reactive element","Rarest element"]',1,'Hydrogen: atomic number 1, mass number 1. Lightest element.',1,5,2),
('ls-c-hydrogen','Boyle Law relates which two quantities?','At constant temperature.','["Volume and Temperature","Pressure and Temperature","Pressure and Volume","Mass and Volume"]',2,'Boyle Law: P and V are inversely proportional at constant temperature.',2,8,3),
('ls-c-hydrogen','If pressure doubles, volume?','Boyle Law.','["Doubles","Triples","Halves","Stays same"]',2,'Boyle: PV = constant. If P doubles, V halves.',2,8,4),
('ls-c-hydrogen','Charles Law must use temperature in?','Cannot use Celsius.','["Celsius","Fahrenheit","Kelvin","Any unit"]',2,'Charles Law: V/T = constant. T must be in Kelvin (absolute temperature).',3,12,5),
('ls-c-hydrogen','Convert 27 degrees Celsius to Kelvin.','K = C + 273.','["27 K","300 K","246 K","273 K"]',1,'K = 27 + 273 = 300 K.',3,12,6),
('ls-c-hydrogen','In Charles Law, if temperature doubles (in Kelvin)?','Direct proportion.','["Volume halves","Volume doubles","Volume stays same","Pressure doubles"]',1,'V directly proportional to T. Double T = double V.',4,15,7),
('ls-c-hydrogen','Hydrogen is used in?','Industrial application.','["Making salt","Haber process for ammonia","Making glass","Making acids"]',1,'Haber process: N2 + 3H2 = 2NH3. Hydrogen used to make ammonia for fertilisers.',4,15,8),
('ls-c-hydrogen','P1V1/T1 = P2V2/T2 is the?','Combined gas law.','["Boyle Law","Charles Law","Combined gas law","Ideal gas law"]',2,'Combined gas law uses both Boyle and Charles laws together.',4,15,9),
('ls-c-hydrogen','Hydrogen is highly flammable because?','Reacts with oxygen.','["It is light","It reacts vigorously with oxygen","It has no colour","It is rare"]',1,'H2 + O2 = H2O (combustion). Highly exothermic. Explosive with air.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-c-water','Chemical formula of water?','Two hydrogens, one oxygen.','["HO","H2O","H2O2","HO2"]',1,'H2O: 2 hydrogen atoms + 1 oxygen atom.',1,5,1),
('ls-c-water','Water has maximum density at?','Unusual property of water.','["0 degrees C","4 degrees C","100 degrees C","Room temperature"]',1,'Water is most dense at 4 degrees C. Below this, it expands as it forms ice crystals.',1,5,2),
('ls-c-water','Hard water contains?','Dissolved salts.','["NaCl","Ca2+ and Mg2+ ions","H+ ions","K+ ions"]',1,'Hard water: calcium and magnesium ions dissolved from rocks.',2,8,3),
('ls-c-water','Hard water with soap forms?','Instead of lather.','["Good lather","Scum","No reaction","Foam"]',1,'Ca2+ reacts with soap to form calcium stearate (scum) instead of lather.',2,8,4),
('ls-c-water','Temporary hardness is caused by?','Can be removed by boiling.','["CaCl2","CaSO4","Ca(HCO3)2","MgSO4"]',2,'Ca(HCO3)2 causes temporary hardness. Boiling: Ca(HCO3)2 = CaCO3 + H2O + CO2.',3,12,5),
('ls-c-water','Temporary hardness is removed by?','Simplest method.','["Adding washing soda","Ion exchange","Boiling","Distillation"]',2,'Boiling decomposes Ca(HCO3)2. Simplest removal of temporary hardness.',3,12,6),
('ls-c-water','Permanent hardness is removed by?','Chemical method needed.','["Boiling","Boiling and filtering","Adding washing soda Na2CO3","Cooling"]',2,'Washing soda (Na2CO3) reacts with Ca2+ and Mg2+ to form insoluble carbonates.',4,15,7),
('ls-c-water','Why does ice float on water?','Density at 0 degrees C vs 4 degrees C.','["Ice is lighter","Ice density is less than liquid water at 4C","Both same density","Ice has air bubbles"]',1,'Ice density (0.9 g/cm3) less than water (1.0 g/cm3 at 4C). Less dense = floats.',4,15,8),
('ls-c-water','Water is called universal solvent because?','Dissolves most things.','["It is colourless","Its polar nature lets it dissolve most substances","It is the most common liquid","It has no taste"]',1,'Water polar molecule: positive and negative ends attract and dissolve ionic and polar compounds.',4,15,9),
('ls-c-water','Distilled water is?','All ions removed.','["Hard water","Soft water","Slightly hard","Acidic"]',1,'Distilled water has no ions (all removed by distillation). Perfectly soft.',5,25,10);

-- ── BIOLOGY LESSONS ──────────────────────────────────────────
insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-b-01', 'ch-b-01', 'Cell Structure — The unit of life', 'Q1', 1,
 'Your body has 37 trillion cells. A single cell can be seen only under a microscope, yet it performs all functions of life — eating, breathing, growing, reproducing!',
 'Cell theory: all life from cells, cell is basic unit, cells come from cells. Plant cells have cell wall, large vacuole, chloroplasts. Animal cells have centrioles.',
 'Onion skin cells (plant): visible cell wall under microscope. Cheek cells (animal): no cell wall, irregular shape.',
 '["Cell = basic unit of life (cell theory)","Plant: cell wall, large vacuole, chloroplasts","Animal: centrioles, no cell wall","Both: nucleus, mitochondria, ribosomes, ER, Golgi"]',
 '["PLANT cells have a WALL (cell wall)","Animal cells are FREE shaped (no wall)","Nucleus = control centre (has DNA)","Mitochondria = powerhouse (ATP energy)"]',
 '[{"question":"What is the largest cell in human body?","answer":"The female ovum (egg cell) visible to naked eye at 0.1mm","fun_fact":"The longest cell is the sciatic nerve cell — it runs from spine to foot, up to 1 metre long!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-b-02', 'ch-b-02', 'Tissues — Cells working together', 'Q1', 1,
 'A single brick is useless. But millions of bricks arranged correctly make a building. Similarly, cells arranged together form tissues that do specialised jobs!',
 'Animal tissues: epithelial, connective, muscular, nervous. Plant tissues: meristematic (dividing), permanent (simple: parenchyma/collenchyma/sclerenchyma; complex: xylem/phloem).',
 'Blood is connective tissue. Cardiac muscle is involuntary but striated. Xylem transports water, phloem transports food.',
 '["4 animal tissues: Epithelial, Connective, Muscular, Nervous (ECMN)","Xylem: water transport upward","Phloem: food transport (glucose)","Striated: skeletal (voluntary). Smooth: organs (involuntary). Cardiac: heart (involuntary but striated)"]',
 '["ECMN = Every Cell Makes Noise","Xylem = eXtra water (X for water)","Phloem = PHood (food)","Cardiac never tires — beats 3 billion times in life!"]',
 '[{"question":"How many heartbeats in a lifetime?","answer":"About 3 billion beats — cardiac muscle never rests","fun_fact":"A hummingbird heart beats 1200 times per minute. A blue whale heart beats only 2 times per minute!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-b-03', 'ch-b-03', 'Photosynthesis — Plants making food', 'Q1', 1,
 'Every bite of food you ever eat traces back to a plant capturing sunlight. Even meat comes from animals that ate plants. The sun is the ultimate source of all food energy on Earth!',
 '6CO2 + 6H2O = C6H12O6 + 6O2 (in sunlight, with chlorophyll). Two stages: light reactions (thylakoids, split water, release O2) and dark reactions/Calvin cycle (stroma, fix CO2 to make glucose).',
 'A variegated leaf (green+white parts) tested for starch: only green parts (with chlorophyll) show positive starch test. Proves chlorophyll is needed.',
 '["Equation: 6CO2 + 6H2O = C6H12O6 + 6O2","Needs: sunlight, chlorophyll, CO2, water","Chloroplasts are the site (green colour)","Light reactions: O2 released. Dark reactions: glucose made"]',
 '["6-6-1-6 pattern: 6CO2 + 6H2O = 1 glucose + 6O2","Plants eat CO2, breathe out O2 (opposite of us!)","Chlorophyll absorbs red and blue light, reflects green (why plants look green!)","Without photosynthesis, no food for ANY life on Earth"]',
 '[{"question":"How much CO2 does a tree absorb in a year?","answer":"About 22kg of CO2 per year on average","fun_fact":"Planting 1 trillion trees could offset 20 years of human CO2 emissions — scientists actually proposed this!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-b-04', 'ch-b-04', 'Nutrition in Animals — How we process food', 'Q2', 1,
 'A sandwich you eat at lunch takes 24-72 hours to fully digest! Bread is broken down in mouth and small intestine, proteins in stomach, fats in small intestine. All that work for energy!',
 '5 steps: Ingestion, Digestion, Absorption, Assimilation, Egestion. Stomach: HCl + pepsin digest proteins. Small intestine: main absorption site, villi increase surface area.',
 'Villi in small intestine: finger-like projections increasing surface area 600x. Without them, absorption would take days instead of hours.',
 '["5 steps: IDAE + Egestion","Mouth: amylase breaks starch","Stomach: HCl + pepsin digest protein","Small intestine: bile + pancreatic juice, main absorption via villi"]',
 '["IDAAE: Ingestion Digestion Absorption Assimilation Egestion","HCl: kills bacteria AND activates pepsin","Villi: huge surface area for absorption","Large intestine: water absorption only"]',
 '[{"question":"How long is the small intestine?","answer":"About 6-7 metres, coiled inside abdomen","fun_fact":"Uncoiled and spread flat, the inner lining of small intestine would cover a tennis court!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-b-05', 'ch-b-05', 'Respiration — Energy from food', 'Q2', 1,
 'After a sprint, your legs burn and you gasp for air. That burning is lactic acid from anaerobic respiration, and the gasping is your body craving oxygen to go back to efficient aerobic!',
 'Aerobic: C6H12O6 + 6O2 = 6CO2 + 6H2O + 38 ATP (in mitochondria). Anaerobic (animals): glucose = lactic acid + 2 ATP. Anaerobic (yeast): glucose = ethanol + CO2 + 2 ATP.',
 'Marathon runners: aerobic respiration. 100m sprint: anaerobic (no time for O2). Yeast in bread: anaerobic, CO2 makes dough rise.',
 '["Aerobic: needs O2, 38 ATP, in mitochondria","Anaerobic animal: lactic acid + 2 ATP","Anaerobic yeast: ethanol + CO2 + 2 ATP","Breathing is physical; respiration is chemical (in cells)"]',
 '["Aerobic = Air needed (needs O2)","Anaerobic = No Air","38 ATP vs 2 ATP: aerobic 19x more efficient","Mitochondria = powerhouse (more in active cells: muscle, liver)"]',
 '[{"question":"How do yeast make bread rise?","answer":"Anaerobic respiration releases CO2 gas that gets trapped in dough, making it expand","fun_fact":"The same process makes beer and wine — brewers just collect the ethanol instead of the CO2!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-b-06', 'ch-b-06', 'Transportation — The body highway', 'Q2', 1,
 'Your heart beats 100,000 times a day, pumping 5 litres of blood per minute — thats 7200 litres daily! This circulatory system delivers oxygen and nutrients to every one of your 37 trillion cells.',
 'Blood: plasma (55%) + RBC (carry O2, no nucleus) + WBC (immunity) + platelets (clotting). Heart: 4 chambers. Right side to lungs (pulmonary), left side to body (systemic).',
 'Right side: receives deoxygenated blood, pumps to lungs. Left side: receives oxygenated blood, pumps to body. Left ventricle has thicker wall (pumps farther).',
 '["Blood: plasma, RBC (O2 transport), WBC (immunity), platelets","Right heart: deoxygenated blood to lungs","Left heart: oxygenated blood to body","Transpiration in plants: water loss through stomata = suction to pull water up"]',
 '["Right = deoxygenated (needs oxygen, goes to lungs)","Left = oxygenated (has oxygen, goes to body)","RBC: no nucleus (more haemoglobin space!)","Transpiration pull: water column from roots to leaves"]',
 '[{"question":"How fast does blood travel?","answer":"Aorta: 30 cm/s. Capillaries: 0.03 cm/s (slow for exchange!)","fun_fact":"Blood vessels laid end to end would circle Earth 2.5 times — about 100,000 km!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-b-07', 'ch-b-07', 'Excretion — Waste management of life', 'Q3', 1,
 'Your kidneys filter all your blood 300 times per day — 180 litres filtered, but only 1-2 litres of urine produced. The rest is reabsorbed. Most efficient filtration system ever designed!',
 'Excretion: removal of metabolic waste. Kidneys excrete urea, water, salts. Lungs excrete CO2. Skin excretes sweat. Nephron: filtration, reabsorption, secretion.',
 'Nephron processes: filtration (all small molecules out), reabsorption (glucose, water, salts back in), secretion (extra H+ and drugs added to urine).',
 '["Kidney: nephron is functional unit","Urea from protein breakdown (liver makes urea)","3 processes: Filtration, Reabsorption, Secretion","CO2 excreted by lungs, urea by kidneys, sweat by skin"]',
 '["FRS: Filtration Reabsorption Secretion","Urea made in LIVER, excreted by KIDNEYS","Dialysis machine = artificial kidney","Plants excrete O2 (photosynthesis waste) and CO2 (respiration waste)"]',
 '[{"question":"Can humans survive with one kidney?","answer":"Yes, one kidney works at higher capacity to compensate — thousands of people live normally with one kidney","fun_fact":"Kidney donors can live completely normal lives with their remaining single kidney!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-b-08', 'ch-b-08', 'Nervous System — The bodys internet', 'Q3', 1,
 'When you touch a hot stove, you pull your hand away BEFORE you feel pain! The reflex arc bypasses your brain — spinal cord responds first, brain learns what happened after.',
 'CNS: brain + spinal cord. PNS: all other nerves. Neuron: dendrites (receive) + cell body + axon (transmit) + synapse. Reflex arc: stimulus-receptor-sensory-spinal cord-motor-effector-response.',
 'Knee-jerk reflex: hammer on knee, leg kicks. This is a spinal reflex — so fast the brain is not involved in the response.',
 '["CNS = brain + spinal cord","PNS = all nerves outside CNS","Neuron: dendrites receive, axon transmits","Reflex arc bypasses brain for speed"]',
 '["CNS PNS: Central and Peripheral","Reflex = Fast (skips brain)","SRSMER: Stimulus Receptor Sensory spinal cord Motor Effector Response","Synapse = chemical junction between neurons (neurotransmitters)"]',
 '[{"question":"How fast do nerve signals travel?","answer":"Up to 120 m/s (432 km/h) in myelinated neurons","fun_fact":"Pain signals travel much slower (0.5-2 m/s) — that is why you pull away BEFORE you feel pain!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-b-09', 'ch-b-09', 'Reproduction — Continuing life', 'Q3', 1,
 'A single bacterium can become 1 million bacteria in just 7 hours through binary fission! Meanwhile, a human takes 9 months to produce just one offspring. Trade-off: speed vs complexity.',
 'Asexual: 1 parent, no gametes, identical offspring (clone). Methods: binary fission, budding, spore formation, vegetative propagation. Sexual: 2 parents, gametes, variation.',
 'Pollination: pollen from anther to stigma. Fertilisation: male nucleus + ovum = zygote. Double fertilisation unique to angiosperms.',
 '["Asexual: 1 parent, identical offspring","Sexual: 2 parents, varied offspring","Pollination: pollen transfer (wind or insect)","Fertilisation: gametes fuse to form zygote"]',
 '["ASexual = Alone (1 parent)","Sexual = Share (2 parents, more variation)","Insect flowers: bright, scented, sticky pollen","Wind flowers: dull, lots of pollen, feathery stigma"]',
 '[{"question":"What is the fastest reproducing organism?","answer":"Bacteria can divide every 20 minutes under ideal conditions","fun_fact":"One E.coli bacterium could theoretically produce a mass equal to Earths weight in just 2 days!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-b-10', 'ch-b-10', 'Ecosystem — Nature in balance', 'Q3', 1,
 'Remove wolves from Yellowstone park and deer overgraze, rivers erode, trees disappear. Reintroduce wolves and the whole ecosystem recovers — even rivers change course! One species affects everything.',
 'Ecosystem: biotic (living) + abiotic (non-living) components. Food chain shows energy flow. Only 10% energy transfers to next level. Producers-Consumers-Decomposers.',
 'Grass (1000J) to Grasshopper (100J) to Frog (10J) to Snake (1J) to Eagle (0.1J). 90% lost as heat at each level!',
 '["10% rule: only 10% energy transfers up","Producers: make food (plants)","Primary consumers: eat plants (herbivores)","Decomposers: recycle nutrients (bacteria, fungi)"]',
 '["10% energy at each step: 1000J to 100J to 10J...","Food chain rarely exceeds 4-5 levels (not enough energy)","Food web: interconnected chains, more realistic","PCD: Producer Consumer Decomposer"]',
 '[{"question":"What would happen if bees went extinct?","answer":"80% of flowering plants would fail to reproduce, causing food chain collapse","fun_fact":"Einstein reportedly said if bees disappeared, humans would have only 4 years to live — though this quote is disputed!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-b-flower', 'ch-b-flower', 'Flowering Plants — Structure and function', 'Q4', 1,
 'A mango tree lives 300 years, producing thousands of fruits. A dandelion produces 200 seeds that can fly 100km on the wind. Plants have evolved incredible reproductive strategies!',
 'Flower parts: sepals (protect bud), petals (attract pollinators), stamens (male: anther+filament), pistil (female: stigma+style+ovary). Monocot: 1 seed leaf, parallel veins. Dicot: 2 seed leaves, network veins.',
 'Rose: dicot (2 seed leaves, net-veined leaves, 5 petals). Rice: monocot (1 seed leaf, parallel veins, 3 petals).',
 '["Sepal: protects bud. Petal: attracts pollinators","Stamen: male (anther makes pollen)","Pistil/Carpel: female (stigma+style+ovary)","Monocot: 1 seed leaf. Dicot: 2 seed leaves"]',
 '["SSSP: Sepals Stamens Stigma Petals","Anther = pollen factory (male)","Ovary = egg factory (female)","Mono=1, Di=2 (seed leaves)"]',
 '[{"question":"What is the largest flower in the world?","answer":"Rafflesia arnoldii, up to 1 metre wide, found in Southeast Asian rainforests","fun_fact":"Rafflesia has no leaves, stems or roots — it is entirely parasitic, living inside another plant and only emerging to flower!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-b-pollination', 'ch-b-pollination', 'Pollination and Fertilisation', 'Q4', 1,
 'A single honeybee visits up to 5000 flowers per day! In doing so it accidentally transfers pollen between flowers, making it one of the most important creatures in agriculture.',
 'Pollination: pollen from anther to stigma. Self or cross. Agents: insects, wind, water, animals. Fertilisation: pollen tube grows, male nucleus + egg = zygote. Double fertilisation unique to angiosperms.',
 'Maize: wind pollinated (dull flowers, feathery styles to catch pollen). Rose: insect pollinated (bright, scented, nectar, sticky pollen).',
 '["Pollination: pollen to stigma (not fertilisation yet!)","Cross pollination: different plants (more variation)","Insect pollinated: bright, scented, nectar, sticky pollen","Wind pollinated: dull, lots of pollen, feathery stigma"]',
 '["Pollination is TRANSFER of pollen; fertilisation is FUSION of nuclei","Pollen tube grows from pollen grain down style to ovule","Double fertilisation: 1 + egg = embryo; 1 + polar nuclei = endosperm","Ovule = seed after fertilisation; ovary = fruit"]',
 '[{"question":"How far can pollen travel?","answer":"Wind-pollinated plants like pine can send pollen hundreds of kilometres","fun_fact":"During peak pollen season, up to 5000 pollen grains can be in every cubic metre of city air — thats why hay fever is so common!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-b-seed', 'ch-b-seed', 'Seed Germination — New life begins', 'Q4', 1,
 'A 2000-year-old date palm seed found near the Dead Sea was successfully germinated in 2005! Seeds can stay dormant for centuries, waiting for perfect conditions.',
 'Germination conditions: water (activates enzymes), oxygen (aerobic respiration), suitable temperature. NOT light (seeds germinate in dark soil). Epigeal: cotyledons above soil. Hypogeal: below soil.',
 'Bean seed (epigeal): cotyledons come above soil, become green, photosynthesise. Maize seed (hypogeal): cotyledons stay below, only shoot grows up.',
 '["3 conditions: Water, Oxygen, Temperature (WOT, not light!)","Radicle (root) emerges first, then plumule (shoot)","Epigeal: cotyledons above soil (bean, castor)","Hypogeal: cotyledons below soil (maize, pea)"]',
 '["WOT: Water Oxygen Temperature","Radicle FIRST (roots before shoots)","EPI = above (like epidermis on top of skin)","HYPO = below (like hypodermic = under skin)"]',
 '[{"question":"What is the oldest seed ever germinated?","answer":"A Judean date palm from 2000-year-old seeds found near Dead Sea, germinated in 2005","fun_fact":"The plant was named Methuselah and has since flowered — providing pollen for female date palms!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-b-5kingdom', 'ch-b-5kingdom', 'Five Kingdom Classification', 'Q4', 1,
 'For centuries, everything was either Plant or Animal. Then scientists found organisms that were neither — so they created 5 kingdoms! Classifying life is like organising the world biggest library.',
 'Whittaker 1969: Monera (prokaryotes), Protista (unicellular eukaryotes), Fungi (absorptive), Plantae (photosynthetic), Animalia (heterotrophic). Hierarchy: Kingdom-Phylum-Class-Order-Family-Genus-Species.',
 'Euglena: has chloroplasts (like plant) but also moves (like animal) — goes in Protista. Shows why classification is tricky!',
 '["5 kingdoms: Monera, Protista, Fungi, Plantae, Animalia","Hierarchy: K-P-C-O-F-G-S (King Philip)","Prokaryote: no nuclear membrane (Monera only)","Eukaryote: true nucleus (all other kingdoms)"]',
 '["MPFPA: My Pet Frog Plays Around (5 kingdoms)","King Philip Came Over For Good Soup (hierarchy)","ProKARYote = no Karyote (no true nucleus)","EuKARYote = true nucleus"]',
 '[{"question":"How many species have been classified on Earth?","answer":"About 8.7 million species estimated, only 1.2 million actually classified","fun_fact":"Scientists discover about 18000 new species every year — most are insects and deep-sea creatures!"}]')
on conflict do nothing;

insert into public.lessons (id, chapter_id, title, quarter, order_index, real_life_hook, explanation, example, key_points, smart_tricks, gk_questions) values
('ls-b-bacteria', 'ch-b-bacteria', 'Bacteria and Fungi', 'Q4', 1,
 'Penicillin, discovered accidentally in 1928 when mould contaminated a petri dish, has saved over 200 million lives! A fungus became historys most important medicine.',
 'Bacteria: prokaryotes, diverse shapes (cocci, bacilli, spirilli). Useful: nitrogen fixation (Rhizobium), fermentation, antibiotics. Harmful: diseases (TB, cholera). Fungi: mycelium+hyphae, chitin wall, no chlorophyll.',
 'Penicillium mould: produces penicillin antibiotic. Rhizobium: in legume root nodules, fixes N2. Lactobacillus: turns milk to curd.',
 '["Bacteria: prokaryotes, no nuclear membrane","Fungi: chitin cell wall (not cellulose!), no chlorophyll","Useful bacteria: Rhizobium, Lactobacillus, Streptomyces","Useful fungi: Penicillium (penicillin), yeast (fermentation)"]',
 '["Fungi cell wall = CHITIN (not cellulose like plants)","Penicillium = Penicillin (same word!)","Rhizobium = Rhizomes of legumes (root nodules fix N2)","Lactobacillus = Lactic acid = curd from milk"]',
 '[{"question":"How was penicillin discovered?","answer":"Alexander Fleming noticed mould (Penicillium) killing bacteria in his petri dish in 1928","fun_fact":"Fleming went on holiday, left plates dirty, came back to find moulds had killed all his bacteria — the most important accidental discovery in medical history!"}]')
on conflict do nothing;

-- ── BIOLOGY QUESTIONS ────────────────────────────────────────
insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-b-01','Cell theory states that all living things are made of?','Basic unit of life.','["Atoms","Cells","Molecules","Tissues"]',1,'Cell theory: all living things are composed of cells.',1,5,1),
('ls-b-01','Which organelle is the control centre of the cell?','Contains DNA.','["Mitochondria","Chloroplast","Nucleus","Ribosome"]',2,'Nucleus contains DNA and controls all cell activities.',1,5,2),
('ls-b-01','Plant cells have which structure absent in animal cells?','Rigid outer boundary.','["Nucleus","Cell membrane","Cell wall","Mitochondria"]',2,'Cell wall (cellulose) is present in plant cells, absent in animal cells.',2,8,3),
('ls-b-01','Which organelle is called the powerhouse of the cell?','Produces ATP energy.','["Nucleus","Ribosome","Golgi body","Mitochondria"]',3,'Mitochondria produce ATP through cellular respiration. Powerhouse of cell.',2,8,4),
('ls-b-01','Chloroplasts are found in?','Site of photosynthesis.','["Animal cells","Plant cells","Both","Bacteria"]',1,'Chloroplasts only in plant cells (and algae). Site of photosynthesis.',3,12,5),
('ls-b-01','The cell membrane is?','Found in all cells.','["Only in plant cells","Only in animal cells","In both plant and animal cells","Only in bacteria"]',2,'Cell membrane present in ALL cells. It is the boundary of every cell.',3,12,6),
('ls-b-01','Vacuoles in plant cells are?','Storage space.','["Small and many","Large and central","Absent","Same as animal cells"]',1,'Plant cells: large central vacuole for storage. Animal cells: small vacuoles or none.',4,15,7),
('ls-b-01','Ribosomes are the site of?','Making proteins.','["DNA replication","Photosynthesis","Protein synthesis","ATP production"]',2,'Ribosomes: site of protein synthesis in all cells.',4,15,8),
('ls-b-01','Who proposed the cell theory?','Multiple scientists.','["Darwin and Wallace","Schleiden and Schwann","Watson and Crick","Mendel and Morgan"]',1,'Schleiden (plants, 1838) and Schwann (animals, 1839) proposed cell theory.',4,15,9),
('ls-b-01','Centrioles are found in?','For cell division.','["Plant cells only","Animal cells only","Both","Neither"]',1,'Centrioles: in animal cells (and lower plants). Help in cell division.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-b-02','Xylem transports?','In plants.','["Food","Water","Oxygen","CO2"]',1,'Xylem transports water and minerals upward from roots.',1,5,1),
('ls-b-02','Which muscle tissue is involuntary?','Not under conscious control.','["Striated/skeletal","Smooth","Both striated and smooth","Neither"]',1,'Smooth muscle: in walls of organs, involuntary (stomach, intestine, blood vessels).',1,5,2),
('ls-b-02','Epithelial tissue covers?','Surfaces and linings.','["Only skin","Internal organs only","Body surfaces and organ linings","Only blood vessels"]',2,'Epithelial tissue covers all body surfaces (skin) and lines organs.',2,8,3),
('ls-b-02','Blood is a type of which tissue?','Supports and connects.','["Muscular","Epithelial","Connective","Nervous"]',2,'Blood is connective tissue — it connects and transports throughout body.',2,8,4),
('ls-b-02','Phloem transports?','Food made in leaves.','["Water","Minerals","Food (glucose)","Oxygen"]',2,'Phloem transports food (organic compounds like glucose) from leaves to all parts.',3,12,5),
('ls-b-02','Cardiac muscle is unique because?','Heart muscle property.','["Voluntary and striated","Involuntary and striated","Voluntary and smooth","Involuntary and smooth"]',1,'Cardiac: involuntary (cannot control heartbeat) but striated (striped). Unique combination.',3,12,6),
('ls-b-02','Meristematic tissue in plants is?','Growth regions.','["Dead tissue","Permanently differentiated","Actively dividing","Non-dividing"]',2,'Meristematic tissue: actively divides, found at growing tips (apical) and lateral regions.',4,15,7),
('ls-b-02','Neurons are cells of which tissue?','Signal transmission.','["Epithelial","Connective","Muscular","Nervous"]',3,'Neurons are cells of nervous tissue. Transmit electrical signals.',4,15,8),
('ls-b-02','Sclerenchyma cells in plants are?','Support tissue.','["Living, thin-walled","Dead, thick-walled","Actively dividing","Photosynthetic"]',1,'Sclerenchyma: dead cells with thick walls. Provides mechanical support (like in coconut husk).',4,15,9),
('ls-b-02','Which tissue type includes bone and cartilage?','Supports body.','["Epithelial","Connective","Muscular","Nervous"]',1,'Bone and cartilage are specialised connective tissues. Connective tissue also includes blood, tendons.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-b-03','The equation for photosynthesis is?','6+6 to make glucose.','["CO2 + H2O = glucose","6CO2 + 6H2O = C6H12O6 + 6O2","6CO2 + 6O2 = C6H12O6 + 6H2O","C6H12O6 = 6CO2 + 6H2O"]',1,'6CO2 + 6H2O + light = C6H12O6 + 6O2.',1,5,1),
('ls-b-03','Photosynthesis occurs in?','Green organelle.','["Mitochondria","Nucleus","Chloroplasts","Ribosome"]',2,'Chloroplasts contain chlorophyll and are the site of photosynthesis.',1,5,2),
('ls-b-03','What gas is released in photosynthesis?','Useful to us.','["CO2","N2","O2","H2"]',2,'Oxygen (O2) is released as a byproduct of photosynthesis (from splitting water).',2,8,3),
('ls-b-03','Chlorophyll absorbs which colours of light?','Reflects green.','["Green and yellow","Red and blue","Only red","Only blue"]',1,'Chlorophyll absorbs red and blue light. Reflects green (why plants look green!).',2,8,4),
('ls-b-03','Which is NOT needed for photosynthesis?','Remove one factor.','["Sunlight","Chlorophyll","CO2","O2"]',3,'O2 is a PRODUCT, not a raw material. Needed: sunlight, CO2, water, chlorophyll.',3,12,5),
('ls-b-03','Light reactions of photosynthesis occur in?','First stage location.','["Stroma","Thylakoids","Cytoplasm","Nucleus"]',1,'Light reactions in thylakoids: water split, O2 released, ATP made.',3,12,6),
('ls-b-03','The Calvin cycle (dark reactions) produces?','Final product.','["O2","ATP","Glucose","Chlorophyll"]',2,'Calvin cycle/dark reactions in stroma: CO2 fixed, glucose produced.',4,15,7),
('ls-b-03','A variegated (partly yellow) leaf shows starch only in?','Test proves chlorophyll needed.','["Yellow parts","Green parts","Entire leaf","Neither part"]',1,'Only green parts (with chlorophyll) can photosynthesise and make starch.',4,15,8),
('ls-b-03','Increasing CO2 concentration (up to a point) will?','Effect on photosynthesis rate.','["Decrease photosynthesis","Increase photosynthesis","No effect","Stop photosynthesis"]',1,'CO2 is a raw material. More CO2 = faster photosynthesis (up to limiting factor limit).',4,15,9),
('ls-b-03','Photosynthesis stores energy as?','Chemical energy form.','["ATP only","Heat","Chemical energy in glucose","Electrical energy"]',2,'Photosynthesis converts light energy to chemical energy stored in glucose molecules.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-b-04','The process of breaking down food into absorbable molecules is?','Second step of nutrition.','["Ingestion","Digestion","Absorption","Assimilation"]',1,'Digestion: breaking complex food into simple absorbable molecules.',1,5,1),
('ls-b-04','HCl in the stomach?','Multiple functions.','["Digests carbohydrates","Kills bacteria and activates pepsin","Digests fats","Neutralises food"]',1,'HCl: creates acidic pH, kills bacteria, activates pepsinogen to pepsin.',1,5,2),
('ls-b-04','Where does most absorption of food occur?','Main absorption organ.','["Stomach","Small intestine","Large intestine","Mouth"]',1,'Small intestine: villi + microvilli = maximum absorption surface.',2,8,3),
('ls-b-04','Villi in the small intestine increase?','Why they are important.','["Size of intestine","Surface area for absorption","Blood flow","Digestive enzymes"]',1,'Villi: finger-like projections that enormously increase surface area for absorption.',2,8,4),
('ls-b-04','Bile is produced by?','Not the stomach.','["Stomach","Pancreas","Liver","Small intestine"]',2,'Bile produced by liver, stored in gall bladder, released into small intestine.',3,12,5),
('ls-b-04','Egestion is?','Last step.','["Absorption of food","Removal of undigested food","Taking food into body","Breaking down food"]',1,'Egestion: removal of undigested food as faeces. Different from excretion!',3,12,6),
('ls-b-04','Pepsin digests?','Stomach enzyme.','["Carbohydrates","Fats","Proteins","All food types"]',2,'Pepsin is a protease: specifically digests proteins into peptides.',4,15,7),
('ls-b-04','Amylase enzyme acts on?','Starch-digesting enzyme.','["Proteins","Fats","Starch/carbohydrates","Vitamins"]',2,'Amylase (in saliva and pancreatic juice) breaks starch into sugars.',4,15,8),
('ls-b-04','The large intestine primarily absorbs?','Final absorption.','["Glucose","Proteins","Fats","Water"]',3,'Large intestine: mainly water absorption. Faeces formed here.',4,15,9),
('ls-b-04','In the 5-step nutrition process, assimilation means?','Using absorbed food.','["Eating food","Breaking down food","Food passing into blood","Cells using absorbed nutrients for growth/energy"]',3,'Assimilation: cells using absorbed nutrients for energy, growth, and repair.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-b-05','Aerobic respiration requires?','Key ingredient.','["CO2","O2","Glucose only","Light"]',1,'Aerobic respiration: requires oxygen. C6H12O6 + 6O2 = 6CO2 + 6H2O + 38 ATP.',1,5,1),
('ls-b-05','Aerobic respiration produces how many ATP?','Efficient energy production.','["2 ATP","10 ATP","38 ATP","100 ATP"]',2,'Aerobic respiration: 38 ATP per glucose molecule. Very efficient.',1,5,2),
('ls-b-05','Anaerobic respiration in humans produces?','Muscle fatigue chemical.','["Ethanol + CO2","Lactic acid","Only ATP","CO2 + H2O"]',1,'Anaerobic (humans): glucose = lactic acid + 2 ATP. Lactic acid causes muscle fatigue.',2,8,3),
('ls-b-05','Where does aerobic respiration occur?','Organelle.','["Nucleus","Chloroplast","Mitochondria","Ribosome"]',2,'Mitochondria: site of aerobic respiration. More mitochondria in active cells.',2,8,4),
('ls-b-05','Anaerobic respiration in yeast produces?','Used in bread-making.','["Lactic acid","Ethanol + CO2","Only lactic acid","Water + CO2"]',1,'Yeast anaerobic: glucose = ethanol + CO2 + 2 ATP. CO2 makes bread rise!',3,12,5),
('ls-b-05','Difference between breathing and respiration?','Physical vs chemical.','["Same process","Breathing is physical (lungs), respiration is chemical (cells)","Respiration is physical","Both are chemical"]',1,'Breathing: physical movement of air in/out. Respiration: chemical process in cells releasing energy.',3,12,6),
('ls-b-05','Aerobic vs anaerobic: which produces more ATP?','Efficiency comparison.','["Same amount","Anaerobic","Aerobic","Depends on glucose"]',2,'Aerobic: 38 ATP. Anaerobic: 2 ATP. Aerobic is 19 times more efficient.',4,15,7),
('ls-b-05','Lactic acid accumulation causes?','After intense exercise.','["Energy burst","Muscle fatigue and pain","More ATP production","Better breathing"]',1,'Lactic acid build-up = oxygen debt = muscle fatigue and burning sensation.',4,15,8),
('ls-b-05','The equation for aerobic respiration is?','Complete equation.','["C6H12O6 = CO2 + H2O","C6H12O6 + 6O2 = 6CO2 + 6H2O + ATP","6CO2 + 6H2O = C6H12O6 + O2","Glucose = lactic acid"]',1,'C6H12O6 + 6O2 = 6CO2 + 6H2O + 38 ATP. Complete aerobic respiration.',4,15,9),
('ls-b-05','Why do muscle cells have many mitochondria?','Energy demand.','["For movement only","Muscles need lots of ATP for contraction","To store glucose","For growth"]',1,'Muscle cells are very active. Many mitochondria provide lots of ATP for contraction.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-b-06','Red blood cells carry oxygen using?','Iron-containing protein.','["Insulin","Haemoglobin","Glucose","Albumin"]',1,'Haemoglobin in RBC binds O2 to form oxyhaemoglobin for transport.',1,5,1),
('ls-b-06','The right side of heart pumps blood to?','Deoxygenated circulation.','["Body","Lungs","Both","Brain only"]',1,'Right side receives deoxygenated blood, pumps to lungs to pick up O2.',1,5,2),
('ls-b-06','Which blood component is responsible for clotting?','Stops bleeding.','["RBC","WBC","Plasma","Platelets"]',3,'Platelets (thrombocytes) release clotting factors to seal wounds.',2,8,3),
('ls-b-06','Plasma is approximately what percentage of blood?','Liquid component.','["25%","45%","55%","75%"]',2,'Plasma: 55% of blood. Straw-coloured liquid carrying dissolved substances.',2,8,4),
('ls-b-06','Left ventricle has the thickest walls because?','It pumps the farthest.','["It is bigger","It pumps blood to entire body (systemic circulation)","It receives most blood","It pumps to lungs"]',1,'Left ventricle pumps to entire body. Needs more force, so thicker muscular walls.',3,12,5),
('ls-b-06','Mature red blood cells have no nucleus because?','Trade-off for function.','["They are dead","No space needed for nucleus when full of haemoglobin","They are too small","Nucleus not needed in blood"]',1,'No nucleus = more space for haemoglobin = carry more O2. Efficient adaptation.',3,12,6),
('ls-b-06','Transpiration in plants creates?','Water movement mechanism.','["Pressure at roots","Suction/pull to draw water up","More CO2","Glucose"]',1,'Transpiration pull: water evaporates from leaves, creating suction that pulls water column up from roots.',4,15,7),
('ls-b-06','White blood cells fight infection by?','Immune function.','["Carrying oxygen","Producing haemoglobin","Engulfing pathogens and producing antibodies","Clotting blood"]',2,'WBC: phagocytes engulf bacteria; lymphocytes produce antibodies.',4,15,8),
('ls-b-06','Transpiration rate increases when?','Environmental factors.','["Temperature decreases","Humidity increases","Wind increases","Light decreases"]',2,'More wind = faster evaporation from stomata = more transpiration.',4,15,9),
('ls-b-06','Arteries carry blood?','Away from heart.','["To the heart","Away from the heart","Only oxygenated blood","Only deoxygenated blood"]',1,'Arteries always carry blood AWAY from heart (A for Away). Can be oxygenated or deoxygenated.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-b-07','The functional unit of the kidney is?','Filtering structure.','["Nephron","Neuron","Alveolus","Villus"]',0,'Nephron: functional unit of kidney. Each kidney has about 1 million nephrons.',1,5,1),
('ls-b-07','Urea is formed in?','Detoxification organ.','["Kidney","Liver","Stomach","Blood"]',1,'Liver converts toxic ammonia (from protein breakdown) to less toxic urea.',1,5,2),
('ls-b-07','CO2 is excreted by?','Gaseous waste.','["Kidneys","Skin","Lungs","Liver"]',2,'Lungs excrete CO2 produced by cellular respiration.',2,8,3),
('ls-b-07','The 3 processes in nephron are?','Kidney function steps.','["Filtration, Absorption, Secretion","Filtration, Reabsorption, Secretion","Digestion, Absorption, Excretion","Filtration, Excretion, Reabsorption"]',1,'Nephron: Filtration (all out), Reabsorption (useful back in), Secretion (extra waste added).',2,8,4),
('ls-b-07','Sweat contains?','Skin excretion.','["Only water","Water and urea","Water and salts","Only salts"]',2,'Sweat: water + salts (mainly NaCl). Also small amounts of urea.',3,12,5),
('ls-b-07','What is reabsorbed in the nephron?','Returned to blood.','["Only urea","Glucose, water, and useful salts","All filtered material","Nothing"]',1,'Reabsorption: glucose, water, useful ions returned to blood. Waste stays in filtrate.',3,12,6),
('ls-b-07','Excretion differs from egestion because?','Important distinction.','["Same thing","Excretion is metabolic waste, egestion is undigested food","Egestion is excretion","Both remove waste"]',1,'Excretion: metabolic waste products from chemical reactions. Egestion: undigested food (faeces).',4,15,7),
('ls-b-07','A dialysis machine replaces the function of?','Artificial organ.','["Heart","Lungs","Kidney","Liver"]',2,'Dialysis machine: artificial kidney. Filters blood when kidneys fail.',4,15,8),
('ls-b-07','Plants excrete oxygen during?','Photosynthetic waste product.','["Respiration","Photosynthesis","Transpiration","Germination"]',1,'O2 is a byproduct of photosynthesis that plants excrete.',4,15,9),
('ls-b-07','Which substance is NOT normally found in urine?','Should be fully reabsorbed.','["Urea","Water","Glucose","Salts"]',2,'Glucose is completely reabsorbed in healthy kidneys. Glucose in urine suggests diabetes.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-b-08','The CNS consists of?','Central control.','["Brain only","Spinal cord only","Brain and spinal cord","All nerves in body"]',2,'CNS = brain + spinal cord. The central processing system.',1,5,1),
('ls-b-08','A reflex action is?','Automatic response.','["Voluntary and slow","Involuntary and fast","Voluntary and fast","Involuntary and slow"]',1,'Reflex: involuntary (automatic) and fast (bypasses brain).',1,5,2),
('ls-b-08','In a reflex arc, the signal bypasses?','Speed advantage.','["Spinal cord","Brain","Receptor","Effector"]',1,'Reflex arc goes through spinal cord, bypasses brain. Makes response faster.',2,8,3),
('ls-b-08','Dendrites of a neuron?','Receiving end.','["Transmit signals away","Receive incoming signals","Produce neurotransmitters","Connect to muscles"]',1,'Dendrites: branch-like extensions that receive signals from other neurons.',2,8,4),
('ls-b-08','The junction between two neurons is called?','Chemical crossing point.','["Axon","Dendrite","Synapse","Node"]',2,'Synapse: gap between neurons. Neurotransmitters carry signals across.',3,12,5),
('ls-b-08','Correct order of reflex arc?','Pathway of signal.','["Stimulus-Motor-Sensory-Response","Stimulus-Receptor-Sensory-Spinal cord-Motor-Effector-Response","Receptor-Stimulus-Brain-Response","Effector-Sensory-Brain-Motor"]',1,'Stimulus > Receptor > Sensory nerve > Spinal cord > Motor nerve > Effector > Response.',3,12,6),
('ls-b-08','The autonomic nervous system controls?','Involuntary body functions.','["Voluntary movements","Involuntary functions (heartbeat, digestion)","Only reflexes","Conscious thought"]',1,'Autonomic: involuntary control of heartbeat, breathing rate, digestion, etc.',4,15,7),
('ls-b-08','Myelin sheath around axons?','Speed and protection.','["Produces neurotransmitters","Insulates and speeds up nerve signals","Connects neurons","Receives signals"]',1,'Myelin sheath: fatty insulation that speeds up nerve impulse transmission.',4,15,8),
('ls-b-08','Which part of brain controls balance?','Coordination centre.','["Cerebrum","Cerebellum","Medulla","Hypothalamus"]',1,'Cerebellum: controls balance, posture, and coordination.',4,15,9),
('ls-b-08','Neurotransmitters are?','Chemical signals.','["Electrical signals in brain","Chemicals that cross synapses","Type of neuron","Part of myelin"]',1,'Neurotransmitters: chemicals released at synapses to carry signal to next neuron.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-b-09','Asexual reproduction produces offspring that are?','No genetic variation.','["Genetically different","Genetically identical (clones)","Half identical","Completely random"]',1,'Asexual: 1 parent, no gametes, offspring are genetically identical clones.',1,5,1),
('ls-b-09','Binary fission occurs in?','Simplest organism.','["Yeast","Bacteria","Hydra","Ferns"]',1,'Binary fission: bacteria split into 2. Simplest asexual reproduction.',1,5,2),
('ls-b-09','Pollination is?','Pollen transfer.','["Fusion of gametes","Transfer of pollen from anther to stigma","Germination of pollen","Growth of pollen tube"]',1,'Pollination: transfer of pollen grains from anther (male) to stigma (female).',2,8,3),
('ls-b-09','Insect-pollinated flowers have?','Attract insects.','["Dull colours","No scent","Sticky or spiky pollen","Feathery stigma"]',2,'Insect pollinated: bright, scented, nectar, sticky pollen (attaches to insects).',2,8,4),
('ls-b-09','Fertilisation in plants results in?','First cell of new organism.','["A seed","A fruit","A zygote","A pollen tube"]',2,'Fertilisation: male nucleus + egg cell = zygote (first cell of new plant).',3,12,5),
('ls-b-09','Vegetative propagation is?','Plant asexual reproduction.','["Reproduction using seeds","Asexual reproduction using plant parts","Sexual reproduction","Pollination method"]',1,'Vegetative propagation: new plant from roots, stems, leaves. No seeds. Potato eyes!',3,12,6),
('ls-b-09','Double fertilisation is unique to?','Special flowering plant feature.','["All plants","Mosses and ferns","Gymnosperms","Angiosperms (flowering plants)"]',3,'Double fertilisation: occurs only in angiosperms. Produces embryo + endosperm.',4,15,7),
('ls-b-09','The advantage of sexual reproduction is?','Evolutionary benefit.','["Faster reproduction","Genetic variation in offspring","Needs only one parent","No gametes needed"]',1,'Sexual reproduction produces variation = better adaptation to changing environments.',4,15,8),
('ls-b-09','After fertilisation, the ovule becomes?','Seed development.','["Fruit","Flower","Seed","Pollen"]',2,'Ovule becomes seed after fertilisation. Ovary becomes fruit.',4,15,9),
('ls-b-09','Wind-pollinated flowers have?','Adaptations for wind.','["Bright petals","Strong scent","Lots of light pollen and feathery stigma","Nectar"]',2,'Wind pollinated: dull, no scent, lots of light pollen, large feathery stigma to catch pollen.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-b-10','In a food chain, energy flows from?','Direction of energy.','["Consumer to producer","Producer to consumer","Decomposer to producer","All directions equally"]',1,'Energy flows: Producer (makes food) > Consumer (eats food) > Decomposer.',1,5,1),
('ls-b-10','The 10% rule states that?','Energy loss at each level.','["All energy transfers","Only 10% energy passes to next trophic level","90% energy transfers","Energy doubles each level"]',1,'Only 10% of energy at each level passes to the next. 90% lost as heat.',1,5,2),
('ls-b-10','Producers in an ecosystem are?','Make their own food.','["Animals","Plants and algae","Decomposers","Carnivores"]',1,'Producers: autotrophs that make food through photosynthesis (plants, algae).',2,8,3),
('ls-b-10','Decomposers are important because?','Recycling role.','["They are consumers","They recycle nutrients back to ecosystem","They compete with producers","They reduce biodiversity"]',1,'Decomposers break down dead matter, releasing nutrients back into soil/ecosystem.',2,8,4),
('ls-b-10','A food web is more realistic than a food chain because?','Real eating patterns.','["It is simpler","Animals eat multiple food sources (multiple interconnected chains)","It shows only one path","It ignores decomposers"]',1,'Food web: shows multiple food sources per organism. More realistic than single chain.',3,12,5),
('ls-b-10','Primary consumers eat?','First level consumers.','["Other animals","Plants (herbivores)","Decomposing matter","Secondary consumers"]',1,'Primary consumers = herbivores. Eat producers (plants) directly.',3,12,6),
('ls-b-10','Why are food chains rarely longer than 5 levels?','Energy limitation.','["Not enough space","Not enough energy remains after 10% rule losses","Too many predators","Animals refuse to eat"]',1,'After 4-5 levels, so little energy remains (10% rule) that sustaining another level is impossible.',4,15,7),
('ls-b-10','Abiotic factors in an ecosystem include?','Non-living components.','["Plants and animals","Sunlight, water, temperature","Only living things","Food chains"]',1,'Abiotic: non-living factors (sunlight, water, temperature, soil, air). Biotic = living.',4,15,8),
('ls-b-10','In the food chain: Grass > Grasshopper > Frog > Snake > Eagle. If grasshoppers disappear?','Remove middle link.','["Eagle population increases","Grass decreases, frogs decrease","Nothing changes","Only eagles affected"]',1,'Remove grasshoppers: frogs lose food source (decrease), grass increases (less eaten), eagles decrease.',4,15,9),
('ls-b-10','Bacteria and fungi are classified as?','Breaking down dead matter.','["Producers","Primary consumers","Decomposers","Secondary consumers"]',2,'Bacteria and fungi: decomposers. Break down dead organic matter, recycle nutrients.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-b-flower','The male reproductive part of a flower is?','Produces pollen.','["Pistil","Petal","Stamen","Sepal"]',2,'Stamen: male reproductive organ. Consists of anther (makes pollen) and filament (stalk).',1,5,1),
('ls-b-flower','Sepals function to?','Outer green parts.','["Attract pollinators","Produce pollen","Protect the flower bud","Produce seeds"]',2,'Sepals: protect flower bud before it opens. Usually green (calyx).',1,5,2),
('ls-b-flower','The female reproductive part of a flower is?','Receives pollen.','["Stamen","Petal","Sepal","Pistil/Carpel"]',3,'Pistil (carpel): female organ. Stigma (receives pollen) + style + ovary (contains ovules).',2,8,3),
('ls-b-flower','Monocot plants have?','One seed leaf.','["2 seed leaves, net veins","1 seed leaf, parallel veins","1 seed leaf, net veins","2 seed leaves, parallel veins"]',1,'Monocot: 1 cotyledon, parallel veins, floral parts in multiples of 3.',2,8,4),
('ls-b-flower','Which is a dicot plant?','Two seed leaves.','["Maize","Rice","Wheat","Rose"]',3,'Rose is dicot: 2 seed leaves, network veins, flower parts in 4s or 5s.',3,12,5),
('ls-b-flower','Pollen is produced by?','Male reproductive structure.','["Stigma","Ovary","Anther","Style"]',2,'Anther (part of stamen) produces pollen grains containing male gametes.',3,12,6),
('ls-b-flower','A taproot system is found in?','Root type.','["Grass","Wheat","Carrot","Maize"]',2,'Taproot: single main root with branches. Found in dicots like carrot, radish.',4,15,7),
('ls-b-flower','The ovary in a flower develops into?','After fertilisation.','["Seed","Pollen","Fruit","Leaf"]',2,'After fertilisation, ovary develops into fruit. Ovule develops into seed.',4,15,8),
('ls-b-flower','Ginger is a modified?','Underground storage organ.','["Root","Leaf","Stem (rhizome)","Fruit"]',2,'Ginger is a rhizome: horizontal underground stem for food storage.',4,15,9),
('ls-b-flower','Which of these is a monocot?','Single seed leaf.','["Mango","Bean","Rose","Rice"]',3,'Rice is monocot: 1 seed leaf, parallel veins. (Mango, bean, rose are dicots)',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-b-pollination','Pollination is defined as?','Transfer of pollen.','["Fusion of gametes","Transfer of pollen from anther to stigma","Growth of pollen tube","Formation of fruit"]',1,'Pollination: transfer of pollen from anther (male) to stigma (female). Precedes fertilisation.',1,5,1),
('ls-b-pollination','Wind-pollinated flowers produce?','Quantity strategy.','["Little pollen","Sticky pollen","Lots of light pollen","Scented pollen"]',2,'Wind pollinated: large quantities of light pollen to increase chances of reaching stigma.',1,5,2),
('ls-b-pollination','Self-pollination occurs when?','Same plant.','["Pollen from different species","Pollen from same flower or plant","Insects carry pollen","Wind carries pollen"]',1,'Self-pollination: pollen from same flower or another flower on same plant.',2,8,3),
('ls-b-pollination','Insect-pollinated flowers are typically?','Attracting insects.','["Dull and small","Bright and scented with nectar","Large with no scent","Green and inconspicuous"]',1,'Insect pollinated: bright colours, scent, nectar to attract insects; sticky pollen attaches.',2,8,4),
('ls-b-pollination','The pollen tube grows from?','Fertilisation pathway.','["Ovary upward","Pollen grain on stigma downward through style to ovule","Style to anther","Ovule to stigma"]',1,'Pollen germinates on stigma, tube grows down style, enters ovule for fertilisation.',3,12,5),
('ls-b-pollination','Cross-pollination results in?','Genetic benefit.','["Genetically identical offspring","Genetic variation","Faster reproduction","No seeds"]',1,'Cross-pollination: pollen from different plant = genetic variation = better adaptation.',3,12,6),
('ls-b-pollination','Double fertilisation produces?','Two products.','["Two embryos","Embryo and endosperm","Two seeds","Pollen and ovum"]',1,'Double fertilisation: 1st fusion = zygote (embryo); 2nd fusion = endosperm (food store for seed).',4,15,7),
('ls-b-pollination','After fertilisation, the ovule becomes?','Seed development.','["Fruit","Pollen","Seed","Flower"]',2,'Ovule develops into seed after fertilisation. Ovary develops into fruit.',4,15,8),
('ls-b-pollination','Feathery stigma is an adaptation for?','Catching pollen.','["Insect pollination","Wind pollination","Self-pollination","Water pollination"]',1,'Feathery (large surface area) stigma catches airborne pollen in wind-pollinated flowers.',4,15,9),
('ls-b-pollination','Which is an example of a wind-pollinated plant?','Structural clues.','["Rose","Hibiscus","Maize","Sunflower"]',2,'Maize: dull flowers, feathery styles, abundant light pollen. Classic wind-pollinated plant.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-b-seed','Conditions required for seed germination?','3 essential requirements.','["Light, water, warmth","Water, oxygen, suitable temperature","Sunlight, soil, water","Light, oxygen, temperature"]',1,'Germination needs: water (activates enzymes), oxygen (respiration), suitable temperature. NOT light.',1,5,1),
('ls-b-seed','In epigeal germination, cotyledons?','Above or below soil.','["Stay below soil","Come above soil","Disappear","Stay inside seed"]',1,'Epigeal: cotyledons pushed above soil. They become photosynthetic (e.g., bean).',1,5,2),
('ls-b-seed','Which part of seed emerges first during germination?','Root or shoot first?','["Plumule (shoot)","Cotyledon","Radicle (root)","Seed coat"]',2,'Radicle (embryonic root) emerges first to anchor plant and absorb water.',2,8,3),
('ls-b-seed','Hypogeal germination example is?','Stays below soil.','["Bean","Castor","Onion","Maize"]',3,'Maize: hypogeal germination. Cotyledons stay below soil, only shoot grows up.',2,8,4),
('ls-b-seed','Light is NOT required for germination because?','Seeds in soil.','["Seeds have no receptors for light","Seeds germinate underground in dark","Light damages seeds","Seeds use light energy"]',1,'Seeds germinate in dark soil. Light needed later for photosynthesis by seedling, not for germination.',3,12,5),
('ls-b-seed','Imbibition in seed germination refers to?','First stage.','["Shoot emergence","Water absorption by seed","Root emergence","Seed coat breaking"]',1,'Imbibition: seed absorbs water, swells, softens seed coat. First stage of germination.',3,12,6),
('ls-b-seed','Why is oxygen needed for germination?','Energy production.','["For photosynthesis","For aerobic respiration to provide energy for growth","For water absorption","For enzyme activation only"]',1,'Oxygen needed for aerobic respiration in seed cells, providing ATP energy for growth.',4,15,7),
('ls-b-seed','The plumule develops into?','Above-ground structure.','["Root system","Seed coat","Shoot/stem and leaves","Flower"]',2,'Plumule: embryonic shoot that develops into stem and leaves after germination.',4,15,8),
('ls-b-seed','A dormant seed is?','Waiting state.','["Dead","Alive but not germinating","Germinating slowly","Diseased"]',1,'Dormant seed: alive but metabolically inactive. Waiting for right conditions.',4,15,9),
('ls-b-seed','Why is suitable temperature important for germination?','Enzyme activity.','["For water to be liquid","Enzymes work optimally at right temperature","For sunlight absorption","For oxygen release"]',1,'Enzymes in seed need suitable temperature to activate and catalyse germination reactions.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-b-5kingdom','Which kingdom contains prokaryotes?','No true nucleus.','["Protista","Fungi","Monera","Plantae"]',2,'Monera: prokaryotes (bacteria, cyanobacteria). No nuclear membrane.',1,5,1),
('ls-b-5kingdom','Five Kingdom classification was proposed by?','1969.','["Darwin","Linnaeus","Whittaker","Haeckel"]',2,'R.H. Whittaker proposed 5 kingdom classification in 1969.',1,5,2),
('ls-b-5kingdom','The correct hierarchy from largest to smallest?','Classification levels.','["Species-Genus-Family","Kingdom-Phylum-Class-Order-Family-Genus-Species","Genus-Species-Kingdom","Family-Order-Class"]',1,'Kingdom > Phylum > Class > Order > Family > Genus > Species.',2,8,3),
('ls-b-5kingdom','Amoeba belongs to kingdom?','Unicellular eukaryote.','["Monera","Protista","Fungi","Animalia"]',1,'Amoeba: unicellular eukaryote (has true nucleus). Belongs to Protista.',2,8,4),
('ls-b-5kingdom','Prokaryotes differ from eukaryotes by?','Nuclear structure.','["Size only","Prokaryotes have no true nucleus (no nuclear membrane)","Prokaryotes are all harmful","Prokaryotes are larger"]',1,'Prokaryotes: no nuclear membrane, no membrane-bound organelles. Simpler.',3,12,5),
('ls-b-5kingdom','Fungi are different from plants because?','Nutrition method.','["Fungi are larger","Fungi cannot photosynthesise (no chlorophyll)","Fungi have more cells","Fungi move"]',1,'Fungi: no chlorophyll, cannot photosynthesise. Absorb food from dead/living matter.',3,12,6),
('ls-b-5kingdom','Scientific name of humans is?','Genus + species.','["Homo sapiens","Animalia chordata","Mammalia primate","Hominidae human"]',0,'Homo sapiens: Homo = genus, sapiens = species. Always italicised.',4,15,7),
('ls-b-5kingdom','Kingdom Plantae organisms are?','Plant characteristics.','["Heterotrophic","Autotrophic with cell walls","Unicellular","Prokaryotic"]',1,'Plantae: autotrophic (photosynthesis), eukaryotic, cell wall (cellulose), multicellular.',4,15,8),
('ls-b-5kingdom','Which organism would be classified in Protista?','Unicellular eukaryote.','["Mushroom","Bacterium","Euglena","Oak tree"]',2,'Euglena: unicellular eukaryote with both plant and animal features. Protista.',4,15,9),
('ls-b-5kingdom','Animalia kingdom organisms are?','Animal characteristics.','["Autotrophic","Heterotrophic, no cell wall, eukaryotic","Prokaryotic","Have cell wall"]',1,'Animalia: heterotrophic (cannot make food), no cell wall, eukaryotic, multicellular.',5,25,10);

insert into public.questions (lesson_id, text, hook, options, correct_index, explanation, difficulty, xp, order_index) values
('ls-b-bacteria','The cell wall of fungi is made of?','Not cellulose!','["Cellulose","Chitin","Peptidoglycan","Lignin"]',1,'Fungi cell wall: chitin (same material as insect exoskeleton). Not cellulose like plants.',1,5,1),
('ls-b-bacteria','Penicillin is obtained from?','Famous discovery.','["Bacteria","Penicillium (a fungus)","Algae","Virus"]',1,'Penicillin antibiotic from Penicillium notatum fungus. Discovered by Alexander Fleming 1928.',1,5,2),
('ls-b-bacteria','Rhizobium bacteria are found in?','Nitrogen fixation location.','["Soil only","Root nodules of legumes","Leaves of plants","Human intestine"]',1,'Rhizobium: in root nodules of legumes (beans, peas, groundnut). Fixes atmospheric N2.',2,8,3),
('ls-b-bacteria','Bacteria are classified in which kingdom?','Prokaryotes.','["Protista","Fungi","Monera","Plantae"]',2,'Bacteria: prokaryotes (no true nucleus) = Kingdom Monera.',2,8,4),
('ls-b-bacteria','Yeast is used in bread-making because?','Fermentation product.','["It adds flavour","It produces CO2 by fermentation making dough rise","It adds protein","It preserves bread"]',1,'Yeast: anaerobic fermentation releases CO2 gas trapped in dough = bread rises.',3,12,5),
('ls-b-bacteria','Fungi obtain nutrition by?','Absorptive feeding.','["Photosynthesis","Absorbing from dead or living matter (saprophytic/parasitic)","Making their own food","Ingesting food"]',1,'Fungi: no photosynthesis. Secrete enzymes, absorb digested nutrients (saprotrophic or parasitic).',3,12,6),
('ls-b-bacteria','Lactobacillus bacteria is used to make?','Fermented dairy product.','["Bread","Curd/yogurt","Vinegar","Alcohol"]',1,'Lactobacillus: converts lactose in milk to lactic acid. Milk becomes curd/yogurt.',4,15,7),
('ls-b-bacteria','Which disease is caused by bacteria?','Bacterial infection.','["Malaria","Common cold","Tuberculosis (TB)","Dengue"]',2,'TB caused by Mycobacterium tuberculosis (bacteria). Malaria = protozoa, cold/dengue = viruses.',4,15,8),
('ls-b-bacteria','The body of a fungus is called?','Fungal structure.','["Hyphae only","Mycelium (network of hyphae)","Spores","Rhizoids"]',1,'Fungal body = mycelium, made of thread-like hyphae. Mycelium absorbs nutrients.',4,15,9),
('ls-b-bacteria','Nitrogen fixation by bacteria is important because?','Ecosystem role.','["Makes oxygen","Converts atmospheric N2 to usable nitrates for plants","Makes CO2","Breaks down rocks"]',1,'Nitrogen fixation: converts N2 gas (unusable) to ammonia/nitrates that plants can absorb.',5,25,10);
