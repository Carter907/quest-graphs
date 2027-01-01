---
scope: concept
prerequisites:
  - Chain Rule
  - Product and Quotient Rules
tags:
  - calculus
  - differentiation
---

# Implicit Differentiation

A runner is on a circular track with equation $x^2 + y^2 = 100$. At the point $(6, 8)$, what is the slope of the track?

You could solve for $y$, but you get two formulas, $y = \sqrt{100 - x^2}$ and $y = -\sqrt{100 - x^2}$, and have to choose. For many curves you can't solve for $y$ at all.

> **Predict:** At $(6, 8)$, on the upper right of the circle, does the track slope up or down as $x$ increases?

It slopes down. So the answer should be negative, and there is a way to find it without solving for $y$.

## The Idea

Near $(6, 8)$ the track is the graph of *some* function of $x$, even if you never write its formula. Call it $y$. The equation $x^2 + y^2 = 100$ is true for every $x$ near $6$. If two functions are equal all along an interval, their derivatives are equal too. So you may differentiate both sides.

The only new step is a term such as $y^2$. Since $y$ is a function of $x$, $y^2$ is a composition: something squared, with $y$ inside. The chain rule gives

$$\frac{d}{dx}\, y^2 = 2y \cdot \frac{dy}{dx}$$

> **Watch out:** It's tempting to write only $2y$. That is the derivative with respect to $y$, but you are differentiating with respect to $x$. Every time you differentiate a $y$, a factor $\frac{dy}{dx}$ appears.

## The Method

For the track:

1. **Differentiate both sides with respect to $x$.** $2x + 2y \dfrac{dy}{dx} = 0$. The right side is $0$ because $100$ is constant.
2. **Collect the $\frac{dy}{dx}$ terms on one side.** $2y \dfrac{dy}{dx} = -2x$.
3. **Solve for $\frac{dy}{dx}$.** $\dfrac{dy}{dx} = -\dfrac{x}{y}$, as long as $y \neq 0$.
4. **Substitute the point.** At $(6, 8)$ the slope is $-\dfrac{6}{8} = -\dfrac{3}{4}$.

You can check this with geometry. The radius to $(6, 8)$ has slope $\frac{8}{6} = \frac{4}{3}$, and a tangent to a circle is perpendicular to the radius, so its slope is $-\frac{3}{4}$.

The answer contains both $x$ and $y$. That is expected: the circle has two points with $x = 6$, and their slopes differ.

> **Predict:** The formula fails when $y = 0$. What does the track look like there?

Those are the points $(10, 0)$ and $(-10, 0)$, where the circle is vertical. A vertical line has no slope, so the formula is right to fail.

## Products of x and y

The curve $x^3 + y^3 = 6xy$ makes a loop, and you can't easily solve it for $y$. Find its slope at $(3, 3)$.

1. **Check that the point is on the curve.** $27 + 27 = 54$ and $6 \cdot 3 \cdot 3 = 54$.
2. **Differentiate the left side.** $3x^2 + 3y^2 \dfrac{dy}{dx}$.
3. **Differentiate the right side.** $xy$ is a product of two functions of $x$, so it needs the product rule: $6\left(1 \cdot y + x \dfrac{dy}{dx}\right) = 6y + 6x \dfrac{dy}{dx}$.
4. **Collect and factor.** $(3y^2 - 6x) \dfrac{dy}{dx} = 6y - 3x^2$.
5. **Solve.** $\dfrac{dy}{dx} = \dfrac{6y - 3x^2}{3y^2 - 6x} = \dfrac{2y - x^2}{y^2 - 2x}$.
6. **Substitute.** $\dfrac{6 - 9}{9 - 6} = -1$.

> **Watch out:** It's tempting to treat $6xy$ like $6x$ with a constant attached and write $6y$. Both $x$ and $y$ are changing, so both take a turn.

If you need the slope only at one point, you can substitute the numbers right after step 3. The algebra is often shorter. Don't substitute *before* differentiating, because that turns the variables into constants.

With the slope, the tangent line follows. At $(3, 3)$ with slope $-1$, it is $y - 3 = -(x - 3)$, or $y = 6 - x$.
