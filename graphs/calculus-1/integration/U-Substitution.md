---
prerequisites:
    - Antiderivatives
    - Chain Rule
    - Fundamental Theorem
sub_guides: []
scope: concept
tags:
    - calculus
    - integration
---

# U-Substitution

You stand $3$ meters from a straight track while a cart rolls past. At time $t$, the distance between you is growing at

$$\frac{t}{\sqrt{t^2 + 9}} \text{ m/s}$$

How much does the distance grow between $t = 0$ and $t = 4$?

By the Fundamental Theorem, you need an antiderivative. It isn't in the table, and there is no rule for quotients.

> **Predict:** The top is $t$. How is that related to the derivative of $t^2 + 9$?

The derivative is $2t$, so the top is half of it. That is the mark the chain rule leaves behind: a function inside another, with the inside's derivative as a factor. **U-substitution** reverses the chain rule.

## The Method

If $F' = f$, the chain rule says that the derivative of $F(g(x))$ is $f(g(x)) \cdot g'(x)$. Read backward, with $u = g(x)$ and $du = g'(x)\, dx$:

$$\int f(g(x))\, g'(x)\, dx = \int f(u)\, du = F(u) + C$$

For $\displaystyle\int \frac{t}{\sqrt{t^2 + 9}}\, dt$:

1. **Choose $u$.** Take the inside of the composition: $u = t^2 + 9$.
2. **Find $du$.** $du = 2t\, dt$.
3. **Match what you have.** The integral contains $t\, dt$, which is $\frac{1}{2}\, du$.
4. **Rewrite everything in $u$.** $\displaystyle\int \frac{1}{\sqrt{u}} \cdot \frac{1}{2}\, du = \frac{1}{2} \int u^{-1/2}\, du$. No $t$ may be left.
5. **Integrate.** $\frac{1}{2} \cdot 2u^{1/2} + C = \sqrt{u} + C$.
6. **Go back to the original variable.** $\sqrt{t^2 + 9} + C$.
7. **Check by differentiating.** The chain rule gives $\dfrac{2t}{2\sqrt{t^2 + 9}}$, which is what you started with.

This is no surprise. $\sqrt{t^2 + 9}$ *is* the distance between you and the cart, by the Pythagorean theorem. It grows from $3$ to $5$ meters, so the answer to the opening question is $2$ meters.

> **Watch out:** In step 3 you adjusted by a constant, so it's tempting to adjust by a variable too. In $\int \sqrt{t^2 + 9}\, dt$ the factor $t$ is missing, and you can't write $\frac{1}{2t}$ and move it outside. Only constants can cross the integral sign.

## Choosing u

Look for a part whose derivative also appears, up to a constant.

- In $\displaystyle\int \sin^4 x \cos x\, dx$, the derivative of $\sin x$ is there. With $u = \sin x$ it becomes $\int u^4\, du$, so the answer is $\frac{1}{5}\sin^5 x + C$.
- In $\displaystyle\int \tan x\, dx = \int \frac{\sin x}{\cos x}\, dx$, let $u = \cos x$, so $du = -\sin x\, dx$. This gives $-\ln\lvert \cos x \rvert + C$.

> **Predict:** In $\displaystyle\int x\sqrt{x + 1}\, dx$, let $u = x + 1$, so $du = dx$. The factor $x$ is left over. Are you stuck?

Not this time. Since $u = x + 1$, you can write $x = u - 1$. The integral becomes $\int (u - 1)\sqrt{u}\, du = \int (u^{3/2} - u^{1/2})\, du$, which the power rule handles.

If a choice leads nowhere, try another. If nothing works, the integral may need a method from a later course, and some, like $\int e^{x^2}\, dx$, have no answer in terms of the usual functions.

## Definite Integrals

With limits, you can skip the return to the original variable. Change the limits instead. For the cart, $u = t^2 + 9$ is $9$ at $t = 0$ and $25$ at $t = 4$:

$$\int_0^4 \frac{t}{\sqrt{t^2 + 9}}\, dt = \frac{1}{2} \int_9^{25} u^{-1/2}\, du = \left[\sqrt{u}\right]_9^{25} = 5 - 3 = 2$$

> **Watch out:** It's tempting to keep the old limits. $\left[\sqrt{u}\right]_0^4$ would give $2 - 0 = 2$ as well, but only by accident. The limits $0$ and $4$ are values of $t$, not of $u$. From $t = 0$ to $t = 1$, the old limits would give $1$, while the true growth is $\sqrt{10} - 3 \approx 0.16$.
