# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Temporal Hardy conjecture on attaining one quarter with spin measurements for every positive spin

## Original statement

    For every $n\in\mathbb{N}$ with $n\ge 1$, show that a single system of spin $s=n/2$ admits a normalized pure state $\psi$, four spin-component settings $A_1,A_2,B_1,B_2$, and real outcome labels $a_1,a_2,b_1,b_2$ satisfying the following equalities.
    
    $$
    \begin{aligned}
    p_\psi(A_1,a_1;B_1,b_1) &= 0,\\
    p_\psi(A_1,\neg a_1;B_2,b_2) &= 0,\\
    p_\psi(A_2,a_2;B_1,\neg b_1) &= 0,\\
    p_\psi(A_2,a_2;B_2,b_2) &= \tfrac14.
    \end{aligned}
    $$

## Source or original work

    Sujit K Choudhary, Sandeep K Goyal, Thomas Konrad and Sibasish Ghosh, Persistence of Hardy’s nonlocality in time, arXiv:1302.5296v1 (21 February 2013). Appendix B, “General spin,” p. 5, and the Conclusion, p. 4.

## Definitions and assumptions

    Use the Hilbert space $\mathbb{C}^{n+1}$ and units $\hbar=1$. A spin component has the form $u_xJ_x+u_yJ_y+u_zJ_z$, where $u\in\mathbb{R}^3$ is a unit vector and $J_x,J_y,J_z$ are the standard spin-$s$ matrices. Each measurement uses the Lüders rule. For a setting $M$ and real label $a$, write $P(M,a)$ for the orthogonal projector onto the $a$-eigenspace and $P(M,\neg a)=I-P(M,a)$ for the complementary event. With no evolution between the measurements, the joint probability for measuring $X$ first and $Y$ second is $p_\psi(X,x;Y,y)=\langle\psi,P(X,x)P(Y,y)P(X,x)\psi\rangle$.
