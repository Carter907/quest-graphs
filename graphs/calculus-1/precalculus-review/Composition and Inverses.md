---
prerequisites:
    - Functions
sub_guides: []
scope: concept
tags:
    - calculus
    - precalculus
---

# Composition and Inverses

You are climbing a mountain. The temperature at a height of $h$ kilometers is $20 - 6h$ degrees. You start at $1$ km and climb half a kilometer each hour, so after $t$ hours your height is $1 + 0.5t$. How warm is it after $2$ hours, and when will it be $5$ degrees?

> **Predict:** The temperature formula doesn't mention time. How can you get a temperature from a time?

Go through the height. After $2$ hours you are at $1 + 0.5(2) = 2$ km, where it is $20 - 6(2) = 8$ degrees. The output of one function became the input of the next.

## Composition

Do the same with $t$ left as a letter. Put $1 + 0.5t$ wherever $h$ appears:

$$20 - 6(1 + 0.5t) = 14 - 3t$$

Now you have the temperature directly from the time. This is a **composition**, written $f(g(t))$. The **inner** function $g$ acts first, and the **outer** function $f$ acts on its result.

> **Watch out:** It's tempting to read $f(g(x))$ from left to right and apply $f$ first, or to multiply the two. Try $f(x) = x^2$ and $g(x) = x + 3$. Then $f(g(x)) = (x + 3)^2$, but $g(f(x)) = x^2 + 3$, and the product is $x^2(x + 3)$. At $x = 1$ they give $16$, $4$ and $4$.

In calculus you will often need to go the other way, and see how a function was put together. To take apart $\sqrt{x^2 + 9}$:

1. **Imagine evaluating it at a number.** You would square, add $9$, and then take the root.
2. **The last operation is the outer function.** $f(u) = \sqrt{u}$.
3. **Everything before it is the inner function.** $g(x) = x^2 + 9$.

This habit is what makes the chain rule work.

## Inverses

The second question about the mountain runs backward: you know the temperature and want the time. Solve $T = 14 - 3t$ for $t$:

$$t = \frac{14 - T}{3}$$

For $5$ degrees this gives $3$ hours. The new function is the **inverse** of the first. If $f$ turns $a$ into $b$, then $f^{-1}$ turns $b$ back into $a$. So $f^{-1}(f(x)) = x$ for every $x$ in the domain of $f$.

To find the inverse of $f(x) = \dfrac{2x + 1}{3}$:

1. **Write $y = f(x)$.** $y = \dfrac{2x + 1}{3}$.
2. **Solve for $x$.** $3y = 2x + 1$, so $x = \dfrac{3y - 1}{2}$.
3. **Name the input $x$ again.** $f^{-1}(x) = \dfrac{3x - 1}{2}$.
4. **Check with a number.** $f(4) = 3$ and $f^{-1}(3) = 4$.

> **Watch out:** The $-1$ looks like an exponent, so it's tempting to read $f^{-1}(x)$ as $\frac{1}{f(x)}$. It isn't a power. Here $f^{-1}(3) = 4$, while $\frac{1}{f(3)} = \frac{3}{7}$.

## When an Inverse Exists

> **Predict:** $f(x) = x^2$ gives $9$. What was the input?

You can't tell. It could be $3$ or $-3$. An inverse has to give one answer, so $f$ must be **one-to-one**: different inputs always give different outputs. On a graph, no horizontal line may cross more than once.

The remedy is to keep only part of the domain. For $x \ge 0$, $x^2$ is one-to-one, and its inverse is $\sqrt{x}$. That is why $\sqrt{9}$ means $3$ and not $-3$.

![Graphs of x squared for x at least 0 and the square root of x, with the dashed line y = x between them. Each curve is the mirror image of the other. The point (2, 4) on one matches the point (4, 2) on the other.](images/inverse-mirror.svg)

An inverse swaps inputs and outputs, so the point $(2, 4)$ becomes $(4, 2)$. Swapping the coordinates reflects a point across the line $y = x$, and so the whole graph is reflected. The domain and range trade places too.
