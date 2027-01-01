---
prerequisites:
    - Mean Value Theorem
    - Limits at Infinity
    - Product and Quotient Rules
    - Chain Rule
sub_guides: []
scope: concept
tags:
    - calculus
    - applications
---

# Curve Sketching

A cart moves along a track. After $t$ seconds its position in meters is

$$s(t) = t^3 - 6t^2 + 9t$$

At which moments does it turn around? When is it slowing down, and when is it speeding up?

You could plot many points and look. But points can miss what happens between them. The derivatives tell you exactly.

## Increasing and Decreasing

The cart moves forward when its velocity is positive and backward when it is negative. It can turn around only where the velocity is $0$.

1. **Differentiate and factor.** $s'(t) = 3t^2 - 12t + 9 = 3(t - 1)(t - 3)$.
2. **Find the critical points.** A **critical point** is where the derivative is $0$ or doesn't exist, while the function does. Here they are $t = 1$ and $t = 3$.
3. **Find the sign in each gap.** The derivative is continuous, so between critical points its sign can't change. One test value per gap is enough.

| Interval | Test | Sign of $s'$ | The cart |
|---|---|---|---|
| $0 < t < 1$ | $s'(0.5) = 3.75$ | $+$ | Moves forward |
| $1 < t < 3$ | $s'(2) = -3$ | $-$ | Moves back |
| $t > 3$ | $s'(4) = 9$ | $+$ | Moves forward |

At $t = 1$ the sign goes from $+$ to $-$, so $s(1) = 4$ is a **local maximum**: the largest value nearby. At $t = 3$ it goes from $-$ to $+$, so $s(3) = 0$ is a **local minimum**. This is the **first derivative test**.

> **Watch out:** It's tempting to call every critical point a maximum or minimum. For $f(x) = x^3$, $f'(0) = 0$, but the derivative is positive on both sides. The curve levels off for an instant and keeps rising. Always check that the sign changes.

## Concavity

The second derivative is the rate of change of the slope. For the cart it is the acceleration, $s''(t) = 6t - 12$.

- Where $s'' > 0$, the slope is increasing and the curve bends upward. It is **concave up**.
- Where $s'' < 0$, the slope is decreasing and the curve bends downward. It is **concave down**.

A point where the bend changes direction is an **inflection point**. For the cart, $s''$ changes sign at $t = 2$, where $s(2) = 2$.

![Graph of the cart's position. It rises to a local maximum at (1, 4), falls through an inflection point at (2, 2) to a local minimum at (3, 0), and then rises again.](images/cart-position.svg)

> **Predict:** Between $t = 1$ and $t = 2$, is the cart speeding up or slowing down?

It is speeding up, although its acceleration is negative. The velocity is negative too, so it is becoming *more* negative. An object speeds up when its velocity and acceleration have the same sign, and slows down when the signs differ.

The bend also gives a quick test at a critical point where $f' = 0$. If $f'' < 0$ there, the curve bends down and the point is a local maximum. If $f'' > 0$, it is a local minimum. Here $s''(1) = -6$ and $s''(3) = 6$, which agrees. This is the **second derivative test**.

> **Watch out:** If $f'' = 0$, the test says nothing, and it's tempting to assume an inflection point. For $x^4$, $f''(0) = 0$, but the curve bends upward on both sides and $0$ is a minimum. Go back to the signs of $f'$.

## Putting It Together

To sketch $f(x) = \dfrac{x^2}{x^2 + 3}$:

1. **Domain and symmetry.** The bottom is never $0$, so every $x$ is allowed. $f(-x) = f(x)$, so the left side mirrors the right.
2. **Intercepts.** $f(0) = 0$, and there are no others.
3. **Asymptotes.** As $x \to \pm\infty$, $f(x) \to 1$. The graph levels off at $y = 1$.
4. **First derivative.** $f'(x) = \dfrac{6x}{(x^2 + 3)^2}$. It is negative for $x < 0$ and positive for $x > 0$, so $(0, 0)$ is a minimum.
5. **Second derivative.** $f''(x) = \dfrac{18(1 - x^2)}{(x^2 + 3)^3}$. It is positive between $-1$ and $1$ and negative outside, so there are inflection points at $\left(\pm 1, \frac{1}{4}\right)$.
6. **Draw.** Start at the bottom of a valley at the origin. Rise on each side, bend the other way at $\pm 1$, and level off below $1$.

Each step adds something the others can't tell you. If two of them disagree, one contains a mistake, which makes a sketch a good check on your algebra.
