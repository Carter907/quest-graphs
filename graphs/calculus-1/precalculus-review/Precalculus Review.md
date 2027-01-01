---
prerequisites: []
sub_guides:
    - guide: Functions
      segment: '## Functions'
    - guide: Composition and Inverses
      segment: '## Composition and Inverses'
    - guide: Trigonometric Functions
      segment: '## Trigonometric Functions'
    - guide: Exponentials and Logarithms
      segment: '## Exponentials and Logarithms'
scope: topic
tags:
    - calculus
    - precalculus
---

# Precalculus Review

This unit is optional. If the readiness quiz goes well, you can start with Limits and Continuity and come back when something looks unfamiliar.

A weight hangs from a spring. You pull it down by $10$ cm and let go. After $t$ seconds its distance from the resting position, in centimeters, is

$$y(t) = 10\, e^{-t/5} \cos(\pi t)$$

When does it first pass the resting position? And after how long are the swings smaller than $1$ cm? To read this one formula you need everything in the unit.

## Functions

Start with what goes in and what comes out. The input is time, and the motion begins when you let go, so the domain is $t \ge 0$. At the start, $y(0) = 10 \cdot 1 \cdot 1 = 10$, as it should be.

A positive output means that the weight is on the side where you released it, and a negative output means the other side. When the weight passes the resting position, the output is $0$. So the first question asks for a zero of $y$.

## Composition and Inverses

The formula is a product of two parts, and each part is a composition. In $e^{-t/5}$ the inner function is $-\frac{t}{5}$ and the outer one is $e^u$. In $\cos(\pi t)$ the inner function is $\pi t$.

A product is $0$ only if one of its factors is. An exponential is never $0$, so the zeros come from the cosine alone.

## Trigonometric Functions

The cosine is $0$ when its angle is $\frac{\pi}{2}$, at the top of the unit circle. So $\pi t = \frac{\pi}{2}$, which gives $t = \frac{1}{2}$. The weight first passes the resting position after half a second.

> **Predict:** How long does one full swing take?

The cosine repeats when its angle grows by $2\pi$. The angle is $\pi t$, so that takes $2$ seconds.

## Exponentials and Logarithms

The cosine always stays between $-1$ and $1$, so $10e^{-t/5}$ sets the size of the swings. It shrinks steadily. To find when it reaches $1$ cm, solve

$$10e^{-t/5} = 1$$

Divide by $10$ and take logarithms: $-\frac{t}{5} = \ln\frac{1}{10} = -\ln 10$. So $t = 5\ln 10 \approx 11.5$ seconds.

You know where the weight is at every moment. How *fast* it is moving is a question for calculus.

## Are You Ready?

Try each task in your head or on paper. If one gives you trouble, read that guide first.

| Can you... | If not, read | You will need it for |
|---|---|---|
| Expand $f(3 + h)$ for $f(x) = x^2$? | Functions | The definition of the derivative |
| Write the line through a point with a given slope? | Functions | Tangent lines |
| Name the inner and outer function in $(2x - 1)^4$? | Composition and Inverses | The chain rule |
| Give $\sin\frac{\pi}{3}$ without a calculator? | Trigonometric Functions | Limits and derivatives with angles |
| Solve $e^{2t} = 5$? | Exponentials and Logarithms | Growth, decay and integrals |
