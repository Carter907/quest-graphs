---
prerequisites:
    - Chain Rule
sub_guides: []
scope: concept
tags:
    - calculus
    - applications
---

# Linear Approximation

One second after you drop a ball, it has fallen $5$ meters and is moving at $10$ m/s. About how far will it have fallen a tenth of a second later?

You don't need the formula $5t^2$ for this. At $10$ m/s, the ball covers about $1$ meter in $0.1$ seconds, so it has fallen about $6$ meters.

> **Predict:** Is $6$ meters slightly too much or slightly too little?

Too little, because the ball keeps speeding up during that tenth of a second. The true distance is $5(1.1)^2 = 6.05$ meters. The estimate is off by $5$ centimeters, and it used only two facts: where the ball was, and how fast it was going.

## The Tangent Line as an Estimate

The same thinking works for any function that has a derivative. Start at a point $a$ where you know the value, and assume that the rate stays at $f'(a)$:

$$L(x) = f(a) + f'(a)(x - a)$$

This is the **linear approximation** of $f$ at $a$. Read it as *known value, plus rate times distance moved*. Its graph is the tangent line at $a$.

It works because of what a derivative is. The fraction $\dfrac{f(x) - f(a)}{x - a}$ approaches $f'(a)$, so for $x$ near $a$ the two are nearly equal. Multiply by $x - a$, and you have $f(x) \approx f(a) + f'(a)(x - a)$.

To estimate $\sqrt{4.1}$ without a calculator:

1. **Choose the function.** $f(x) = \sqrt{x}$.
2. **Choose $a$.** It should be close to $4.1$ and easy to work with: $a = 4$, where $f(4) = 2$.
3. **Find the rate at $a$.** $f'(x) = \dfrac{1}{2\sqrt{x}}$, so $f'(4) = \dfrac{1}{4}$.
4. **Move along the tangent line.** $L(4.1) = 2 + \frac{1}{4}(0.1) = 2.025$.

A calculator gives $2.02485$, so the estimate is correct to three decimal places.

> **Watch out:** It's tempting to find the rate at $4.1$, since that is the number you were asked about. But $f'(4.1)$ contains $\sqrt{4.1}$, which is what you don't know. The value and the rate both come from $a$.

One case is worth remembering. At $a = 0$, $\sin x$ has value $0$ and slope $1$, so $\sin x \approx x$ for small angles in radians. For example, $\sin(0.1) = 0.0998\ldots$

## How Good Is the Estimate?

![Graph of the square root of x with its tangent line at x = 4. Near 4 the two can't be told apart. Farther away the line runs above the curve, and at x = 8 the gap is clearly visible.](images/linear-approximation.svg)

The figure shows two things about the error.

**It grows quickly with distance.** For the ball, moving $0.1$ seconds from $t = 1$ gave an error of $0.05$ meters. Moving $0.2$ seconds gives an error of $0.2$ meters. Twice the distance made four times the error.

**Its direction depends on how the curve bends.** The curve of $\sqrt{x}$ bends downward, away from its tangent line, so the line is above it and the estimate is too high. The ball's curve $5t^2$ bends upward, so the estimate was too low.

> **Predict:** The curve of $e^x$ bends upward. Is its linear approximation too high or too low?

It is too low, on both sides of $a$, because the whole curve lies above the tangent line.

## Errors in Measurement

The same idea tells you how a small measuring error spreads. Suppose you measure the side of a cube as $10$ cm, and you could be wrong by $0.1$ cm. How wrong could the volume be?

The volume is $V = s^3$, so its rate of change is $3s^2 = 300$ at $s = 10$. A change of $0.1$ in $s$ changes $V$ by about $300 \times 0.1 = 30$ cubic centimeters.

With $ds$ for the small change in $s$, this is written $dV = 3s^2\, ds$. The quantities $ds$ and $dV$ are called **differentials**, and in general $dy = f'(x)\, dx$.

> **Watch out:** $30$ sounds like a large error, so it's tempting to call the measurement bad. Compare it to the total: $30$ out of $1000$ is $3\%$. The side was uncertain by $1\%$, and cubing made that about three times as large.
