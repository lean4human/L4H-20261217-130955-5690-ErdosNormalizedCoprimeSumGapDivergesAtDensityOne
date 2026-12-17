# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The normalized gap between the maximal coprime sum and the prime-power sum diverges on a set of density one (Erdős problem 878)

## Original statement

    For each positive integer $n$, let $f(n)$ be the sum, over the distinct prime divisors $p$ of $n$, of the largest power of $p$ at most $n$.
    
    $$
    f(n)=\sum_{\substack{p\mid n\\p\ \text{prime}}}p^{\lfloor\log_p n\rfloor}.
    $$
    
    Let $\mathcal{A}_n$ be the collection of sets $S$ of pairwise coprime integers $a$ with $2\le a\le n$ such that every prime divisor of each $a$ divides $n$. The empty set is allowed. Define
    
    $$
    F(n)=\max_{S\in\mathcal{A}_n}\sum_{a\in S}a.
    $$
    
    A set $A$ of positive integers has natural density one if
    
    $$
    \lim_{N\to\infty}\frac{|A\cap\{1,\ldots,N\}|}{N}=1,
    $$
    
    where $N$ runs over the positive integers. Prove that there is such a set $A$ with
    
    $$
    \lim_{\substack{n\to\infty\\n\in A}}\frac{F(n)-f(n)}{n}=+\infty.
    $$
    
    Equivalently, for every $B\in\mathbb{R}$ there is a positive integer $N$ such that $B\le (F(n)-f(n))/n$ whenever $n\in A$ and $n\ge N$.

## Source or original work

    Paul Erdős. On two unconventional number theoretic functions and on some related problems. Calcutta Mathematical Society, Diamond-cum-Platinum Jubilee Commemoration Volume, Part I (1984), pp. 113–121. Printed p. 113 (PDF p. 1), equation (1), introduced by “For almost all n we probably have”. The author archive dates the work to 1984. The printed heading gives 1983.

## Definitions and assumptions

    An empty sum is zero, so $f(1)=F(1)=0$. The subtraction and division in the normalized gap are in $\mathbb{R}$.
