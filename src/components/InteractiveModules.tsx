"use client";
import { useState } from "react";

// ─── Types ───────────────────────────────────────────────────────────────────
interface Flashcard { front: string; back: string; }
interface Blank     { sentence: string; answer: string; hint: string; }
interface Mnemonic  { title: string; text: string; }

export interface ModuleData {
  chapterId: string;
  chapterTitle: string;
  color: string;
  emoji: string;
  flashcards: Flashcard[];
  blanks: Blank[];
  mnemonic: Mnemonic;
}

interface Props {
  moduleData: ModuleData;
  onComplete: () => void;          // called when student clicks "Start Quiz →"
  standalone?: boolean;            // true = no "Start Quiz" button (accessed directly)
}

// ─── Maths module content keyed by chapterId ─────────────────────────────────
export const MATHS_MODULES: Record<string, Omit<ModuleData, "chapterId">> = {
  "ch-m-01": {
    chapterTitle: "Number Systems", color: "#1D9E75", emoji: "🔢",
    flashcards: [
      { front: "What is a Rational Number?", back: "Any number written as p/q where p,q are integers and q ≠ 0.\nExamples: ½, -¾, 5 (=5/1)" },
      { front: "What is an Irrational Number?", back: "A number that CANNOT be written as p/q.\nExamples: √2, √3, π\nDecimals never repeat and never end!" },
      { front: "What are Real Numbers?", back: "Rational + Irrational numbers together = Real Numbers (ℝ).\nEvery real number has a unique spot on the number line." },
    ],
    blanks: [
      { sentence: "Numbers like √2 and π are called ______ numbers.", answer: "irrational", hint: "They can't be written as fractions" },
      { sentence: "Rational + Irrational numbers together are called ______ numbers.", answer: "real", hint: "Think: R for ___" },
      { sentence: "In p/q form, q must never equal ______.", answer: "0", hint: "Division by this is undefined" },
    ],
    mnemonic: { title: "R = Repeating → Rational", text: "Rational decimals Repeat or Recur (e.g. 0.333...)\nIrrational decimals Run forever randomly (e.g. 3.14159...)\n\n✅ Repeating → Rational\n✅ Runs forever randomly → iRRational" },
  },
  "ch-m-02": {
    chapterTitle: "Exponents and Powers", color: "#378ADD", emoji: "⚡",
    flashcards: [
      { front: "What does aⁿ mean?", back: "'a' multiplied by itself n times.\na³ = a × a × a\n'a' = BASE, 'n' = EXPONENT" },
      { front: "Zero Exponent Rule?", back: "a⁰ = 1 (for any a ≠ 0)\nEven 100⁰ = 1 and 999⁰ = 1!" },
      { front: "Negative Exponent Rule?", back: "a⁻ⁿ = 1/aⁿ\n2⁻³ = 1/8\nNegative power → flip it (reciprocal)!" },
    ],
    blanks: [
      { sentence: "In 5³, the base is ____ and exponent is ____.", answer: "5, 3", hint: "Base comes first, power is on top" },
      { sentence: "Any number to the power zero equals ______.", answer: "1", hint: "Always the same answer!" },
      { sentence: "2⁻⁴ = 1/______.", answer: "16", hint: "2⁴ = 16, then flip" },
    ],
    mnemonic: { title: "MADS Laws", text: "Multiply  → Add powers     (aᵐ × aⁿ = aᵐ⁺ⁿ)\nDivide    → Subtract powers (aᵐ ÷ aⁿ = aᵐ⁻ⁿ)\nPower²    → Multiply        (aᵐ)ⁿ = aᵐⁿ\n\nMADS = Multiply-Add, Divide-Subtract" },
  },
  "ch-m-03": {
    chapterTitle: "Surds", color: "#BA7517", emoji: "√",
    flashcards: [
      { front: "What is a Surd?", back: "An irrational root that can't simplify to a whole number.\n√2, √3, √5 → surds ✓\n√4 = 2 → NOT a surd (simplifies perfectly!)" },
      { front: "What is the Conjugate of a Surd?", back: "For (a + √b), conjugate = (a − √b)\nMultiplying by conjugate removes the surd:\n(√3+1)(√3−1) = 3−1 = 2" },
      { front: "How to Rationalise the Denominator?", back: "Multiply top & bottom by the surd below:\n1/√3 × √3/√3 = √3/3\nGoal: No surds left in the denominator!" },
    ],
    blanks: [
      { sentence: "√9 is NOT a surd because it equals ______.", answer: "3", hint: "3 × 3 = ?" },
      { sentence: "The conjugate of (√5 + 2) is (√5 ______ 2).", answer: "-", hint: "Flip the sign" },
      { sentence: "To rationalise 1/√7, multiply by ______/______.", answer: "√7, √7", hint: "Same thing top and bottom" },
    ],
    mnemonic: { title: "Surd = Absurd fraction!", text: "A surd is an ABSURD number — it refuses to be rational!\nIf √n doesn't give a clean whole number → SURD.\n\nPerfect squares (1,4,9,16,25,36...) → NOT surds ✓\nAll others → SURDS ✓" },
  },
  "ch-m-04": {
    chapterTitle: "Algebra and Expansions", color: "#D4537E", emoji: "🔡",
    flashcards: [
      { front: "What is (a + b)²?", back: "a² + 2ab + b²\nSquare first + twice middle + square last\n(x+3)² = x² + 6x + 9" },
      { front: "What is (a − b)²?", back: "a² − 2ab + b²\nSame pattern but middle is NEGATIVE\n(x−4)² = x² − 8x + 16" },
      { front: "What is (a+b)(a−b)?", back: "a² − b² (Difference of Squares)\nMiddle terms cancel out!\n(x+5)(x−5) = x² − 25" },
    ],
    blanks: [
      { sentence: "(a + b)² = a² + ______ + b².", answer: "2ab", hint: "Twice the product of both terms" },
      { sentence: "(x+3)(x−3) = x² − ______.", answer: "9", hint: "3² = ?" },
      { sentence: "In (a−b)², the middle term is always ______.", answer: "negative", hint: "The sign changes!" },
    ],
    mnemonic: { title: "FOIL Method", text: "F → First terms multiply\nO → Outer terms multiply\nI → Inner terms multiply\nL → Last terms multiply\n\n(x+2)(x+3)\n= x²+3x+2x+6\n= x²+5x+6" },
  },
  "ch-m-05": {
    chapterTitle: "Factorisation", color: "#7C3AED", emoji: "🧩",
    flashcards: [
      { front: "What is Factorisation?", back: "Breaking an expression into simpler factors.\nIt's the REVERSE of expansion!\n6x²+4x = 2x(3x+2)" },
      { front: "How to factorise a²−b²?", back: "a²−b² = (a+b)(a−b)\nAlways spot 'difference of two squares'!\nx²−16 = (x+4)(x−4)" },
      { front: "How to factorise x²+5x+6?", back: "Find two numbers: ADD to 5, MULTIPLY to 6.\nAnswer: 2 and 3!\nx²+5x+6 = (x+2)(x+3)" },
    ],
    blanks: [
      { sentence: "x² − 25 = (x+5)(x ______ 5).", answer: "-", hint: "Difference of squares" },
      { sentence: "HCF of 6x² and 9x is ______.", answer: "3x", hint: "Common: 3 from 6,9 and x from x²,x" },
      { sentence: "x²+7x+12 = (x+3)(x+______).", answer: "4", hint: "3×?=12 and 3+?=7" },
    ],
    mnemonic: { title: "SUM and PRODUCT trick", text: "For x² + bx + c, find two numbers:\n➕ ADD up to b (middle number)\n✖️ MULTIPLY to c (last number)\n\nExample: x²+5x+6\nNeed: ?+? = 5 and ?×? = 6\nAnswer: 2 and 3 → (x+2)(x+3)" },
  },
  "ch-m-06": {
    chapterTitle: "Linear Equations", color: "#DC2626", emoji: "⚖️",
    flashcards: [
      { front: "What is a Linear Equation?", back: "Highest power of variable = 1\n2x+3=7 is linear ✓\nx²+3=7 is NOT linear (quadratic)" },
      { front: "Golden Rule of Equations", back: "Whatever you do to ONE side, do the SAME to the OTHER.\nLike a weighing scale — keep it balanced always!" },
      { front: "Solve 3x + 5 = 14", back: "Step 1: −5 both sides → 3x = 9\nStep 2: ÷3 both sides → x = 3\nUndo operations in REVERSE order!" },
    ],
    blanks: [
      { sentence: "In a linear equation, the highest power of variable is ______.", answer: "1", hint: "That's what LINEAR means" },
      { sentence: "To solve 2x = 10, divide both sides by ______ to get x = 5.", answer: "2", hint: "Undo the multiplication" },
      { sentence: "If x + 7 = 15, then x = ______.", answer: "8", hint: "Subtract 7 from both sides" },
    ],
    mnemonic: { title: "BALANCE = BALANCE ⚖️", text: "Imagine a weighing scale.\nLeft side must always equal right side.\n\nAdd/subtract/multiply/divide → BOTH sides equally.\nThe scale must NEVER tip!\n\nIsolate x by undoing operations in reverse order." },
  },
  "ch-m-07": {
    chapterTitle: "Ratio and Proportion", color: "#0891B2", emoji: "📊",
    flashcards: [
      { front: "What is a Ratio?", back: "Comparison of two quantities of the same kind.\n3:4 = for every 3 of one, there are 4 of another.\nAlways simplify like fractions!" },
      { front: "What is Proportion?", back: "When two ratios are EQUAL.\na:b = c:d\nCross multiply to verify: a×d = b×c" },
      { front: "Direct vs Inverse Proportion?", back: "Direct: Both increase together (more workers → more work)\nInverse: One increases, other decreases (more speed → less time)" },
    ],
    blanks: [
      { sentence: "In proportion a:b::c:d, product of extremes = product of ______.", answer: "means", hint: "b×c = a×d" },
      { sentence: "If 5 pens cost ₹25, then 8 pens cost ₹______.", answer: "40", hint: "Direct proportion: 25/5 × 8" },
      { sentence: "More speed → less time is an example of ______ proportion.", answer: "inverse", hint: "One up, other down" },
    ],
    mnemonic: { title: "EMPM Rule", text: "a : b :: c : d\n\nExtremes = a and d (OUTER ones)\nMeans    = b and c (MIDDLE ones)\n\nProduct of Extremes = Product of Means\na × d = b × c\n\nEMPM: Extremes Multiply = Product of Means" },
  },
  "ch-m-08": {
    chapterTitle: "Percentage, Profit & Loss", color: "#65A30D", emoji: "💰",
    flashcards: [
      { front: "What is Profit?", back: "SP > CP\nProfit = SP − CP\nProfit% = (Profit/CP) × 100" },
      { front: "What is Loss?", back: "SP < CP\nLoss = CP − SP\nLoss% = (Loss/CP) × 100" },
      { front: "Finding SP from Profit/Loss %", back: "SP = CP × (100 + Profit%)/100\nSP = CP × (100 − Loss%)/100" },
    ],
    blanks: [
      { sentence: "If CP=₹200 and SP=₹240, Profit = ₹______.", answer: "40", hint: "SP − CP" },
      { sentence: "Profit% is always calculated on ______.", answer: "CP", hint: "Cost Price is the base" },
      { sentence: "If CP=₹500 and loss%=10%, SP = ₹______.", answer: "450", hint: "500 × 90/100" },
    ],
    mnemonic: { title: "CP is the BASE, always!", text: "🛒 CP = What you PAID\n🏷️ SP = What you SOLD for\n\nSP > CP → 😊 PROFIT\nSP < CP → 😢 LOSS\n\nPROFIT% = Profit ÷ CP × 100\nLOSS%   = Loss   ÷ CP × 100\n\n(CP is ALWAYS the base for %)" },
  },
  "ch-m-09": {
    chapterTitle: "Simple & Compound Interest", color: "#1D9E75", emoji: "🏦",
    flashcards: [
      { front: "Simple Interest Formula", back: "SI = PRT/100\nP = Principal, R = Rate/year, T = Time(years)\nAmount = P + SI" },
      { front: "Compound Interest Formula", back: "A = P(1 + R/100)ⁿ\nn = number of years\nCI = A − P\nInterest calculated on growing amount!" },
      { front: "SI vs CI difference?", back: "SI: Interest only on Principal (fixed)\nCI: Interest on Principal + previous interest (grows!)\nCI > SI always (after year 1 with same P,R,T)" },
    ],
    blanks: [
      { sentence: "SI = P × R × T divided by ______.", answer: "100", hint: "The formula denominator" },
      { sentence: "In CI, 2nd year interest is on the ______ at end of year 1.", answer: "amount", hint: "Not just principal!" },
      { sentence: "For same P,R,T after 2 years: CI is ______ than SI.", answer: "more", hint: "Interest earns interest!" },
    ],
    mnemonic: { title: "SI stays Simple, CI Compounds!", text: "💵 SI = Same interest every year (flat)\n📈 CI = Interest grows on interest (snowball!)\n\nSI formula: PRT/100\n  → PRincipal × Rate × Time ÷ 100\n\nCI formula: P(1+R/100)ⁿ\n  → P times bracket to the power n" },
  },
  "ch-m-10": {
    chapterTitle: "Statistics — Mean, Median, Mode", color: "#378ADD", emoji: "📈",
    flashcards: [
      { front: "What is Mean?", back: "Mean = Sum of all values ÷ Number of values\nExample: Mean of 2,4,6 = 12/3 = 4\nIt's the AVERAGE!" },
      { front: "What is Median?", back: "The MIDDLE value when sorted in order.\nOdd count → middle value\nEven count → average of two middle values" },
      { front: "What is Mode?", back: "The value that appears MOST OFTEN.\nCan have no mode, one mode, or multiple modes.\nMode of 2,3,3,4,5 = 3" },
    ],
    blanks: [
      { sentence: "Mean of 10, 20, 30 = ______.", answer: "20", hint: "Sum=60, divide by 3" },
      { sentence: "Median of 3, 7, 9, 15 = ______.", answer: "8", hint: "Average of 7 and 9 (even count)" },
      { sentence: "In 4,4,5,6,7,7,7 the mode is ______.", answer: "7", hint: "Which appears most?" },
    ],
    mnemonic: { title: "MMM = Math, Middle, Most!", text: "📊 MEAN   = Math it out (add then divide)\n📍 MEDIAN = Middle of sorted list\n🎯 MODE   = Most frequent value\n\nMemory hook:\nMean   → Calculate (Maths)\nMedian → Position (Middle)\nMode   → Frequency (Most)" },
  },
};


