#import "../style.typ": *

= Introduction
Mathematics is the science of studying the universe by representing representing objects accurately through logic and reasoning. It builds its foundations from the basic definitions or axioms which then becomes the basis for building future results through deductive reasoning and logic. It is therefore a powerful tool for such study.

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

We start with Natural numbers, integers, real.

== Basic Theorem
The first theorem we are going to tackle is the following:

#theorem[
  There is no rational number whose square is 2.
]
#proof[
  A rational number is defined as the set $bb(Q)$ given below:
  $
    bb(Q):= {frac(a, b): a, b in bb(Z), b != 0, "and" "gcd"(a, b) = 1}
  $
  We want to prove that no $a$ and $b$ satisfies $(lr(frac(a, b)))^2 = 2$. Let's suppose there is such value of $a$ and $b$, then $(lr(frac(a, b)))^2=2 => frac(a, b) = plus.minus sqrt(2)$. Now,
  $
    b | a <==> exists k: a = b k
  $     
]
