---
prerequisites:
    - Derivatives
    - Continuity
sub_guides: []
scope: concept
tags:
    - calculus
    - applications
---

# Mean Value Theorem

You enter a toll road and take a ticket stamped with the time. You leave $150$ km later, $1.25$ hours after you entered. The speed limit is $110$ km/h. No camera saw you on the way.

> **Predict:** Can the toll office prove that you broke the limit?

It can. Your average speed was $\frac{150}{1.25} = 120$ km/h. If you had never gone above $110$, you would have covered at most $110 \times 1.25 = 137.5$ km. So at some moment you were speeding.

In fact, at some moment you were going *exactly* $120$. You can't average $120$ by always going slower, or by always going faster. Nobody can say when it happened, but it must have.

## The Theorem

> If $f$ is continuous on $[a, b]$ and differentiable on $(a, b)$, then there is at least one $c$ between $a$ and $b$ where
> $$f'(c) = \frac{f(b) - f(a)}{b - a}$$

The right side is the average rate of change. The left side is the rate at one instant. On a graph, some tangent line is parallel to the line joining the endpoints.

![Graph of x cubed from 0 to 3. A dashed line joins the endpoints (0, 0) and (3, 27). A solid tangent line touches the curve near x = 1.73 and is parallel to the dashed line.](images/mean-value.svg)

Here is the reason. Subtract the height of the dashed line from the height of the curve. The difference is $0$ at both ends. Either it is $0$ all the way along, or it has a highest or lowest point somewhere between. At such a point the difference is neither rising nor falling, so its slope is $0$. That means the curve and the line have the same slope there. OpenStax 4.4 writes this out in full.

To find $c$ for $f(x) = x^3$ on $[0, 3]$:

1. **Check the conditions.** A polynomial is continuous and differentiable everywhere.
2. **Find the average rate.** $\dfrac{27 - 0}{3 - 0} = 9$.
3. **Set the derivative equal to it.** $3c^2 = 9$, so $c = \pm\sqrt{3}$.
4. **Keep what lies inside the interval.** $c = \sqrt{3} \approx 1.73$.

> **Watch out:** It's tempting to skip step 1. Take $f(x) = |x|$ on $[-1, 1]$. The average rate is $0$, but the slope is always $-1$ or $1$. There is no such $c$, because $|x|$ has a corner at $0$. One bad point is enough to break the theorem.

## What It Tells You

The theorem rarely matters for the value of $c$. It matters because it turns facts about a derivative into facts about the function. Each of these holds on an interval:

- **If $f' = 0$ everywhere, $f$ is constant.** If two of its values were different, the average rate between them would not be $0$, and some $f'(c)$ would have to match it.
- **If $f' = g'$ everywhere, $f$ and $g$ differ by a constant.** Apply the first fact to $f - g$.
- **If $f' > 0$ everywhere, $f$ is increasing. If $f' < 0$, it is decreasing.** The average rate between any two points equals some $f'(c)$, so it has the same sign.

The last one may seem too plain to need a proof. But a derivative describes a single point, and "increasing" compares two points that may be far apart. The theorem is the bridge.

> **Predict:** $f(x) = \dfrac{1}{x}$ has $f'(x) = -\dfrac{1}{x^2}$, which is negative wherever it exists. Is $f(-1)$ greater than $f(1)$?

No: $f(-1) = -1$ and $f(1) = 1$. The function is decreasing on each side of $0$, but the two sides are separate intervals. You can't carry the conclusion across a point where the function breaks.