// ─── Physics Modules ─────────────────────────────────────────────────────────
export const PHYSICS_MODULES: Record<string, Omit<ModuleData, "chapterId">> = {
  "ch-p-01": {
    chapterTitle: "Measurement and SI Units", color: "#378ADD", emoji: "📏",
    flashcards: [
      { front: "What are the 7 SI Base Units?", back: "Length → metre (m)\nMass → kilogram (kg)\nTime → second (s)\nTemperature → kelvin (K)\nCurrent → ampere (A)\nAmount → mole (mol)\nLight → candela (cd)" },
      { front: "What is a Scalar quantity?", back: "A quantity with ONLY magnitude, no direction.\nExamples: mass, temperature, speed, time\nYou can add them like normal numbers!" },
      { front: "What is a Vector quantity?", back: "A quantity with BOTH magnitude AND direction.\nExamples: velocity, force, acceleration\n5m North ≠ 5m South — direction matters!" },
    ],
    blanks: [
      { sentence: "The SI unit of mass is the ______.", answer: "kilogram", hint: "kg is its symbol" },
      { sentence: "Speed is a ______ quantity; velocity is a ______ quantity.", answer: "scalar, vector", hint: "One has direction, one doesn't" },
      { sentence: "The SI unit of temperature is ______.", answer: "kelvin", hint: "Not Celsius!" },
    ],
    mnemonic: { title: "7 SI Units: MKTLACM", text: "M → Mass → kilogram\nK → Temperature → Kelvin\nT → Time → second\nL → Length → metre\nA → Current → Ampere\nC → Amount → mole (Candela)\nM → Light → candela\n\nTrick: My Kind Teacher Loves Amazing Cool Moments" },
  },
  "ch-p-02": {
    chapterTitle: "Motion in One Dimension", color: "#7C3AED", emoji: "🏃",
    flashcards: [
      { front: "Distance vs Displacement?", back: "Distance = total path length (scalar)\nDisplacement = shortest path start→end (vector)\n\n4m East then 3m West:\nDistance = 7m, Displacement = 1m East" },
      { front: "3 Equations of Motion?", back: "v = u + at\ns = ut + ½at²\nv² = u² + 2as\n\nu=initial, v=final velocity\na=acceleration, t=time, s=displacement" },
      { front: "Uniform vs Non-uniform motion?", back: "Uniform: Equal distances in equal time\n→ Constant speed, straight line on graph\n\nNon-uniform: Unequal distances\n→ Changing speed, curved line on graph" },
    ],
    blanks: [
      { sentence: "v = u + at is the ______ equation of motion.", answer: "first", hint: "No displacement term" },
      { sentence: "If a car starts from rest, u = ______.", answer: "0", hint: "Rest means not moving" },
      { sentence: "Displacement is ______ while distance is scalar.", answer: "vector", hint: "It has direction" },
    ],
    mnemonic: { title: "SUVAT variables", text: "S → displacement\nU → initial velocity\nV → final velocity\nA → acceleration\nT → time\n\nKnow 3 → find the 4th using the right equation!\nv=u+at (no S), s=ut+½at² (no V), v²=u²+2as (no T)" },
  },
  "ch-p-03": {
    chapterTitle: "Laws of Motion", color: "#DC2626", emoji: "🚀",
    flashcards: [
      { front: "Newton's First Law", back: "Object at rest stays at rest.\nObject in motion stays in motion.\n...unless acted on by external force.\n\nInertia = resistance to change in motion." },
      { front: "Newton's Second Law", back: "F = ma\nForce = Mass × Acceleration\n\nMore mass → more force needed\nMore force → more acceleration" },
      { front: "Newton's Third Law", back: "Every action has equal and opposite reaction.\nForces come in PAIRS always!\n\nRocket pushes gas down → gas pushes rocket up!\nYou push wall → wall pushes you!" },
    ],
    blanks: [
      { sentence: "F = m × ______ is Newton's Second Law.", answer: "a", hint: "Acceleration" },
      { sentence: "Newton's First Law is the Law of ______.", answer: "inertia", hint: "Resistance to change" },
      { sentence: "Force=10N, mass=2kg, acceleration = ______ m/s².", answer: "5", hint: "a = F/m = 10/2" },
    ],
    mnemonic: { title: "Lazy-FMA-Pairs!", text: "Law 1 → LAZY objects (stay as they are)\nLaw 2 → F=MA (Force = Mass × Acceleration)\nLaw 3 → PAIRS (every action has reaction)\n\nL-F-P → Laws 1, 2, 3\nLazy objects, F=ma, Pairs of forces!" },
  },
  "ch-p-04": {
    chapterTitle: "Pressure in Fluids", color: "#0891B2", emoji: "🌊",
    flashcards: [
      { front: "What is Pressure?", back: "P = F/A (Force per unit area)\nUnit: Pascal (Pa) = N/m²\n\nSmaller area → MORE pressure (knife cuts!)\nLarger area → less pressure (snowshoes!)" },
      { front: "Fluid Pressure formula?", back: "P = hρg\nh = depth, ρ = density, g = gravity\n\nDeeper → more pressure\nDenser fluid → more pressure" },
      { front: "Pascal's Law?", back: "Pressure applied to enclosed fluid transmits EQUALLY in all directions.\n\nUsed in: hydraulic brakes, lifts, syringes\nSmall force on small piston → large force on large piston!" },
    ],
    blanks: [
      { sentence: "Pressure = Force divided by ______.", answer: "area", hint: "P = F/A" },
      { sentence: "SI unit of pressure is ______.", answer: "pascal", hint: "Symbol Pa" },
      { sentence: "Fluid pressure = h × ρ × ______.", answer: "g", hint: "Acceleration due to gravity" },
    ],
    mnemonic: { title: "P=F/A — Pointy things prove it!", text: "Nail vs thumb — same force, nail has tiny area!\nSmall A → Big P ✓\nBig A → Small P ✓\n\nFluid: P = hρg\nh=depth, ρ=density, g=gravity\n\nPascal's Law → hydraulic machines\nSmall force on small piston = AMPLIFIED on big piston!" },
  },
  "ch-p-05": {
    chapterTitle: "Work, Energy and Power", color: "#65A30D", emoji: "⚡",
    flashcards: [
      { front: "What is Work?", back: "W = Fs cos θ\nWork = Force × Displacement × cos θ\nUnit: Joule (J)\n\nWork done ONLY when force causes displacement!\nCarrying bag horizontally → no work by gravity" },
      { front: "KE and PE formulas?", back: "KE = ½mv² (kinetic — energy of motion)\nPE = mgh (potential — energy of height)\n\nBoth in Joules\nKE + PE = Total Mechanical Energy (conserved!)" },
      { front: "What is Power?", back: "P = W/t (Work / Time)\nUnit: Watt (W) = J/s\n\n1 horsepower = 746 W\nMore power = same work in LESS time!" },
    ],
    blanks: [
      { sentence: "Work = Force × ______.", answer: "displacement", hint: "W = Fd when angle is 0°" },
      { sentence: "KE = ½ × m × ______.", answer: "v²", hint: "Velocity squared" },
      { sentence: "Power = Work / ______.", answer: "time", hint: "P = W/t" },
    ],
    mnemonic: { title: "WEP — Work Energy Power", text: "W = Fd (Work = force × distance)\nE = ½mv² or mgh (KE or PE)\nP = W/t (Power = work per second)\n\nBulb ratings are POWER (60W, 100W)\nEnergy = Power × Time\nKilowatt-hour (kWh) is energy unit on electricity bill!" },
  },
  "ch-p-06": {
    chapterTitle: "Upthrust and Archimedes", color: "#BA7517", emoji: "🚢",
    flashcards: [
      { front: "Archimedes' Principle?", back: "Body submerged in fluid experiences upward force (upthrust) = weight of fluid displaced.\n\nUpthrust = Vρg\nV=volume submerged, ρ=fluid density, g=gravity" },
      { front: "Law of Flotation?", back: "Floating body displaces fluid equal to its OWN weight.\nWeight of object = Weight of fluid displaced\n\nShip floats — hollow shape displaces more water!" },
      { front: "Relative Density?", back: "RD = Density of substance / Density of water\n\nNo units (it's a ratio)\nRD > 1 → sinks\nRD < 1 → floats" },
    ],
    blanks: [
      { sentence: "Upthrust = weight of fluid ______.", answer: "displaced", hint: "Archimedes' principle" },
      { sentence: "Relative Density has ______ units.", answer: "no", hint: "It's a ratio — units cancel" },
      { sentence: "A body floats when upthrust = its own ______.", answer: "weight", hint: "Law of flotation" },
    ],
    mnemonic: { title: "EUREKA! Displaced = Upthrust", text: "Archimedes in bath → water overflowed → EUREKA!\n\nUpthrust = Weight of displaced fluid\n\nRD < 1 → floats (wood, ice, oil)\nRD > 1 → sinks (iron, stone)\n\nShip trick: hollow = low average density\n→ displaces enough water to equal ship's weight!" },
  },
  "ch-p-07": {
    chapterTitle: "Heat and Temperature", color: "#DC2626", emoji: "🌡️",
    flashcards: [
      { front: "Heat vs Temperature?", back: "Heat = Total thermal energy (depends on mass)\nTemperature = Average KE of particles\n\nBig cup vs small cup of boiling water:\nSame TEMPERATURE, different HEAT content!" },
      { front: "Specific Heat Capacity?", back: "Heat to raise 1kg by 1°C\nQ = mcΔT\nm=mass, c=specific heat capacity, ΔT=temp change\n\nWater: c = 4200 J/kg°C (very high!)" },
      { front: "3 Modes of Heat Transfer?", back: "Conduction: Through solids (particle vibration)\nConvection: Through fluids (hot fluid rises)\nRadiation: No medium needed (vacuum OK!)\n\nSun heats Earth by radiation!" },
    ],
    blanks: [
      { sentence: "Q = m × c × ______ is the heat equation.", answer: "ΔT", hint: "Change in temperature" },
      { sentence: "Heat transfer through fluids is called ______.", answer: "convection", hint: "Hot rises, cold sinks" },
      { sentence: "Heat transfer requiring no medium is ______.", answer: "radiation", hint: "How sun heats Earth" },
    ],
    mnemonic: { title: "CCR — Conduction, Convection, Radiation", text: "C → Conduction (solids, touch needed)\nC → Convection (fluids, currents)\nR → Radiation (no medium, vacuum OK)\n\nCCR = Cold Curry Radiates heat!\n\nQ = mcΔT\nQ = Quick Maths Changes Temperature\n\nWater has HIGH specific heat → takes long to heat/cool\nThat's why coastal areas have mild climate!" },
  },
  "ch-p-08": {
    chapterTitle: "Sound Waves", color: "#7C3AED", emoji: "🔊",
    flashcards: [
      { front: "What type of wave is Sound?", back: "LONGITUDINAL mechanical wave.\nParticles vibrate PARALLEL to wave direction.\nNeeds a medium — NO vacuum travel!\n\nSpeed: Solid > Liquid > Gas" },
      { front: "What is an Echo?", back: "Reflected sound reaching listener ≥0.1s after original.\nMinimum distance = 17m from reflecting surface\n\nUsed in: SONAR, ultrasound, bats!" },
      { front: "Frequency, Amplitude, Pitch?", back: "Frequency = vibrations per second (Hz)\nAmplitude = max displacement = LOUDNESS\nPitch = high/low sound = depends on FREQUENCY\n\nHigh frequency → High pitch (whistle)\nLow frequency → Low pitch (drum)" },
    ],
    blanks: [
      { sentence: "Sound is a ______ wave needing a medium.", answer: "longitudinal", hint: "Particles vibrate parallel to direction" },
      { sentence: "Minimum distance for echo = ______ m.", answer: "17", hint: "340m/s × 0.1s ÷ 2 = 17m" },
      { sentence: "Loudness depends on ______.", answer: "amplitude", hint: "Bigger vibration = louder" },
    ],
    mnemonic: { title: "FAP for sound properties", text: "F → Frequency → Pitch (high/low)\nA → Amplitude → Loudness\nP → Period = 1/Frequency\n\nEcho = 17m minimum\n(speed of sound 340m/s × 0.1s gap ÷ 2)\n\nSound speed order:\nSOLID > LIQUID > GAS\n(Closer particles = faster wave transmission)" },
  },
  "ch-p-09": {
    chapterTitle: "Current Electricity", color: "#1D9E75", emoji: "⚡",
    flashcards: [
      { front: "What is Electric Current?", back: "Rate of flow of charge.\nI = Q/t\nUnit: Ampere (A)\n\nConventional: + to −\nElectrons actually: − to +" },
      { front: "Ohm's Law?", back: "V = IR\nV=Voltage (V), I=Current (A), R=Resistance (Ω)\n\nMore resistance → less current for same voltage" },
      { front: "Series vs Parallel Circuits?", back: "Series: Same current, voltages add\nR_total = R1+R2+R3\n\nParallel: Same voltage, currents add\n1/R = 1/R1+1/R2+1/R3\n\nHome appliances → PARALLEL!" },
    ],
    blanks: [
      { sentence: "V = I × R is ______ Law.", answer: "ohm's", hint: "Named after Georg Ohm" },
      { sentence: "In series circuit, current is ______ throughout.", answer: "same", hint: "Only one path" },
      { sentence: "Unit of resistance is ______.", answer: "ohm", hint: "Symbol Ω" },
    ],
    mnemonic: { title: "VIR Triangle", text: "    [  V  ]\n  [  I  |  R  ]\n\nCover what you want:\n→ V = I × R\n→ I = V ÷ R\n→ R = V ÷ I\n\nSeries: R ADDS up\nParallel: R gets SMALLER\n\nPower: P = VI = I²R = V²/R" },
  },
  "ch-p-10": {
    chapterTitle: "Magnetism", color: "#BA7517", emoji: "🧲",
    flashcards: [
      { front: "Properties of Magnets?", back: "1. Attracts iron, nickel, cobalt\n2. Freely suspended → points N-S\n3. Like poles REPEL, Unlike ATTRACT\n4. Poles always in pairs (no monopole!)" },
      { front: "What is a Magnetic Field?", back: "Region where magnetic force is felt.\nField lines:\n→ Exit North, enter South\n→ Never cross\n→ Closer = stronger field" },
      { front: "Electromagnet vs Permanent Magnet?", back: "Permanent: Always magnetic (bar, horseshoe)\nElectromagnet: Magnetic only when current flows\n\nStronger electromagnet:\n→ More current\n→ More coil turns\n→ Iron core" },
    ],
    blanks: [
      { sentence: "Like poles ______ each other.", answer: "repel", hint: "N-N or S-S push away" },
      { sentence: "Field lines exit from ______ pole.", answer: "north", hint: "N→S outside the magnet" },
      { sentence: "Electromagnet works only when ______ flows.", answer: "current", hint: "Electricity creates magnetism" },
    ],
    mnemonic: { title: "ADR + Field lines EXIT North", text: "Magnet properties:\nA → Attracts iron/nickel/cobalt\nD → Directs N-S (compass)\nR → Repels like poles\n\nField lines EXIT NORTH (North = Exit door!)\n\nElectromagnet stronger with:\nMore Current, More Turns, Iron core\n= CTI (Current, Turns, Iron)" },
  },
};

