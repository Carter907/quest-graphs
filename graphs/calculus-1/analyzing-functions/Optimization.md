---
prerequisites:
    - Curve Sketching
sub_guides: []
scope: concept
tags:
    - calculus
    - applications
---

# Optimization

A can must hold $1000$ cubic centimeters, or one liter. Which shape uses the least metal?

> **Predict:** Should the can be tall and thin, short and wide, or something between?

A very thin can has to be extremely tall, so its side uses a lot of metal. A very short can has to be extremely wide, so its top and bottom use a lot. The best shape is somewhere between, and a derivative finds it.

## The Method

1. **Name the quantities, and say what should be smallest.** Let $r$ be the radius and $h$ the height, in centimeters. The metal is the top, the bottom and the side: $S = 2\pi r^2 + 2\pi r h$.
2. **Use the requirement to remove a variable.** The volume is fixed, so $\pi r^2 h = 1000$ and $h = \dfrac{1000}{\pi r^2}$. Then

$$S(r) = 2\pi r^2 + \frac{2000}{r}$$

3. **Say which values are allowed.** Any $r > 0$.
4. **Find the critical points.** $S'(r) = 4\pi r - \dfrac{2000}{r^2}$. This is $0$ when $r^3 = \dfrac{500}{\pi}$, so $r \approx 5.42$.
5. **Show that it really is the minimum.** For smaller $r$, $S'$ is negative, and for larger $r$ it is positive. So $S$ falls all the way to this point and rises ever after. Nothing else can be lower.
6. **Answer the question that was asked.** $h = \dfrac{1000}{\pi r^2} \approx 10.84$. The can is about $10.8$ cm wide and $10.8$ cm tall, and uses about $554$ square centimeters of metal.

The height equals the width, exactly: $h = 2r$ for any volume. Real cans are often taller, because makers also care about waste when cutting circles, and about how a can fits a hand.

> **Watch out:** It's tempting to differentiate $S = 2\pi r^2 + 2\pi rh$ right away, treating $h$ as a constant. But $h$ has to change whenever $r$ does, or the volume is wrong. Get down to one variable first.

> **Watch out:** It's just as tempting to stop at $r \approx 5.42$. Reread the question. It may ask for the shape, the radius or the amount of metal.

## Closed Intervals

Sometimes the allowed values have two ends, and the ends are included. Then the search is shorter. A continuous function on a closed interval $[a, b]$ always has a largest and a smallest value. This is the **Extreme Value Theorem**, and its proof is beyond this course.

Those values can occur only at critical points or at the ends. Anywhere else, the function is rising or falling, so there is something higher on one side and lower on the other.

Take the cart with position $s(t) = t^3 - 6t^2 + 9t$, watched from $t = 0$ to $t = 5$. How far forward does it get?

1. **Find the critical points inside.** $s'(t) = 3(t - 1)(t - 3)$, so $t = 1$ and $t = 3$.
2. **Compare the values there and at both ends.**

| $t$ | $0$ | $1$ | $3$ | $5$ |
|---|---|---|---|---|
| $s(t)$ | $0$ | $4$ | $0$ | $20$ |

The largest is $20$, at the end $t = 5$.

> **Watch out:** It's tempting to answer $4$, because $t = 1$ is a local maximum. A local maximum only beats its neighbors. On a closed interval, always check the ends.

> **Predict:** Would the answer change if you watched only until $t = 3.5$?

Yes. $s(3.5) = 0.875$, which is less than $4$, so now the local maximum is the largest value. The function is the same, but the interval matters.

## A Second Example

You cut equal squares from the corners of a $12$ cm square sheet and fold up the sides to make an open box. Which cut gives the most volume?

With a cut of $x$ cm, the base is $12 - 2x$ on each side and the height is $x$, so $V(x) = x(12 - 2x)^2$ for $0 \le x \le 6$. The product and chain rules give

$$V'(x) = (12 - 2x)^2 - 4x(12 - 2x) = (12 - 2x)(12 - 6x)$$

The critical points are $x = 2$ and $x = 6$. Since $V(0) = V(6) = 0$ and $V(2) = 128$, a $2$ cm cut is best.
