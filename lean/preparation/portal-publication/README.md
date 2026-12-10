# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Escobar–Garcia Conjecture 4.1 on early state exclusion in seven-qubit spin chains

## Original statement

    Prove that the first site never has zero return amplitude at a time $0<\tau<T$ if and only if every positive eigenvalue of $J$ is an integer multiple of its smallest positive eigenvalue. The return amplitude at time $\tau$ is $(e^{-i\tau J})_{00}$.

## Source or original work

    Mia G. Escobar and Valentin Garcia, Early State Exclusion in 7-Qubit Spin Chains, arXiv:2507.18767v1 (24 July 2025). Conjecture 4.1, §4, printed and PDF p. 10.

## Definitions and assumptions

    Let $J$ be any real symmetric tridiagonal $7\times7$ matrix with strictly positive entries $J_{j,j+1}=J_{j+1,j}$ for $0\le j<6$ and arbitrary real diagonal entries. Assume its spectrum is symmetric about zero, so $-\lambda$ is an eigenvalue whenever $\lambda$ is. Let $T>0$ be the earliest time of perfect state transfer from site $0$ to site $6$. This means $e^{-iTJ}e_0=e^{i\phi}e_6$ for some real $\phi$, and no such transfer occurs at any $0<t<T$. Here $e_0$ and $e_6$ are the coordinate vectors at the two terminal sites.
