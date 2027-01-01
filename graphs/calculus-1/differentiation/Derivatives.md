---
prerequisites:
    - Computing Limits
    - Exponentials and Logarithms
sub_guides: []
scope: concept
tags:
    - calculus
    - differentiation
---

# Derivatives

A dropped ball falls $5t^2$ meters in $t$ seconds. Using a limit, you found that its speed at $t = 1$ is $10$ m/s. What is its speed at $t = 2$, or at $t = 3.7$?

You could work out a new limit each time. It would be better to do the work once and get a formula for the speed at *every* instant.

Keep $t$ as a letter. The average speed between $t$ and $t + h$ is

$$\frac{5(t + h)^2 - 5t^2}{h} = \frac{10th + 5h^2}{h} = 10t + 5h$$

> **Predict:** What is left as $h$ shrinks to $0$?

Only $10t$. The speed at any instant is $10t$, so it is $20$ m/s at $t = 2$ and $37$ m/s at $t = 3.7$. This new function, built from the old one, is its **derivative**.

## Definition

The derivative of $f$ is

$$f'(x) = \lim_{h \to 0} \frac{f(x + h) - f(x)}{h}$$

wherever this limit exists. The fraction is the average rate of change over a small step $h$, and the limit makes it the rate at $x$ itself. It is also written $\frac{d}{dx} f(x)$ or $\frac{dy}{dx}$.

On a graph, the fraction is the slope of a line through two points of the curve. As $h$ shrinks, the second point slides toward the first and the line turns into the **tangent line**. So $f'(x)$ is the slope of the curve at $x$.

![Graph of distance fallen, 5t squared, with three straight lines through the point at t = 1. Two dashed lines also pass through the curve at t = 2 and t = 1.5, with slopes 15 and 12.5. The solid tangent line touches the curve at t = 1 with slope 10.](images/tangent-line.svg)

To find the derivative of $f(x) = \dfrac{1}{x}$ from the definition:

1. **Write the fraction.** $\dfrac{\frac{1}{x + h} - \frac{1}{x}}{h}$. At $h = 0$ it is $\frac{0}{0}$, so it needs rewriting.
2. **Combine the top.** $\dfrac{1}{x + h} - \dfrac{1}{x} = \dfrac{x - (x + h)}{x(x + h)} = \dfrac{-h}{x(x + h)}$.
3. **Cancel $h$.** This is allowed because $h$ approaches $0$ without equaling it. It leaves $\dfrac{-1}{x(x + h)}$.
4. **Take the limit.** As $h \to 0$, this approaches $-\dfrac{1}{x^2}$.

> **Watch out:** It's tempting to write $f(x + h)$ as $f(x) + h$. The $h$ goes *inside* the function: replace every $x$ by $x + h$.

## Differentiability

If the limit exists at a point, $f$ is **differentiable** there. A differentiable function is always continuous. The change in $f$ equals the fraction above times $h$. If the fraction approaches a finite number while $h$ approaches $0$, their product approaches $0$, so $f$ can't jump.

> **Predict:** Does it work the other way? Is every continuous function differentiable?

No. Think of the *height* of a bouncing ball. The height never jumps, so it is continuous. But just before the bounce the graph slopes down, and just after it slopes up. At the bounce there is a sharp corner, the two one-sided slopes differ, and there is no derivative.

A derivative fails to exist at a corner, at a discontinuity, and where the tangent line is vertical, as for $\sqrt[3]{x}$ at $0$.

## Basic Rules

You rarely need the definition again once you have a few rules.

| Function | Derivative |
|---|---|
| $c$ (a constant) | $0$ |
| $x^n$ | $n x^{n-1}$ |
| $e^x$ | $e^x$ |
| $\sin x$ | $\cos x$ |
| $\cos x$ | $-\sin x$ |
| $c\,f$ | $c\,f'$ |
| $f + g$ | $f' + g'$ |

Here is where they come from:

- **Powers.** Multiplying out $(x + h)^n$ gives $x^n + n x^{n-1} h$, plus terms with $h^2$ or higher. Subtract $x^n$ and divide by $h$: only $n x^{n-1}$ has no $h$ left. This covers whole numbers, but the rule holds for every power. You have seen $n = -1$ above.
- **Sums and constant multiples.** These follow from the limit laws.
- **$e^x$.** Since $e^{x+h} - e^x = e^x(e^h - 1)$, the slope at $x$ is $e^x$ times the slope at $0$. The number $e$ is chosen to make that slope exactly $1$.
- **Sine and cosine.** These use $\lim_{h \to 0} \frac{\sin h}{h} = 1$, which is why $x$ must be in radians. OpenStax 3.5 has the proof.

To differentiate $3x^4 - 5\sqrt{x} + 2$:

1. **Rewrite roots as powers.** $3x^4 - 5x^{1/2} + 2$.
2. **Take each term separately**, by the sum rule.
3. **Bring down the power and subtract one.** $3 \cdot 4x^3 = 12x^3$, and $5 \cdot \frac{1}{2} x^{-1/2} = \dfrac{5}{2\sqrt{x}}$.
4. **Drop the constant.** It never changes, so its rate of change is $0$.

The derivative is $12x^3 - \dfrac{5}{2\sqrt{x}}$.

> **Watch out:** It's tempting to use the power rule on $e^x$ and write $x e^{x-1}$. The power rule is for a variable raised to a constant. In $e^x$ the variable is in the exponent.

The derivative of a derivative is the **second derivative**, $f''$. For the ball, the distance is $5t^2$, the speed is $10t$, and the second derivative is $10$. That is its acceleration.