// ─── Chemistry Modules ───────────────────────────────────────────────────────
export const CHEMISTRY_MODULES: Record<string, Omit<ModuleData, "chapterId">> = {
  "ch-c-lang": {
    chapterTitle: "Language of Chemistry", color: "#BA7517", emoji: "🧪",
    flashcards: [
      { front: "What is a Chemical Symbol?", back: "Shorthand for element (1-2 letters).\nFirst letter ALWAYS capital.\nH=Hydrogen, O=Oxygen\nNa=Sodium (Latin: Natrium)\nFe=Iron (Latin: Ferrum)" },
      { front: "What is a Chemical Formula?", back: "Shows elements and ratio in a compound.\nH₂O → 2H + 1O\nCO₂ → 1C + 2O\nH₂SO₄ → 2H+1S+4O" },
      { front: "What is a Chemical Equation?", back: "Reactants → Products\n2H₂ + O₂ → 2H₂O\n\nMust be BALANCED!\nAtoms same on both sides (conservation of mass)" },
    ],
    blanks: [
      { sentence: "Symbol for Sodium is ______ (from Latin Natrium).", answer: "Na", hint: "Na from Natrium" },
      { sentence: "H₂SO₄ has ______ oxygen atoms.", answer: "4", hint: "Subscript after O" },
      { sentence: "In balanced equation, atoms must be ______ on both sides.", answer: "equal", hint: "Law of conservation of mass" },
    ],
    mnemonic: { title: "Latin element symbols", text: "Na → Natrium (Sodium)\nK  → Kalium (Potassium)\nFe → Ferrum (Iron)\nCu → Cuprum (Copper)\nAu → Aurum (Gold)\nAg → Argentum (Silver)\nPb → Plumbum (Lead)\n\nTrick: Na=salty (NaCl = table salt!)\nFe=rusty (iron rusts!)" },
  },
  "ch-c-01": {
    chapterTitle: "Matter and Its States", color: "#DC2626", emoji: "🧊",
    flashcards: [
      { front: "3 States of Matter?", back: "Solid: Fixed shape+volume, closely packed\nLiquid: No fixed shape, fixed volume\nGas: No fixed shape or volume, far apart\n\nMovement: Solid < Liquid < Gas" },
      { front: "Evaporation vs Boiling?", back: "Evaporation: Surface, any temperature, slow, causes cooling\nBoiling: Bulk, at boiling point, fast\n\nSweat evaporates → body cools!" },
      { front: "What is Brownian Motion?", back: "Random zigzag motion of particles in a fluid.\nProves particles are in constant random motion.\n\nExample: Dust dancing in sunlight beam" },
    ],
    blanks: [
      { sentence: "In a ______, particles are in fixed positions.", answer: "solid", hint: "Can't flow, fixed shape" },
      { sentence: "Evaporation is a ______ phenomenon.", answer: "surface", hint: "Only happens at top layer" },
      { sentence: "Brownian motion proves particles are in constant ______ motion.", answer: "random", hint: "Zigzag, unpredictable" },
    ],
    mnemonic: { title: "SLiG — States of Matter", text: "S → Solid (Strong, fixed)\nLi → Liquid (Loose, flows)\nG → Gas (Gone — spreads everywhere!)\n\nEnergy: Solid < Liquid < Gas\n\nChanges:\nMelting → S to L\nVaporisation/Boiling → L to G\nSublimation → S directly to G (dry ice!)\nFreezing → L to S\nCondensation → G to L" },
  },
  "ch-c-02": {
    chapterTitle: "Atomic Structure", color: "#7C3AED", emoji: "⚛️",
    flashcards: [
      { front: "3 Subatomic particles?", back: "Proton: +1 charge, in nucleus, mass=1u\nNeutron: 0 charge, in nucleus, mass=1u\nElectron: −1 charge, orbits nucleus, mass≈0\n\nAtom neutral: protons = electrons" },
      { front: "Atomic Number and Mass Number?", back: "Atomic Number (Z) = number of protons\nMass Number (A) = protons + neutrons\nNeutrons = A − Z\n\nElement identified by atomic number!" },
      { front: "Electron Shells?", back: "Shell 1: max 2 electrons\nShell 2: max 8 electrons\nShell 3: max 18 electrons\n\nFormula: max = 2n²\n(n = shell number)" },
    ],
    blanks: [
      { sentence: "Atomic number = number of ______ in nucleus.", answer: "protons", hint: "+ve particles" },
      { sentence: "Neutrons = Mass number − ______.", answer: "atomic number", hint: "A − Z" },
      { sentence: "Max electrons in shell 2 = ______.", answer: "8", hint: "2n² where n=2" },
    ],
    mnemonic: { title: "PEN in the nucleus!", text: "P → Proton (+) → nucleus\nE → Electron (−) → orbits outside\nN → Neutron (0) → nucleus\n\nP and N are heavy (in nucleus)\nE is light (almost no mass, orbits)\n\nShell filling order: 2, 8, 8, 18...\nFirst 3 shells: 2 then 8 then 8!\n(After that: 2n² formula applies)" },
  },
  "ch-c-03": {
    chapterTitle: "Periodic Table", color: "#1D9E75", emoji: "📋",
    flashcards: [
      { front: "Periods and Groups?", back: "Periods = horizontal rows (1-7)\nGroups = vertical columns (1-18)\n\nPeriod number = electron shells\nGroup 1 = 1 valence electron (alkali metals)\nGroup 17 = halogens" },
      { front: "Trends across a Period (left→right)?", back: "Atomic size DECREASES\nNuclear charge INCREASES\nMetallic character DECREASES\nNon-metallic character INCREASES" },
      { front: "Trends down a Group (top→bottom)?", back: "Atomic size INCREASES\nMetallic character INCREASES\nReactivity of metals INCREASES\nReactivity of non-metals DECREASES" },
    ],
    blanks: [
      { sentence: "Elements in same ______ have similar properties.", answer: "group", hint: "Vertical column" },
      { sentence: "Atomic size ______ across a period left to right.", answer: "decreases", hint: "More protons pull electrons in" },
      { sentence: "Group 1 elements are ______ metals.", answer: "alkali", hint: "Very reactive with water" },
    ],
    mnemonic: { title: "PERIOD → across, GROUP → down", text: "PERIOD → sentence ends with full stop →\n(goes horizontal, across)\n\nGROUP → friends standing together\n(goes vertical, downward)\n\nAcross period:\nSize↓, Nuclear charge↑, Metal↓, Non-metal↑\n\nDown group:\nSize↑, Metal↑, Metal reactivity↑, Non-metal reactivity↓" },
  },
  "ch-c-04": {
    chapterTitle: "Chemical Bonding", color: "#0891B2", emoji: "🔗",
    flashcards: [
      { front: "What is an Ionic Bond?", back: "TRANSFER of electrons (metal → non-metal)\nMetal loses e⁻ → cation (+)\nNon-metal gains e⁻ → anion (−)\n\nNa + Cl → Na⁺Cl⁻ (table salt!)" },
      { front: "What is a Covalent Bond?", back: "SHARING of electrons between non-metals.\nSingle bond: 1 pair (H-H)\nDouble bond: 2 pairs (O=O)\nTriple bond: 3 pairs (N≡N)" },
      { front: "Ionic vs Covalent properties?", back: "Ionic: High melting point, conducts when dissolved\nCovalent: Low melting point, poor conductor\n\nSalt (ionic) vs Sugar (covalent)\nBoth dissolve, but only salt conducts!" },
    ],
    blanks: [
      { sentence: "Ionic bonds form by ______ of electrons.", answer: "transfer", hint: "One gives, other takes" },
      { sentence: "Covalent bonds form by ______ of electrons.", answer: "sharing", hint: "Both contribute" },
      { sentence: "NaCl is an ______ compound.", answer: "ionic", hint: "Metal + non-metal" },
    ],
    mnemonic: { title: "IONIC = I Own It, COVALENT = Co-own!", text: "IONIC → Transfer (one takes from other)\nLike giving away your lunch — they OWN it!\n\nCOVALENT → Sharing (both keep)\nLike sharing headphones — CO-own the music!\n\nIonic = Metal + Non-metal (NaCl, MgO, CaO)\nCovalent = Non-metal + Non-metal (H₂O, CO₂, NH₃)" },
  },
  "ch-c-06": {
    chapterTitle: "Chemical Reactions", color: "#65A30D", emoji: "🔥",
    flashcards: [
      { front: "Types of Chemical Reactions?", back: "Combination: A+B→AB\nDecomposition: AB→A+B\nDisplacement: A+BC→AC+B\nDouble Displacement: AB+CD→AD+CB\nRedox: Oxidation + Reduction together" },
      { front: "Oxidation and Reduction?", back: "Oxidation = Loss of electrons\nReduction = Gain of electrons\n\nOIL RIG!\nOxidation Is Loss, Reduction Is Gain" },
      { front: "Exothermic vs Endothermic?", back: "Exothermic: Heat RELEASED (temp rises)\nExamples: burning, respiration, neutralisation\n\nEndothermic: Heat ABSORBED (temp falls)\nExamples: photosynthesis, dissolving NH₄NO₃" },
    ],
    blanks: [
      { sentence: "OIL RIG: Oxidation Is ______, Reduction Is ______.", answer: "loss, gain", hint: "Of electrons" },
      { sentence: "A reaction releasing heat is ______.", answer: "exothermic", hint: "EXO = exit, heat exits" },
      { sentence: "In decomposition: one compound breaks into ______.", answer: "two or more", hint: "AB → A + B" },
    ],
    mnemonic: { title: "OIL RIG — Never forget!", text: "O-I-L  R-I-G\nOxidation Is Loss\nReduction Is Gain\n(of electrons)\n\nThe OXIDISED substance → loses e⁻ → is REDUCING agent\nThe REDUCED substance → gains e⁻ → is OXIDISING agent\n(They do the opposite of what they sound like — sneaky!)\n\nExo = heat EXits (HOT)\nEndo = heat ENters (COLD)" },
  },
  "ch-c-07": {
    chapterTitle: "Acids, Bases and Salts", color: "#D4537E", emoji: "⚗️",
    flashcards: [
      { front: "Acids and Bases?", back: "Acid: H⁺ ions, pH < 7\nBase: OH⁻ ions, pH > 7\nNeutral: pH = 7\n\nStrong acids: HCl, H₂SO₄, HNO₃\nStrong bases: NaOH, KOH, Ca(OH)₂" },
      { front: "Neutralisation?", back: "Acid + Base → Salt + Water\nHCl + NaOH → NaCl + H₂O\n\nH⁺ + OH⁻ → H₂O\nAlways exothermic!" },
      { front: "pH and Indicators?", back: "pH 0-6 → Acidic\npH 7 → Neutral\npH 8-14 → Alkaline\n\nLitmus: Red in acid, Blue in base\nPhenolphthalein: Colourless→Pink (acid→base)" },
    ],
    blanks: [
      { sentence: "Acid + Base → Salt + ______.", answer: "water", hint: "Always produced in neutralisation" },
      { sentence: "Neutral solution has pH = ______.", answer: "7", hint: "Pure water" },
      { sentence: "Litmus turns ______ in acid.", answer: "red", hint: "R for Red, R for aRcid... acid!" },
    ],
    mnemonic: { title: "ABSoW + Litmus trick", text: "A + B → S + W\nAcid + Base → Salt + Water\n\nLitmus:\nRed → Acid (R for Red, R for aRcid)\nBlue → Base (B for Blue, B for Base)\n\npH scale:\n0←acid|7=neutral|14←alkali→\nStronger acid = lower pH\nStronger alkali = higher pH" },
  },
  "ch-c-hydrogen": {
    chapterTitle: "Hydrogen and Gas Laws", color: "#378ADD", emoji: "💨",
    flashcards: [
      { front: "Properties of Hydrogen?", back: "Colourless, odourless, tasteless\nLightest element (mass=1)\nLess dense than air\nHighly flammable — squeaky pop test!\nUsed in Haber process (making ammonia)" },
      { front: "Boyle's Law?", back: "At constant temperature:\nP₁V₁ = P₂V₂\n\nMore pressure → less volume\nLess pressure → more volume\n(Inverse relationship)" },
      { front: "Charles' Law?", back: "At constant pressure:\nV₁/T₁ = V₂/T₂ (T in KELVIN!)\n\nMore temperature → more volume\nHot air balloon principle!" },
    ],
    blanks: [
      { sentence: "Hydrogen burns with a ______ pop test.", answer: "squeaky", hint: "Distinctive squeaking sound" },
      { sentence: "Boyle's Law: P₁V₁ = ______.", answer: "P₂V₂", hint: "Product stays constant" },
      { sentence: "Charles' Law temperature must be in ______.", answer: "kelvin", hint: "Add 273 to °C" },
    ],
    mnemonic: { title: "Boyle=PV, Charles=VT", text: "BOYLE → Pressure-Volume (inverse)\nMore P → Less V (squeeze balloon!)\nP₁V₁ = P₂V₂\n\nCHARLES → Volume-Temperature (direct)\nMore T → More V (hot air rises!)\nV₁/T₁ = V₂/T₂\n\nBoyle BOILS under pressure\nCharles is WARM and charming\n\n⚠️ Always use KELVIN for Charles' Law!" },
  },
  "ch-c-water": {
    chapterTitle: "Water", color: "#0891B2", emoji: "💧",
    flashcards: [
      { front: "Properties of Water?", back: "Universal solvent\nMax density at 4°C\nHigh specific heat (4200 J/kg°C)\nBoils at 100°C, Freezes at 0°C\nFormula: H₂O" },
      { front: "Hard vs Soft Water?", back: "Hard: Contains Ca²⁺ and Mg²⁺ ions\n→ Doesn't lather easily\n→ Forms scum with soap\n\nSoft: No Ca/Mg ions\n→ Lathers easily" },
      { front: "Removing Hardness?", back: "Temporary (due to bicarbonates):\n→ Boiling removes it!\n\nPermanent (due to chlorides/sulphates):\n→ Washing soda (Na₂CO₃)\n→ Ion exchange resin\n→ Distillation" },
    ],
    blanks: [
      { sentence: "Water has maximum density at ______ °C.", answer: "4", hint: "Not 0°C — that's freezing point" },
      { sentence: "Hard water contains ______ and magnesium salts.", answer: "calcium", hint: "Ca²⁺ ions" },
      { sentence: "Temporary hardness removed by ______.", answer: "boiling", hint: "Simplest method" },
    ],
    mnemonic: { title: "Hard = Hard to lather!", text: "HARD water → Hard to foam!\nCa²⁺ + Mg²⁺ → soap scum (not bubbles)\n\nTemporary hardness:\nCause: Ca(HCO₃)₂\nFix: BOIL (easy!)\n\nPermanent hardness:\nCause: CaCl₂, CaSO₄\nFix: Washing soda / Ion exchange / Distil\n\nWater density max at 4°C\n(That's why ice floats — less dense than liquid water!)" },
  },
};

