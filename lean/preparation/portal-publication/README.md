# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The second product conjecture for a shifted base-three determinant

## Original statement

    For a rational upper argument $a$ and an integer lower index $p$, use the generalized binomial coefficient
    
    $$
    \binom{a}{p}=
    \begin{cases}
    \displaystyle\frac{\prod_{k=0}^{p-1}(a-k)}{p!}, & p\ge 0,\\[4pt]
    0, & p<0.
    \end{cases}
    $$
    
    For integer shifts $\alpha,\beta,\gamma,\delta$, define the determinant
    
    $$
    E_{\alpha,\beta,\gamma,\delta}(n)=
    \det_{0\le i,j<n}\!\left[
     3^{i+\beta}\binom{i+3j+\gamma}{3j+\alpha}
     +\binom{-i+3j+\delta}{3j+\alpha}
    \right].
    $$
    
    Write $\Gamma$ for the Euler gamma function. For the nonnegative integer $x$ and an integer $m$, define
    
    $$
    \Xi(x)=\prod_{i=2}^{x}
    \frac{3\,\Gamma(i)\Gamma(4i-3)\Gamma(4i-2)}
    {2\,\Gamma(3i-2)^2\Gamma(3i-1)},
    \qquad
    \mu_m(x)=
    \begin{cases}
    2, & 3\mid (x-m),\\
    1, & 3\nmid (x-m).
    \end{cases}
    $$
    
    Show that for every nonnegative integer $x$ and every positive integer $n$ with $n\ge x$,
    
    $$
    E_{1,x,1-x,1-3x}(n)=
    2\mu_2(x)\Xi(x)(-1)^{\left\lfloor (x+2)/3\right\rfloor}
    \prod_{i=1}^{n}
    \frac{2^{i-2}\Gamma(4i-1)\Gamma(i/3)}
    {3\,\Gamma(3i-1)\Gamma(4i/3)}.
    $$
    
    Empty products are $1$. All gamma arguments appearing in the products are positive. To express the same identity over $\mathbb{Q}$, use $\Gamma(k)=(k-1)!$ for positive integers $k$ and $\Gamma(a+i)/\Gamma(a)=(a)_i$ for $a>0$ and $i\ge 0$, where $(a)_i=\prod_{h=0}^{i-1}(a+h)$. Thus
    
    $$
    \Xi(x)=\prod_{i=2}^{x}
    \frac{3(i-1)!(4i-4)!(4i-3)!}
    {2\bigl((3i-3)!\bigr)^2(3i-2)!}.
    $$
    
    The rational factor in the product indexed from one to the order of the determinant is
    
    $$
    \frac{2^{i-2}(4i-2)!}{3(3i-2)!\,(i/3)_i}.
    $$

## Source or original work

    Christoph Koutschan, Christian Krattenthaler, and Michael J. Schlosser, Determinant Evaluations Inspired by Di Francesco’s Determinant for Twenty-Vertex Configurations, January 2024 preprint, Section Seven, Conjecture Thirteen, Equation Seven dot Twenty, page twenty-two.

## Definitions and assumptions

    Let $x$ be a nonnegative integer and let $n$ be a positive integer with $n\ge x$. The conjecture states the bound $n\ge x$ in the context of positive-order determinant evaluations. If order zero is included, the pair $(x,n)=(0,0)$ gives an empty determinant of $1$ and an empty-product right-hand side with prefactor $2$.
