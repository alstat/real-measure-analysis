#import "../style.typ": *

= Introduction
Mathematics is the science of studying the universe by representing objects accurately through logic and reasoning. It builds its foundations from the basic definitions or axioms which then becomes the basis for building future results through deductive reasoning and logic. It is therefore a powerful tool for studying any discipline because of its flexibility.

== Numbers
At the very base of real analysis is of course the sets of numbers. To start with, the following are the definitions:

#definition(title: "Natural Numbers")[
  Let $bb(N)$ be the set of natural numbers defined as follows:
  $
    bb(N) := {1,2,3, dots}
  $
]

However, $bb(N)$ is a limited domain for applying operations. Among such operations is the addition and subtraction. Hence, we extend this system into _integers_ defined below.
#definition(title: "Integers")[
  Let $bb(Z)$ be the set of integers defined as follows:
  $
    bb(Z) := {-infinity, dots.c, -2, -1, 0, 1, 2, dots.c, infinity}
  $
]

The set of integers is close under addition, subtraction, and additive identity (zero). There are still limitations though, particularly when the operation involves multiplication and division. Hence, we extend this to rational numbers defined below.

#definition(title: "Rational Numbers")[
  Let $bb(Q)$ be the set of rational numbers defined as follows:
  $
    bb(Q) := {frac(a, b): a, b in bb(Z), b != 0, "and" "gcd"(a, b) = 1}
  $
]

Taken together, the properties of $bb(Q)$ make up what we called _field_ defined below:

#definition(title: "Field")[
  A field is any set where addition and multiplication are well-defined operations that are commutative, associative, and obey the familiar distributive property $a(b + c) = a b + a c$. There must be an additive identity, and every element must have an additive inverse. Finally, there must be multiplicative identity and multiplicative inverses must exist for all nonzero elements of the field.
]

Neither $bb(Z)$ nor $bb(N)$ is a field. The finite set ${0, 1, 2, 3, 4}$ is a field when addition and multiplications are computed modulo 5. This means that you add and multiply as usual, then keep only the remainder after dividing by 5. This way, every result is again one of $0, 1, 2, 3, 4$. For example,

 - Addition: $3 + 4 = 7$, which leaves remainder 2. So in this field, $3 + 4 = 2$.
 - Multiplication: $3 dot 4 = 12$, which leaves remainder 2. So in this field, $3 dot 4 = 2$.
 
As will be shown in the succeeding discussions particular in @thm-noQ-2, however, we find that the sets of rational numbers cannot truly approximate the values of $sqrt(2)$. An example represantion of this in rational number is $frac(707, 500) = 1.414$. Unfortunately, we cannot truly have the exact value of $sqrt(2)$ in $bb(Q)$.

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

== Sets
In order to formally address future results, we have to start with a _set_, any collection of objects. A set is usually notated as capital letters, for example $A$. The objects in it are called _elements_ of the set $A$. So for a set $x$ in $A$, we write it as $x in A$. Also, if $x$ is not an element of $A$, we write it as $x in.not A$.

Further, given two sets $A$ and $B$, we write their union as $A union B$, so that if $x in A union B$, then that would imply $x in A$ or $x in B$. Moreover, the _intersection_ of $A$ and $B$ is notated as $A inter B$, so that if $x in A inter B$, then $x in A$ and $x in B$. Finally, the _complement_ of a set $A subset.eq bb(Q)$ notated as $A^("c")$ is defined as follows:
$
  A^("c") := {x in bb(Q): x in.not A}.
$

For sets given as follows:
$
  A_1 &= bb(N) = {1,2,3, dots} \
  A_2 &= {2, 3, 4, dots} \
  A_3 &= {3, 4, 5, dots},
$
Or in general, for each $n in bb(N)$, define the set
$
  A_n = {n, n+1, n+2, dots}
$
The result is a nested chain of sets
$
  A_1 supset.eq A_2 supset.eq A_3 supset.eq A_4 supset.eq dots,
$
So that,
$
  union.big_(n=1)^(infinity) A_n = A_1 quad "and" quad inter.big_(n=1)^(infinity) A_n = emptyset.
$

== Functions
#definition(title: "Function")[
  Given two sets $A$ and $B$, a _function_ from $A$ to $B$ is a rule or mapping that takes each element of $x in A$ and associates with it a single element of $B$. In this case, we write $f: A -> B$. Given an element $x in A$, the expression $f(x)$ is used to represent element of $B$ associated with $x$ by $f$. The set $A$ is called the _domain_ of $f$. The _range_ of $f$ is not necessarily equal to $B$ but refers to the subset of $B$ given by ${y in B: y = f(x) "for some" x in A}$.
]

