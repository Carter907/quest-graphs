---
prerequisites:
    - Fundamental Theorem
sub_guides: []
scope: concept
tags:
    - calculus
    - integration
---

# Area Between Curves

Two carts start side by side. After $t$ seconds, cart A moves at $4t - t^2$ m/s and cart B at $t$ m/s. How far ahead is cart A when B becomes as fast as A?

> **Predict:** On a graph of the two speeds, what shows A's lead?

The distance each cart has gone is the area under its own graph. The lead is the difference, which is the region *between* the two graphs.

## The Method

![Graph of the speeds of the two carts. Cart A's curve rises and bends over, and cart B's line rises steadily. They meet at t = 0 and t = 3, and the region between them is shaded.](images/two-carts.svg)

1. **Find where the graphs meet.** $4t - t^2 = t$ gives $3t - t^2 = 0$, so $t = 0$ and $t = 3$. These are the limits.
2. **Decide which is on top.** Test a point between. At $t = 1$, A moves at $3$ m/s and B at $1$ m/s, so A is on top.
3. **Integrate top minus bottom.**

$$\int_0^3 \big((4t - t^2) - t\big)\, dt = \int_0^3 (3t - t^2)\, dt = \left[\frac{3t^2}{2} - \frac{t^3}{3}\right]_0^3 = \frac{27}{2} - 9 = 4.5$$

Cart A is $4.5$ meters ahead.

In general, if $f(x) \ge g(x)$ on $[a, b]$, the area between them is

$$\int_a^b \big(f(x) - g(x)\big)\, dx$$

The reason is a Riemann sum. A thin strip at $x$ has height $f(x) - g(x)$ and width $\Delta x$. The height is right even if one or both graphs are below the axis, since it is only the distance from one to the other.

> **Watch out:** It's tempting to lose the parentheses and write $4t - t^2 - t$ as you go. That works here, but with $g(x) = x - 2$ the minus sign has to reach both terms. Write the parentheses first, and simplify after.

## Curves That Cross

Find the total area between $y = x^3$ and $y = x$ from $-1$ to $1$.

> **Predict:** What does $\displaystyle\int_{-1}^{1} (x - x^3)\, dx$ give?

It gives $0$, but the region clearly has some area. The graphs cross at $0$ and trade places. On the left $x^3$ is on top, so $x - x^3$ is negative there, and the two halves cancel.

Split the interval at each crossing, and use top minus bottom on each part:

$$\int_{-1}^{0} (x^3 - x)\, dx + \int_0^1 (x - x^3)\, dx = \frac{1}{4} + \frac{1}{4} = \frac{1}{2}$$

> **Watch out:** An answer of $0$ is easy to spot, but a partial cancellation is not. Always solve $f(x) = g(x)$ first and look for crossings *inside* the interval.

Whether to split depends on the question. For the carts, the integral without splitting would still give the lead, with a negative value meaning that B is ahead. Split only when you want area, where everything counts as positive.

## Slicing Sideways

The region between $x = y^2$ and $x = y + 6$ is awkward with vertical strips, because at the left end the parabola is both the top and the bottom. Horizontal strips are simpler. Each runs from the left curve to the right one.

1. **Find where they meet.** $y^2 = y + 6$ gives $(y - 3)(y + 2) = 0$, so $y = -2$ and $y = 3$.
2. **Decide which is on the right.** At $y = 0$, the line is at $6$ and the parabola at $0$. The line is.
3. **Integrate right minus left, with respect to $y$.**

$$\int_{-2}^{3} (y + 6 - y^2)\, dy = \left[\frac{y^2}{2} + 6y - \frac{y^3}{3}\right]_{-2}^{3} = \frac{27}{2} + \frac{22}{3} = \frac{125}{6}$$

Choose the direction in which each strip runs between the same two curves all the way across.
