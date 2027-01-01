---
prerequisites:
    - Functions
sub_guides: []
scope: concept
tags:
    - calculus
    - limits
---

# Limits

You drop a ball from a tall building. After $t$ seconds it has fallen about $5t^2$ meters. How fast is it moving at exactly $t = 1$?

Speed is distance divided by time. At a single instant no distance is covered and no time passes, so the division gives $\frac{0}{0}$, which tells you nothing. You can still measure the *average* speed over a short interval that starts at $1$ second and ends at $t$ seconds:

$$\text{average speed} = \frac{5t^2 - 5}{t - 1}$$

> **Predict:** What do you expect to happen to this average as the interval gets shorter?

Here are the results for shorter and shorter intervals:

| End time $t$ | $1.1$ | $1.01$ | $1.001$ | $1.0001$ |
|---|---|---|---|---|
| Average speed (m/s) | $10.5$ | $10.05$ | $10.005$ | $10.0005$ |

The averages settle on $10$. You never divide by zero, but you can see where the numbers are heading. That destination is called a **limit**, and it is what we mean by the speed at $t = 1$.

## Meaning

We write

$$\lim_{x \to a} f(x) = L$$

and say "the limit of $f(x)$ as $x$ approaches $a$ is $L$". It means that you can make $f(x)$ as close to $L$ as you like by taking $x$ close enough to $a$, without letting $x$ equal $a$.

For the ball, $f(t) = \dfrac{5t^2 - 5}{t - 1}$, $a = 1$ and $L = 10$.

The graph shows the same thing. The curve heads straight for the point $(1, 10)$, but that point is missing, because the formula has no value at $t = 1$.

![Graph of average speed against end time t. A straight line rises from left to right with an open circle at t = 1, speed 10, where the formula has no value.](images/limit-hole.svg)

> **Predict:** Suppose someone fills the gap by declaring $f(1) = 3$. Does the limit change?

It doesn't. The limit depends only on values *near* $1$, and those are the same as before. The function would have the value $3$ and the limit $10$ at the same point.

> **Watch out:** It's tempting to read $\lim_{x \to a} f(x)$ as "the value at $a$", because for many familiar functions the two are equal. They answer different questions. The limit asks where the outputs are heading, and $f(a)$ asks what happens on arrival.

To estimate a limit from numbers, approach from **both** sides. For $g(x) = \dfrac{x^2 - 16}{x - 4}$ near $x = 4$:

| $x$ | $3.9$ | $3.99$ | $3.999$ | $4.001$ | $4.01$ | $4.1$ |
|---|---|---|---|---|---|---|
| $g(x)$ | $7.9$ | $7.99$ | $7.999$ | $8.001$ | $8.01$ | $8.1$ |

Both sides close in on $8$, so the limit appears to be $8$. A table is strong evidence, not proof. The next guide, Computing Limits, shows how to be certain.

## One-Sided Limits

Now drop the ball from $20$ meters. It lands at $t = 2$, moving down at $20$ m/s, and bounces up at $15$ m/s. Count upward as positive, so its velocity is close to $-20$ just before landing and close to $15$ just after.

> **Predict:** What is the limit of the velocity as $t$ approaches $2$?

There isn't one. The answer depends on which side you approach from, so you need a way to name each side:

- The **left-hand limit**, written $\lim_{t \to 2^-} v(t) = -20$, uses only times before $2$.
- The **right-hand limit**, written $\lim_{t \to 2^+} v(t) = 15$, uses only times after $2$.

The two-sided limit exists exactly when both one-sided limits exist and are equal. The reason is that "close to $a$" includes both sides. If each side heads for the same number, all nearby outputs are close to it. If the sides head for different numbers, no single number can be close to all of them.

This gives you a method for functions with different formulas on each side. Let

- $f(x) = x + 2$ for $x < 1$
- $f(1) = 0$
- $f(x) = 4 - x$ for $x > 1$

To find $\lim_{x \to 1} f(x)$:

1. **Approach from the left.** Here $x < 1$, so the formula is $x + 2$. As $x$ gets close to $1$, this gets close to $3$.
2. **Approach from the right.** Here $x > 1$, so the formula is $4 - x$. This also gets close to $3$.
3. **Compare.** Both sides give $3$, so $\lim_{x \to 1} f(x) = 3$.

The value $f(1) = 0$ was never used.

If the right-hand formula were $6 - x$ instead, the sides would give $3$ and $5$, and there would be no limit.

> **Watch out:** When the sides disagree, it's tempting to average them or to pick the side that matches $f(a)$. Neither is the limit. If the sides differ, the answer is that the limit does not exist.

A limit can fail in other ways too. The outputs can grow without bound, which the guide on Limits at Infinity covers, or they can keep swinging back and forth without settling on anything.
