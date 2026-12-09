# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gangloff–Guillon–Oprocha Question 3.1 on finite positive expansivity of circle maps

## Original statement

    For every integer $n\ge 1$, does there exist a continuous self-map $f$ of the circle that is positively $(n+1)$-expansive but is not positively $n$-expansive?

## Source or original work

    Silvère Gangloff, Pierre Guillon, and Piotr Oprocha, Various questions around finitely positively expansive dynamical systems, arXiv:2310.17241v1 (26 October 2023). §3, Question 3.1, printed p. 7 (PDF p. 7). The authors ask for a strict positive expansivity level for every n ≥ 1 and explicitly leave the question open.

## Definitions and assumptions

    The domain is the whole circle $\mathbb T=\mathbb R/\mathbb Z$ with its usual quotient metric $d$. For a continuous self-map $f:\mathbb T\to\mathbb T$ and a radius $\varepsilon>0$, define the forward Bowen set at $x$ by
    $$B^+_{\varepsilon}(x)=\{y\in\mathbb T:\ d(f^t(x),f^t(y))<\varepsilon\text{ for every }t\in\mathbb Z_{\ge0}\}.$$
    Here $f^0$ is the identity. For an integer $k\ge 1$, the map is positively $k$-expansive if some single radius $\varepsilon>0$ gives $|B^+_{\varepsilon}(x)|\le k$ for every $x\in\mathbb T$.
