---
prerequisites:
    - Precalculus Review
sub_guides:
    - guide: Limits
      segment: '## Limits'
    - guide: Continuity
      segment: '## Continuity'
    - guide: Limits at Infinity
      segment: '## Limits at Infinity'
    - guide: Epsilon-Delta
      segment: '## Epsilon-Delta'
    - guide: Computing Limits
      segment: '## Computing Limits'
scope: topic
tags:
    - calculus
    - limits
---

# Limits and Continuity

Ask a graphing calculator to draw

$$f(x) = \frac{x^2 + x - 6}{x^2 - 2x}$$

and it will probably show a smooth curve near $x = 2$. That picture is wrong, because $f(2)$ doesn't exist. Near $x = 0$, some calculators even draw a vertical line that isn't part of the graph.

This guide works out what the graph really looks like. Every idea in the unit answers one part of the question.

## Limits

Start with the suspicious point. At $x = 2$ the formula gives $\frac{0}{0}$, so there is no value. What do the values nearby do?

| $x$ | $1.9$ | $1.99$ | $2.01$ | $2.1$ |
|---|---|---|---|---|
| $f(x)$ | $2.579$ | $2.508$ | $2.493$ | $2.429$ |

Both sides seem to close in on $2.5$. If so, the graph heads for the point $(2, 2.5)$ from both directions and has a hole there. The calculator skipped over it because a single missing point is too small to see.

## Computing Limits

A table can mislead, so confirm the value with algebra. The form $\frac{0}{0}$ says to look for a shared factor:

$$f(x) = \frac{(x + 3)(x - 2)}{x(x - 2)} = \frac{x + 3}{x} \quad \text{for } x \neq 2$$

Now substitution works: $\lim_{x \to 2} f(x) = \frac{5}{2}$. The hole is at exactly $\left(2, \frac{5}{2}\right)$.

The simpler formula is useful everywhere else too. Dividing each term by $x$ gives $f(x) = 1 + \frac{3}{x}$ for every $x$ except $0$ and $2$.

## Limits at Infinity

> **Predict:** From $f(x) = 1 + \frac{3}{x}$, what does the graph do far to the left and right, and near $x = 0$?

Far out in either direction, $\frac{3}{x}$ shrinks to $0$. The graph levels off at the horizontal asymptote $y = 1$.

Near $0$, $\frac{3}{x}$ is enormous. It is positive on the right and negative on the left, so $f(x) \to \infty$ from the right and $f(x) \to -\infty$ from the left. The line $x = 0$ is a vertical asymptote. That is the line some calculators draw by mistake, joining two branches that never meet.

![Graph of the function in two branches. The right branch falls from high values near the dashed vertical line x = 0, passes through an open circle at x = 2, height 2.5, and levels off toward the dashed line y = 1 from above. The left branch levels off toward y = 1 from below and drops sharply near x = 0.](images/unit-problem.svg)

## Continuity

The function breaks in two places, for different reasons. At $x = 2$ the limit exists, but the function has no value there. That discontinuity is removable: define $f(2) = \frac{5}{2}$ and the hole is filled. At $x = 0$ the discontinuity is infinite, and no single value can repair it.

Everywhere else, $f$ is a fraction of polynomials with a nonzero denominator, so it is continuous.

> **Predict:** $f(-1) = -2$ and $f(1) = 4$. Must $f$ equal $0$ somewhere between $-1$ and $1$?

No. The Intermediate Value Theorem needs a function that is continuous on the whole interval, and this one breaks at $0$. In fact, $f(x) = 0$ only at $x = -3$.

## Epsilon-Delta

One claim is still a little informal. We said that $f(x)$ gets "as close as you like" to $\frac{5}{2}$. Suppose someone demands that it be within $0.1$. How close must $x$ be to $2$?

Write the output distance in terms of the input distance:

$$\left| f(x) - \frac{5}{2} \right| = \left| \frac{3}{x} - \frac{3}{2} \right| = \frac{3\,|x - 2|}{2\,|x|}$$

If you stay within $1$ of $2$, then $x > 1$, so this is less than $\frac{3}{2}|x - 2|$. Keeping $|x - 2| < 0.06$ makes it less than $0.09$, which meets the demand. A smaller demand can be met the same way with a smaller distance, so the limit really is $\frac{5}{2}$.

## Choosing a Method

You used several methods on one function. For a new limit, try substitution first and let the result guide you:

| Substitution gives | What to do |
|---|---|
| A number, where the function is continuous | That number is the limit |
| $\frac{0}{0}$ with polynomials | Factor and cancel |
| $\frac{0}{0}$ with a square root | Multiply by the conjugate |
| $\frac{0}{0}$ with a sine | Match it to $\frac{\sin x}{x}$ |
| A nonzero number over $0$ | Check the sign of the denominator on each side |
| $\frac{\infty}{\infty}$ | Divide by the highest power in the denominator |

If the formula changes at the point, compare the one-sided limits. If part of the function keeps oscillating, try the Squeeze Theorem.

## Looking Ahead

The unit began with a ball's speed at a single instant, and a limit gave the answer. The derivative does this for every instant at once. Each time, the limit starts as $\frac{0}{0}$, so you will use these methods again straight away.
