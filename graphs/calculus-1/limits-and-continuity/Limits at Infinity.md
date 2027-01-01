---
prerequisites:
    - Computing Limits
sub_guides: []
scope: concept
tags:
    - calculus
    - limits
---

# Limits at Infinity

A skydiver jumps from a plane. Gravity speeds them up, but the faster they fall, the harder the air pushes back. Suppose their speed in meters per second after $t$ seconds is modeled by

$$v(t) = \frac{50t}{t + 4}$$

> **Predict:** Does the speed keep growing forever, or does it settle?

| Time $t$ (s) | $4$ | $16$ | $96$ | $996$ |
|---|---|---|---|---|
| Speed $v(t)$ (m/s) | $25$ | $40$ | $48$ | $49.8$ |

It always increases, yet it never passes $50$. The speed closes in on $50$ m/s without reaching it. You already have a tool for "closes in on": a limit. The new part is that the input isn't approaching a number. It is growing without bound.

## End Behavior

We write

$$\lim_{x \to \infty} f(x) = L$$

when $f(x)$ gets as close to $L$ as you like for all sufficiently large $x$. For the skydiver, $\lim_{t \to \infty} v(t) = 50$. The graph levels off along the line $y = L$, which is called a **horizontal asymptote**.

The limit as $x \to -\infty$ works the same way for large negative inputs. It describes the other end of the graph and can have a different value.

Most of these limits come down to one fact: $\frac{1}{x^n} \to 0$ as $x \to \pm\infty$ for any positive integer $n$. Dividing $1$ by a larger and larger number leaves less and less.

> **Watch out:** It's tempting to think that a graph can never touch its asymptote, because the skydiver never reaches $50$. In general it can. $\frac{\sin x}{x}$ approaches $0$ but crosses the line $y = 0$ again and again. An asymptote describes where the ends of the graph are heading and nothing else.

## Rational Functions

A table suggested $50$. Here is how to be certain:

1. **See why substitution is no help.** As $t$ grows, the top and bottom of $\dfrac{50t}{t + 4}$ both grow without bound. The form $\frac{\infty}{\infty}$ settles nothing, like $\frac{0}{0}$.
2. **Divide every term by the highest power in the denominator**, here $t$. Doing this to both top and bottom leaves the value unchanged: $\dfrac{50}{1 + \frac{4}{t}}$.
3. **Send the small terms to $0$.** As $t \to \infty$, $\frac{4}{t} \to 0$.
4. **Read off the limit.** $\dfrac{50}{1 + 0} = 50$.

> **Watch out:** It's tempting to say $\frac{\infty}{\infty} = 1$, because the top and bottom look the same. Here it turned out to be $50$. The answer depends on how fast each part grows.

The same steps, dividing by $x^2$, give

$$\lim_{x \to \infty} \frac{3x^2 + 5x}{2x^2 - 7} = \lim_{x \to \infty} \frac{3 + \frac{5}{x}}{2 - \frac{7}{x^2}} = \frac{3}{2}$$

> **Predict:** Only the highest powers survived. What happens when the top and bottom have different degrees?

For large $x$, $\dfrac{7x}{x^2 + 1}$ behaves like $\dfrac{7x}{x^2} = \dfrac{7}{x}$, which goes to $0$. Turned around, $\dfrac{x^2 + 1}{7x}$ behaves like $\dfrac{x}{7}$, which grows without bound. So you can compare degrees:

| Degree of the numerator | Limit as $x \to \infty$ |
|---|---|
| Lower | $0$ |
| Equal | Ratio of the leading coefficients |
| Higher | $\infty$ or $-\infty$, so no horizontal asymptote |

Roots need one extra check. For $\dfrac{\sqrt{x^2 + 1}}{x}$, the top behaves like $\sqrt{x^2}$, which is $|x|$ and not $x$. For positive $x$ the fraction approaches $1$, and for negative $x$ it approaches $-1$. This graph has two horizontal asymptotes, one at each end.

## Infinite Limits

So far the input has grown without bound. Now let the output do it. A trip of $100$ km at speed $v$ takes $\frac{100}{v}$ hours.

> **Predict:** What happens to the travel time as your speed drops toward $0$?

At $10$, $1$ and $0.1$ km/h, the trip takes $10$, $100$ and $1000$ hours. The time grows past every bound, and we write

$$\lim_{v \to 0^+} \frac{100}{v} = \infty$$

Infinity is not a number, so this limit does not exist in the ordinary sense. The notation tells you *how* it fails. When $f(x)$ goes to $\infty$ or $-\infty$ from at least one side of $a$, the line $x = a$ is a **vertical asymptote**.

To find the vertical asymptotes of $f(x) = \dfrac{2x + 1}{x - 1}$:

1. **Find where the denominator is $0$.** That is $x = 1$.
2. **Check the numerator there.** It is $3$, not $0$. A number near $3$ divided by a tiny number is huge, so $x = 1$ is a vertical asymptote.
3. **Find the sign on the right.** For $x$ slightly above $1$, $x - 1$ is positive, so $f(x) \to \infty$.
4. **Find the sign on the left.** For $x$ slightly below $1$, $x - 1$ is negative, so $f(x) \to -\infty$.

The degrees are equal, so there is also a horizontal asymptote at $y = 2$.

![Graph of y = (2x + 1)/(x - 1) in two branches. The left branch falls toward negative infinity and the right branch rises toward infinity at the dashed vertical line x = 1. Both ends level off at the dashed horizontal line y = 2.](images/asymptotes.svg)

The two sides can also agree. In $\dfrac{1}{(x + 3)^2}$ the denominator is a square, so it is positive on both sides, and the limit at $-3$ is $\infty$.

> **Watch out:** It's tempting to call every zero of the denominator an asymptote. In $\dfrac{x^2 + x - 2}{x - 1}$ the numerator is also $0$ at $x = 1$. Cancelling leaves $x + 2$, so the graph has a hole there, not an asymptote. Always do step 2.
