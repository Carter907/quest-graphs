---
prerequisites:
    - Derivatives
    - Inverse Function Derivatives
    - Mean Value Theorem
sub_guides: []
scope: concept
tags:
    - calculus
    - integration
---

# Antiderivatives

You have a recording of a ball's speed as it falls: after $t$ seconds it moves at $10t$ m/s. You have no record of its position. Can you work out how far it has fallen?

Until now you went from distance to speed by differentiating. This question runs the other way.

> **Predict:** Which function has the derivative $10t$?

$5t^2$ does, since its derivative is $5 \cdot 2t$. But so does $5t^2 + 3$, and so does $5t^2 - 100$. The speed tells you how the position changes, not where the ball started. If you measure from the point where it was dropped, the distance is $0$ at $t = 0$, and only $5t^2$ fits.

## Definition

$F$ is an **antiderivative** of $f$ on an interval when $F'(x) = f(x)$ throughout it.

If you find one, you have found them all. By the Mean Value Theorem, two functions with the same derivative on an interval differ by a constant. So the whole family is written as an **indefinite integral**:

$$\int f(x)\, dx = F(x) + C$$

The $dx$ names the variable. The $C$ stands for the starting value that the derivative can't tell you.

## Basic Antiderivatives

Every derivative rule gives an antiderivative when you read it backward.

| Function | Antiderivative |
|---|---|
| $x^n$, for $n \neq -1$ | $\dfrac{x^{n+1}}{n+1} + C$ |
| $\dfrac{1}{x}$ | $\ln \lvert x \rvert + C$ |
| $e^x$ | $e^x + C$ |
| $\cos x$ | $\sin x + C$ |
| $\sin x$ | $-\cos x + C$ |
| $\sec^2 x$ | $\tan x + C$ |
| $\dfrac{1}{1 + x^2}$ | $\arctan x + C$ |
| $\dfrac{1}{\sqrt{1 - x^2}}$ | $\arcsin x + C$ |

The reason for each is the same: differentiate the right side and you get the left. For powers, the derivative of $\frac{x^{n+1}}{n+1}$ is $\frac{(n+1)x^n}{n+1} = x^n$. When $n = -1$ that would divide by zero, and the logarithm fills the gap. The absolute value covers negative $x$, where the derivative of $\ln(-x)$ is $\frac{-1}{-x} = \frac{1}{x}$. Use the formula on one side of $0$ at a time.

Sums and constant multiples work term by term, because they do for derivatives. To find $\displaystyle\int \frac{x^3 + 4}{x^2}\, dx$:

1. **Rewrite as separate powers.** There is no rule for quotients, so divide first: $x + 4x^{-2}$.
2. **Raise each power by one and divide by the new power.** $\dfrac{x^2}{2} + 4 \cdot \dfrac{x^{-1}}{-1}$.
3. **Tidy up and add the constant.** $\dfrac{x^2}{2} - \dfrac{4}{x} + C$.
4. **Check by differentiating.** $x + \dfrac{4}{x^2}$ is the function you started with.

> **Watch out:** It's tempting to treat a product factor by factor, and to say that $\int x \cos x\, dx$ is $\frac{x^2}{2} \sin x + C$. Differentiate that and the product rule gives $x \sin x + \frac{x^2}{2} \cos x$, which is not $x \cos x$. Products have no simple rule. Step 4 always catches this.

## Finding the Constant

One known value fixes $C$.

You throw a ball straight up from a height of $2$ meters, at $12$ m/s. Gravity takes away $10$ m/s every second, so its velocity is $v(t) = 12 - 10t$. What is its height?

1. **Find the family.** $h(t) = 12t - 5t^2 + C$.
2. **Use the known value.** $h(0) = 2$, so $C = 2$.
3. **Write the answer.** $h(t) = 12t - 5t^2 + 2$.

> **Watch out:** It's tempting to set $C$ equal to the known value every time. That works here only because the other terms are $0$ at $t = 0$. If you knew $h(1) = 9$ instead, you would solve $12 - 5 + C = 9$, which also gives $C = 2$.

You could start one step earlier. The acceleration is $-10$, its antiderivative is $-10t + C$, and the starting velocity $12$ fixes that constant. Two steps backward need two known values.
