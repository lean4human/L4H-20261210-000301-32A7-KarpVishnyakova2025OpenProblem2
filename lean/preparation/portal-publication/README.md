# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Karp and Vishnyakova’s Open Problem 2 on negative zeros of generalized Eulerian numerators

## Original statement

    Fix any real $a>0$ and let $f,g\in\mathbb R[x]$ be nonzero polynomials. Define the numerator polynomials $\widehat w_f,\widehat w_g$ by
    
    $$
    \begin{aligned}
    \sum_{n=0}^{\infty} f(n)\frac{(a)_n}{n!}x^n
      &=\frac{\widehat w_f(x)}{(1-x)^{\deg f+a}},\\
    \sum_{n=0}^{\infty} g(n)\frac{(a)_n}{n!}x^n
      &=\frac{\widehat w_g(x)}{(1-x)^{\deg g+a}}.
    \end{aligned}
    $$
    
    Assume that every complex zero of each of $\widehat w_f$ and $\widehat w_g$ is real and strictly negative. Define the numerator polynomial $\widehat w_{fg}$ for the ordinary polynomial product $fg$ by
    
    $$
    \sum_{n=0}^{\infty} f(n)g(n)\frac{(a)_n}{n!}x^n
      =\frac{\widehat w_{fg}(x)}{(1-x)^{\deg f+\deg g+a}}.
    $$
    
    Is $\widehat w_{fg}$ necessarily nonzero, with every complex zero real and strictly negative?

## Source or original work

    Dmitrii Karp and Anna Vishnyakova, Generalized f-Eulerian polynomials: zeros and hypergeometric representations with applications, arXiv:2509.13897v1 (17 September 2025). §2.1, Open Problem 2, p. 9. The defining convention appears in §1, equation (3), p. 2. The authors pose the question as an extension of Wagner’s theorem for $a=1$ (§2.1, p. 8).

## Definitions and assumptions

    Write $(a)_0=1$ and $(a)_n=\prod_{j=0}^{n-1}(a+j)$ for $n\ge 1$. Read each identity in $\mathbb R[[x]]$, where division by $(1-x)^b$ means multiplication by its formal inverse $\sum_{n\ge 0}(b)_n x^n/n!$. Nonzero constant factors are allowed and have degree zero. Nonzero constant numerators satisfy the zero condition vacuously, and repeated negative zeros are allowed.
