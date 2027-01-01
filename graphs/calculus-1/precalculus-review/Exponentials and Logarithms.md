---
prerequisites:
    - Composition and Inverses
sub_guides: []
scope: concept
tags:
    - calculus
    - precalculus
---

# Exponentials and Logarithms

A dish holds $100$ bacteria, and their number doubles every hour. When will there be $1000$?

After $t$ hours there are $100 \cdot 2^t$. That is $800$ after $3$ hours and $1600$ after $4$, so the answer is somewhere between.

> **Predict:** Is $1000$ reached before or after $3.5$ hours?

Before. $2^{3.5} = 8\sqrt{2} \approx 11.3$, so there are already about $1130$ by then. To find the exact time you need to solve $2^t = 10$, and the unknown is in the exponent.

## Exponential Functions

An **exponential function** has a constant base and a variable exponent, like $2^x$. Its rules come from counting factors:

| Rule | Reason |
|---|---|
| $b^m \cdot b^n = b^{m+n}$ | $m$ factors and then $n$ more |
| $\dfrac{b^m}{b^n} = b^{m-n}$ | $n$ factors cancel |
| $(b^m)^n = b^{mn}$ | $n$ groups of $m$ factors |
| $b^0 = 1$ | $b^n$ divided by itself |
| $b^{-n} = \dfrac{1}{b^n}$ | It must give $b^0 = 1$ when multiplied by $b^n$ |
| $b^{1/n} = \sqrt[n]{b}$ | Its $n$th power must be $b^1$ |

For a base above $1$ the function grows, and each step to the right multiplies it by the same factor. For a base between $0$ and $1$ it shrinks. Either way it is always positive.

> **Watch out:** $x^2$ and $2^x$ look alike, and it's tempting to use the same rules for both. In $x^2$ the base varies. In $2^x$ the exponent does, and the growth is of a different kind: at $x = 20$ they are $400$ and $1048576$.

One base is special. As $n$ grows, $\left(1 + \frac{1}{n}\right)^n$ settles on a number near $2.718$, which is called $e$. The slope of $e^x$ at any point equals its height there, and this makes $e$ the natural base for calculus.

## Logarithms

A **logarithm** answers the question "which exponent?" $\log_b x$ is the power to which you raise $b$ to get $x$. So $\log_2 8 = 3$, because $2^3 = 8$. With base $e$ it is written $\ln x$, the **natural logarithm**.

It is the inverse of the exponential, so each undoes the other:

$$\ln(e^x) = x \qquad e^{\ln x} = x \ \text{ for } x > 0$$

An exponential is never $0$ or negative, so you can only take the logarithm of a positive number.

Each exponent rule turns into a logarithm rule, for positive $x$ and $y$:

- $\ln(xy) = \ln x + \ln y$, because multiplying powers adds the exponents.
- $\ln\dfrac{x}{y} = \ln x - \ln y$, because dividing subtracts them.
- $\ln(x^p) = p \ln x$, because a power of a power multiplies them.

> **Watch out:** It's tempting to split $\ln(x + y)$ into $\ln x + \ln y$. That sum is $\ln(xy)$. Try $x = y = 1$: $\ln 2 \approx 0.69$, but $\ln 1 + \ln 1 = 0$. There is no rule for the logarithm of a sum.

## Solving for an Exponent

Return to the bacteria, with $100 \cdot 2^t = 1000$:

1. **Isolate the exponential.** $2^t = 10$.
2. **Take the logarithm of both sides.** $\ln(2^t) = \ln 10$.
3. **Bring the exponent down.** $t \ln 2 = \ln 10$.
4. **Solve.** $t = \dfrac{\ln 10}{\ln 2} \approx 3.32$ hours.

> **Watch out:** It's tempting to simplify $\frac{\ln 10}{\ln 2}$ to $\ln 5$. The rule for quotients is about $\ln\frac{10}{2}$, not about one logarithm divided by another. Check: $\ln 5 \approx 1.61$, and there are only about $305$ bacteria at that time.

Any base can be written with $e$, since $b^x = e^{x \ln b}$. Suppose the caffeine in your blood halves every $5$ hours. The fraction left after $t$ hours is $\left(\frac{1}{2}\right)^{t/5} = e^{-t \ln 2 / 5} \approx e^{-0.139t}$. A negative number in the exponent means decay.
