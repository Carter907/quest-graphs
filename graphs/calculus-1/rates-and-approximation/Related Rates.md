---
prerequisites:
    - Implicit Differentiation
sub_guides: []
scope: concept
tags:
    - calculus
    - applications
---

# Related Rates

A $5$ meter ladder leans against a wall. Its foot slides away from the wall at a steady $1$ m/s. How fast is the top sliding down at the moment the foot is $3$ meters from the wall?

> **Predict:** The foot moves at $1$ m/s. Does the top move at $1$ m/s too?

Try two positions. With the foot at $3$ meters, the top is $4$ meters up, because $3^2 + 4^2 = 5^2$. With the foot at $4$ meters, the top is $3$ meters up. Over that second the top fell $1$ meter. But with the foot at $0$ the top was $5$ meters up, so it took three seconds to fall the first meter. The top speeds up while the foot does not.

You know one rate and want another. The way across is an equation that links the two *quantities*. Differentiate it, and it links their *rates*. Rates connected like this are called **related rates**.

## The Method

1. **Name what changes, and list what you know.** Let $x$ be the distance of the foot from the wall and $y$ the height of the top, both changing with time $t$. You know $\dfrac{dx}{dt} = 1$, and you want $\dfrac{dy}{dt}$ when $x = 3$.
2. **Write an equation that holds at every moment.** The ladder, wall and ground form a right triangle, so $x^2 + y^2 = 25$.
3. **Differentiate both sides with respect to $t$.** Both $x$ and $y$ depend on $t$, so each needs the chain rule, as in implicit differentiation:

$$2x \frac{dx}{dt} + 2y \frac{dy}{dt} = 0$$

4. **Now substitute the moment you care about.** When $x = 3$, the original equation gives $y = 4$. So $2(3)(1) + 2(4)\dfrac{dy}{dt} = 0$.
5. **Solve, and read the sign.** $\dfrac{dy}{dt} = -\dfrac{3}{4}$. The height is shrinking, so the top slides *down* at $0.75$ m/s.

> **Watch out:** It's tempting to put $x = 3$ into the equation at step 2, because it is the number in the question. That freezes the ladder. $9 + y^2 = 25$ has nothing moving in it, and its derivative tells you nothing. Only numbers that never change, like the $5$ meter length, may go in before you differentiate.

> **Predict:** What happens to the speed of the top as it gets close to the ground?

In general $\dfrac{dy}{dt} = -\dfrac{x}{y}$ for this ladder. As $y$ approaches $0$, that grows without bound. No real ladder does this. Near the end the top stops pressing on the wall, and the triangle no longer describes it. The mathematics is right about the model, and the model has a limit.

## Removing a Variable

Sometimes the equation contains a quantity whose rate you neither know nor want. Use the geometry to remove it first.

Water runs into a cone-shaped tank at $2$ cubic meters per minute. The tank is $4$ meters deep and $2$ meters in radius at the top, with the point at the bottom. How fast is the water rising when it is $2$ meters deep?

1. **Name.** Let $h$ be the depth, $r$ the radius of the water's surface and $V$ the volume. You know $\dfrac{dV}{dt} = 2$ and want $\dfrac{dh}{dt}$.
2. **Write the equation.** $V = \frac{1}{3}\pi r^2 h$.
3. **Remove $r$.** The water has the same shape as the tank, so $\dfrac{r}{h} = \dfrac{2}{4}$ at every depth. That makes $r = \dfrac{h}{2}$ and $V = \dfrac{\pi h^3}{12}$.
4. **Differentiate.** $\dfrac{dV}{dt} = \dfrac{\pi h^2}{4} \cdot \dfrac{dh}{dt}$.
5. **Substitute and solve.** At $h = 2$, $2 = \pi \dfrac{dh}{dt}$, so $\dfrac{dh}{dt} = \dfrac{2}{\pi} \approx 0.64$ meters per minute.

> **Watch out:** It's tempting to use $r = 2$, since that is the radius given. It is the radius of the *tank* at the top. The radius of the water is smaller, and it is changing.

The units are a useful check. Cubic meters per minute, divided by the square meters in $\frac{\pi h^2}{4}$, leaves meters per minute. That area is the area of the water's surface, so the answer also makes sense: the wider the surface, the more slowly the level rises.
