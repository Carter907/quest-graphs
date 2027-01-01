---
prerequisites:
    - Limits at Infinity
    - Continuity
    - Derivatives
sub_guides: []
scope: concept
tags:
    - calculus
    - integration
---

# Definite Integrals

A ball falls for $2$ seconds. You can read its speed at any moment, and it is $10t$ m/s. How far does it fall?

If the speed were constant, you would multiply speed by time. But it changes all the way down. So cut the time into short pieces, and pretend that the speed is constant on each one.

With four pieces of $0.5$ seconds, use the speed at the start of each: $0$, $5$, $10$ and $15$ m/s.

$$0(0.5) + 5(0.5) + 10(0.5) + 15(0.5) = 15 \text{ meters}$$

> **Predict:** Is $15$ too much or too little?

Too little, because the ball speeds up during each piece and you used its slowest speed. With the speed at the *end* of each piece you get $25$ meters, which is too much. The true distance is between them. More pieces bring the two closer:

| Pieces | Using starting speeds | Using ending speeds |
|---|---|---|
| $4$ | $15$ | $25$ |
| $8$ | $17.5$ | $22.5$ |
| $100$ | $19.8$ | $20.2$ |

Both columns approach $20$, which is what $5t^2$ gives at $t = 2$.

## From Sums to Area

![Graph of the speed 10t from 0 to 2 seconds. Rectangles of width 0.5 fit under the line, with heights 5, 10 and 15. The first of the four pieces has height 0, so it does not show. The gaps between the rectangles and the line are small triangles.](images/riemann-sum.svg)

Each product, speed times time, is the area of a rectangle. Together the rectangles nearly fill the region under the graph, and the gaps shrink as the pieces get thinner. So the distance is the **area under the speed graph**. Here that is a triangle with base $2$ and height $20$, and its area is $20$.

For any function $f$ on $[a, b]$, cut the interval into $n$ pieces of width $\Delta x = \frac{b - a}{n}$, and choose a point $x_i$ in each. The total $f(x_1)\Delta x + \cdots + f(x_n)\Delta x$ is a **Riemann sum**. Its limit is the **definite integral**:

$$\int_a^b f(x)\, dx = \lim_{n \to \infty} \sum_{i=1}^{n} f(x_i)\, \Delta x$$

The symbol $\int$ is a stretched S, for "sum", and $dx$ is what became of $\Delta x$. If $f$ is continuous, the limit exists and doesn't depend on which points you choose. The proof is beyond this course.

> **Watch out:** The notation looks like an indefinite integral, so it's tempting to think they are the same kind of thing. $\int f(x)\, dx$ is a family of functions. $\int_a^b f(x)\, dx$ is a number.

## Area Below the Axis

Where $f$ is negative, each product $f(x_i)\Delta x$ is negative. So area below the axis counts as negative.

A cart has velocity $3 - t$ m/s for $5$ seconds. It moves forward until $t = 3$, and then rolls back.

- From $0$ to $3$ the region is a triangle above the axis, with area $\frac{1}{2}(3)(3) = 4.5$.
- From $3$ to $5$ it is a triangle below the axis, with area $\frac{1}{2}(2)(2) = 2$.

> **Predict:** What is $\int_0^5 (3 - t)\, dt$, and what does it mean?

It is $4.5 - 2 = 2.5$. That is the cart's **displacement**: it ends $2.5$ meters ahead of where it started. The total **distance** it traveled is $4.5 + 2 = 6.5$ meters. The integral of velocity gives displacement. For distance, count every piece as positive.

## Properties

These follow from the sums, or from the picture:

- **Constant multiples and sums** can be taken term by term, as in any sum.
- **Neighboring intervals add.** $\int_a^b f + \int_b^c f = \int_a^c f$. The two regions sit side by side.
- **No width, no area.** $\int_a^a f(x)\, dx = 0$.
- **Reversing the limits changes the sign.** $\int_b^a f = -\int_a^b f$. The step $\Delta x$ becomes negative.

The **average value** of $f$ on $[a, b]$ is $\dfrac{1}{b - a} \displaystyle\int_a^b f(x)\, dx$. For the ball it is $\frac{20}{2} = 10$ m/s, the constant speed that would cover the same distance in the same time.

So far, exact answers came from triangles. Most regions have a curved edge, and then a sum with a limit is hard work. The Fundamental Theorem replaces it with something much shorter.
