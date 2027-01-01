---
prerequisites:
    - Implicit Differentiation
sub_guides: []
scope: concept
tags:
    - calculus
    - differentiation
---

# Inverse Function Derivatives

A dropped ball falls $d = 5t^2$ meters in $t$ seconds. After $1$ second it has fallen $5$ meters and is moving at $10$ meters per second.

> **Predict:** At that moment, how many seconds does it take per extra meter?

It takes $\frac{1}{10}$ of a second per meter. Meters per second and seconds per meter are the same rate, turned upside down.

You can confirm it. Solving for time gives $t = \sqrt{\frac{d}{5}}$, whose derivative is $\frac{1}{2\sqrt{5d}}$. At $d = 5$ that is $\frac{1}{10}$. The point is that you didn't need the formula: knowing one rate was enough to know the other.

## The Rule

If $f$ turns $a$ into $b$, its inverse $f^{-1}$ turns $b$ back into $a$. When $f'(a) \neq 0$,

$$(f^{-1})'(b) = \frac{1}{f'(a)}, \quad \text{where } b = f(a)$$

On a graph, taking the inverse swaps the $x$ and $y$ axes. A tangent line that rises $m$ for each step across now goes $m$ across for each step up, so its slope is $\frac{1}{m}$.

This works even when you can't find a formula for the inverse. Let $f(x) = x^3 + x$. To find $(f^{-1})'(2)$:

1. **Find the input that gives $2$.** You need $a^3 + a = 2$, and $a = 1$ works.
2. **Differentiate $f$.** $f'(x) = 3x^2 + 1$.
3. **Evaluate at $a$.** $f'(1) = 4$.
4. **Flip it.** $(f^{-1})'(2) = \frac{1}{4}$.

> **Watch out:** It's tempting to evaluate $f'$ at $2$, the number in the question. That $2$ is an *output* of $f$. The derivative of $f$ needs the input, which is $1$.

## Logarithms and Exponentials

The natural logarithm is the inverse of $e^x$, so implicit differentiation will find its derivative. Let $y = \ln x$ with $x > 0$.

1. **Rewrite without the logarithm.** $e^y = x$.
2. **Differentiate both sides.** $e^y \dfrac{dy}{dx} = 1$.
3. **Solve.** $\dfrac{dy}{dx} = \dfrac{1}{e^y}$.
4. **Return to $x$.** Since $e^y = x$, this is $\dfrac{1}{x}$.

$$\frac{d}{dx} \ln x = \frac{1}{x}$$

> **Predict:** Is the derivative of $\ln(5x)$ larger, smaller or the same?

It is the same. The chain rule gives $\frac{1}{5x} \cdot 5 = \frac{1}{x}$. Logarithm rules show why: $\ln(5x) = \ln 5 + \ln x$, and adding a constant doesn't change a slope.

For other bases, write everything in terms of $e$. Since $b^x = e^{x \ln b}$ for $b > 0$, the chain rule gives

$$\frac{d}{dx}\, b^x = b^x \ln b$$

The same trick settles the power rule for every power. For $x > 0$, $x^n = e^{n \ln x}$, so its derivative is $x^n \cdot \frac{n}{x} = n x^{n-1}$, whether or not $n$ is a whole number.

## Inverse Trigonometric Functions

$\arcsin x$ is the angle between $-\frac{\pi}{2}$ and $\frac{\pi}{2}$ whose sine is $x$. Let $y = \arcsin x$ with $-1 < x < 1$.

1. **Rewrite.** $\sin y = x$.
2. **Differentiate.** $\cos y \dfrac{dy}{dx} = 1$, so $\dfrac{dy}{dx} = \dfrac{1}{\cos y}$.
3. **Return to $x$.** Since $\sin^2 y + \cos^2 y = 1$, $\cos y = \pm\sqrt{1 - x^2}$.
4. **Choose the sign.** Between $-\frac{\pi}{2}$ and $\frac{\pi}{2}$, cosine is positive, so use the positive root.

For $y = \arctan x$, the same steps start from $\tan y = x$. They give $\dfrac{dy}{dx} = \cos^2 y = \dfrac{1}{1 + \tan^2 y}$, which is $\dfrac{1}{1 + x^2}$.

| Function | Derivative |
|---|---|
| $\arcsin x$ | $\dfrac{1}{\sqrt{1 - x^2}}$ |
| $\arccos x$ | $-\dfrac{1}{\sqrt{1 - x^2}}$ |
| $\arctan x$ | $\dfrac{1}{1 + x^2}$ |

The arccosine is $\frac{\pi}{2} - \arcsin x$, so its derivative only changes sign.

> **Watch out:** $\sin^{-1} x$ is another way to write $\arcsin x$, so it's tempting to read it as $\frac{1}{\sin x}$. The $-1$ means "inverse function" here, not a power, and the two have different derivatives.
