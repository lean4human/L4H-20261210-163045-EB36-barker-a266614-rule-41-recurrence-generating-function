# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barker’s recurrence and generating function conjectures for Rule 41 (OEIS A266614)

## Original statement

    Start Wolfram’s elementary cellular automaton Rule 41 on $\mathbb{Z}$ with only the cell at position $0$ ON at time $0$. At each step, update every cell simultaneously. A cell becomes ON exactly when its previous left, center, and right bits form $000$, $011$, or $101$, with $1$ denoting ON. For each integer $n\ge 0$, let $a(n)$ be the number of ON cells at positions $-n,-n+1,\ldots,n$ at time $n$.
    
    Prove both of Colin Barker’s conjectures.
    
    For every integer $n>5$,
    
    $$a(n)=a(n-2)+a(n-4)-a(n-6).$$
    
    The ordinary generating function $A(x)=\sum_{n\ge 0}a(n)x^n$ satisfies
    
    $$A(x)=\frac{1+x^2+3x^3-2x^4+5x^5}{(1-x)^2(1+x)^2(1+x^2)}.$$

## Source or original work

    Robert Price, “Number of ON (black) cells in the n-th iteration of the "Rule 41" elementary cellular automaton starting with a single ON (black) cell.” The On-Line Encyclopedia of Integer Sequences, A266614 (January 1, 2016). See OFFSET, MATHEMATICA, and Colin Barker’s two conjectures in FORMULA, dated January 2, 2016 and April 18, 2019.

## Definitions and assumptions

    Take subtraction of counts in $\mathbb{Z}$. Interpret the generating function in $\mathbb{Z}[[x]]$. The denominator has degree-zero coefficient $1$, so the displayed equality is equivalent to the product identity obtained by multiplying both sides by the denominator.
