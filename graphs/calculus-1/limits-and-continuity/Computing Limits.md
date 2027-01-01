---
scope: concept
prerequisites:
  - Limits
  - Trigonometric Functions
tags:
  - calculus
  - limits
---

# Computing Limits

A table suggested that a falling ball moves at $10$ m/s at $t = 1$. Could the true limit be $10.0000001$? No table can rule that out, and tables can do worse than that.

> **Predict:** For $f(x) = \sin\dfrac{\pi}{x}$, the inputs $0.1$, $0.01$ and $0.001$ all give exactly $0$. What is $\lim_{x \to 0} f(x)$?

It does not exist. The inputs $\frac{2}{5}, \frac{2}{9}, \frac{2}{13}, \ldots$ also approach $0$, and each of them gives $1$. The table happened to land on zeros every time. To be certain of a limit, you need algebra.

## Limit Laws

Suppose $\lim_{x \to a} f(x) = L$ and $\lim_{x \to a} g(x) = M$. Then:

| Combination | Limit |
|---|---|
| $f(x) + g(x)$ | $L + M$ |
| $f(x) - g(x)$ | $L - M$ |
| $f(x) \cdot g(x)$ | $L \cdot M$ |
| $\dfrac{f(x)}{g(x)}$ | $\dfrac{L}{M}$, if $M \neq 0$ |

Here is the idea for sums. If $f(x)$ is within $0.01$ of $L$ and $g(x)$ is within $0.01$ of $M$, their sum is within $0.02$ of $L + M$. Smaller errors going in mean a smaller error coming out, so the sum can be made as close as you like. The other laws work similarly. Division needs $M \neq 0$ because dividing by a tiny number magnifies errors. This is a sketch, and OpenStax 2.5 proves the sum law.

Use the laws to find $\lim_{x \to 2} (x^2 + 3x)$:

1. **Start with the simplest limit.** As $x \to 2$, $x$ itself approaches $2$.
2. **Build $x^2$.** It is $x \cdot x$, so the product law gives $2 \cdot 2 = 4$.
3. **Build $3x$.** The product law gives $3 \cdot 2 = 6$.
4. **Add.** The sum law gives $4 + 6 = 10$.

That is the same as putting $2$ into the formula. The same steps work for any polynomial, and for any fraction of polynomials whose denominator isn't $0$ at the point. So **try substitution first**.

## Factoring and Conjugates

Substitution fails for the ball: $\dfrac{5t^2 - 5}{t - 1}$ gives $\frac{0}{0}$ at $t = 1$.

> **Watch out:** It's tempting to decide that $\frac{0}{0}$ means the limit is $0$, or $1$, or doesn't exist. It means that substitution can't answer the question in this form. Rewrite the expression and try again.

**When the expression is a fraction of polynomials, factor.**

1. **Look for the shared factor.** Top and bottom are both $0$ at $t = 1$, so $t - 1$ divides both.
2. **Factor the top.** $5t^2 - 5 = 5(t - 1)(t + 1)$.
3. **Cancel $t - 1$.** That leaves $5(t + 1)$.
4. **Substitute again.** $5(1 + 1) = 10$.

The speed at $t = 1$ is exactly $10$ m/s.

> **Predict:** Step 3 divides by $t - 1$. Why is that allowed, when $t - 1$ is $0$ at $t = 1$?

Because the limit never uses $t = 1$. For every other $t$, $t - 1$ is not $0$, so the two expressions are equal at every point that matters.

The same steps give $\lim_{x \to 2} \dfrac{x^2 - 5x + 6}{x - 2} = \lim_{x \to 2} (x - 3) = -1$.

**When the expression has a square root, try the conjugate.** Consider $\lim_{x \to 0} \dfrac{\sqrt{x + 4} - 2}{x}$.

1. **Substitute.** You get $\frac{0}{0}$, so rewrite.
2. **Choose the conjugate.** For $\sqrt{x + 4} - 2$ it is $\sqrt{x + 4} + 2$. Multiplying the two removes the root, because $(p - q)(p + q) = p^2 - q^2$.
3. **Multiply top and bottom by it.** This multiplies by $1$, so nothing changes in value. The top becomes $(x + 4) - 4 = x$.
4. **Cancel $x$.** That leaves $\dfrac{1}{\sqrt{x + 4} + 2}$.
5. **Substitute again.** $\dfrac{1}{2 + 2} = \dfrac{1}{4}$.

In the same way, $\lim_{x \to 0} \dfrac{\sqrt{x + 25} - 5}{x} = \dfrac{1}{5 + 5} = \dfrac{1}{10}$.

If substitution gives a *nonzero* number over $0$, such as $\frac{3}{0}$, don't look for something to cancel. The outputs grow without bound there, and Limits at Infinity explains how to describe that.

## The Squeeze Theorem

Some functions can't be factored. Take $x^2 \sin\dfrac{1}{x}$ near $0$. The sine swings between $-1$ and $1$ faster and faster, and has no limit.

> **Predict:** Does multiplying by $x^2$ change that?

It does. The swings are still there, but $x^2$ shrinks them to nothing:

1. **Bound the difficult part.** A sine is never outside $-1$ to $1$, so $-1 \le \sin\frac{1}{x} \le 1$.
2. **Multiply by $x^2$.** It is positive, so the inequalities keep their direction: $-x^2 \le x^2 \sin\frac{1}{x} \le x^2$.
3. **Take the outer limits.** Both $-x^2$ and $x^2$ approach $0$.
4. **Conclude.** The function is trapped between them, so its limit is also $0$.

This is the **Squeeze Theorem**: if $g(x) \le f(x) \le h(x)$ near $a$, and $g$ and $h$ both approach $L$, then $f$ approaches $L$. There is nowhere else for it to go.

It also settles a limit you will need for the derivative of sine. With $x$ in radians,

$$\lim_{x \to 0} \frac{\sin x}{x} = 1$$

Comparing lengths in the unit circle shows that $\cos x \le \dfrac{\sin x}{x} \le 1$ for small $x \neq 0$. Since $\cos x$ approaches $1$, the fraction is squeezed to $1$. OpenStax 2.3 works through the lengths.

To find $\lim_{x \to 0} \dfrac{\sin 5x}{x}$:

1. **Compare with the known limit.** It needs the same expression inside the sine and underneath it. Here that is $5x$, but the bottom is $x$.
2. **Make them match.** Multiply top and bottom by $5$ to get $5 \cdot \dfrac{\sin 5x}{5x}$.
3. **Use the known limit.** As $x \to 0$, $5x \to 0$ too, so the fraction approaches $1$ and the answer is $5$.

> **Watch out:** It's tempting to cancel the $x$ and leave $\sin 5$. The $x$ is inside the sine, not a factor of it.
