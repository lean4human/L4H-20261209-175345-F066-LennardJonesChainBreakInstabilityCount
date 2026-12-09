# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Rodrigues–Kevrekidis–Dobson conjecture on unstable eigenvalue pairs in a clamped Lennard–Jones chain

## Original statement

    For every equilibrium described below with exactly $k\ge 1$ broken bonds, let $U$ be the number of strictly positive eigenvalues of the force Jacobian $J$, counted with multiplicity. Does the following bound hold?
    
    $$
    k-1\le U\le k
    $$
    
    In the linearized dynamics, a positive eigenvalue $\mu$ of $J$ gives the time exponents $\lambda=\pm\sqrt{\mu}$ in equation (9). Each occurrence of $\mu>0$ contributes one unstable pair.

## Source or original work

    A. S. Rodrigues, P. G. Kevrekidis, and M. Dobson, N-break states in a chain of nonlinear oscillators, arXiv:1802.03477v2 (2018). Phys. Rev. E 99, 022201 (2019), DOI 10.1103/PhysRevE.99.022201. Abstract, p. 1, penultimate sentence beginning “We thus conjecture that k break solutions”.

## Definitions and assumptions

    Take an integer $m\ge 1$, a reference spacing $d>0$, and displacements $u_0,\ldots,u_{m+1}\in\mathbb R$ with $u_0=u_{m+1}=0$. The $m+1$ bond lengths are $r_j=d+u_{j+1}-u_j>0$ for $0\le j\le m$. The nearest-neighbor potential is $\phi(r)=r^{-12}-2r^{-6}$, with inflection point $r_\ast=(13/7)^{1/6}$. A bond is broken if $r_j>r_\ast$.
    
    Index the free particles by $0\le n<m$, with $n$ representing displacement $u_{n+1}$. At equilibrium,
    $$
    F_n=\phi'(r_{n+1})-\phi'(r_n)=0\qquad (0\le n<m).
    $$
    Write $c_j=\phi''(r_j)$. The real symmetric force Jacobian has diagonal entries $J_{n,n}=-c_n-c_{n+1}$ for $0\le n<m$ and off-diagonal entries $J_{n,n+1}=J_{n+1,n}=c_{n+1}$ for $0\le n<m-1$. All other entries are zero.
