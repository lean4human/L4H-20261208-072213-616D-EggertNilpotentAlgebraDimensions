# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Eggert’s conjecture on the dimensions of nilpotent algebras

## Original statement

    Let \(F\) be a perfect field of positive prime characteristic \(p\), and let \(R\) be a finite-dimensional nilpotent commutative associative \(F\)-algebra, with no unit required. Write
    \[
    R^{(p)}=\{x^p\mid x\in R\}.
    \]
    Prove or disprove that every such \(R\) satisfies
    \[
    \dim_F R\ge p\,\dim_F R^{(p)}.
    \]

## Source or original work

    N. H. Eggert posed the adjacent-step dimension inequality in Pacific Journal of Mathematics 36 (1971), pp. 631–632, introducing it in the setting of finite algebras over finite fields. Its first step is stated over arbitrary perfect fields of positive characteristic by George M. Bergman in Conjecture 1, arXiv:1206.0326v2, §1. Bergman’s Conjecture 8 is the separate semigroup statement in §3.

## Definitions and assumptions

    Multiplication is \(F\)-bilinear. Nilpotence means that there exists an integer \(d\ge 1\) such that \(x_1\cdots x_d=0\) for all \(x_1,\ldots,x_d\in R\). The map \(x\mapsto x^p\) is additive, and \((a x)^p=a^p x^p\) for \(a\in F\). Since the field Frobenius is surjective, \(R^{(p)}\) is an \(F\)-subspace and equals \(\operatorname{span}_F\{x^p\mid x\in R\}\).
