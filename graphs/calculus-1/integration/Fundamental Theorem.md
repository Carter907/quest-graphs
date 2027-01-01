---
prerequisites:
    - Antiderivatives
    - Definite Integrals
    - Chain Rule
sub_guides: []
scope: concept
tags:
    - calculus
    - integration
---

# Fundamental Theorem

The speed of a falling ball is $10t$. Look at the area under that graph from $0$ to a moving endpoint $x$. It is a triangle with base $x$ and height $10x$, so its area is

$$\tfrac{1}{2} \cdot x \cdot 10x = 5x^2$$

The derivative of $5x^2$ is $10x$, the speed you started with.

> **Predict:** Is that a coincidence, or would it happen for any graph?

It always happens. Finding areas and finding slopes look like unrelated problems, but each undoes the other. That is the **Fundamental Theorem of Calculus**, and it comes in two parts.

## Area as a Function

> If $f$ is continuous on $[a, b]$ and $A(x) = \displaystyle\int_a^x f(t)\, dt$, then $A'(x) = f(x)$.

$A(x)$ is the area collected so far. Move the endpoint a tiny step $h$ to the right. The new area is a thin strip, about $f(x)$ high and $h$ wide, so

$$\frac{A(x + h) - A(x)}{h} \approx \frac{f(x) \cdot h}{h} = f(x)$$

As $h \to 0$, the strip gets so thin that $f$ hardly changes across it, because $f$ is continuous, and the approximation becomes exact. OpenStax 5.3 has the full proof.

In words: *area grows as fast as the graph is high*. For example, $\dfrac{d}{dx} \displaystyle\int_0^x \cos(t^2)\, dt = \cos(x^2)$, even though that integral has no simple formula.

> **Watch out:** If the upper limit is itself a function, it's tempting to forget the chain rule. $\dfrac{d}{dx} \displaystyle\int_0^{x^3} \cos(t^2)\, dt$ is $\cos(x^6) \cdot 3x^2$. The endpoint moves at the rate $3x^2$, and the area grows that much faster.

## Evaluating Integrals

> If $f$ is continuous on $[a, b]$ and $F$ is any antiderivative of $f$, then
> $$\int_a^b f(x)\, dx = F(b) - F(a)$$

The reason follows from the first part. $A$ and $F$ are both antiderivatives of $f$, so $F(x) = A(x) + C$. Then $F(b) - F(a) = A(b) - A(a)$. The constants cancel, and $A(a) = 0$, because no area has been collected yet. What is left is $A(b)$, the integral.

To find the area under $x^2$ from $0$ to $1$:

1. **Check that the function is continuous on the interval.** $x^2$ is.
2. **Find an antiderivative.** $F(x) = \dfrac{x^3}{3}$. You may leave out $C$, since it would cancel.
3. **Subtract: upper limit minus lower limit.** $F(1) - F(0) = \dfrac{1}{3}$.

This region has a curved edge, and there was no limit to work out. The subtraction is often written $\left[\dfrac{x^3}{3}\right]_0^1$.

> **Watch out:** It's tempting to skip the lower limit when it is $0$. For $\displaystyle\int_0^\pi \sin x\, dx = \left[-\cos x\right]_0^\pi$, the value at $0$ is $-1$, not $0$. The integral is $1 - (-1) = 2$.

> **Predict:** $\dfrac{1}{x^2}$ is always positive. The formula gives $\displaystyle\int_{-1}^{1} \frac{1}{x^2}\, dx = \left[-\frac{1}{x}\right]_{-1}^{1} = -2$. What went wrong?

A positive function can't have a negative area. The function breaks at $0$, inside the interval, so the theorem doesn't apply. That is why step 1 comes first.

## Net Change

Read the formula again with $f = F'$:

$$\int_a^b F'(x)\, dx = F(b) - F(a)$$

**Adding up a rate gives the total change.** For velocity this is displacement. It works just as well for any other rate.

A tank holds $20$ liters. Water flows in at $6 - 2t$ liters per minute, and a negative value means that it flows out. How much is in the tank after $4$ minutes?

$$20 + \int_0^4 (6 - 2t)\, dt = 20 + \left[6t - t^2\right]_0^4 = 20 + 8 = 28 \text{ liters}$$

> **Watch out:** It's tempting to answer $8$. The integral gives the *change*. Add the amount that was there at the start.
