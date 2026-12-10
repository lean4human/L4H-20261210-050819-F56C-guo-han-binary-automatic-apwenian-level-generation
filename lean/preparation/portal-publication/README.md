# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Guo–Han Conjecture 1 on level generation of binary 2-automatic apwenian sequences

## Original statement

    For every binary 2-automatic apwenian sequence $u$, prove that there exist a finite alphabet $\Sigma\subseteq\mathbb N$ with $1\in\Sigma$ and a sequence of morphisms $(\sigma_j)_{j\ge 0}$ on $\Sigma$ with the following properties. For every $j\ge 0$ and $a\in\Sigma$, the word $\sigma_j(a)$ consists of exactly two letters $b,c\in\Sigma$ with $b+c\equiv a\pmod{2}$. Starting from the one-letter word $X_0=(1)$, let $X_{j+1}=\sigma_j(X_j)$ by replacing each letter and concatenating the images in order. Then the infinite concatenation $v=X_0X_1X_2\cdots$ satisfies $v(n)\equiv u(n)\pmod{2}$ for every $n\ge 0$.

## Source or original work

    Ying-Jun Guo and Guo-Niu Han, On a family of automatic apwenian sequences, Discrete Mathematics 348(5) (2025), 114399. DOI 10.1016/j.disc.2025.114399. Author manuscript, §3, Conjecture 1, p. 6.

## Definitions and assumptions

    Here $\mathbb N=\{0,1,2,\ldots\}$ and $u$ takes values in $\{0,1\}$. Being 2-automatic means that a deterministic finite automaton with output computes $u(n)$ from the canonical binary expansion of $n$, read most significant digit first. The apwenian conditions are $u(0)=1$ and $u(n)\equiv u(2n+1)+u(2n+2)\pmod{2}$ for every $n\ge 0$.
