---
scope: concept
prerequisites:
  - Linear Approximation
  - Continuity
tags:
  - calculus
  - applications
---

# Newton's Method

A cart's position is $t^3 - 2t$ meters after $t$ seconds. When does it reach the $5$ meter mark?

You need to solve $t^3 - 2t = 5$. It doesn't factor nicely, and there is no simple formula to reach for. But you can make a guess and improve it.

Try $t = 2$. The cart is at $8 - 4 = 4$ meters, so it has $1$ meter to go. Its velocity is $3t^2 - 2$, which is $10$ m/s at that moment.

> **Predict:** How much longer does it need, roughly?

One meter at $10$ m/s takes about $0.1$ seconds, so a better guess is $t = 2.1$. At that time the cart is at $5.061$ meters, just past the mark. So you can do it again: it is $0.061$ meters too far, moving at $11.23$ m/s, so go back by $\frac{0.061}{11.23} \approx 0.0054$ seconds, to about $2.0946$.

Two rounds of simple arithmetic have already given four correct decimal places.

## The Method

Write the equation as $f(x) = 0$. From a guess $x_n$, the next guess is

$$x_{n+1} = x_n - \frac{f(x_n)}{f'(x_n)}$$

The fraction is *how far off you are, divided by how fast that is changing*. That is the correction you made for the cart.

On a graph, you follow the tangent line at $x_n$ to where it crosses the $x$-axis. The linear approximation at $x_n$ is $f(x_n) + f'(x_n)(x - x_n)$. Set it equal to $0$, solve for $x$, and you get the formula. You can't solve the real equation, so you solve the straight-line version and repeat.

![Graph of x cubed minus 2x minus 5. From the point on the curve at x = 3, the tangent line meets the x-axis at 2.36. From the point on the curve at 2.36, the next tangent line meets the axis at about 2.13, close to where the curve crosses.](images/newtons-method.svg)

The figure starts from $3$, a worse guess than $2$, so that the steps are large enough to see.

For the cart, with $f(x) = x^3 - 2x - 5$ and $f'(x) = 3x^2 - 2$:

1. **Move everything to one side.** The method finds where a function is $0$, so $x^3 - 2x = 5$ has to become $x^3 - 2x - 5 = 0$.
2. **Find a starting guess.** $f(2) = -1$ and $f(3) = 16$. The sign changes and $f$ is continuous, so there is a solution between them. It is probably nearer to $2$.
3. **Apply the formula, and keep all the digits you can.**

| $n$ | $x_n$ | $f(x_n)$ |
|---|---|---|
| $0$ | $2$ | $-1$ |
| $1$ | $2.1$ | $0.061$ |
| $2$ | $2.094568$ | $0.000186$ |
| $3$ | $2.094551$ | nearly $0$ |

4. **Stop when the digits you need stop changing.**
5. **Check with signs.** $f(2.0945)$ is negative and $f(2.0946)$ is positive, so the solution really is between them.

> **Watch out:** It's tempting to skip step 1 and use $f(x) = x^3 - 2x$. The method would then find where the cart is at $0$, which is a different question.

Once a guess is close, each step usually doubles the number of correct digits. The error of a linear approximation shrinks with the *square* of the distance, so a small error becomes a tiny one.

## When It Fails

The method follows a tangent line, so it goes wrong when the tangent line is a poor guide.

> **Predict:** What happens if $f'(x_n) = 0$?

The tangent line is horizontal and never reaches the axis. The formula divides by zero, and you need a different start. If $f'(x_n)$ is only *close* to zero, the next guess lands very far away.

The guesses can also go around in a circle. For $f(x) = x^3 - 3x^2 - 2x + 4$, start at $0$. The next guess is $0 - \frac{4}{-2} = 2$, and the one after that is $2 - \frac{-4}{-2} = 0$. It repeats forever, jumping over the solution at $x = 1$ each time.

If an equation has several solutions, the start decides which one you find, and it isn't always the nearest. The cure for all of these is the same: use a sign change or a rough graph to start close to the solution you want.
