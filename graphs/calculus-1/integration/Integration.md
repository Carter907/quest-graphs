---
scope: topic
prerequisites:
  - Analyzing Functions
sub_guides:
  - guide: Antiderivatives
    segment: '## Antiderivatives'
  - guide: U-Substitution
    segment: '## U-Substitution'
  - guide: Definite Integrals
    segment: '## Definite Integrals'
  - guide: Fundamental Theorem
    segment: '## Fundamental Theorem'
  - guide: Area Between Curves
    segment: '## Area Between Curves'
tags:
  - calculus
  - integration
---

# Integration

A storm lasts $5$ hours. Rainwater runs into a basin at $t\sqrt{25 - t^2}$ thousand liters per hour, while a pump that is speeding up removes $3t$ thousand liters per hour. The basin holds $10$ thousand liters at the start. When is it fullest, and how much does it hold then?

You know only rates, and the question is about an amount. Every idea in this unit helps you go from one to the other.

## Antiderivatives

Begin with the pump. If it removes water at the rate $3t$, the amount removed so far is a function whose derivative is $3t$. That is $\frac{3}{2}t^2 + C$. Nothing has been removed at $t = 0$, so $C = 0$. After $4$ hours the pump has taken out $\frac{3}{2}(16) = 24$ thousand liters.

The rainwater is harder. No rule in the table gives an antiderivative of $t\sqrt{25 - t^2}$.

## Definite Integrals

You can still estimate. The rate of the rainwater on the hour is:

| $t$ | $0$ | $1$ | $2$ | $3$ | $4$ |
|---|---|---|---|---|---|
| Rate | $0$ | $4.90$ | $9.17$ | $12$ | $12$ |

Treat the rate as constant during each hour. Starting rates give $26.06$ for the first $4$ hours, and ending rates give $38.06$. The exact amount is the area under the graph, $\displaystyle\int_0^4 t\sqrt{25 - t^2}\, dt$.

> **Predict:** Why does the basin's story stop being simple once the pump is included?

Because water is entering and leaving at once. The basin fills only while the rain is faster than the pump. You will need both rates together.

## Fundamental Theorem

To get the exact amount, you don't need better sums. You need one antiderivative $F$, and then the amount is $F(4) - F(0)$. The function is continuous from $0$ to $4$, so the theorem applies. The problem has become a search for $F$.

## U-Substitution

The inside of the square root is $25 - t^2$, and its derivative is $-2t$. The factor $t$ is there, so let $u = 25 - t^2$. Then $t\, dt = -\frac{1}{2}\, du$, and the limits $0$ and $4$ become $25$ and $9$:

$$\int_0^4 t\sqrt{25 - t^2}\, dt = -\frac{1}{2} \int_{25}^{9} \sqrt{u}\, du = \frac{1}{2} \int_9^{25} \sqrt{u}\, du = \left[\frac{u^{3/2}}{3}\right]_9^{25} = \frac{125 - 27}{3} \approx 32.67$$

This lies between the two estimates.

## Area Between Curves

The basin is fullest when the rain stops being faster than the pump. Set the rates equal: $t\sqrt{25 - t^2} = 3t$. For $t > 0$ this means $25 - t^2 = 9$, so $t = 4$. Before that the rain is on top, and after it the pump is.

The gain is the area between the two graphs from $0$ to $4$:

$$\int_0^4 \left(t\sqrt{25 - t^2} - 3t\right) dt \approx 32.67 - 24 = 8.67$$

The basin is fullest after $4$ hours, with about $10 + 8.67 = 18.67$ thousand liters.

## Choosing a Method

First decide what the question asks for:

| You want | Set up |
|---|---|
| A function from its rate and one value | Antiderivative, then solve for $C$ |
| The total change from a rate | Definite integral |
| An amount at the end | Starting amount plus the integral |
| Distance, not displacement | Split where the velocity changes sign |
| Area between two graphs | Top minus bottom, split at crossings |

Then find the antiderivative:

| The function is | Try |
|---|---|
| In the table | Read it off |
| A sum, or a quotient with one term underneath | Split it into terms |
| A composition times the derivative of its inside | U-substitution |
| None of these, but a number is enough | A Riemann sum |

Whatever you do, you can check an antiderivative by differentiating it. That is the thread through the whole course: one operation measures change, the other adds it up, and each undoes the other.
