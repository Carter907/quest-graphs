---
prerequisites:
    - Rates and Approximation
sub_guides:
    - guide: Mean Value Theorem
      segment: '## Mean Value Theorem'
    - guide: Curve Sketching
      segment: '## Curve Sketching'
    - guide: Optimization
      segment: '## Optimization'
    - guide: L'Hôpital's Rule
      segment: '## L''Hôpital''s Rule'
scope: topic
tags:
    - calculus
    - applications
---

# Analyzing Functions

After you take a pill, the amount of medicine in your blood rises and then falls. Suppose that $t$ hours later the level, in milligrams per liter, is

$$C(t) = 12t\, e^{-t/2}$$

A doctor wants to know when the level peaks, how high it gets, when it falls fastest, and whether the medicine ever leaves completely.

![Graph of the medicine level. It rises steeply from 0 to a peak of about 8.8 at 2 hours, then falls. An inflection point is marked at 4 hours, and after that the curve flattens toward 0.](images/medicine-level.svg)

Each question needs a different tool from this unit.

## Mean Value Theorem

Start with only two blood tests. At $t = 1$ the level is $7.28$, and at $t = 4$ it is $6.50$. The average rate between them is $\frac{6.50 - 7.28}{3} = -0.26$ per hour.

> **Predict:** From these two tests alone, what can you say about the time between them?

At some moment the level was falling at exactly $0.26$ per hour. That much is certain. But the tests don't reveal that the level first went *up*, to a peak well above both readings. For that you need the sign of the derivative along the whole interval, and it is the Mean Value Theorem that lets you turn those signs into "rising" and "falling".

## Curve Sketching

The product and chain rules give

$$C'(t) = 12e^{-t/2} - 6t\,e^{-t/2} = 6e^{-t/2}(2 - t)$$

The exponential is always positive, so the sign depends only on $2 - t$. The level rises until $t = 2$ and falls after that.

When does it fall *fastest*? That is where the slope itself is lowest, so look at the second derivative:

$$C''(t) = 3e^{-t/2}(t - 4)$$

It changes from negative to positive at $t = 4$. This is the inflection point. The level falls faster and faster until $4$ hours, and after that the fall slows down.

## Optimization

The only critical point is $t = 2$, and the level rises before it and falls after it. So the overall maximum is $C(2) = 24e^{-1} \approx 8.83$.

Now suppose that the patient is at the clinic only from $t = 3$ to $t = 6$. What is the highest level the clinic could measure? There is no critical point in $[3, 6]$, so only the ends count: $C(3) \approx 8.03$ and $C(6) \approx 3.58$. The answer is $8.03$, right at the start.

## L'Hôpital's Rule

Does the medicine ever leave? As $t \to \infty$, $12t$ grows while $e^{-t/2}$ shrinks, which is the undecided form $\infty \cdot 0$. Write it as a fraction:

$$\lim_{t \to \infty} \frac{12t}{e^{t/2}} = \lim_{t \to \infty} \frac{12}{\frac{1}{2}e^{t/2}} = 0$$

The level approaches $0$, but in this model it never quite gets there. For $t > 0$, $C(t)$ is always positive. In practice, a doctor asks when it falls below a level that matters.

## Choosing a Tool

| Question | Tool |
|---|---|
| What must have happened between two measurements? | Mean Value Theorem |
| Where is it rising or falling? | Sign of $f'$ |
| Where does the bend change? Where is the change fastest? | Sign of $f''$ |
| What is the largest or smallest value on a closed interval? | Compare critical points and ends |
| What is the best value on an open interval? | One critical point, with the sign of $f'$ on each side |
| What does a limit of the form $\frac{0}{0}$ or $\frac{\infty}{\infty}$ equal? | L'Hôpital's Rule |

Most problems start the same way: differentiate, factor, and find where the derivative is $0$. What you do next depends on the question.