// ─── Biology Modules ─────────────────────────────────────────────────────────
export const BIOLOGY_MODULES: Record<string, Omit<ModuleData, "chapterId">> = {
  "ch-b-01": {
    chapterTitle: "Cell Structure", color: "#D4537E", emoji: "🔬",
    flashcards: [
      { front: "Cell Theory?", back: "1. All living things made of cells\n2. Cell = basic unit of life\n3. All cells from pre-existing cells\n\nSchleiden (plants) + Schwann (animals)" },
      { front: "Plant vs Animal Cell?", back: "Plant cell has:\n✅ Cell wall (cellulose)\n✅ Large central vacuole\n✅ Chloroplasts\n\nAnimal cell has:\n✅ Centrioles\n❌ No cell wall\n❌ No chloroplasts" },
      { front: "Function of Nucleus?", back: "Control centre of cell\nContains DNA (genetic info)\nControls all cell activities\nSurrounded by nuclear membrane\nContains nucleolus (makes ribosomes)" },
    ],
    blanks: [
      { sentence: "Plant cell wall is made of ______.", answer: "cellulose", hint: "A carbohydrate polymer" },
      { sentence: "The control centre of the cell is the ______.", answer: "nucleus", hint: "Contains DNA" },
      { sentence: "Chloroplasts are found in ______ cells only.", answer: "plant", hint: "For photosynthesis" },
    ],
    mnemonic: { title: "PLANT has a WALL", text: "P → Plastids (chloroplasts)\nL → Large vacuole\nA → Always has cell wall\nN → Nucleus (same as animal)\nT → Tough cellulose wall\n\nAnimal cells: ANIMALS ARE FREE\n→ No wall, free shape\n→ Has centrioles\n→ Small/no vacuole\n\nBoth have: Nucleus, mitochondria, ribosomes, ER" },
  },
  "ch-b-02": {
    chapterTitle: "Tissues", color: "#1D9E75", emoji: "🧬",
    flashcards: [
      { front: "4 Animal Tissue types?", back: "1. Epithelial: Covers body surfaces\n2. Connective: Supports, connects (blood, bone)\n3. Muscular: Movement\n4. Nervous: Transmits signals\n\nECMN" },
      { front: "3 Muscle tissue types?", back: "Striated (Voluntary): Skeletal, conscious control\nSmooth (Involuntary): Organ walls, automatic\nCardiac: Heart, involuntary but striated\n\nCardiac never tires!" },
      { front: "Plant Transport Tissues?", back: "Xylem: Transports WATER upward\nPhloem: Transports FOOD (glucose)\n\nMemory: X for water (like X marks the spot)\nPh for PHood (food)!" },
    ],
    blanks: [
      { sentence: "Xylem transports ______, phloem transports ______.", answer: "water, food", hint: "X=water, Ph=food" },
      { sentence: "Heart muscle is ______ but ______ in appearance.", answer: "involuntary, striated", hint: "Can't control it, but it looks striped" },
      { sentence: "4 animal tissues: Epithelial, Connective, Muscular, ______.", answer: "nervous", hint: "ECMN" },
    ],
    mnemonic: { title: "ECMN = Every Cell Makes Noise!", text: "E → Epithelial (covers)\nC → Connective (connects)\nM → Muscular (moves)\nN → Nervous (signals)\n\nXylem = eXtra Water (X for water!)\nPhloem = PHood (food transport!)\n\nMuscle memory:\nStriated = Striped = Skeletal (voluntary)\nSmooth = Smooth walls = organs (involuntary)\nCardiac = heart (involuntary but striated)" },
  },
  "ch-b-03": {
    chapterTitle: "Photosynthesis", color: "#65A30D", emoji: "🌿",
    flashcards: [
      { front: "Photosynthesis equation?", back: "6CO₂ + 6H₂O → C₆H₁₂O₆ + 6O₂\n(sunlight + chlorophyll)\n\nCO₂ + Water → Glucose + Oxygen\nLight energy converted to chemical energy!" },
      { front: "Factors affecting Photosynthesis?", back: "Light intensity\nCO₂ concentration\nTemperature (optimal 25-35°C)\nWater availability\nChlorophyll content\n\nAll are limiting factors!" },
      { front: "2 Stages of Photosynthesis?", back: "Light reactions (thylakoids):\n→ Splits water, O₂ released, ATP made\n\nDark reactions/Calvin cycle (stroma):\n→ CO₂ fixed into glucose\n→ Doesn't directly need light" },
    ],
    blanks: [
      { sentence: "Photosynthesis produces ______ and oxygen.", answer: "glucose", hint: "C₆H₁₂O₆" },
      { sentence: "Photosynthesis occurs in the ______.", answer: "chloroplasts", hint: "Green organelle" },
      { sentence: "Raw materials: CO₂ and ______.", answer: "water", hint: "H₂O from soil via roots" },
    ],
    mnemonic: { title: "6-6-6 trick!", text: "6CO₂ + 6H₂O → C₆H₁₂O₆ + 6O₂\n\nNotice: 6, 6 in → 6 out!\n\nStory: 6 CO₂ + 6 H₂O\n→ 1 glucose (C₆H₁₂O₆)\n→ 6 O₂ released\n\nNeeds: SUNLIGHT + CHLOROPHYLL\nHappens in: CHLOROPLASTS\n\nRemember: Plants eat CO₂, breathe out O₂\n(Opposite of animals!)" },
  },
  "ch-b-04": {
    chapterTitle: "Nutrition in Animals", color: "#BA7517", emoji: "🍽️",
    flashcards: [
      { front: "5 steps of Nutrition?", back: "1. Ingestion: Take food in\n2. Digestion: Break it down\n3. Absorption: Into blood\n4. Assimilation: Cells use it\n5. Egestion: Remove waste\n\nIDAE!" },
      { front: "Stomach digestion?", back: "HCl:\n→ Kills bacteria\n→ Acidic pH for pepsin\n→ Activates pepsinogen → pepsin\n\nPepsin: Digests proteins\nMucus: Protects stomach lining" },
      { front: "Small Intestine role?", back: "Main site of digestion AND absorption\nVilli + microvilli = huge surface area\nReceives bile + pancreatic juice\nAbsorbs: glucose, amino acids, fatty acids" },
    ],
    blanks: [
      { sentence: "5 steps: Ingestion, Digestion, Absorption, ______, Egestion.", answer: "assimilation", hint: "Cells actually using nutrients" },
      { sentence: "HCl activates ______ to digest proteins.", answer: "pepsin", hint: "A protease enzyme" },
      { sentence: "Villi increase ______ area in small intestine.", answer: "surface", hint: "More area = more absorption" },
    ],
    mnemonic: { title: "IDAE — 5 steps", text: "I → Ingestion (eat)\nD → Digestion (break down)\nA → Absorption (into blood)\nA → Assimilation (cells use it)\nE → Egestion (remove waste)\n\nI Digest A Amazingly Every day!\n\nDigestion pathway:\nMouth→Oesophagus→Stomach→Small intestine→Large intestine→Rectum" },
  },
  "ch-b-05": {
    chapterTitle: "Respiration", color: "#DC2626", emoji: "💨",
    flashcards: [
      { front: "Aerobic Respiration?", back: "C₆H₁₂O₆ + 6O₂ → 6CO₂ + 6H₂O + 38 ATP\n\nNeeds oxygen\nIn mitochondria\nEfficient — lots of energy!" },
      { front: "Anaerobic Respiration?", back: "Animals: Glucose → Lactic acid + 2 ATP\nYeast: Glucose → Ethanol + CO₂ + 2 ATP\n\nNo oxygen, less energy\nLactic acid = muscle fatigue!" },
      { front: "Breathing vs Respiration?", back: "Breathing: Physical (lungs/diaphragm)\n→ Moves air in/out\n\nRespiration: Chemical (in cells)\n→ Breaks glucose for energy\n→ Every living cell!" },
    ],
    blanks: [
      { sentence: "Aerobic respiration produces ______ ATP.", answer: "38", hint: "Much more than anaerobic" },
      { sentence: "Lactic acid causes muscle ______.", answer: "fatigue", hint: "Why muscles ache after exercise" },
      { sentence: "Respiration occurs in ______.", answer: "mitochondria", hint: "Powerhouse of cell" },
    ],
    mnemonic: { title: "AEROBIC = Air+Efficient, ANAEROBIC = No Air!", text: "AEROBIC: needs Air\n6O₂ in → 38 ATP out (efficient!)\n\nANAEROBIC: no Air\nAnimals → Lactic acid + 2 ATP\nYeast → Ethanol + CO₂ + 2 ATP\n\n38 ATP vs 2 ATP\nAerobic = 19× more efficient!\n\nMitochondria = powerhouse 🔋\n(More mitochondria in muscles and liver!)" },
  },
  "ch-b-06": {
    chapterTitle: "Transportation", color: "#378ADD", emoji: "❤️",
    flashcards: [
      { front: "Blood components?", back: "Plasma (55%): Liquid, dissolves substances\nRBC: Carry O₂ (haemoglobin), no nucleus!\nWBC: Fight infections\nPlatelets: Blood clotting" },
      { front: "How does Heart work?", back: "4 chambers: 2 atria + 2 ventricles\nRight: deoxygenated → lungs\nLeft: oxygenated → body\n\nRight→Lungs→Left→Body\n(Pulmonary→Systemic)" },
      { front: "Transpiration in plants?", back: "Water vapour loss from leaves via stomata\nCreates transpiration pull → water rises!\n\nIncreased by: higher temp, lower humidity, more wind, more light" },
    ],
    blanks: [
      { sentence: "Haemoglobin in RBCs carries ______ around body.", answer: "oxygen", hint: "Makes blood red" },
      { sentence: "Left ventricle pumps blood to the ______ body.", answer: "whole", hint: "Systemic circulation" },
      { sentence: "Water lost from leaves through ______ in transpiration.", answer: "stomata", hint: "Tiny pores on leaf" },
    ],
    mnemonic: { title: "Right→Lungs, Left→Body", text: "RIGHT side = deoxygenated (needs oxygen)\n→ sends to LUNGS to pick up O₂\n\nLEFT side = oxygenated (has oxygen)\n→ sends to whole BODY\n\nRhyme: 'Right is not Right (deoxygenated!)'\n\nRBC = no nucleus (more room for haemoglobin!)\nWBC = has nucleus (needs DNA to fight!)\nPlatelets = tiny fragments (patch up wounds!)" },
  },
  "ch-b-07": {
    chapterTitle: "Excretion", color: "#7C3AED", emoji: "🫁",
    flashcards: [
      { front: "What is Excretion?", back: "Removal of metabolic WASTE products.\n\nCO₂ → via lungs\nUrea → via kidneys\nExcess water/salts → kidneys + skin" },
      { front: "How do Kidneys work?", back: "Nephron = functional unit\n3 steps:\n1. Filtration (blood filtered)\n2. Reabsorption (useful stuff returned)\n3. Secretion (extra waste added)\n\nProduct: Urine" },
      { front: "Plant Excretion?", back: "Plants excrete:\nO₂ (waste from photosynthesis)\nCO₂ (waste from respiration)\nExcess water (transpiration)\n\nSome store waste in falling leaves!" },
    ],
    blanks: [
      { sentence: "Functional unit of kidney is ______.", answer: "nephron", hint: "Tiny filtering tube" },
      { sentence: "Urea comes from breakdown of ______.", answer: "proteins", hint: "Amino acids → ammonia → urea" },
      { sentence: "CO₂ excreted via ______.", answer: "lungs", hint: "We breathe it out" },
    ],
    mnemonic: { title: "FRS — Kidney's 3 steps", text: "F → Filtration (everything filtered out)\nR → Reabsorption (take back glucose, water, salts)\nS → Secretion (add extra H⁺, drugs, waste)\n\nFRS = First Remove (useful), then Secrete!\n\nOrgan-waste pairs:\nLungs → CO₂\nKidneys → Urea + water + salts\nSkin → Sweat (water + salts)\nLiver → Bile (broken RBCs)" },
  },
  "ch-b-08": {
    chapterTitle: "Nervous System", color: "#BA7517", emoji: "🧠",
    flashcards: [
      { front: "CNS vs PNS?", back: "CNS = Brain + Spinal cord\n→ Processes info, coordinates\n\nPNS = All nerves outside CNS\n→ Somatic (voluntary)\n→ Autonomic (involuntary)" },
      { front: "Reflex Action?", back: "Automatic response to stimulus\nBypass brain → FASTER!\n\nReflex arc:\nStimulus→Receptor→Sensory→Spinal cord→Motor→Effector→Response" },
      { front: "Structure of Neuron?", back: "Dendrites: Receive signals\nCell body: Contains nucleus\nAxon: Carries signals away\nSynapse: Gap between neurons\n(Neurotransmitters cross the gap)" },
    ],
    blanks: [
      { sentence: "CNS = brain + ______.", answer: "spinal cord", hint: "Runs down your back" },
      { sentence: "Reflex arc bypasses the ______ for speed.", answer: "brain", hint: "Uses spinal cord instead" },
      { sentence: "Signals pass between neurons at a ______.", answer: "synapse", hint: "The gap/junction" },
    ],
    mnemonic: { title: "Reflex Arc: S-R-S-M-E-R", text: "S → Stimulus\nR → Receptor\nS → Sensory nerve (up to cord)\nM → Motor centre (spinal cord)\nE → Effector nerve (down)\nR → Response\n\nSRS-MER: Stimulus Receptor Sensory - Motor Effector Response\n\nReflex is FAST because it skips the brain!\nBrain gets the message AFTER the response!" },
  },
  "ch-b-09": {
    chapterTitle: "Reproduction", color: "#DC2626", emoji: "🌸",
    flashcards: [
      { front: "Asexual vs Sexual?", back: "Asexual: 1 parent, no gametes, identical offspring\nMethods: Binary fission, budding, spore formation\n\nSexual: 2 parents, gametes fuse, varied offspring\nMore variation → better evolution!" },
      { front: "Pollination?", back: "Pollen transfer from anther → stigma\nSelf: Same plant\nCross: Different plant\n\nInsect flowers: Bright, scented, sticky pollen\nWind flowers: Dull, feathery stigma, lots of pollen" },
      { front: "Fertilisation in plants?", back: "1. Pollen on stigma\n2. Pollen tube grows down style\n3. Male nucleus + egg = ZYGOTE\n4. Ovule → seed, ovary → fruit\n\nDouble fertilisation unique to flowering plants!" },
    ],
    blanks: [
      { sentence: "Asexual reproduction produces genetically ______ offspring.", answer: "identical", hint: "No variation — clones!" },
      { sentence: "Transfer of pollen = ______.", answer: "pollination", hint: "Happens before fertilisation" },
      { sentence: "Fertilisation produces a ______.", answer: "zygote", hint: "First cell of new organism" },
    ],
    mnemonic: { title: "1 parent vs 2 parents!", text: "ASexual = Alone (1 parent)\nSexual = Share (2 parents)\n\nAsexual methods:\nBinary fission (bacteria)\nBudding (yeast, hydra)\nSpore formation (fungi)\nVegetative propagation (plants)\n\nPollination → Fertilisation → Zygote\n\nInsect flowers: Quality strategy (targeted delivery)\nWind flowers: Quantity strategy (spray and pray!)" },
  },
  "ch-b-10": {
    chapterTitle: "Ecosystem", color: "#65A30D", emoji: "🌍",
    flashcards: [
      { front: "What is a Food Chain?", back: "Energy flow: Producer → P.Consumer → S.Consumer → T.Consumer\n\nGrass→Grasshopper→Frog→Snake→Eagle\n\n10% Rule: Only 10% energy passes to next level!" },
      { front: "Food Chain vs Food Web?", back: "Food Chain: Linear, single sequence\nFood Web: Multiple interconnected chains\n\nFood web = more realistic!\nMore connections = more stable ecosystem" },
      { front: "Producers, Consumers, Decomposers?", back: "Producers: Make own food (plants, algae)\nConsumers:\n→ Primary (herbivores)\n→ Secondary (carnivores)\n→ Tertiary\n\nDecomposers: Break dead matter (bacteria, fungi)" },
    ],
    blanks: [
      { sentence: "Only ______% energy transfers to next trophic level.", answer: "10", hint: "90% lost as heat" },
      { sentence: "Plants are ______ as they make their own food.", answer: "producers", hint: "They produce from sunlight" },
      { sentence: "Bacteria and fungi are ______.", answer: "decomposers", hint: "Recycle nutrients" },
    ],
    mnemonic: { title: "10% Rule — Energy Pyramid", text: "Grass=1000J → Grasshopper=100J → Frog=10J → Snake=1J → Eagle=0.1J\n\n90% LOST at each level as heat!\nThat's why food chains rarely exceed 4-5 levels.\n\nProducer→Consumer→Decomposer\nPCD: Plants Cook Dinner then Decompose!\n\nEcosystem = Biotic (living) + Abiotic (non-living) components" },
  },
  "ch-b-flower": {
    chapterTitle: "Flowering Plants", color: "#D4537E", emoji: "🌺",
    flashcards: [
      { front: "Parts of a Flower?", back: "Sepals: Protect bud (calyx)\nPetals: Attract pollinators (corolla)\nStamen: Male (anther+filament)\n→ Anther makes pollen\nPistil: Female (stigma+style+ovary)\n→ Ovary has ovules (future seeds)" },
      { front: "Monocot vs Dicot?", back: "Monocot: 1 seed leaf, parallel veins, parts in 3s\nExamples: Grass, wheat, rice, maize, lily\n\nDicot: 2 seed leaves, network veins, parts in 4s/5s\nExamples: Rose, mango, bean, sunflower" },
      { front: "Root and Stem functions?", back: "Roots: Absorb water+minerals, anchor plant\nTaproot (carrot), Fibrous (grass)\n\nStem: Supports, transports via xylem+phloem\nModified: Potato=tuber, Onion=bulb, Ginger=rhizome" },
    ],
    blanks: [
      { sentence: "Anther produces ______ for reproduction.", answer: "pollen", hint: "Male reproductive cells" },
      { sentence: "Monocots have ______ seed leaf/leaves.", answer: "one", hint: "Mono = one" },
      { sentence: "Female part of flower = ______.", answer: "pistil", hint: "Also called carpel" },
    ],
    mnemonic: { title: "SSSP for flower parts!", text: "S → Sepals (protect bud)\nS → Stamens = male part (anther+filament)\nS → Stigma/Style/ovary = female (pistil)\nP → Petals (attract pollinators)\n\nMono (1) vs Di (2) cotyledon\nMONO rice has parallel lines on grain!\n\nRemember:\nAnther (male) → Pollen production\nOvary (female) → Ovule/seed storage" },
  },
  "ch-b-pollination": {
    chapterTitle: "Pollination and Fertilisation", color: "#1D9E75", emoji: "🐝",
    flashcards: [
      { front: "Insect vs Wind Pollinated?", back: "Insect: Bright, scented, nectar, sticky/spiky pollen\nWind: Dull, no scent, no nectar, feathery stigma, LOTS of pollen\n\nInsect = quality delivery\nWind = mass production" },
      { front: "Fertilisation in plants?", back: "1. Pollen lands on stigma\n2. Pollen tube grows down style\n3. Enters ovule\n4. Male nucleus + egg = zygote\n5. Zygote → embryo → seed\n6. Ovary → fruit" },
      { front: "Double Fertilisation?", back: "Unique to angiosperms (flowering plants)!\n\n1st nucleus + egg → zygote → embryo\n2nd nucleus + polar nuclei → endosperm (food store)\n\nBoth happen simultaneously!" },
    ],
    blanks: [
      { sentence: "Wind-pollinated flowers produce ______ amounts of pollen.", answer: "large", hint: "Most gets wasted" },
      { sentence: "Ovary develops into a ______.", answer: "fruit", hint: "After fertilisation" },
      { sentence: "Double fertilisation unique to ______ plants.", answer: "flowering", hint: "Angiosperms" },
    ],
    mnemonic: { title: "WINDS vs BEES strategies", text: "WIND: Quantity strategy\n→ Millions of pollen (most wasted)\n→ Dull (no need to attract insects)\n→ Feathery stigma (catch drifting pollen)\n\nBEE: Quality strategy\n→ Sticky pollen (attaches to bee)\n→ Nectar bribe (pay for delivery!)\n→ Bright+scented (advertise!)\n\nDouble Fertilisation:\n= embryo (the baby) + endosperm (the lunchbox!)" },
  },
  "ch-b-seed": {
    chapterTitle: "Seed Germination", color: "#65A30D", emoji: "🌱",
    flashcards: [
      { front: "Conditions for Germination?", back: "1. Water (activates enzymes, softens coat)\n2. Oxygen (aerobic respiration = energy)\n3. Suitable temperature (enzymes work)\n\nNOTE: Light NOT needed for germination!\n(Needed after, for seedling growth)" },
      { front: "Epigeal vs Hypogeal?", back: "Epigeal: Cotyledons come ABOVE soil\n→ Photosynthetic seed leaves\nExample: Bean, castor, onion\n\nHypogeal: Cotyledons stay BELOW soil\n→ Only shoot grows up\nExample: Maize, pea, groundnut" },
      { front: "Stages of Germination?", back: "1. Imbibition: Seed absorbs water, swells\n2. Enzymes activated: food broken down\n3. Radicle emerges (root first!)\n4. Plumule emerges (shoot)\n5. Seedling independent (photosynthesis)" },
    ],
    blanks: [
      { sentence: "3 conditions: water, oxygen, suitable ______.", answer: "temperature", hint: "For enzymes" },
      { sentence: "Epigeal: cotyledons come ______ soil.", answer: "above", hint: "EPI = above" },
      { sentence: "______ emerges first during germination.", answer: "radicle", hint: "Root before shoot" },
    ],
    mnemonic: { title: "WOT does a seed need?", text: "W → Water\nO → Oxygen\nT → Temperature\n\nWOT! (Not light — seeds grow in dark soil!)\n\nEpigeal vs Hypogeal:\nEPI = up (EPIdermis is on top of skin)\nHYPO = below (HYPOdermic = under skin)\n\nGermination order:\nWater in → Radicle out (root first!)\n→ Plumule out (shoot second!)\n→ Seedling grows leaves → photosynthesis begins!" },
  },
  "ch-b-5kingdom": {
    chapterTitle: "Five Kingdom Classification", color: "#7C3AED", emoji: "🌳",
    flashcards: [
      { front: "5 Kingdoms?", back: "1. Monera: Prokaryotes (bacteria, blue-green algae)\n2. Protista: Unicellular eukaryotes (amoeba)\n3. Fungi: Absorptive nutrition (mushroom, yeast)\n4. Plantae: Photosynthetic, cell wall\n5. Animalia: Heterotrophic, no cell wall\n\nProposed by Whittaker (1969)" },
      { front: "Classification Hierarchy?", back: "Kingdom→Phylum→Class→Order→Family→Genus→Species\n\nKing Philip Came Over For Good Soup!\n\nHumans: Animalia→Chordata→Mammalia→Primates→Hominidae→Homo→sapiens" },
      { front: "Prokaryote vs Eukaryote?", back: "Prokaryote (Monera):\n→ No nuclear membrane\n→ No membrane-bound organelles\n→ Circular DNA\n→ Smaller, simpler\n\nEukaryote (all others):\n→ True nucleus\n→ Membrane-bound organelles" },
    ],
    blanks: [
      { sentence: "Bacteria belong to kingdom ______.", answer: "monera", hint: "Prokaryotes" },
      { sentence: "Hierarchy: Kingdom, Phylum, Class, ______, Family, Genus, Species.", answer: "order", hint: "King Philip Came OVER..." },
      { sentence: "Prokaryotes have no ______ membrane.", answer: "nuclear", hint: "No true nucleus" },
    ],
    mnemonic: { title: "King Philip Came Over For Good Soup!", text: "K → Kingdom\nP → Phylum\nC → Class\nO → Order\nF → Family\nG → Genus\nS → Species\n\n5 Kingdoms: MPFPA\nMy Pet Frog Plays Around!\nM→Monera, P→Protista, F→Fungi, P→Plantae, A→Animalia\n\nProKARYote = no Karyote (karyote=nucleus)\nEuKARYote = true Karyote (true nucleus)" },
  },
  "ch-b-bacteria": {
    chapterTitle: "Bacteria and Fungi", color: "#BA7517", emoji: "🦠",
    flashcards: [
      { front: "Useful vs Harmful Bacteria?", back: "Useful:\n→ Nitrogen fixation (Rhizobium)\n→ Curd, cheese, vinegar\n→ Decomposers\n→ Antibiotics (Streptomyces)\n\nHarmful:\n→ TB, cholera, typhoid, pneumonia\n→ Food spoilage" },
      { front: "Fungi structure?", back: "Body = mycelium (made of hyphae)\nCell wall of CHITIN (not cellulose!)\nNo chlorophyll\nNutrition: Saprophytic or Parasitic\n\nExamples: Mushroom, Penicillium, Rhizopus, yeast" },
      { front: "Useful vs Harmful Fungi?", back: "Useful:\n→ Penicillin (from Penicillium)\n→ Yeast (bread, beer, wine)\n→ Edible mushrooms\n→ Decomposers\n\nHarmful:\n→ Ringworm, athlete's foot\n→ Crop diseases (wheat rust)\n→ Food spoilage" },
    ],
    blanks: [
      { sentence: "Fungi cell wall made of ______.", answer: "chitin", hint: "Same as insect exoskeleton!" },
      { sentence: "Penicillin from fungus ______.", answer: "penicillium", hint: "Named after it!" },
      { sentence: "Rhizobium fixes ______ for plants.", answer: "nitrogen", hint: "From atmosphere into soil" },
    ],
    mnemonic: { title: "Fungi ≠ Plants (no chlorophyll!)", text: "Fungi facts:\n❌ No chlorophyll (can't photosynthesise)\n❌ No cellulose wall (CHITIN instead!)\n✅ Absorb food from dead/living things\n✅ Reproduce by spores\n\nFungi friends:\nPenicillium → Penicillin (saves lives!)\nYeast → Fermentation (bread, beer!)\nMushroom → Edible, decomposer\n\nBacteria friends:\nRhizobium → N₂ fixation in legume roots\nLactobacillus → milk → curd" },
  },
};

