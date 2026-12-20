# The stability estimate beyond Theorem 1.2

The [manuscript](../paper/sections/01-statements.tex) includes the first commutator. The [separate development](https://github.com/yxchen-leo/trace-tilting-inequality/tree/f612a79e59f215e295ce0cbb3816320b5097c249) proves more. The same five modules now appear under [Strong](../lean/TraceTilting/Strong/). The statement `TraceTiltingClaim.stability` is in [Solution.lean](../lean/Solution.lean).

For positive semidefinite complex matrices with $A+B=I$, write $X=CAC$, $Y=CBC$, $S=X+Y$, and choose $M>0$ with $\|S\|_{\mathrm{op}}\le M$. For $0<s<1$ put

$$
W=X^{1+s/2},\quad U=X^{(1+s/2)/2},\quad \kappa_s=s^s(1-s)^{1-s}.
$$

Define $D_0=W$ and $D_{j+1}=D_jS-SD_j$. With $\|D\|_{\mathrm{HS}}^2=\mathrm{tr}(D^*D)$, put

$$
H_N=\sum_{j=1}^N\frac{2j-1}{(2j+1)(2M)^{2j+1}}\|D_j\|_{\mathrm{HS}}^2.
$$

For $t,v>0$ use $R_{t,v}=(Y+vI+tX)^{-1}$. The two integrals

$$
\beta_s=\int_0^\infty\frac{t^{s-1}}{t+1}\,dt,\qquad
I_s=\int_{(0,\infty)^2}t^s\|U[X,R_{t,v}]U\|_{\mathrm{HS}}^2\,dt\,dv
$$

are finite. The first is positive. For every nonnegative integer $N$,

$$
\mathrm{tr}(X^{1+s}B)+H_N+\frac{\kappa_s s(s+2)}{8 M^2\beta_s}I_s
\le \kappa_s\mathrm{tr}(XY^s).
$$

Since $[W,S]=[W,Y]$, the choice $N=1$ gives the term of Theorem 1.2 after we discard the nonnegative integral. For $N=0$ the sum vanishes. Equality for any fixed $N$ holds exactly when $XY=YX$ and every joint eigenvalue pair satisfies $xy=0$ or $sy=(1-s)x$. The assertion includes common kernels.

The proof compares the logarithmic and geometric means term by term and estimates a weighted resolvent integral by finite increments. It treats singular inputs by a limit. [Cutoff](../lean/TraceTilting/Strong/Cutoff.lean) and [Moment](../lean/TraceTilting/Strong/Moment.lean) give the integral estimates, [Hierarchy](../lean/TraceTilting/Strong/Hierarchy.lean) and [Energy](../lean/TraceTilting/Strong/Energy.lean) give the corrections, and [Equality](../lean/TraceTilting/Strong/Equality.lean) treats equality and optimality.

[Cheng and Liu, Proposition 5](https://arxiv.org/pdf/2610.39598#page=4) give the uncorrected estimate with optimal coefficient and the equality criterion for positive definite inputs. See also the [source history](contributions.md) and the [derivation for the original three results](https://github.com/yxchen-leo/trace-tilting-inequality/blob/f612a79e59f215e295ce0cbb3816320b5097c249/lean/README.md).
