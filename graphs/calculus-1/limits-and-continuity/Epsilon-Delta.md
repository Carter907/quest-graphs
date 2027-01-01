---
prerequisites:
    - Limits
sub_guides: []
scope: concept
tags:
    - calculus
    - limits
---

# Epsilon-Delta

A cart rolls away from a wall at $2$ meters per second, starting $1$ meter from it. After $x$ seconds it is $2x + 1$ meters away. You want a photo of it at the $5$-meter mark, so you set a timer for $x = 2$.

No timer is perfect. Suppose the photo is good enough if the cart is within $1$ meter of the mark.

> **Predict:** How early or late can the timer be?

Half a second. The cart covers $2$ meters each second, so in half a second it moves $1$ meter. If the photo had to be within $0.1$ meters, the timer would have to be within $0.05$ seconds.

Whatever tolerance someone demands for the distance, you can answer with a tolerance for the timer: half as many seconds. Being able to answer *every* demand is what it means for the distance to have the limit $5$ as $x \to 2$.

## The Definition

Until now, "as close as you like" has been a phrase. The cart shows how to make it exact. Two Greek letters name the two tolerances:

- $\varepsilon$ (epsilon) is the tolerance demanded for the output.
- $\delta$ (delta) is the tolerance you answer with for the input.

We say $\lim_{x \to a} f(x) = L$ when for every $\varepsilon > 0$ there is a $\delta > 0$ such that

$$0 < |x - a| < \delta \quad \text{implies} \quad |f(x) - L| < \varepsilon$$

Read each part as a distance:

| Part | Meaning |
|---|---|
| $\lvert f(x) - L \rvert < \varepsilon$ | The output is within $\varepsilon$ of $L$ |
| $\lvert x - a \rvert < \delta$ | The input is within $\delta$ of $a$ |
| $0 < \lvert x - a \rvert$ | The input is not $a$ itself |

> **Predict:** Why does the definition leave out $x = a$?

Because a limit is about values *near* $a$. The function might have a different value at $a$, or none at all, and that must not affect the answer.

In the figure, the demand $\varepsilon = 1$ is the horizontal band and the answer $\delta = \frac{1}{2}$ is the vertical band. Every point of the line inside the vertical band is also inside the horizontal one.

![Graph of the line y = 2x + 1 through the point (2, 5). A horizontal band covers y from 4 to 6, and a vertical band covers x from 1.5 to 2.5. Inside the vertical band the line stays within the horizontal band.](images/epsilon-delta.svg)

> **Watch out:** It's tempting to find one $\delta$ that works for one $\varepsilon$ and stop. That meets a single demand, and the definition asks for all of them. The demand always comes first, and your $\delta$ may depend on it.

## Finding Delta

For the cart, common sense gave the answer. Here is the method that works in general. Show that $\lim_{x \to 2} (2x + 1) = 5$:

1. **Write the output distance.** You need to control $|(2x + 1) - 5|$.
2. **Rewrite it in terms of the input distance.** $|(2x + 1) - 5| = |2x - 4| = 2\,|x - 2|$. The output error is always twice the input error.
3. **Solve for the input distance.** $2\,|x - 2| < \varepsilon$ exactly when $|x - 2| < \frac{\varepsilon}{2}$.
4. **Choose $\delta = \frac{\varepsilon}{2}$.** This is the rule you found for the timer.
5. **Check it forward.** If $0 < |x - 2| < \frac{\varepsilon}{2}$, then $|(2x + 1) - 5| = 2\,|x - 2| < \varepsilon$. No particular $\varepsilon$ was used, so this answers every demand.

Steps 1 to 4 are how you find $\delta$. Step 5 is the actual proof.

For $\lim_{x \to 1} (8 - 6x) = 2$, the same steps give $|(8 - 6x) - 2| = 6\,|x - 1|$, so $\delta = \frac{\varepsilon}{6}$ works.

> **Watch out:** With a negative slope, it's tempting to write $-6\,|x - 1|$. A distance is never negative, so use the size of the slope.

For any line with slope $m \neq 0$, $\delta = \frac{\varepsilon}{|m|}$ works. A steeper line magnifies input errors more, so it needs a more accurate input. Curves need an extra step, because their steepness changes from point to point. OpenStax 2.5 works through some.

## When a Limit Fails

To show that a limit does *not* exist, turn the challenge around. Find one demand that nobody can meet.

Take the ball that lands at $t = 2$ with velocity near $-20$ and bounces up with velocity near $15$.

> **Predict:** Could any timer tolerance keep the velocity within $10$ of a single number $L$?

None can. However small $\delta$ is, the times within $\delta$ of $2$ include some just before landing and some just after. Their velocities are about $35$ apart. Two numbers that are both within $10$ of $L$ can be at most $20$ apart. So $\varepsilon = 10$ is a demand with no answer, and the limit does not exist.