// ─── Combined ALL_MODULES lookup ─────────────────────────────────────────────
export const ALL_MODULES: Record<string, Omit<ModuleData, "chapterId">> = {
  ...MATHS_MODULES,
  ...PHYSICS_MODULES,
  ...CHEMISTRY_MODULES,
  ...BIOLOGY_MODULES,
};

// ─── Main Component ───────────────────────────────────────────────────────────
type TabType = "flashcard" | "blanks" | "mnemonic";

export default function InteractiveModules({ moduleData, onComplete, standalone = false }: Props) {
  const [activeTab, setActiveTab] = useState<TabType>("flashcard");
  const [flipped, setFlipped]     = useState<number | null>(null);
  const [answers, setAnswers]     = useState<Record<number, string>>({});
  const [checked, setChecked]     = useState<Record<number, boolean>>({});
  const [revealed, setRevealed]   = useState<Record<number, boolean>>({});
  const [allDone, setAllDone]     = useState(false);

  const { color, emoji, chapterTitle, flashcards, blanks, mnemonic } = moduleData;

  const isCorrect = (idx: number) => {
    const user    = (answers[idx] || "").trim().toLowerCase();
    const correct = blanks[idx].answer.toLowerCase();
    return user === correct || correct.split("/").map(s => s.trim()).includes(user);
  };

  const tabLabels: Record<TabType, string> = {
    flashcard: "🃏 Flashcards",
    blanks:    "✏️ Fill Blanks",
    mnemonic:  "🧠 Memory Aid",
  };

  const tabs: TabType[] = ["flashcard", "blanks", "mnemonic"];

  return (
    <div style={{ fontFamily: "'Nunito', sans-serif", minHeight: "100vh", background: "#f0f4ff", paddingBottom: 100 }}>
      <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800;900&family=Baloo+2:wght@700;800&display=swap" rel="stylesheet" />

      {/* Chapter Banner */}
      <div style={{ background: color, padding: "20px 16px 24px", color: "#fff" }}>
        <div style={{ fontSize: 38 }}>{emoji}</div>
        <div style={{ fontFamily: "'Baloo 2',cursive", fontSize: 22, fontWeight: 800, marginTop: 4 }}>{chapterTitle}</div>
        <div style={{ fontSize: 13, opacity: 0.9, marginTop: 2 }}>Practice before your quiz 🎯</div>
      </div>

      {/* Progress chips */}
      <div style={{ display: "flex", gap: 8, padding: "12px 16px 0" }}>
        {tabs.map((t, i) => (
          <div key={t} style={{
            flex: 1, textAlign: "center", padding: "6px 4px",
            borderRadius: 8,
            background: activeTab === t ? color : "#e2e8f0",
            color: activeTab === t ? "#fff" : "#718096",
            fontWeight: 700, fontSize: 11,
            cursor: "pointer",
            transition: "all 0.2s",
          }} onClick={() => setActiveTab(t)}>
            {tabLabels[t]}
          </div>
        ))}
      </div>

      <div style={{ padding: "14px 16px" }}>

        {/* ── FLASHCARDS ── */}
        {activeTab === "flashcard" && (
          <div>
            <p style={{ textAlign: "center", fontSize: 13, color: "#718096", fontWeight: 600, margin: "0 0 12px" }}>
              👆 Tap a card to flip it!
            </p>
            <div style={{ display: "flex", flexDirection: "column", gap: 14 }}>
              {flashcards.map((card, i) => (
                <div key={i} onClick={() => setFlipped(flipped === i ? null : i)}
                  style={{
                    background: flipped === i ? color : "#fff",
                    borderRadius: 16, padding: 20, cursor: "pointer",
                    boxShadow: flipped === i ? `0 8px 24px ${color}44` : "0 2px 8px rgba(0,0,0,0.08)",
                    border: `2px solid ${flipped === i ? color : "#e2e8f0"}`,
                    transition: "all 0.25s",
                  }}>
                  <div style={{ display: "flex", justifyContent: "space-between", alignItems: "flex-start" }}>
                    <div style={{ fontWeight: 800, fontSize: 15, color: flipped === i ? "#fff" : "#1a1a2e", lineHeight: 1.5, flex: 1, whiteSpace: "pre-line" }}>
                      {flipped === i ? `💡 ${card.back}` : `❓ ${card.front}`}
                    </div>
                    <div style={{ fontSize: 20, marginLeft: 8 }}>{flipped === i ? "🔄" : "👆"}</div>
                  </div>
                  {flipped !== i && <div style={{ marginTop: 8, fontSize: 12, color: "#a0aec0", fontWeight: 600 }}>Tap to reveal answer</div>}
                </div>
              ))}
            </div>
            <button onClick={() => setActiveTab("blanks")}
              style={{ marginTop: 20, width: "100%", padding: "14px", borderRadius: 50, border: "none", background: color, color: "#fff", fontFamily: "'Nunito',sans-serif", fontWeight: 800, fontSize: 15, cursor: "pointer" }}>
              Next: Fill in the Blanks ✏️
            </button>
          </div>
        )}

        {/* ── FILL IN THE BLANKS ── */}
        {activeTab === "blanks" && (
          <div>
            <p style={{ textAlign: "center", fontSize: 13, color: "#718096", fontWeight: 600, margin: "0 0 12px" }}>
              ✏️ Type your answer and check!
            </p>
            <div style={{ display: "flex", flexDirection: "column", gap: 16 }}>
              {blanks.map((blank, i) => {
                const ok   = checked[i] && isCorrect(i);
                const fail = checked[i] && !isCorrect(i);
                return (
                  <div key={i} style={{
                    background: "#fff", borderRadius: 16, padding: 18,
                    boxShadow: "0 2px 8px rgba(0,0,0,0.08)",
                    border: `2px solid ${ok ? "#48BB78" : fail ? "#FC8181" : "#e2e8f0"}`,
                  }}>
                    <div style={{ fontWeight: 700, fontSize: 15, color: "#1a1a2e", lineHeight: 1.7, marginBottom: 12 }}>
                      {blank.sentence.split("______").map((part, pi, arr) => (
                        <span key={pi}>
                          {part}
                          {pi < arr.length - 1 && (
                            <span style={{ display: "inline-block", borderBottom: `2px solid ${color}`, minWidth: 80, padding: "0 4px" }}>
                              <input
                                value={answers[i] || ""}
                                onChange={e => { setAnswers(p => ({ ...p, [i]: e.target.value })); setChecked(p => ({ ...p, [i]: false })); }}
                                placeholder="..."
                                style={{ border: "none", outline: "none", background: "transparent", fontFamily: "'Nunito',sans-serif", fontWeight: 700, fontSize: 15, color, width: 90 }}
                              />
                            </span>
                          )}
                        </span>
                      ))}
                    </div>
                    <div style={{ display: "flex", gap: 8, flexWrap: "wrap" }}>
                      <button onClick={() => setChecked(p => ({ ...p, [i]: true }))}
                        style={{ padding: "8px 16px", borderRadius: 50, border: "none", background: color, color: "#fff", fontFamily: "'Nunito',sans-serif", fontWeight: 700, fontSize: 13, cursor: "pointer" }}>
                        Check ✓
                      </button>
                      <button onClick={() => setRevealed(p => ({ ...p, [i]: true }))}
                        style={{ padding: "8px 16px", borderRadius: 50, border: `2px solid ${color}`, background: "transparent", color, fontFamily: "'Nunito',sans-serif", fontWeight: 700, fontSize: 13, cursor: "pointer" }}>
                        Hint 💡
                      </button>
                    </div>
                    {revealed[i] && <div style={{ marginTop: 10, padding: "8px 12px", background: "#EBF8FF", borderRadius: 8, fontSize: 13, color: "#2B6CB0", fontWeight: 600 }}>💡 {blank.hint}</div>}
                    {ok   && <div style={{ marginTop: 10, padding: "8px 12px", background: "#F0FFF4", borderRadius: 8, fontSize: 13, color: "#276749", fontWeight: 700 }}>✅ Correct! Great job!</div>}
                    {fail && <div style={{ marginTop: 10, padding: "8px 12px", background: "#FFF5F5", borderRadius: 8, fontSize: 13, color: "#C53030", fontWeight: 700 }}>❌ Answer: <span style={{ color: "#276749" }}>{blank.answer}</span></div>}
                  </div>
                );
              })}
            </div>
            <button onClick={() => setActiveTab("mnemonic")}
              style={{ marginTop: 20, width: "100%", padding: "14px", borderRadius: 50, border: "none", background: color, color: "#fff", fontFamily: "'Nunito',sans-serif", fontWeight: 800, fontSize: 15, cursor: "pointer" }}>
              Next: Memory Aid 🧠
            </button>
          </div>
        )}

        {/* ── MNEMONIC ── */}
        {activeTab === "mnemonic" && (
          <div>
            <p style={{ textAlign: "center", fontSize: 13, color: "#718096", fontWeight: 600, margin: "0 0 12px" }}>
              🧠 Lock this into memory before the quiz!
            </p>
            <div style={{ background: "#1a1a2e", borderRadius: 20, padding: 24, boxShadow: `0 8px 32px ${color}44`, border: `2px solid ${color}`, marginBottom: 14 }}>
              <div style={{ display: "inline-block", background: color, color: "#fff", padding: "6px 16px", borderRadius: 50, fontFamily: "'Baloo 2',cursive", fontWeight: 800, fontSize: 16, marginBottom: 14 }}>
                {mnemonic.title}
              </div>
              <div style={{ color: "#e2e8f0", fontSize: 15, fontWeight: 600, lineHeight: 1.9, whiteSpace: "pre-line" }}>
                {mnemonic.text}
              </div>
            </div>

            {/* Quick recap */}
            <div style={{ background: "#fff", borderRadius: 16, padding: 18, boxShadow: "0 2px 8px rgba(0,0,0,0.08)", marginBottom: 16 }}>
              <div style={{ fontFamily: "'Baloo 2',cursive", fontWeight: 800, fontSize: 16, color: "#1a1a2e", marginBottom: 12 }}>
                ⚡ Quick Recap
              </div>
              {flashcards.map((card, i) => (
                <div key={i} style={{ marginBottom: 12, paddingBottom: 12, borderBottom: i < flashcards.length - 1 ? "1px solid #e2e8f0" : "none" }}>
                  <div style={{ fontWeight: 800, fontSize: 13, color, marginBottom: 4 }}>Q: {card.front}</div>
                  <div style={{ fontWeight: 600, fontSize: 13, color: "#4a5568", lineHeight: 1.6, whiteSpace: "pre-line" }}>A: {card.back}</div>
                </div>
              ))}
            </div>

            {/* CTA */}
            {!standalone && (
              <button onClick={onComplete}
                style={{ width: "100%", padding: "16px", borderRadius: 50, border: "none", background: color, color: "#fff", fontFamily: "'Nunito',sans-serif", fontWeight: 900, fontSize: 17, cursor: "pointer", boxShadow: `0 6px 20px ${color}66`, letterSpacing: 0.5 }}>
                I'm Ready — Start Quiz 🚀
              </button>
            )}
          </div>
        )}
      </div>
    </div>
  );
}
