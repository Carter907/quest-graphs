---
prerequisites: []
sub_guides: []
scope: concept
tags:
    - calculus
    - precalculus
---

# Functions

A ball is dropped from a window $45$ meters up. After $t$ seconds its height in meters is $45 - 5t^2$. How high is it after $4$ seconds?

The formula gives $45 - 5(16) = -35$, which would put the ball $35$ meters underground.

> **Predict:** The arithmetic is right. What went wrong?

The formula stopped being true when the ball landed. That happened when $45 - 5t^2 = 0$, at $t = 3$. A rule isn't enough. You also need to know which inputs it applies to.

## Rule and Domain

A **function** gives exactly one output for each allowed input. The set of allowed inputs is its **domain**, and the set of outputs is its **range**. For the ball, $h(t) = 45 - 5t^2$ has domain $0 \le t \le 3$ and range $0 \le h \le 45$.

If a formula comes without a domain, use every real number for which it makes sense. Two things usually rule a number out: dividing by $0$, and an even root of a negative number. Logarithms add a third, since they need a positive input.

To find the domain of $f(x) = \dfrac{\sqrt{x - 2}}{x - 5}$:

1. **Look at the root.** It needs $x - 2 \ge 0$, so $x \ge 2$.
2. **Look at the denominator.** It can't be $0$, so $x \ne 5$.
3. **Combine the conditions.** Every $x \ge 2$ except $5$.

## Function Notation

$f(x)$ means "the output of $f$ for the input $x$". Whatever is inside the parentheses replaces *every* $x$ in the formula.

For $f(x) = x^2 - 3x$, find $f(2 + h)$:

1. **Replace each $x$ by $(2 + h)$, with parentheses.** $(2 + h)^2 - 3(2 + h)$.
2. **Expand.** $4 + 4h + h^2 - 6 - 3h$.
3. **Collect.** $h^2 + h - 2$.

> **Watch out:** It's tempting to write $f(2 + h)$ as $f(2) + h$, which would be $-2 + h$. The input changes before the rule is applied, so the change goes through the square as well. You will need this step in every derivative that you find from the definition.

## Average Rate of Change

The most useful question in calculus is how fast an output changes. Between two inputs $a$ and $b$, the **average rate of change** is

$$\frac{f(b) - f(a)}{b - a}$$

For the ball between $t = 1$ and $t = 3$, it is $\dfrac{0 - 40}{3 - 1} = -20$ m/s. The minus sign says that the height is falling.

On a graph this is the slope of the straight line through two points. If you know a slope $m$ and one point $(x_1, y_1)$, the line is

$$y - y_1 = m(x - x_1)$$

It says that the change in $y$ is $m$ times the change in $x$. A line through $(1, 40)$ with slope $-20$ is $y - 40 = -20(x - 1)$.

> **Predict:** Between $t = 0$ and $t = 1$ the ball's average rate is $-5$ m/s. Why isn't it $-20$ here too?

The ball speeds up as it falls. Only a straight line has the same rate everywhere.

## Graphs and Zeros

The graph of $f$ is every point $(x, f(x))$. A few changes to a formula move it in ways you can predict:

| Formula | Effect on the graph of $f$ |
|---|---|
| $f(x) + 3$ | Up by $3$ |
| $f(x - 3)$ | Right by $3$ |
| $-f(x)$ | Flipped top to bottom |

> **Watch out:** It's tempting to read $f(x - 3)$ as a move to the left. The new graph at $x = 3$ shows what the old one had at $0$, so everything happens $3$ units later. That is a move to the right.

A graph meets the $x$-axis at the **zeros** of $f$. To find them, factor if you can. $x^2 - 4x - 5 = (x - 5)(x + 1)$ is $0$ when either factor is $0$, at $x = 5$ and $x = -1$. If factoring fails, $ax^2 + bx + c = 0$ has the solutions $x = \dfrac{-b \pm \sqrt{b^2 - 4ac}}{2a}$.
