# Counting prime differences using squarefree integers below the last prime

## Original statement

For $n\ge 1$, let $p_n$ be the $n$th prime and put $P_n=\prod_{j=1}^n p_j$. For each positive divisor $d$ of $P_n$ with $d<p_n$, form the integer $P_n/d-d$. Let $a(n)$ be the number of distinct primes among these differences.

Every such divisor $d$ is squarefree, meaning that no square greater than one divides it. Let $s_k$ be the $k$th positive squarefree integer, starting with $s_1=1$. For every $n\ge 1$,
$$a(n)=\#\{k\ge 1:s_k<p_n,\ P_n/s_k-s_k\text{ is prime}\}.$$

## Source or original work

Alain Rocchelli gives the count by squarefree indices in A401609. Sean A. Irvine corrected the first term in revision twelve. A005117 orders the positive squarefree integers.

## Definitions and assumptions

Use positive indices and positive divisors strictly smaller than the last prime. Count prime values without multiplicity. The difference is taken in the integers.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Counting prime differences between complementary divisors of a primorial

https://raw.githubusercontent.com/oeis/oeisdata/40ecb6c02197ffb0e02d362bfb872bcc77d8399b/seq/A401/A401609.seq

Paper 6b2b68cd48baa47a9b8b39f4 / 3 / root

SHA-256: fb349b0ed0cd0b9193b4af48602ca6ff2c218f14c7b3011e8a9921bd950965ce

OEIS A401609, revision fifteen, lines five through seven. Counting via A005117 and the squarefree divisor condition.

%N A401609 Number of distinct primes of the form P(n)/d - d, where P(n) is the n-th primorial A002110(n) and d<prime(n) is a divisor of P(n).
%C A401609 a(n) = number of integers k that make A002110(n)/A005117(k)-A005117(k) prime, A005117(k)<prime(n).
%C A401609 d is a squarefree number (A005117).
