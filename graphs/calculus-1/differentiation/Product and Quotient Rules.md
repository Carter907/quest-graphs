---
scope: concept
prerequisites:
  - Derivatives
tags:
  - calculus
  - differentiation
---

# Product and Quotient Rules

A rectangular metal plate is heating up and expanding. Right now it is $4$ cm wide and $3$ cm high. The width is growing at $0.2$ cm per minute and the height at $0.1$ cm per minute.

> **Predict:** How fast is the area growing? Is it $0.2 \times 0.1$?

That would be $0.02$ cm² per minute, which is far too small. The wider plate gains a strip along its whole height, which alone adds $0.2 \times 3 = 0.6$ cm² per minute. The extra height adds a strip along the whole width, another $4 \times 0.1 = 0.4$. The area is growing at $1$ cm² per minute.

## Product Rule

Call the width $f$ and the height $g$. The same reasoning gives, for any two differentiable functions,

$$(f g)' = f' g + f g'$$

Each function takes a turn at changing while the other stays as it is.

![A rectangle with sides f and g. A strip along the right side is labeled as the change in f times g. A strip along the top is labeled f times the change in g. The small corner where the strips meet is the product of the two changes.](images/product-strips.svg)

The figure also shows a corner, where both changes multiply. If the time step is a tenth as long, each strip is a tenth as big, but the corner is a hundredth as big. After dividing by the time step and taking the limit, the strips remain and the corner vanishes. This is the idea, and OpenStax 3.3 has the full proof.

To differentiate $t^2 \sin t$:

1. **Name the two factors.** $f = t^2$ and $g = \sin t$.
2. **Differentiate each one.** $f' = 2t$ and $g' = \cos t$.
3. **Let each take its turn.** $f'g + fg' = 2t \sin t + t^2 \cos t$.

In the same way, $\frac{d}{dx}(x e^x) = e^x + x e^x = (1 + x)e^x$.

> **Watch out:** It's tempting to multiply the derivatives, because sums work term by term. Test the idea on $x \cdot x$. It would give $1 \cdot 1 = 1$, but the derivative of $x^2$ is $2x$.

## Quotient Rule

A skydiver's speed is modeled by $v(t) = \dfrac{50t}{t + 4}$. How quickly is it still increasing after $6$ seconds? You need the derivative of a quotient.

You can get it from the product rule. Let $q = \frac{f}{g}$, so $f = q g$. Then $f' = q' g + q g'$. Solve for $q'$, and replace $q$ by $\frac{f}{g}$:

$$\left( \frac{f}{g} \right)' = \frac{f' g - f g'}{g^2}$$

wherever $g \neq 0$. This isn't a full proof. It shows what $q'$ must be if it exists, but not that it exists.

For the skydiver:

1. **Name the parts.** Top $f = 50t$, bottom $g = t + 4$.
2. **Differentiate each one.** $f' = 50$ and $g' = 1$.
3. **Substitute, keeping the order.** $v'(t) = \dfrac{50(t + 4) - 50t \cdot 1}{(t + 4)^2}$.
4. **Simplify the top only.** $v'(t) = \dfrac{200}{(t + 4)^2}$.

At $t = 6$ this is $\frac{200}{100} = 2$, so the speed is still increasing by $2$ m/s each second. As $t$ grows, the derivative approaches $0$, which fits a speed that levels off at $50$.

> **Watch out:** In the product rule the order doesn't matter, so it's tempting to be careless here too. The top is a subtraction, and swapping the terms changes the sign. Start with the derivative of the *top*.

> **Predict:** $\tan x = \dfrac{\sin x}{\cos x}$. What is its derivative?

The rule gives $\dfrac{\cos x \cdot \cos x - \sin x \cdot (-\sin x)}{\cos^2 x}$. The top is $\cos^2 x + \sin^2 x = 1$, so

$$\frac{d}{dx} \tan x = \frac{1}{\cos^2 x} = \sec^2 x$$

## When You Don't Need Them

Check for something easier first:

- **A constant factor or divisor.** For $\dfrac{x^3}{7}$, use $\frac{1}{7} \cdot 3x^2$.
- **A single term underneath.** Divide first: $\dfrac{x^4 + 6x}{x} = x^3 + 6$ for $x \neq 0$, and its derivative is $3x^2$.
- **Powers of the same variable.** Combine them: $x^2 \cdot x^5 = x^7$.

The rules would give the same answers with more algebra, and more chances for a slip.
