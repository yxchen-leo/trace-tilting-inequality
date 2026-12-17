# Commutator remainders for the sharp trace tilting inequality

How much does noncommutativity cost in the sharp trace bound? The answer here is a lower bound for the deficit by a **sum** of two types of squared commutators. One comes from the logarithmic mean. A second comes from a weighted resolvent estimate. The constants are independent of matrix size. The results include singular matrices with a common kernel.

[Compared statements](Challenge.lean) · [Proof endpoints](Solution.lean) · [Source and attribution record](../formalization.yaml) · [Companion manuscript, version 1.0.0](https://github.com/yxchen-leo/trace-tilting-inequality/blob/144d4a2b5ea07e8e7f1a936dc87bca7c936ffb88/output/pdf/TraceTilting.pdf)

## Setting

Let $A,B,C$ be positive semidefinite complex matrices of the same finite size, with $A+B=I$. For $0<s<1$ put

$$
X=CAC,\quad Y=CBC,\quad S=X+Y=C^2,\quad W=X^{1+s/2},\quad U=W^{1/2}.
$$

Let $M>0$ with $\|S\|_{\rm op}\le M$. Write $[Z,T]=ZT-TZ$, $\|Z\|_2^2=\operatorname{Tr}(Z^*Z)$ for the **Hilbert–Schmidt** square, and

$$
\kappa_s=s^s(1-s)^{1-s},\qquad
\Delta=\kappa_s\operatorname{Tr}(XY^s)-\operatorname{Tr}(X^{1+s}B).
$$

The spectral powers use the continuous functional calculus. All exponents in the claims are positive, with zero to such a power equal to zero. The Lean matrix norm uses the L2 operator norm scope. The comparison uses real parts of the traces. The first theorem also proves that their imaginary parts vanish. The trace of a product of two Hermitian matrices is real by taking adjoints and cycling.

## Exact claims

**1. `TraceTiltingClaim.commutator_bound`.** Theorem 1.2 in the manuscript gives

$$
\Delta\ \ge\ \frac{\|[W,Y]\|_2^2}{24 M^3}.
$$

Equality here and equality in $\Delta\ge0$ have exactly the same criterion. The matrices $X,Y$ must commute, and for **every** joint eigenvalue pair $(x,y)$ one must have

$$
xy=0\qquad\text{or}\qquad sy=(1-s)x .
$$

The quantifier ranges over all nonzero common eigenvectors, with real eigenvalues. This formulation permits different kernels. No invertibility, simple spectrum or commutation with $C$ is assumed.

**2. `TraceTiltingClaim.stability`.** This extends the manuscript. Define $D_0=W$ and $D_{j+1}=[D_j,S]$. For every integer $N\ge0$ put

$$
H_N=\sum_{j=1}^{N}\frac{2j-1}{(2j+1)(2M)^{2j+1}}\|D_j\|_2^2 .
$$

For $t,v>0$ set $R_{t,v}=(Y+vI+tX)^{-1}$, and put

$$
\begin{aligned}
\beta_s&=\int_0^\infty \frac{t^{s-1}}{1+t}\,dt,\qquad
\rho_s(M)=\frac{s(s+2)}{8M^2},\\
\mathcal I_s&=\int_{(0,\infty)^2} t^s\|U[X,R_{t,v}]U\|_2^2\,dt\,dv .
\end{aligned}
$$

Both integrals are finite, $\beta_s>0$, and the second integrand is nonnegative almost everywhere. The stronger estimate is

$$
\boxed{\displaystyle \Delta\ \ge\ H_N+
     \frac{\kappa_s\,\rho_s(M)}{\beta_s}\,\mathcal I_s.}
$$

For **each** such $N$, equality again has the criterion in part 1. The sum in Lean uses $k=j-1$ and iterates the right commutator. In particular $D_1=[W,Y]$, since $W$ commutes with $X$. The next term is $3\|[[W,Y],S]\|_2^2/(160M^5)$. The case $N=0$ keeps the resolvent term alone. For all $N$ the two estimates allow zero matrices and the empty index type. On the open quadrant the resolvent is always defined, even when $C$ is singular.

**3. `TraceTiltingClaim.optimal_coefficient`.** In every nonzero dimension and at every prescribed positive cap, any real $K<\kappa_s$ already fails with all corrections dropped. The witnesses are $A=sI$, $B=(1-s)I$, $C=\sqrt M I$. Their right-hand trace is positive and all commutators vanish. Optimality is asserted only for the leading coefficient. The numerical constants of the remainders need not be optimal.

## Why the two terms are useful

A qualitative equality test alone gives no number controlling a near extremizer. Here a measured deficit $\Delta$ bounds $\|[W,Y]\|_2$ by $\sqrt{24M^3\Delta}$ and bounds a whole integrated family of weighted resolvent commutators at the same time. Even at a fixed leading constant, the second contribution comes from a different step of the argument. For $X>0$ and $XY\ne YX$ its integrand is strictly positive throughout the quadrant. Indeed, $U$ is then invertible and commuting with any $R_{t,v}$ would imply commuting with its inverse and hence with $Y$. This observation explains the improvement. No separate strict-positivity or distance-to-a-commuting-pair theorem is selected. For singular $X$ the sandwich can erase information. The higher commutators still detect noncommutativity. This question is relevant to matrix trace inequalities and to the comparison of symmetric and logarithmic quotients used in quantum hypothesis testing. The scope is finite-dimensional, with no claim about operational error exponents.

## Prior work and scope of the advance

* In [MathOverflow 431996](https://mathoverflow.net/questions/431996/a-matrix-inequality) (8 October 2022), gondolf asked about the coefficient one. Joseph Van Name proposed the factor $\kappa_s$ in the comments and gave the symmetric quotient formulation. No eigenvalue-by-eigenvalue assertion from the discussion is made here.
* Cheng and Liu, [Error Exponents for Quantum Packing Problems via An Operator Layer Cake Theorem](https://arxiv.org/pdf/2507.06232#page=9), Proposition 2.1 and Proposition 2.3, compare the geometric and logarithmic expressions and give an earlier tilting bound. The reciprocal mean comparison itself is classical.
* Cheng and Liu, [Sharp Tilting Inequalities, v1](https://arxiv.org/pdf/2610.39598#page=4), Proposition 5, (13), prove the sharp **uncorrected** comparison for positive semidefinite matrices and optimality. They characterize equality for positive definite inputs. In their notation substitute $A_{\rm CL}=X^{1+s}$, $B_{\rm CL}=Y^{1+s}$ and $\alpha=1/(1+s)$. Their inverse acts on the support of $S$. With $P$ the support projection of $C$, the sandwich becomes $PBP$, which leaves the trace against $X^{1+s}$ unchanged. For definite inputs their equality condition specializes to $sY=(1-s)X$. Their Theorem 4, (10), already estimates a fractional moment between logarithmic expressions and the final trace bound. Their Lemma 2, (5), is the baseline power derivative estimate used below. Their Appendix B proves it using Epstein concavity and log-majorization. These results and the common logarithmic comparison in (14)–(15) are credited to them.
* The [companion manuscript](https://github.com/yxchen-leo/trace-tilting-inequality/blob/144d4a2b5ea07e8e7f1a936dc87bca7c936ffb88/output/pdf/TraceTilting.pdf), Theorem 1.2 and Sections 3–4, gives the first commutator and the joint-spectrum criterion. Its description of the scope of Lean verification pertains to that earlier version. This development takes the spectral cutoff route from Section 3, replaces differentiation in the cutoff by a finite-increment argument, and retains a quadratic improvement in the paired endpoint calculation. The integrated term, the finite hierarchy and the proof at the singular boundary here go beyond the text of that version. They are identified separately to avoid attributing them to its Theorem 1.2.

A literature check covered the cited papers, the original discussion and searches for trace tilting remainders, stability of the power derivative estimate, and commutator refinements of logarithmic and geometric mean comparisons. The explicit combination above was not located in the sources checked. The one-commutator term can be recovered by quantifying a step in the proof of Proposition 5. The singular equality condition is closely related to the sharp scalar comparison on each joint eigenspace. Priority for the refinements, boundary criterion and proof method is unknown.

## Proof guide

All references below are to `TraceStrong` in [the five proof modules](TraceTilting/Strong). This is a guide to the specific argument in Lean.

### A weighted resolvent comparison

For $X,P>0$, $\|X\|_{\rm op}\le M$, set $R=(P+uX)^{-1}$. The main intermediate estimate in `weighted_stability` is

$$
\begin{aligned}
\int_0^\infty u^s\operatorname{Tr}(WRWR)\,du
&\ge s\beta_s\operatorname{Tr}(XP^{s-1})\\
&\quad+\rho_s(M)\int_0^\infty u^s\|U[X,R]U\|_2^2\,du.
\end{aligned}
$$

With the last term discarded this is the resolvent form of Cheng–Liu Lemma 2. In (5) use their first variable $X$ and second variable $X^{-1/2} P X^{-1/2}$. The derivative of the power has the usual two-resolvent representation. In this proof the integral inequality is established directly. In particular there is no assumption about that derivative or about log-majorization.

Here are details of the cutoff argument. Diagonalize $X$ with entries $x_i>0$. For a positive vector $z$ define $R_z=(P+u\,\mathrm{diag}(z))^{-1}$ and

$$
J_j(z)=\int_0^\infty u^{s-1}(R_z)_{jj}\,du,\qquad
H_{ji}(z)=\int_0^\infty u^s |(R_z)_{ji}|^2\,du .
$$

A simultaneous congruence for the positive pencil reduces integrability and the row identity $\sum_i z_i H_{ji}(z)=sJ_j(z)$ to scalar integrals. Scaling gives $J_j(cz)=c^{-s}J_j(z)$. The tangent inequality for the matrix inverse, obtained by expanding a positive square, yields

$$
J_j(y)-J_j(z)\ge\sum_i(z_i-y_i) H_{ji}(z).
$$

Write $m_i(t)=\min(x_i,t)$. Using the tangent at $x$ and at $m(t)$ and the row identity gives

$$
\sum_i x_i H_{ji}(m(t))
\ge \sum_i [x_i+(1+s)(x_i-t)_+] H_{ji}(x).
$$

For $F(t)=s t^s\sum_j x_jJ_j(m(t))$, use the tangent from $m(t)$ to $(t/b)m(b)$ for $b\ge t>0$. Coordinates with $x_j\le t$ contribute $(1-t/b)x_j$ to their difference, and the others contribute nonnegative amounts. Scaling, row symmetry and the previous estimate give

$$
F(b)-F(t)\ge (b-t)(t/b)G'_+(t),
$$

where $G(t)=\sum_{j,i}x_j H_{ji}(x)\,c(x_i,x_j,t)$. The scalar function $c(x,y,t)$ is zero for $t\le y$. For $t\ge y$ it is

$$
 x(t^s-y^s)+\psi_x(\min(x,t))-\psi_x(\min(x,y)),\qquad
 \psi_x(z)=(1+s)xz^s-sz^{1+s}.
$$

The right derivative is nonnegative. For $t\ge y$ it is $s t^{s-1}[x+(1+s)(x-t)_+]$. The lemma `growth` compares increments of $G$ with those of $F$. It takes the supremum of points reachable with error $\varepsilon(t-a)$ from the lower endpoint $a$. Monotonicity of $F$ and continuity of $G$ include that supremum. The strict margin $\varepsilon>0$ and the right derivative extend it unless it is already the upper endpoint. Send $\varepsilon$ to zero.

At $a=\min_i x_i$ the difference $F-G$ is $s\beta_s\operatorname{Tr}(XP^{s-1})$. At $M$ pair the summands with reversed indices. For $x\ge y>0$, $r=y/x$ and $a_0=s/2$, the normalized slack in the pair is $2[1-(1+a_0(1-r))r^{a_0}]$. The additional estimate retained by `ratio_bound` is

$$
 (1+a_0(1-r))r^{a_0}+\frac{a_0(a_0+1)}2(1-r)^2\le1 .
$$

The derivative of the left side is $a_0(a_0+1)(1-r)(r^{a_0-1}-1)\ge0$, and its value at one is one. Since $1-r\ge(x-y)/M$, each ordered summand after symmetrization is bounded by

$$
 x^{1+s/2} y^{1+s/2}\left[1-\rho_s(M)(x-y)^2\right]H_{ji}(x).
$$

Summing gives the weighted estimate, as `energy_diag` identifies the part proportional to $(x-y)^2$ with the squared sandwich commutator. If $P=vI$ all off-diagonal moments vanish and the uncorrected comparison is exact. The empty index type is treated separately.

### Passing from the moment to tilting

For now let $A,C>0$ and $B\ge0$. With $W$ fixed, write

$$
h(T)=\int_0^\infty\operatorname{Tr}\!\left[W(T+vI)^{-1}W(T+vI)^{-1}\right]\,dv .
$$

Diagonalization of $T$ introduces the divided difference $\ell(a,b)=(\log a-\log b)/(a-b)$, with $\ell(a,a)=1/a$. Its second integral representation is the average of $(ra+(1-r)b)^{-1}$ for $0<r\le1$. Thus $h(T)$ is the average of the quadratic form of $\mathcal L_r(T)^{-1}$ at $W$, where $\mathcal L_r(T)Z=rTZ+(1-r)ZT$. Lean implements this operator by column vectorization and Kronecker products. In particular $h(X)=\operatorname{Tr}(X^{1+s})$.

For each $r$, reduce $\mathcal L_r(X)$ and $\mathcal L_r(Y)$ by congruence to the identity and a nonnegative diagonal. Each component of $h(X)-t h(Y+tX)$ is then a nonnegative weight times $\lambda/(t+\lambda)$. The two scalar facts

$$
\frac{\lambda}{1+\lambda}\le\kappa_s\lambda^s,\qquad
\int_0^\infty t^{s-1}\frac{\lambda}{t+\lambda}\,dt=\beta_s\lambda^s
$$

hold also at $\lambda=0$. The first follows from the weighted arithmetic-geometric mean inequality. They bound $\beta_s(h(X)-h(S))$ by $\kappa_s$ times the integral of $t^{s-1}(h(X)-t h(Y+tX))$.

To estimate that moment, write $h(X)=t h(tX)$. The integrand now uses the difference of two weighted resolvent traces with $P=vI$ and $P=Y+vI$. It is nonnegative by inverse order and trace monotonicity of the squared positive sandwich. Applying the preceding weighted estimate to the second term and scalar equality to the first shows that the integral in $t$, plus $\rho_s(M)$ times the corresponding integral of the density of $\mathcal I_s$, is bounded above by

$$
s\beta_s\operatorname{Tr}\bigl[X(v^{s-1}I-(Y+vI)^{s-1})\bigr].
$$

The cap is valid since $0\le X\le S$. Diagonalize $Y$ and integrate in $v$. For every $y\ge0$ the integral of $s(v^{s-1}-(y+v)^{s-1})$ is $y^s$. The difference is kept together before taking the improper limit. The resulting integrable majorant and nonnegativity justify the changes of order, including integrability of the new density. This proves `log_energy`.

### From the logarithmic mean to iterated commutators

Since $C^{-1}XC^{-1}=A$, pairing terms in an eigenbasis of $X$ gives

$$
\operatorname{Tr}(X^{1+s}A)\ge \operatorname{Tr}(WC^{-1}WC^{-1}).
$$

To compare the latter with $h(S)$, write two eigenvalues of $S$ as $c^2>d^2>0$ and let $z=1-d/c$. Multiplying $1/(cd)-\ell(c^2,d^2)$ by $c^2-d^2$ gives

$$
q(z)=(1-z)^{-1}-(1-z)+2\log(1-z).
$$

Here $q(0)=0$ and $q'(z)=z^2/(1-z)^2$. The derivative dominates every finite sum $\sum_{j=1}^N(2j-1)z^{2j}$. This follows by a finite induction in `odd_sum_bound`. Integrating that lower bound and using $z\ge(c^2-d^2)/(2M)$ gives exactly the coefficients of $H_N$. Exchange the entries for the opposite order and take zero gap at equal entries. Multiplication by $|W_{ij}|^2$ and summation in the eigenbasis of $S$ yields

$$
h(S)+H_N\le\operatorname{Tr}(WC^{-1}WC^{-1}).
$$

Combining these estimates and using $A+B=I$ gives part 2 for the definite approximants.

### Singular limit and equality

Replace $(A,B,C)$ by $((1-\varepsilon)A+\varepsilon I,(1-\varepsilon)B,C+\varepsilon I)$ with $0<\varepsilon<1$. The sum constraint is preserved. Replace $M$ by $M+\|C_\varepsilon^2-C^2\|_{\rm op}$, which tends to $M$. Positive powers and each finite commutator sum are continuous. The resolvents converge pointwise for $t,v>0$. A nonnegative Fatou argument proves the limiting integrability and inequality without assuming uniform invertibility at the boundary.

Equality at order $N$ forces $D_{N+1}=0$ by using order $N+1$. In an eigenbasis of $S$ this means $W$ commutes with $S$. Injectivity of the positive spectral power gives $XY=YX$. The same argument works after dropping the integral term. A common basis is constructed in Lean by choosing a linear combination of $X,Y$ separating the finite joint spectral grid. In that basis $C$ has entries $\sqrt{x+y}$ on the diagonal and the corresponding diagonal entry $b$ of $B$ satisfies $(x+y)b=y$. Both scalar contributions vanish at $xy=0$. Otherwise the sharp scalar comparison is exact precisely at $y/x=(1-s)/s$. Conversely the spectral condition gives equality termwise and commutation makes every remainder vanish. The proof never divides by $x+y$ on the common kernel.

## Provenance and verification

This is a source-based formalization by Chen Yanxi, the responsible author and maintainer of this repository. OpenAI Codex (GPT-6) was used extensively for mathematical analysis, deriving the refinements, Lean proof construction, tests, literature checks and writing. The source correspondence was reviewed with Codex. No independent human peer review or external endorsement is claimed.

The [earlier Lean development](https://github.com/yxchen-leo/trace-tilting-inequality/blob/144d4a2b5ea07e8e7f1a936dc87bca7c936ffb88/lean/README.md) treated the coefficient-one comparison and a scalar gap. The [problem discussion](https://github.com/lefttosolve2/open-math-agents/issues/292241) and [earlier standalone code](https://github.com/yxchen-leo/open-math-agents/tree/2d587124cbbe45ac7a3f588fcdef7306888d702f/research/mo-431996) document the precursor. This submission implements the strengthened result in new modules. It does not import that earlier solution. The paper and these modules use different intermediate variables, cutoff arguments and singular approximations as explained above. The manuscript's proof of its Theorem 1.1 and the infinite-dimensional extensions in the literature are outside this selection.

With the pinned Lean toolchain and Mathlib revision, run from this directory

```sh
lake exe cache get
lake build Solution
lake build Challenge
```

The three `sorry` placeholders in the independent Challenge specify obligations. None is imported by Solution. The only permitted foundational axioms are `propext` (propositional extensionality), `Classical.choice` and `Quot.sound` (soundness of quotients). Local checks included comparison of the exported statements with Lake.Check, axiom inspection, kernel replay and NanoDa. The [Comparator configuration](comparator.json) names all three declarations. The mathematics and source provenance still require human judgment.

The snapshot is distributed under [Apache-2.0](../LICENSE). See [NOTICE](../NOTICE). The linked paper is distributed separately.
