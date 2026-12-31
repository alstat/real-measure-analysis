#import "../style.typ": *

= Introduction
Mathematics is the science of studying the universe by representing objects accurately through logic and reasoning. It builds its foundations from the basic definitions or axioms which then becomes the basis for building future results through deductive reasoning and logic. It is therefore a powerful tool for such study.

== Numbers
At the very base of real analysis is of course the sets of numbers. The very basic is of course the set of natural numbers defined below:

#definition(title: "Natural Numbers")[
  Let $bb(N)$ be the set of natural numbers defined as follows:
  $
    bb(N) := {1, 2, 3, dots}.
  $
]

There is obvious limitations with $bb(N)$, and that is we cannot do subtraction and additive identity (zero). If we want that, we need to extend the number system into integers defined below:

#definition(title: "Integers")[
  Let $bb(Z)$ be the set of integers defined as follows:
  $
    bb(Z) := {-infinity, dots.c, -2, -1, 0, 1, 2, dots.c, infinity}
  $
]

Moreover, if we want the system to accommodate operations for multiplication and division we need to further extend integers to a set of rational numbers:

#definition(title: "Rational Numbers")[
  Let $bb(Q)$ be the set of rational numbers defined as follows:
  $
    bb(Q) := {frac(a, b): a, b in bb(Z), b != 0, "and" "gcd"(a, b) = 1}
  $
]

Taken together, the properties of $bb(Q)$ defines a _field_.

#lemma(title: "Euclid's Lemma")[
  If a prime number $p$ divides the product of two integers $a dot b$, then $p$ must divide $a$ or $p$ divide $b$ (or both):
  $
    p | a b => p | a quad "or" quad p | b
  $
] <lma-euclid>

We start with Natural numbers, integers, real.

== Basic Theorem
The first theorem we are going to tackle is the following:

#theorem[
  There is no rational number whose square is 2.
] <thm-noQ-2>
#proof[
  A rational number is defined in the set $bb(Q)$ given below:
  $
    bb(Q):= {frac(a, b): a, b in bb(Z), b != 0, "and" "gcd"(a, b) = 1}.
  $
  We want to prove that no $a$ and $b$ satisfies $(frac(a, b))^2 = 2$. Let's suppose there is such value of $a$ and $b$, and we hope to find contradiction in the statement that $(frac(a, b))^2 = 2 => a^2 = 2b^2 => frac(a^2, b^2) = 2 => b^2 | a^2$. Further, since the $"gcd"(a, b) = 1$, this means that no primes divide both $a$ and $b$, and from @lma-euclid this implies that no primes divide $a^2$ and $b^2$, implying $"gcd"(a^2, b^2) = 1$. Combining this with the fact that $b^2 | a^2$ forces $b^2 = 1$ and therefore $b = plus.minus 1 => b | a$. Now,
  $
    b | a <==> exists k in bb(Z): a = b k.
  $     
  If that is the case, then $(frac(a, b))^2=2 => frac(a, b) = plus.minus sqrt(2) => a = plus.minus b sqrt(2)$. Further, since $b != 0$, then any multiplier $k$ satisfying $a = b k$ must equal to $plus.minus sqrt(2)$. However, since $-2< -sqrt(2) < -1$ and $1 < sqrt(2) < 2$, then $k in.not bb(Z)$, so that $b divides.not a$, which is a contradiction.
]
#tip(title: "Proof Technique")[
  In proving @thm-noQ-2, one must use a definition that is more basic than the objects used in the said theorem. Hence, we used $bb(Z)$ to build the set $bb(Q)$. Further, if proving by contradiction, aim for a clear side-by-side contradiction, in @thm-noQ-2, we showed $b|a$ from assumption but arrived at $b divides.not a$ in conclusion.
  
  Sometimes it is also good practice to make the proof self-contained, hence we have this basic statement that is almost obvious in the proof: since $-2< -sqrt(2) < -1$ and $1 < sqrt(2) < 2$, then $k in.not bb(Z)$.
]
// ziya:cell lean id=julm output=none
//import Mathlib.Tactic
// import Mathlib.Data.Rat.Defs
// 
// theorem no_rat_sq_eq_two : ¬ ∃ q : ℚ, q ^ 2 = 2 := by
//   rintro ⟨q, hq⟩
//   -- Extract numerator a : ℤ and denominator b : ℕ
//   set a : ℤ := q.num
//   set b : ℕ := q.den
//   -- In Lean, q.reduced gives Nat.Coprime a.natAbs b
//   have hcop : Nat.Coprime a.natAbs b := q.reduced
//   -- Step 1: (a / b)^2 = 2  =>  a^2 = 2 * b^2
//   have h_eq : a ^ 2 = 2 * (b : ℤ) ^ 2 := by
//     have hb_ne : (b : ℚ) ≠ 0 := by exact_mod_cast q.den_nz
//     have hq_frac : (a : ℚ) / (b : ℚ) = q := Rat.num_div_den q
//     rw [← hq_frac] at hq
//     field_simp [hb_ne] at hq
//     exact_mod_cast hq
//   -- Step 2: b^2 | a^2 (in ℕ via natAbs)
//   have h_dvd : b ^ 2 ∣ a.natAbs ^ 2 := by
//     refine ⟨2, ?_⟩
//     have : (a.natAbs ^ 2 : ℤ) = 2 * (b ^ 2 : ℤ) := by
//       simpa [Int.natAbs_pow] using h_eq
//     exact_mod_cast this
//   -- Step 3: From gcd(a, b) = 1, deduce gcd(a^2, b^2) = 1
//   -- (Mathlib's Nat.Coprime.pow uses the same prime-factor / Euclid's Lemma fact)
//   have hcop_sq : Nat.Coprime (b ^ 2) (a.natAbs ^ 2) :=
//     (hcop.symm).pow 2 2
//   -- Step 4: gcd(b^2, a^2) = 1 and b^2 | a^2  =>  b^2 = 1  =>  b = 1
//   have hb_sq_eq_one : b ^ 2 = 1 :=
//     Nat.eq_one_of_dvd_one (hcop_sq.dvd_of_dvd_mul_left (by simpa using h_dvd))
//   have hb_eq_one : b = 1 := by
//     nlinarith
//   -- Step 5: Substitute b = 1 into a^2 = 2 * b^2 to get a^2 = 2, contradiction!
//   have ha_sq : a ^ 2 = 2 := by
//     rw [hb_eq_one] at h_eq
//     simpa using h_eq
//   -- No integer satisfies a^2 = 2 (since 1^2 < 2 < 2^2)
//   have h_abs : a.natAbs ^ 2 = 2 := by
//     exact_mod_cast (show (a.natAbs ^ 2 : ℤ) = 2 by simpa using ha_sq)
//   have h1 : a.natAbs ≤ 1 := by nlinarith
//   interval_cases a.natAbs <;> norm_num at h_abs
// ziya:end
