# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    C*-algebraic Miles–Leighton–Pilgrim Dynamics Conjecture (Krishna, Conjecture 2.7)

## Original statement

    Let $A$ be a nonzero unital commutative complex $C^*$-algebra, let $n\ge 2$ be an integer, and let $a_1,\ldots,a_n\in A$. Form the monic polynomial of exact degree $n$
    $$
    P(z)=\prod_{j=1}^{n}(z-a_j).
    $$
    Suppose that $P(0)=0$ and $P'(0)=1_A$. Does there always exist a single critical point $w\in A$ satisfying both conditions below?
    $$
    \frac{\|P(w)\|}{\|w\|}\le 1,\qquad
    P^{\circ m}(w)\longrightarrow 0\quad (m\to\infty).
    $$

## Source or original work

    K. Mahesh Krishna, C*-algebraic Smale Mean Value Conjecture and Dubinin-Sugawa Dual Mean Value Conjecture, arXiv:2206.08154v1 (2022), §2, p. 6, Conjecture 2.7. The product derivative is defined on p. 4.

## Definitions and assumptions

    The derivative is $P'(z)=\sum_{j=1}^{n}\prod_{i\ne j}(z-a_i)$, and a critical point means $P'(w)=0$. Repeated factors are allowed. Since $P'(0)=1_A\ne0$, every critical point has $w\ne0$ and $\|w\|>0$. The quotient is taken in $\mathbb R$. In fact, the normalization implies that $w$ is a unit in $A$, since $P'(X)=1_A+XQ(X)$ gives $w(-Q(w))=1_A$. The notation $P^{\circ m}$ means $m$-fold composition of the evaluation map on $A$, with $P^{\circ 0}(w)=w$. Convergence is in the norm of $A$. The Lean target takes $A$ in $\mathrm{Type}\,0$.
