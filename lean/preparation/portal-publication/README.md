# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Yaqubi–Mirzavaziri Conjecture 6.1 on the exact power of two dividing designated-summand counts

## Original statement

    For every positive integer $k\ge 1$, let $A_k(m)$ count the ordered $k$-tuples of partitions with designated summands of total size $m$. Show that the largest power of two dividing every term $A_k(4n+3)$ for $n\ge 0$ is
    $$
    \begin{cases}2^{v_2(A_k(3))}, & k\not\equiv 2\pmod{16},\\8, & k\equiv 2\pmod{16}.\end{cases}
    $$
    Here $v_2(a)$ is the exponent of two in the positive integer $a$. The progression starts at $n=0$, with $A_k(3)$.

## Source or original work

    Daniel Yaqubi and Madjid Mirzavaziri, Partitions with designated summands: k-tuples and their congruences, arXiv:2611.05623v1 (3 November 2026), DOI 10.48550/arXiv.2611.05623. §6, Conjecture 6.1, p. 19. See §2, Definition 2.1, p. 2, for the counts.

## Definitions and assumptions

    In each component, one actual occurrence is marked for every positive part size that occurs. Choosing different rows of the same length gives different markings. The components are ordered, and empty partitions are allowed. The total size is the sum of the component sizes. The progression index $n$ and the exponent $e$ in the Lean divisibility statement range over the nonnegative integers.
