---
prerequisites:
    - Differentiation
sub_guides:
    - guide: Related Rates
      segment: '## Related Rates'
    - guide: Linear Approximation
      segment: '## Linear Approximation'
    - guide: Newton's Method
      segment: '## Newton''s Method'
scope: topic
tags:
    - calculus
    - applications
---

# Rates and Approximation

A drone takes off from a spot $30$ meters away from you and rises straight up. After $t$ seconds its height in meters is

$$h(t) = 0.005t^3 + 3.5t$$

Your radio reaches $60$ meters. When will you lose contact?

At $t = 10$ the drone is $40$ meters up and rising at $h'(10) = 0.015(10)^2 + 3.5 = 5$ m/s. The three ideas in this unit take you from there to an answer.

## Related Rates

What matters for the radio is the straight-line distance $z$ between you and the drone, not the height. The two are linked at every moment by a right triangle:

$$z^2 = 30^2 + h^2$$

The $30$ never changes, so it can go in now. Differentiate with respect to time:

$$2z \frac{dz}{dt} = 2h \frac{dh}{dt}$$

At $t = 10$, $h = 40$ and $z = 50$, so $\dfrac{dz}{dt} = \dfrac{40 \cdot 5}{50} = 4$. The drone is moving away from you at $4$ m/s.

> **Predict:** The drone rises at $5$ m/s. Why is the distance growing more slowly than that?

Only part of its motion is directly away from you. Some of it is sideways as you see it, and that part doesn't add to the distance.

## Linear Approximation

You now have a value and a rate at $t = 10$. That is enough for a quick estimate:

$$z(t) \approx 50 + 4(t - 10)$$

Half a second later, $z$ is about $52$ meters. The true value is about $52.05$.

You could use the same line to answer the main question. It reaches $60$ when $4(t - 10) = 10$, at $t = 12.5$. But that is a long way from $t = 10$, and the drone is speeding up, so don't trust it beyond a rough guess. It is, however, a good place to start.

## Newton's Method

To do better, set up the exact equation. Contact is lost when $z = 60$, so $h = \sqrt{60^2 - 30^2} = \sqrt{2700} \approx 51.9615$. You need to solve

$$0.005t^3 + 3.5t - 51.9615 = 0$$

Start from the estimate $12.5$ and correct it with the tangent line:

| Guess | Error in height | Rate | Next guess |
|---|---|---|---|
| $12.5$ | $1.5541$ | $5.8438$ | $12.2341$ |
| $12.2341$ | $0.0132$ | $5.7451$ | $12.2318$ |

You lose contact after about $12.23$ seconds.

The three ideas are one idea used in three ways. An equation between quantities gave you a rate, the rate gave you an estimate, and repeating the estimate gave you an accurate answer.

## Choosing a Method

| You have | You want | Use |
|---|---|---|
| An equation linking quantities, and one rate | Another rate | Related rates |
| A value and a rate at one point | A value nearby | Linear approximation |
| A small error in a measurement | The error in the result | Differentials |
| An equation you can't solve exactly | An accurate solution | Newton's method |

If a problem says "how fast", look for a rate. If it says "about how much", look for a nearby point that is easy. If it says "when" or "where" and the algebra gets stuck, Newton's method will usually finish the job.
