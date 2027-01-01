---
prerequisites:
    - Limits
sub_guides: []
scope: concept
tags:
    - calculus
    - limits
---

# Continuity

One second after you drop a ball, it has fallen $5$ meters. After two seconds, it has fallen $20$. You weren't watching in between.

> **Predict:** Was there a moment when it had fallen exactly $12$ meters?

There must have been. The ball can't get from $5$ to $20$ without passing through every distance in between.

Now consider a parking garage that charges 3 dollars for up to one hour and 5 dollars for anything longer, up to two. Your bill goes from $3$ to $5$, but it is never $4$. Distance fallen changes smoothly, while the price jumps. **Continuity** is the property that separates them.

## Definition

A function $f$ is **continuous** at $a$ when

$$\lim_{x \to a} f(x) = f(a)$$

The limit says where the outputs are heading. The value says where they arrive. Continuity means the two agree. That one equation makes three claims:

1. $f(a)$ is defined.
2. $\lim_{x \to a} f(x)$ exists.
3. The two are equal.

> **Predict:** Which claim does the parking price break at $1$ hour?

The second one. The price at exactly one hour is defined: it is $3$. But the limit from the left is $3$ and the limit from the right is $5$, so there is no two-sided limit.

A function is continuous on an open interval when it is continuous at every point in it. At the endpoints of a closed interval there is only one side to approach from, so a one-sided limit is used.

You can also choose a number to *make* a function continuous. Let $f(x) = x^2$ for $x < 3$ and $f(x) = 2x + k$ for $x \ge 3$. Which $k$ works?

1. **Find the trouble spot.** Each piece is a polynomial, so the only possible break is at $x = 3$, where the formula changes.
2. **Approach from the left.** The formula is $x^2$, so the limit is $9$.
3. **Approach from the right.** The formula is $2x + k$, so the limit is $6 + k$. This is also $f(3)$.
4. **Make them equal.** $6 + k = 9$ gives $k = 3$.

## Continuous Functions

You won't need to check three claims every time, because most familiar functions are already known to be continuous:

| Functions | Where they are continuous |
|---|---|
| Polynomials, $\sin x$, $\cos x$, $e^x$ | Everywhere |
| Fractions of polynomials, $\tan x$, $\ln x$, roots | Wherever they are defined |

For polynomials and fractions of them, this is the limit laws again: they showed that substitution gives the limit, which is exactly what continuity says. For sine and cosine, picture a point moving around a circle. A small change in angle moves the point only a little, so its height changes only a little. That is the idea, not a full proof, and OpenStax 2.4 has more detail.

Sums, products and compositions of continuous functions are continuous, and so are quotients where the denominator isn't $0$. For a composition, a small change in $x$ makes a small change in the inside, which makes a small change in the outside.

This is what makes substitution safe. For example, $\cos(x^2 - 4)$ is a composition of continuous functions, so $\lim_{x \to 2} \cos(x^2 - 4) = \cos 0 = 1$.

## Discontinuities

There are three common ways for a function to break:

| Type | What happens at $a$ | Example |
|---|---|---|
| **Removable** | The limit exists, but $f(a)$ is missing or different | The ball's average speed, $\dfrac{5t^2 - 5}{t - 1}$, at $t = 1$ |
| **Jump** | The one-sided limits exist but differ | The velocity of a bouncing ball as it lands |
| **Infinite** | The function grows without bound on at least one side | $\dfrac{1}{x^2}$ at $x = 0$ |

![Three small graphs side by side. Removable: a rising line with one open circle where a point is missing. Jump: a line falling below zero, then restarting above zero after a bounce. Infinite: two branches that both shoot upward on either side of a vertical line.](images/discontinuities.svg)

> **Predict:** You may change or add one value of the function. Which of the three can you repair?

Only the removable one. Its limit exists, so you can set $f(a)$ equal to it. For the average speed, declaring the value at $t = 1$ to be $10$ fills the gap. The other two have no limit at $a$, so no choice of value can match it.

## Intermediate Value Theorem

Back to the ball. The reasoning you used there is a theorem:

> If $f$ is continuous on $[a, b]$ and $N$ is any number between $f(a)$ and $f(b)$, then $f(c) = N$ for some $c$ in $[a, b]$.

To see why, picture the horizontal line $y = N$. The graph starts on one side of it and ends on the other. A graph with no breaks has to cross the line somewhere. This is the idea, and a full proof is beyond this course.

The theorem can show that an equation has a solution, even one you can't solve by algebra. Take $x^3 + x = 1$:

1. **Move everything to one side.** Let $f(x) = x^3 + x - 1$. A solution is a place where $f(x) = 0$.
2. **Check continuity.** $f$ is a polynomial, so it is continuous everywhere.
3. **Find a change of sign.** $f(0) = -1$ and $f(1) = 1$.
4. **Conclude.** $0$ is between $-1$ and $1$, so $f(c) = 0$ for some $c$ between $0$ and $1$.

You can narrow it down by checking the middle. $f(0.5) = -0.375$ is negative, so there is a solution between $0.5$ and $1$.

> **Watch out:** It's tempting to look only for a change of sign and skip step 2. $\frac{1}{x}$ is $-1$ at $x = -1$ and $1$ at $x = 1$, but it is never $0$. It breaks at $x = 0$, so the theorem doesn't apply.

The theorem promises at least one solution. It doesn't say where it is, or whether there are more.
