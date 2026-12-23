# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Counting prime differences using squarefree integers below the last prime

## Original statement

    For $n\ge 1$, let $p_n$ be the $n$th prime and put $P_n=\prod_{j=1}^n p_j$. For each positive divisor $d$ of $P_n$ with $d<p_n$, form the integer $P_n/d-d$. Let $a(n)$ be the number of distinct primes among these differences.
    
    Every such divisor $d$ is squarefree, meaning that no square greater than one divides it. Let $s_k$ be the $k$th positive squarefree integer, starting with $s_1=1$. For every $n\ge 1$,
    $$a(n)=\#\{k\ge 1:s_k<p_n,\ P_n/s_k-s_k\text{ is prime}\}.$$

## Source or original work

    Alain Rocchelli gives the count by squarefree indices in A401609. Sean A. Irvine corrected the first term in revision twelve. A005117 orders the positive squarefree integers.

## Definitions and assumptions

    Use positive indices and positive divisors strictly smaller than the last prime. Count prime values without multiplicity. The difference is taken in the integers.
