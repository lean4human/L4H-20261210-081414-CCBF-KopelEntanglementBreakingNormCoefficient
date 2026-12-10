# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Optimality of the coefficient in Kopel’s entanglement-breaking norm inequality

## Original statement

    Kopel's Theorem 1 gives
    $$
    \lVert A\rVert_*^2+\frac{d(d-1)}2\lVert c\rVert_2^2\le (d-1)^2
    $$
    for the Bloch data $(A,c)$ of every entanglement-breaking channel on $M_d(\mathbb C)$. Is $d(d-1)/2$ the largest admissible coefficient of $\lVert c\rVert_2^2$?
    
    For every integer $d\ge 2$, every normalized Bloch basis as specified below and every real $B>d(d-1)/2$, show that there exists an entanglement-breaking channel on $M_d(\mathbb C)$ whose Bloch data in that basis satisfy
    $$
    \lVert A\rVert_*^2+B\lVert c\rVert_2^2>(d-1)^2.
    $$

## Source or original work

    Eran Kopel, A sharp norm inequality for entanglement-breaking channels, arXiv:2609.27906v1 (2026). DOI 10.48550/arXiv.2609.27906. §8, open question 3, printed and PDF p. 5.

## Definitions and assumptions

    The Bloch basis consists of $d^2-1$ traceless Hermitian matrices $\lambda_i\in M_d(\mathbb C)$ with $\operatorname{Tr}(\lambda_i\lambda_j)=2\delta_{ij}$. A state has coordinates $\rho=I/d+\frac12\sum_i r_i\lambda_i$.
    
    An entanglement-breaking channel $\Phi$ is a complex-linear map admitting a finite Holevo representation
    $$
    \Phi(X)=\sum_a\operatorname{Tr}(E_aX)\sigma_a\qquad(X\in M_d(\mathbb C)),
    $$
    where $\sum_a E_a=I$ and, for every $a$, $E_a\succeq 0$, $\sigma_a\succeq 0$ and $\operatorname{Tr}(\sigma_a)=1$.
    
    The real matrix $A$ and vector $c$ of the Bloch map $r\mapsto Ar+c$ have entries
    $$
    A_{ij}=\tfrac12\operatorname{Re}\operatorname{Tr}(\lambda_i\Phi(\lambda_j)),
    \qquad
    c_i=\operatorname{Re}\operatorname{Tr}(\lambda_i\Phi(I/d)).
    $$
    Here $\lVert A\rVert_*$ is the nuclear norm and $\lVert c\rVert_2^2=\sum_i c_i^2$.
