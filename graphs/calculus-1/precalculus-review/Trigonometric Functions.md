---
prerequisites:
    - Composition and Inverses
sub_guides: []
scope: concept
tags:
    - calculus
    - precalculus
---

# Trigonometric Functions

A Ferris wheel has a radius of $10$ meters, and its center is $12$ meters above the ground. It turns once every $60$ seconds. You are level with the center and moving up. How high will you be in $5$ seconds?

> **Predict:** In $5$ seconds you make one twelfth of a turn. Do you rise one twelfth of the way around, or do you need to know more?

Your height depends on where on the circle you are. Near the sides you move almost straight up, and near the top you move almost sideways. Sine and cosine describe exactly this.

## Radians

First you need a way to measure the turn. An angle in **radians** is the length of arc it cuts from a circle, divided by the radius. A full circle has arc $2\pi r$, so a full turn is $2\pi$ radians, and

$$180° = \pi \text{ radians}$$

To convert degrees to radians, multiply by $\frac{\pi}{180}$. For example, $30° = \frac{30\pi}{180} = \frac{\pi}{6}$. One twelfth of a turn is $\frac{2\pi}{12}$, also $\frac{\pi}{6}$.

Calculus uses radians everywhere, because the derivative of $\sin x$ is $\cos x$ only in radians.

> **Watch out:** Calculators often start in degree mode, and it's tempting to trust what they show. Test yours: $\sin\left(\frac{\pi}{2}\right)$ should be $1$. In degree mode it gives about $0.027$.

## The Unit Circle

Draw a circle with radius $1$ around the origin. Start at $(1, 0)$ and turn counterclockwise by the angle $\theta$. The point where you stop is $(\cos\theta, \sin\theta)$.

![A unit circle with an angle of pi over 6 marked from the positive x-axis. The point on the circle has a horizontal leg labeled cos and a vertical leg labeled sin.](images/unit-circle.svg)

Cosine is how far across you are, and sine is how far up. On the wheel everything is $10$ times as large and $12$ meters higher, so your height is $12 + 10\sin\frac{\pi}{6} = 12 + 10(0.5) = 17$ meters.

These values are worth knowing:

| $\theta$ | $0$ | $\frac{\pi}{6}$ | $\frac{\pi}{4}$ | $\frac{\pi}{3}$ | $\frac{\pi}{2}$ |
|---|---|---|---|---|---|
| $\sin\theta$ | $0$ | $\frac{1}{2}$ | $\frac{\sqrt{2}}{2}$ | $\frac{\sqrt{3}}{2}$ | $1$ |
| $\cos\theta$ | $1$ | $\frac{\sqrt{3}}{2}$ | $\frac{\sqrt{2}}{2}$ | $\frac{1}{2}$ | $0$ |

They come from two triangles. Half of a square has two equal legs, which gives $\frac{\pi}{4}$. Half of an equilateral triangle has one side that is half the longest side, which gives $\frac{\pi}{6}$ and $\frac{\pi}{3}$. For other angles, use the circle to find the matching angle in the table, and get the signs from where the point is. At $\frac{5\pi}{6}$ you are as high as at $\frac{\pi}{6}$ but on the left, so the sine is $\frac{1}{2}$ and the cosine is $-\frac{\sqrt{3}}{2}$.

## Identities

The point is on a circle with radius $1$, so the Pythagorean theorem says

$$\sin^2\theta + \cos^2\theta = 1$$

Here $\sin^2\theta$ means $(\sin\theta)^2$. Two more functions are built from these: $\tan\theta = \dfrac{\sin\theta}{\cos\theta}$ and $\sec\theta = \dfrac{1}{\cos\theta}$. Both are undefined where the cosine is $0$.

Sine and cosine repeat every $2\pi$, because a full turn brings you back to the same point.

## Going Backward

When is the wheel's rider at $17$ meters? You need $\sin\theta = \frac{1}{2}$.

> **Predict:** How many times in one turn is the rider at that height?

Twice: once going up, at $\theta = \frac{\pi}{6}$, and once coming down, at $\theta = \frac{5\pi}{6}$.

The inverse function can give only one of them. $\arcsin x$ is the angle between $-\frac{\pi}{2}$ and $\frac{\pi}{2}$ whose sine is $x$, so $\arcsin\frac{1}{2} = \frac{\pi}{6}$. Likewise $\arctan x$ lies between $-\frac{\pi}{2}$ and $\frac{\pi}{2}$, and $\arccos x$ between $0$ and $\pi$.

> **Watch out:** It's tempting to stop at the calculator's answer. To solve an equation, draw the circle and look for every point with the right height, and then add full turns if the question allows them.
