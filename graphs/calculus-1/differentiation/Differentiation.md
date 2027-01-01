---
prerequisites:
    - Limits and Continuity
sub_guides:
    - guide: Derivatives
      segment: '## Derivatives'
    - guide: Chain Rule
      segment: '## Chain Rule'
    - guide: Product and Quotient Rules
      segment: '## Product and Quotient Rules'
    - guide: Implicit Differentiation
      segment: '## Implicit Differentiation'
    - guide: Inverse Function Derivatives
      segment: '## Inverse Function Derivatives'
scope: topic
tags:
    - calculus
    - differentiation
---

# Differentiation

A race track follows the curve

$$x^2 + xy + y^2 = 7$$

A car passes through the point $(1, 2)$, moving to the right. In which direction is it pointing at that moment?

![A tilted oval track with the point (1, 2) marked on its upper edge. The tangent line there slopes gently downward to the right.](images/oval-track.svg)

There is no simple formula for the whole track, and three different kinds of term appear in one equation. Each idea in this unit handles one part.

## Derivatives

The direction of the car is the slope of the tangent line, and that slope is a derivative, $\frac{dy}{dx}$. It is the limit of the slopes of lines through $(1, 2)$ and a second point on the track, as the second point moves closer.

You won't need the limit itself. The first term, $x^2$, only needs the power rule: its derivative is $2x$.

## Product and Quotient Rules

The middle term, $xy$, multiplies two things that both change as the car moves. Each takes a turn:

$$\frac{d}{dx}(xy) = 1 \cdot y + x \cdot \frac{dy}{dx}$$

## Chain Rule

The last term is $y^2$. The outer function squares, and the inner function is $y$, which depends on $x$:

$$\frac{d}{dx}\, y^2 = 2y \cdot \frac{dy}{dx}$$

> **Predict:** The derivatives of the last two terms contain $\frac{dy}{dx}$, which is what you are looking for. Is that a problem?

It's a help. It means that you will get an equation with one unknown.

## Implicit Differentiation

Differentiate both sides of the track's equation and put the pieces together:

$$2x + y + x \frac{dy}{dx} + 2y \frac{dy}{dx} = 0$$

Then collect and solve:

$$\frac{dy}{dx} = -\frac{2x + y}{x + 2y}$$

At $(1, 2)$ the slope is $-\dfrac{2 + 2}{1 + 4} = -\dfrac{4}{5}$. The tangent line is $y = 2 - \frac{4}{5}(x - 1)$, which matches the figure.

## Inverse Function Derivatives

The driver wants an angle, not a slope. A line with slope $m$ makes the angle $\arctan m$ with the horizontal, so the car points about $39°$ below it.

How much does that angle depend on the exact slope? The derivative of $\arctan m$ is $\frac{1}{1 + m^2}$. At $m = -\frac{4}{5}$ that is about $0.61$, so an error of $0.01$ in the slope changes the angle by only about $0.006$ radians, or a third of a degree.

## Choosing a Rule

Ask which operation you would do *last* when evaluating the function at a number. That operation picks the first rule.

| Last operation | Rule |
|---|---|
| Adding or subtracting | Differentiate each term |
| Multiplying by a constant | Keep the constant |
| Multiplying two functions of $x$ | Product rule |
| Dividing by a function of $x$ | Quotient rule |
| Applying a function to a result | Chain rule |
| None: $x$ and $y$ are mixed in an equation | Implicit differentiation |

Many functions need more than one rule. For $x \sin(3x)$, the last operation is multiplying, so start with the product rule. One of its pieces, $\sin(3x)$, then needs the chain rule:

$$\frac{d}{dx}\, x \sin(3x) = \sin(3x) + 3x \cos(3x)$$

## Looking Ahead

You can now find a rate of change for almost any formula. The next units put those rates to work: predicting values, finding the best design, and running the process backward to recover distance from speed.
