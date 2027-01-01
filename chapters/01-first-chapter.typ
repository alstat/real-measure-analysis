#import "../style.typ": *

= Introduction
Mathematics is the science of studying the universe by representing objects accurately through logic and reasoning. It builds its foundations from the basic definitions or axioms which then becomes the basis for building future results through deductive reasoning and logic. It is therefore a powerful tool for such study.

== Numbers
At the very base of real analysis is of course the sets of numbers. To start with, the following are the definitions:

#definition(title: "Integers")[
  Let $bb(Z)$ be the set of integers defined as follows:
  $
    bb(Z) := {-infinity, dots.c, -2, -1, 0, 1, 2, dots.c, infinity}
  $
]

#definition(title: "Rational Numbers")[
  Let $bb(Q)$ be the set of rational numbers defined as follows:
  $
    bb(Q) := {frac(a, b): a, b in bb(Z), b != 0, "and" "gcd"(a, b) = 1}
  $
]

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
