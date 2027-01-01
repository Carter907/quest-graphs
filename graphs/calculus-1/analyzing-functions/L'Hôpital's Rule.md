---
prerequisites:
    - Limits at Infinity
    - Linear Approximation
    - Inverse Function Derivatives
sub_guides: []
scope: concept
tags:
    - calculus
    - applications
---

# L'Hôpital's Rule

Two carts leave the same spot at $t = 0$. After $t$ seconds the first has gone $e^t - 1$ meters and the second has gone $\sin(2t)$ meters. Just after the start, how do the two distances compare?

The ratio is

$$\frac{e^t - 1}{\sin(2t)}$$

At $t = 0$ it is $\frac{0}{0}$. Factoring doesn't help, because there is nothing to factor.

> **Predict:** Both carts start from the same place. What decides which one is ahead a moment later?

Their speeds do. The first starts at $e^0 = 1$ m/s, and the second at $2\cos 0 = 2$ m/s. After a very short time $t$ they have gone about $t$ and $2t$ meters, so the ratio is about $\frac{1}{2}$. When two quantities both start from $0$, their ratio is decided by their rates.

## The Rule

> If $\dfrac{f(x)}{g(x)}$ has the form $\dfrac{0}{0}$ or $\dfrac{\pm\infty}{\pm\infty}$ as $x \to a$, then
> $$\lim_{x \to a} \frac{f(x)}{g(x)} = \lim_{x \to a} \frac{f'(x)}{g'(x)}$$
> provided that the limit on the right exists or is infinite.

It assumes that $f$ and $g$ are differentiable near $a$, and that $g'$ isn't $0$ there except perhaps at $a$. The rule also works for one-sided limits and as $x \to \pm\infty$.

For $\frac{0}{0}$ the reason is linear approximation. Near $a$, $f(x) \approx f'(a)(x - a)$ and $g(x) \approx g'(a)(x - a)$, because both values at $a$ are $0$. In the ratio, $x - a$ cancels. That covers the plain case where $g'(a) \neq 0$, which is also the case that OpenStax 4.8 proves. The form with infinities needs a longer argument.

To find $\displaystyle\lim_{x \to 0} \frac{1 - \cos x}{x^2}$:

1. **Check the form.** At $x = 0$ it is $\frac{1 - 1}{0} = \frac{0}{0}$, so the rule applies.
2. **Differentiate the top and the bottom separately.** This gives $\dfrac{\sin x}{2x}$.
3. **Check the form again.** It is still $\frac{0}{0}$, so you may use the rule once more: $\dfrac{\cos x}{2}$.
4. **Substitute.** The limit is $\dfrac{1}{2}$.

> **Watch out:** It's tempting to use the quotient rule, since you see a fraction and are taking derivatives. You aren't finding the derivative of the fraction. You are comparing two rates, so each part is differentiated on its own.

> **Watch out:** Once the rule works, it's tempting to keep using it. For $\displaystyle\lim_{x \to 1} \frac{x^2 + 1}{x + 1}$, substitution gives $1$. The rule would give $\frac{2x}{1} \to 2$, which is wrong. Without $\frac{0}{0}$ or $\frac{\infty}{\infty}$, the rule says nothing. Check the form *every* time.

## Which Grows Faster?

As $x \to \infty$, both $x^2$ and $e^x$ grow without bound. Which one wins?

$$\lim_{x \to \infty} \frac{x^2}{e^x} = \lim_{x \to \infty} \frac{2x}{e^x} = \lim_{x \to \infty} \frac{2}{e^x} = 0$$

The exponential wins by so much that the ratio vanishes. Each use of the rule lowers the power by one and leaves $e^x$ alone, so the same thing happens for *any* power of $x$.

> **Predict:** And $\ln x$ against $x$?

$\displaystyle\lim_{x \to \infty} \frac{\ln x}{x} = \lim_{x \to \infty} \frac{1/x}{1} = 0$. The logarithm loses, even to small powers such as $\sqrt{x}$. In order, slowest first: logarithms, powers, exponentials.

## Other Forms

Some limits are undecided without being fractions. Rewrite them as fractions first.

**A product, $0 \cdot \infty$.** In $\displaystyle\lim_{x \to 0^+} x \ln x$, the first factor pulls toward $0$ and the second toward $-\infty$. Move $x$ to the bottom as $\frac{1}{x}$:

$$\lim_{x \to 0^+} \frac{\ln x}{1/x} = \lim_{x \to 0^+} \frac{1/x}{-1/x^2} = \lim_{x \to 0^+} (-x) = 0$$

**A power, $1^\infty$.** In $\displaystyle\lim_{x \to \infty} \left(1 + \frac{1}{x}\right)^x$, the base approaches $1$ while the exponent grows. Take the logarithm, which turns the power into a product: $x \ln\left(1 + \frac{1}{x}\right)$. Written as $\dfrac{\ln(1 + 1/x)}{1/x}$, it has the form $\frac{0}{0}$, and the rule gives

$$\lim_{x \to \infty} \frac{1}{1 + 1/x} = 1$$

That is the limit of the *logarithm*, so the original limit is $e^1 = e$.

**A difference, $\infty - \infty$.** Combine the terms into one fraction, then check its form.
