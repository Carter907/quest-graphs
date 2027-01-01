---
prerequisites:
    - Derivatives
    - Composition and Inverses
sub_guides: []
scope: concept
tags:
    - calculus
    - differentiation
---

# Chain Rule

On a bicycle in a certain gear, each turn of the pedals turns the back wheel $3$ times. Each turn of the wheel moves you $2$ meters.

> **Predict:** How far do you move for each turn of the pedals?

You move $6$ meters. The wheel turns $3$ times as fast as the pedals, and you go $2$ meters per wheel turn, so the rates multiply. Distance depends on the wheel, and the wheel depends on the pedals. Whenever one quantity depends on another through a third, rates combine this way.

## Statement

A function applied to the result of another function is a **composition**, $f(g(x))$. Here $g$ is the **inner** function and $f$ is the **outer** one. If both are differentiable where they are used, then

$$\frac{d}{dx}\, f(g(x)) = f'(g(x)) \cdot g'(x)$$

With $u = g(x)$ and $y = f(u)$, this reads $\dfrac{dy}{dx} = \dfrac{dy}{du} \cdot \dfrac{du}{dx}$, which is the bicycle calculation.

The reason is the same as for the gears. A small change in $x$ changes $u$ by about $g'(x)$ times as much. That change in $u$ changes $y$ by about $f'(u)$ times as much again. This is the idea, not a full proof, which has to treat the case where $u$ doesn't change separately.

In practice:

1. Identify the inner function.
2. Differentiate the outer function, leaving the inside alone.
3. Multiply by the derivative of the inside.

## Using the Rule

You stand $3$ meters from a straight track. A cart rolls along it at $1$ m/s, passing the point nearest you at $t = 0$. By the Pythagorean theorem, its distance from you is $\sqrt{t^2 + 9}$ meters. How fast is that distance changing?

1. **Find the last operation.** To evaluate this at a number, you would take the square root last. So the outer function is $\sqrt{u}$ and the inner function is $u = t^2 + 9$.
2. **Differentiate the outer function.** $\sqrt{u} = u^{1/2}$ has derivative $\dfrac{1}{2\sqrt{u}}$.
3. **Leave the inside alone.** Put $t^2 + 9$ back in: $\dfrac{1}{2\sqrt{t^2 + 9}}$.
4. **Multiply by the derivative of the inside**, $2t$:

$$\frac{d}{dt} \sqrt{t^2 + 9} = \frac{2t}{2\sqrt{t^2 + 9}} = \frac{t}{\sqrt{t^2 + 9}}$$

At $t = 4$ the distance is growing at $\frac{4}{5}$ m/s.

> **Predict:** What should the rate be at $t = 0$, when the cart is at its nearest point?

It should be $0$, because the distance has stopped shrinking and is about to grow. The formula agrees.

> **Watch out:** It's tempting to stop after step 3, since that already looks like an answer. Without the factor $2t$, the rate at $t = 0$ would be $\frac{1}{6}$, which can't be right. After every outer derivative, ask "times the derivative of what?"

More briefly, $\frac{d}{dx} \cos(5x) = -\sin(5x) \cdot 5 = -5\sin(5x)$.

> **Watch out:** It's tempting to differentiate the inside too early and write $-\sin(5) \cdot 5$. The outer derivative is evaluated at the original inside, $5x$.

You also need to tell a composition from a product. $\sin(x^2)$ applies sine *to* $x^2$, so it needs the chain rule. $x^2 \sin x$ multiplies the two, so it needs the product rule.

## Longer Chains

If there are more than two layers, work from the outside in and pick up one factor for each. For $e^{\sin(2x)}$:

1. **Outer layer.** $e^u$ is its own derivative: $e^{\sin(2x)}$.
2. **Middle layer.** The derivative of sine is cosine: $\cos(2x)$.
3. **Inner layer.** The derivative of $2x$ is $2$.

$$\frac{d}{dx}\, e^{\sin(2x)} = e^{\sin(2x)} \cdot \cos(2x) \cdot 2$$

This is like adding another gear: one more link in the chain means one more rate to multiply.
