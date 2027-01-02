# Roadmap: trigonometric R-matrices and quantum affine algebras

**Summary.** The Yang–Baxter equation with a spectral parameter asks for a family of operators
$\check R(u)$ on $V\otimes V$, indexed by a multiplicative parameter $u$, with

$$
\check R_{12}(x)\check R_{23}(xy)\check R_{12}(y)=\check R_{23}(y)\check R_{12}(xy)\check R_{23}(x).
$$

Its solutions are called R-matrices. They give the commuting transfer matrices of solvable lattice models, and
they are the intertwiners between tensor products of modules over quantum affine algebras. This roadmap develops the
equation, its basic solution of type $A$, and the algebra that explains this solution. The general theory
holds over a commutative ring. The algebra is defined over an arbitrary field, for a quantum parameter $q$ that is not a root
of unity.

The main results are these.

- *The tensor product graph.* Let $T=\sum_\nu t_\nu P_\nu$ be an operator with a spectral decomposition, and let $X$ and $Y$
  satisfy $TX=YT$. An operator $\check R=\sum_\nu\sigma_\nu P_\nu$ satisfies $\check R(xX+yY)=(yX+xY)\check R$ if one relation
  between $\sigma_\nu$ and $\sigma_{\nu'}$ holds for every edge of a graph on the indices $\nu$, and over a field only then. On a tree the solution is a
  product over the edges, and it is unitary. For two vertices with $t_1t_2=-1$ it is $xT-yT^{-1}$. On $V=\mathbb F^N$ this is
  Jimbo's R-matrix, and for $N=2$ the R-matrix of the six-vertex model.
- *Transfer matrices commute.* Every invertible solution on a finite free module gives commuting operators on
  $V^{\otimes L}$ for all $L$.
- *The algebra.* For every symmetrizable generalized Cartan matrix, the quantum affine algebra without derivation, and its
  analogue for the other matrices, is a Hopf algebra. It embeds into the quantized enveloping algebra on a full
  weight lattice, and has a triangular decomposition.
- *Representation theory gives the same solution.* The vector module $V(x)$ of the quantum affine
  algebra of type $A_{N-1}^{(1)}$ without derivation depends on a parameter $x\neq0$. The space of
  intertwiners $V(x)\otimes V(y)\to V(y)\otimes V(x)$ is one-dimensional for all $x$ and $y$, and is
  spanned by Jimbo's operator at $u=x/y$. The product $V(x)\otimes V(y)$ is simple exactly when
  $x/y\neq q^{\pm2}$. The product of three vector modules is simple for generic parameters, and this proves the Yang–Baxter
  equation for Jimbo's operator.

Four neighbouring roadmaps are used. QuantumEnvelopingAlgebras constructs the quantized
enveloping algebra with a full weight lattice. TypeAHeckeAlgebras constructs the Hecke algebras, which act on
tensor powers through Jimbo's constant operator. KacMoody supplies lattices
for singular Cartan matrices, and KacMoodyPartII the modules of rank one.

Layer 1 treats Yang–Baxter operators with a parameter by linear algebra. Layer 2 constructs the
quantum affine algebras without derivation, their vector modules and the intertwiners. Only §§2.7 and 2.8 use
Layer 1. The Yang–Baxter equation for Jimbo's R-matrix is proved in §2.7.

## Conventions

*Scalars.* In Layer 1, $R$ is a commutative ring and $q\in R$ is a unit. In Layer 2,
$\mathbb F$ is a field of any characteristic and $q\in \mathbb F$ is nonzero and not a root of unity. All modules are
left modules. Composition of operators is written as a product, and the right-most factor acts first.

*Tensor legs.* For an operator $X$ on $V\otimes V$, $X_{12}$ and $X_{23}$ act on $V\otimes V\otimes V$.
For an operator $g$ on $V$, $g_1=g\otimes1$ and $g_2=1\otimes g$. The flip is
$P(v\otimes w)=w\otimes v$, and $X_{21}=PX_{12}P$. The partial transposes $X^{t_1}$ and $X^{t_2}$ are
taken in a basis of a finite free module.

*Braid form and matrix form.* The symbol $\check R$ is used for operators that exchange the two factors,
$V\otimes W\to W\otimes V$. The symbol $R$ is used for operators that preserve them.

*Basis and indices.* The module $R^N$ has the basis $v_0,\dots,v_{N-1}$, with $N\geq2$. The nodes of
the cyclic diagram are $0,\dots,N-1$, and node indices are read modulo $N$. The matrix unit $E_{ab}$
sends $v_b$ to $v_a$.

*Generalized Cartan matrices.* $A=(a_{ij})$ is a symmetrizable generalized Cartan matrix on a
finite set $I$, with positive integers $d_i$ such that $d_ia_{ij}=d_ja_{ji}$, and $q_i=q^{d_i}$. The
convention for rows is that of QuantumEnvelopingAlgebras, $a_{ij}=\langle\alpha_j,h_i\rangle$.

*Hopf structure.* The coproduct is that of QuantumEnvelopingAlgebras and Tau Ceti,
$\Delta(e_i)=e_i\otimes1+k_i\otimes e_i$ and $\Delta(f_i)=f_i\otimes k_i^{-1}+1\otimes f_i$, with $k_i$
group-like. Many papers use the opposite coproduct. Passing to it exchanges the two factors of every tensor product. A
braid-form operator $\check R_{st}$ is then replaced by $P\check R_{ts}P$, and $\check R(u)$ by $P\check R(u^{-1})P$.

*Quantum numbers.* $[n]_ i=(q_i^n-q_i^{-n})/(q_i-q_i^{-1})$, and the Gaussian binomials in $q_i$ are
the symmetric ones of QuantumEnvelopingAlgebras.

*Sources.* A paragraph in parentheses before a *Needs:* line gives the source of the results, by author
and year. Derived here means that the statement or the argument is not quoted from a source.

## Layer 1: Yang–Baxter operators with a parameter

### 1.1 The equation for families of modules

Let $G$ be a commutative group, written multiplicatively. A Yang–Baxter family on an $R$-module $V$ is
a map $\check R:G\to\mathrm{End}(V\otimes V)$ that satisfies

$$
\check R_{12}(x)\check R_{23}(xy)\check R_{12}(y)=\check R_{23}(y)\check R_{12}(xy)\check R_{23}(x)
\qquad\text{(1.1)}
$$

for all $x,y\in G$. Define it also on a subset of $G$, where (1.1) is required whenever the three
arguments lie in the subset.

More generally, let $(V_s)_ {s\in S}$ be a family of $R$-modules with operators
$\check R_{st}:V_s\otimes V_t\to V_t\otimes V_s$. The family satisfies the Yang–Baxter equation if the two
compositions $V_r\otimes V_s\otimes V_t\to V_t\otimes V_s\otimes V_r$ agree for all $r,s,t$. Prove that
(1.1) is the case where $S=G$, all $V_s$ are $V$, and $\check R_{st}=\check R(s/t)$.

Define the constant Yang–Baxter equation for a single operator $B$ on $V\otimes V$ as the braid relation
$B_{12}B_{23}B_{12}=B_{23}B_{12}B_{23}$, over a commutative semiring. Prove that a constant family satisfies (1.1) iff its
value satisfies this equation.

Prove that the following operations preserve Yang–Baxter families: multiplication by a function
$G\to R$; composition with a group homomorphism $G'\to G$; conjugation by $g\otimes g$ for an
automorphism $g$ of $V$; conjugation by the flip; and $\check R(x)\mapsto\check R(x^{-1})^{-1}$ if all
values are invertible. Prove that a group homomorphism $g$ from $G$ to the automorphisms of $V$
such that every $g(z)\otimes g(z)$ commutes with every $\check R(x)$ gives the new family
$(1\otimes g(x)^{-1})\check R(x)(g(x)\otimes1)$. This is the change of gradation.

(Derived here.)

*Needs:* Mathlib tensor products and their associator.

**Check.** The flip satisfies the constant equation.

**Check.** On $R^2$ the constant family with value $1+E_{00}\otimes E_{11}$ satisfies (1.1) iff $2=0$ in $R$. With
$X=E_{00}\otimes E_{11}$ the two sides are $1+3X_{12}+X_{23}$ and $1+X_{12}+3X_{23}$.

### 1.2 Matrix form, unitarity and regularity

Put $R(x)=P\check R(x)$ and $R'(x)=\check R(x)P=R_{21}(x)$. Prove that each of them satisfies

$$
R_{12}(x/y)R_{13}(x)R_{23}(y)=R_{23}(y)R_{13}(x)R_{12}(x/y) \qquad\text{(1.2)}
$$

iff $\check R$ satisfies (1.1).

A family is *regular* if $\check R(1)$ is a unit of $R$ times the identity. It is *unitary with factor*
$\varphi$ if $\check R(x)\check R(x^{-1})=\varphi(x)$ for a function $\varphi:G\to R$. Prove that
$\varphi(x)=\varphi(x^{-1})$ if $V\otimes V$ is a faithful $R$-module and $R$ is reduced. Prove for $V$ finite, free and
nonzero that $\check R(x)$ and $\check R(x^{-1})$ are both invertible iff $\varphi(x)$ is a unit. Determine how
$\varphi$ changes under the operations in §1.1.

(Derived here.)

*Needs:* §1.1.

**Check.** For $\check R=P$ the matrix form is $R=1$.

### 1.3 Spectral decompositions and the tensor product graph

Let $W$ be an $R$-module, and let $P_\nu$ be idempotent operators on $W$, indexed by a finite set $\mathcal N$, with
$P_\nu P_{\nu'}=0$ for $\nu\neq\nu'$ and $\sum_\nu P_\nu=1$. Let $t_\nu$ be units of $R$ and put $T=\sum_\nu t_\nu P_\nu$. Let $X$
and $Y$ be operators on $W$ with $TX=YT$. For $x,y\in R$ and a function $\sigma:\mathcal N\to R$ put
$\check R=\sum_\nu\sigma_\nu P_\nu$. Prove for all $\nu,\nu'$

$$
t_{\nu'}\thinspace P_\nu\bigl(\check R(xX+yY)-(yX+xY)\check R\bigr)P_{\nu'}
=\bigl(\sigma_\nu(xt_{\nu'}+yt_\nu)-\sigma_{\nu'}(xt_\nu+yt_{\nu'})\bigr)\thinspace P_\nu XP_{\nu'} .
$$

The *tensor product graph* of $X$ has the vertex set $\mathcal N$, and an edge between $\nu\neq\nu'$ if $P_\nu XP_{\nu'}\neq0$ or
$P_{\nu'}XP_\nu\neq0$. The *edge relation* for the pair $\nu,\nu'$ is

$$
\sigma_\nu(xt_{\nu'}+yt_\nu)=\sigma_{\nu'}(xt_\nu+yt_{\nu'}). \qquad\text{(1.3)}
$$

It is symmetric in $\nu$ and $\nu'$. Deduce that $\check R(xX+yY)=(yX+xY)\check R$ if (1.3) holds for every edge, and only if
when $R$ is a field. Prove that for units $x$ and $y$ the relation (1.3) for $(x,y)$ is equivalent to that for
$(y^{-1},x^{-1})$.

Let the graph be a tree. For a vertex $\nu$ and an edge $\varepsilon$ let $\alpha_\nu(\varepsilon)$ be the end of $\varepsilon$
nearer to $\nu$ and $\beta_\nu(\varepsilon)$ the other end. Put

$$
\sigma_\nu(x,y)=\prod_\varepsilon\bigl(xt_{\alpha_\nu(\varepsilon)}+yt_{\beta_\nu(\varepsilon)}\bigr),\qquad
\check R(x,y)=\sum_\nu\sigma_\nu(x,y)P_\nu ,
$$

the product being over all edges. Prove that $\sigma(x,y)$ satisfies (1.3) for every edge, and that

$$
\check R(x,y)\check R(y,x)=\prod_{\lbrace\alpha,\beta\rbrace}(xt_\alpha+yt_\beta)(xt_\beta+yt_\alpha),\qquad
\check R(x,x)=x^m\prod_{\lbrace\alpha,\beta\rbrace}(t_\alpha+t_\beta),
$$

where the products are over the edges and $m$ is their number. So the family $u\mapsto\check R(u,1)$ is unitary in the sense
of §1.2, and it is regular if all $t_\alpha+t_\beta$ are units.

Let $R$ be a field and let the graph be connected, and not necessarily a tree. Suppose that $xt_\nu+yt_{\nu'}\neq0$ for all
ordered pairs of adjacent vertices. Prove that the solutions $\sigma$ of the relations (1.3) for all edges form a space of
dimension at most one, and that a nonzero solution has no zero. For a tree the dimension is one.

(Delius–Gould–Zhang 1994, §§3–4, for modules of quantum affine algebras, after Zhang–Gould–Bracken 1991. The statement for
operators with $TX=YT$, the product formula on a tree and the unitarity factor are derived here.)

*Needs:* §1.2; Mathlib `CompleteOrthogonalIdempotents` and `SimpleGraph.IsTree`.

**Check.** For two vertices joined by an edge, $\sigma_1=xt_1+yt_2$ and $\sigma_2=xt_2+yt_1$, so
$\check R(x,y)=xT+yt_1t_2T^{-1}$. For $t_1t_2=-1$ it is $xT-yT^{-1}$.

**Check.** For the path with vertices $0,1,2$, $\sigma_0=(xt_0+yt_1)(xt_1+yt_2)$, $\sigma_1=(xt_1+yt_0)(xt_1+yt_2)$ and
$\sigma_2=(xt_1+yt_0)(xt_2+yt_1)$.

**Check.** A cycle imposes a condition. On a triangle with vertices $a,b,c$ the three relations (1.3) have a solution without
zeros only if $xy(x-y)(t_a-t_b)(t_a-t_c)(t_b-t_c)=0$, over a domain.

**Check.** The hypothesis is $TX=YT$ and not $TY=XT$. With $TY=XT$ the relation (1.3) has $t_\nu$ and $t_{\nu'}$ exchanged.

### 1.4 Jimbo's R-matrix

On $V=R^N$ let $T$ be the operator

$$
T(v_a\otimes v_a)=q\thinspace v_a\otimes v_a,\qquad
T(v_a\otimes v_b)=v_b\otimes v_a\ (a<b),\qquad
T(v_a\otimes v_b)=v_b\otimes v_a+(q-q^{-1})\thinspace v_a\otimes v_b\ (a>b).
$$

This is the two-strand case of `TauCeti.KnotTheory.jimboGenerator`, under the identification of words with
basis tensors. Prove this identification for all numbers of strands, as an isomorphism of modules over the
Hecke algebra. Prove the quadratic relation $T^2=(q-q^{-1})T+1$, so that $T^{-1}=T-(q-q^{-1})$. Define $\check R(u)$ for
$u\in R$ by

$$
\begin{aligned}
\check R(u)(v_a\otimes v_a)&=(uq-q^{-1})\thinspace v_a\otimes v_a,\\
\check R(u)(v_a\otimes v_b)&=(u-1)\thinspace v_b\otimes v_a+(q-q^{-1})\thinspace v_a\otimes v_b &&(a<b),\\
\check R(u)(v_a\otimes v_b)&=(u-1)\thinspace v_b\otimes v_a+u(q-q^{-1})\thinspace v_a\otimes v_b &&(a>b).
\end{aligned}
$$

Prove $\check R(u)=uT-T^{-1}$, and from the quadratic relation, for units $u$,

$$
\check R(u)\check R(u^{-1})=q^2+q^{-2}-u-u^{-1},\qquad \check R(1)=q-q^{-1}.
$$

If $q+q^{-1}$ is a unit, prove that $P_S=(T+q^{-1})/(q+q^{-1})$ and $P_\Lambda=(q-T)/(q+q^{-1})$ are idempotents as in §1.3, with
$T=qP_S-q^{-1}P_\Lambda$, and that $\check R(u)=\sigma_S(u,1)P_S+\sigma_\Lambda(u,1)P_\Lambda$ for the graph with the two vertices
$S$ and $\Lambda$ and one edge. The Yang–Baxter equation (1.1) for this family is proved in §2.7.

Prove that $\check R(u)$ commutes with $g\otimes g$ for every diagonal matrix $g$, and determine the family
that §1.1 gives for the change of gradation by a homomorphism into the diagonal matrices. Prove that the
reversal $v_a\mapsto v_{N-1-a}$ conjugates $\check R(u)$ to $P\check R(u)P$.

For $N=2$ write the operator as a matrix in the basis $v_0v_0,v_0v_1,v_1v_0,v_1v_1$. Its entries
satisfy the ice rule: $v_a\otimes v_b\mapsto v_c\otimes v_d$ has a nonzero coefficient
only if $a+b=c+d$.

(Jimbo 1986.)

*Needs:* §§1.1–1.3; TypeAHeckeAlgebras §2.4; Tau Ceti `TauCeti.KnotTheory.jimboGenerator`.

**Check.** The coefficient for $a<b$ is $(q-q^{-1})$ and not $u(q-q^{-1})$. With equal coefficients the
unitarity above fails for $N=2$, if $(q-q^{-1})$ and $u-1$ are nonzero in a domain.

**Check.** $\sigma_S(u,1)=uq-q^{-1}$ and $\sigma_\Lambda(u,1)=q-uq^{-1}$, and their product with the values at $u^{-1}$ is
$q^2+q^{-2}-u-u^{-1}$ for both.

**Check.** At $u=q^{-2}$ the operator $\check R(u)$ vanishes on the image of $P_S$, and at $u=q^2$ on the image of $P_\Lambda$.

### 1.5 Crossing

For a matrix $X$ with rows and columns indexed by pairs, define the partial transposes by
$(X^{t_1})_ {(a,b),(c,d)}=X_{(c,b),(a,d)}$ and $(X^{t_2})_ {(a,b),(c,d)}=X_{(a,d),(c,b)}$. Prove that each is a linear
involution, that they commute, that their composition is the transpose, that $(A\otimes B)^{t_1}=A^t\otimes B$, and that
$(X(1\otimes B))^{t_1}=X^{t_1}(1\otimes B)$ and $((1\otimes B)X)^{t_1}=(1\otimes B)X^{t_1}$.

Let $R(u)=P\check R(u)$ for the family of §1.4, and let $D=\mathrm{diag}(1,q^{-2},\dots,q^{-2(N-1)})$. Assume that
$u-1$ and $q^{2N}u-1$ are units. Prove that $R(u)^{t_1}$ is invertible. Put
$\widetilde R(u)=((R(u)^{t_1})^{-1})^{t_1}$, and prove

$$
D_1\widetilde R(u)D_1^{-1}\thinspace R(w)=\frac{(qw-q^{-1})(q^{-1}w-q)}{(u-1)(w-1)},\qquad w=q^{2N}u .
\qquad\text{(1.4)}
$$

(Derived here, by comparing matrix entries. The blocks are those of the three cases in §1.4.)

*Needs:* §1.4; Mathlib matrices and the Kronecker product.

**Check.** $P^{t_1}=\sum_{a,b}E_{ab}\otimes E_{ab}$, which has rank one.

**Check.** In the limit $q=1$, $\check R(u)=(u-1)P$ and both sides of (1.4) are $1$.

**Check.** Over a domain the matrix $D$ cannot be replaced by the identity unless $q^2=1$. Conjugation by $D_1$ multiplies the
coefficient of $E_{01}\otimes E_{10}$ by $q^2$, and that coefficient is not zero.

### 1.6 Fusion

Let $(V_s)$ be a family as in §1.1. Prove that the operators built from the $\check R_{st}$ by the
hexagon rules

$$
\check R_{(r,s),t}=(\check R_{rt}\otimes1)(1\otimes\check R_{st}),\qquad
\check R_{r,(s,t)}=(1\otimes\check R_{rt})(\check R_{rs}\otimes1)
$$

extend it to a family indexed by finite sequences in $S$, which again satisfies the Yang–Baxter
equation. Prove that the result does not depend on the bracketing. Prove that $\check R_{(r,s),t}$ maps the image of
$\check R_{sr}\otimes1$ to the image of $1\otimes\check R_{sr}$, so that over a field it restricts to the image of
$\check R_{sr}$ in $V_r\otimes V_s$.

In the Hecke algebra of type $A$ on $n$ strands, with generators $T_i$ and $T_i^2=(q-q^{-1})T_i+1$, put
$\check R_i(u)=uT_i-T_i^{-1}$. On $V^{\otimes n}$ this is the operator of §1.4 on the factors $i$ and $i+1$. Define $S_1=1$ and
$A_1=1$, and recursively

$$
S_{m+1}=S_m\check R_m(q^{2m})S_m,\qquad A_{m+1}=A_m\check R_m(q^{-2m})A_m .
$$

Prove $T_iS_n=S_nT_i=qS_n$ and $T_iA_n=A_nT_i=-q^{-1}A_n$ for $i<n$. Let $e_m=\sum_wq^{\ell(w)}T_w$ and
$a_m=\sum_w(-q)^{-\ell(w)}T_w$ be the symmetrizer and the antisymmetrizer on the first $m$ strands, the sums being over the
symmetric group on $m$ letters. Put $p_m(t)=\prod_{k=1}^m(1+t+\dots+t^{k-1})$. Prove $S_m=c_me_m$ and $A_m=c'_ ma_m$, where
$c_1=c'_ 1=1$ and

$$
c_{m+1}=(q-q^{-1})\thinspace p_m(q^2)\thinspace c_m^2,\qquad c'_ {m+1}=(q-q^{-1})\thinspace p_m(q^{-2})\thinspace (c'_ m)^2 .
$$

Over a field in which $q$ is not a root of unity the multiples are nonzero,
and on $V=\mathbb F^N$ the image of $A_n$ has dimension $\binom Nn$.

(Derived here. The constants follow from $e_m^2=p_m(q^2)e_m$ and the character $T_i\mapsto q$, and from
$a_m^2=p_m(q^{-2})a_m$ and the character $T_i\mapsto-q^{-1}$.)

*Needs:* §§1.1, 1.4; TypeAHeckeAlgebras §1.1; Tau Ceti `TauCeti.TypeAHeckeAlgebra.parabolicEigenSum`; Mathlib `Nat.choose`.

**Check.** $S_2=q^2T_1-T_1^{-1}=(q-q^{-1})(1+qT_1)$, and $c_3=(q-q^{-1})^3(1+q^2)$.

**Check.** On $V=\mathbb F^2$ one has $A_2\neq0$ and $A_3=0$.

### 1.7 Commuting transfer matrices

Let $V$ be finite and free with a basis $(v_a)$ and dual basis $(v_a^\ast)$, and let $Q$ be an $R$-module. Define the partial
trace of an operator $X$ on $V\otimes Q$ as the operator $\mathrm{tr}_ VX=\sum_a(v_a^\ast\otimes1)X(v_a\otimes1)$ on $Q$. Prove
that it does not depend on the basis, and that

$$
\mathrm{tr}_ V(A\otimes B)=\mathrm{tr}(A)B,\qquad
\mathrm{tr}_ V\bigl((1\otimes B)X(1\otimes C)\bigr)=B\thinspace\mathrm{tr}_ V(X)\thinspace C,\qquad
\mathrm{tr}_ V\bigl((A\otimes1)X\bigr)=\mathrm{tr}_ V\bigl(X(A\otimes1)\bigr).
$$

Prove that $\mathrm{tr}_ {V\otimes V'}=\mathrm{tr}_ {V'}\circ\mathrm{tr}_ V$ for a second finite free module $V'$ and operators on
$V\otimes V'\otimes Q$. Prove that for $Q$ finite and free the matrix of $\mathrm{tr}_ VX$ is Tau Ceti's
`Matrix.partialTraceLeft` of the matrix of $X$.

Let $R(x)$ solve (1.2) on $V$, with $R(x)$ invertible for $x$ in a given subset
of $G$. A monodromy operator is a family $M(x)$ on $V\otimes Q$ such that

$$
R_{12}(x/y)M_{13}(x)M_{23}(y)=M_{23}(y)M_{13}(x)R_{12}(x/y) .
$$

Prove that $M(x)=R_{01}(x/z_1)\cdots R_{0L}(x/z_L)$ is one, with $Q=V^{\otimes L}$ and $z_i\in G$, that
products of monodromy operators on different modules $Q$ are again monodromy operators, and that
$g_1M(x)$ is one if $g\otimes g$ commutes with all $R(x)$. Define the transfer operator
$t(x)=\mathrm{tr}_ V M(x)$ on $Q$, and prove $t(x)t(y)=t(y)t(x)$ whenever $R(x/y)$ is invertible.

(Derived here.)

*Needs:* §1.2; Mathlib `LinearMap.trace`; Tau Ceti `Matrix.partialTraceLeft`.

**Check.** $\mathrm{tr}_ VP=1$ for the flip $P$ on $V\otimes V$, and $\mathrm{tr}_ V1=\mathrm{rank}(V)$.

**Check.** For $L=1$ and a regular family with $\check R(1)=\rho$, one has $t(z_1)=\rho$.

## Layer 2: quantum affine algebras without derivation

### 2.1 The derived algebra

For $(A,d)$ as in the Conventions, $U'=U'_ q(A)$ is the $\mathbb F$-algebra with generators $e_i,f_i,k_i^{\pm1}$ for
$i\in I$ and the relations

$$
\begin{aligned}
&k_ik_i^{-1}=k_i^{-1}k_i=1,\quad k_ik_j=k_jk_i,\quad
k_ie_jk_i^{-1}=q_i^{a_{ij}}e_j,\quad k_if_jk_i^{-1}=q_i^{-a_{ij}}f_j,\\
&e_if_j-f_je_i=\delta_{ij}\frac{k_i-k_i^{-1}}{q_i-q_i^{-1}},\qquad
F_{ij}(e_i,e_j)=F_{ij}(f_i,f_j)=0\quad(i\neq j),
\end{aligned}
$$

where $F_{ij}$ is the quantum Serre polynomial, with $m=1-a_{ij}$,

$$
F_{ij}(X,Y)=\sum_{r=0}^{m}(-1)^r\binom{m}{r}_ {q_i}X^{m-r}YX^r . \qquad\text{(2.1)}
$$

Prove the universal property, the induction principle for generators, and functoriality for
isomorphisms of Cartan matrices that preserve $d$. Construct the automorphisms $e_i\mapsto t_ie_i$,
$f_i\mapsto t_i^{-1}f_i$ for $t_i\in \mathbb F^\times$, and the grading by $\mathbb Z^I$ in which $e_i$ has degree
$\alpha_i$ and $f_i$ has degree $-\alpha_i$.

The matrix $A$ may be singular, and then the algebra differs from the quantized enveloping
algebra on a full lattice. A Cartan datum there requires linearly independent roots and coroots.

(Derived here; the relations are those of QuantumEnvelopingAlgebras §1.3a for the sublattice generated by
the $d_ih_i$.)

*Needs:* QuantumEnvelopingAlgebras §§0.1–0.2; Mathlib `RingQuot` and `FreeAlgebra`; Tau Ceti
`TauCeti.SymmetrizableDatum`.

**Check.** For the cyclic matrix on two nodes, $a_{01}=a_{10}=-2$, the Serre relation is
$e_0^3e_1-[3]e_0^2e_1e_0+[3]e_0e_1e_0^2-e_1e_0^3=0$.

### 2.2 The Hopf algebra structure

Prove that the coproduct in the Conventions, the counit with $\varepsilon(e_i)=\varepsilon(f_i)=0$ and
$\varepsilon(k_i)=1$, and the antipode $S(e_i)=-k_i^{-1}e_i$, $S(f_i)=-f_ik_i$, $S(k_i)=k_i^{-1}$ make
$U'$ a Hopf algebra with bijective antipode. Prove $S^2(e_i)=q_i^{-2}e_i$ and $S^2(f_i)=q_i^2f_i$.

(QuantumEnvelopingAlgebras §1.2 gives the same formulas on the full lattice.)

*Needs:* §2.1; QuantumEnvelopingAlgebras §1.2.

**Check.** $S(e_i)\neq-e_ik_i^{-1}$. The two differ by the factor $q_i^{2}$.

### 2.3 Comparison with the full quantized enveloping algebra

Let $D$ be a Cartan datum with Cartan matrix $A$ and symmetrizer $d$, and let $U_q(D)$ be its
quantized enveloping algebra. Construct the homomorphism of Hopf algebras $U'\to U_q(D)$ that sends
$e_i,f_i$ to the generators of the same name and $k_i$ to $K_{d_ih_i}$. Prove that it is injective,
with image the subalgebra generated by these elements.

Deduce the triangular decomposition. Multiplication $U'^-\otimes \mathbb F[\mathbb Z^I]\otimes U'^+\to U'$ is an
isomorphism of vector spaces. Here $U'^\pm$ are generated by the $e_i$ and by the $f_i$, are presented by
the quantum Serre relations, and have finite-dimensional graded pieces. In particular the monomials in
the $k_i$ are linearly independent.

The proof first shows that multiplication is surjective, by the commutation relations. Its
composition with the map to $U_q(D)$ is injective, by the triangular decomposition there, the Serre
presentation of the positive half, and the linear independence of the elements $d_ih_i$. Every $A$ on a
finite set $I$ has such a datum $D$, so the decomposition holds for every $A$.

(Derived here.)

*Needs:* §§2.1–2.2; QuantumEnvelopingAlgebras §§1.1–1.3, 1.3a; KacMoody §0.3; Tau Ceti
`TauCeti.QuantizedEnvelopingAlgebra`.

**Check.** If $A$ is invertible over $\mathbb Z$ and $d_i=1$, and $D$ has coweight lattice spanned by the
$h_i$, the map is an isomorphism.

### 2.4 Affine matrices, the central element and spectral parameters

Call $A$ *affine* if it is indecomposable and there are positive integers $a_i$ with $\sum_ja_{ij}a_j=0$
for all $i$. Prove that such $a_i$ with greatest common divisor 1 are unique, and choose them so. Prove
that

$$
k_\delta=\prod_ik_i^{a_i}
$$

is central and group-like, and define the loop algebra as the quotient of $U'$ by $k_\delta-1$, with its
Hopf algebra structure.

For $t\in \mathbb F^\times$ and integers $r_i$ let $\tau_t$ be the automorphism $e_i\mapsto t^{r_i}e_i$,
$f_i\mapsto t^{-r_i}f_i$. It is a Hopf algebra automorphism. The principal gradation is $r_i=1$ for
all $i$. Homogeneous gradations have $r_0=1$ for one node with $a_0=1$, and $r_i=0$ for the others. For a module $M$ and a
field extension $\mathbb F'$ of $\mathbb F$ containing $t$, $M(t)$ is the twist of $\mathbb F'\otimes M$ by $\tau_t$ for the
principal gradation. Prove that $M(t)\otimes M'(t)=(M\otimes M')(t)$.

(Kac 1990, Theorem 4.3, for affine matrices. The rest is derived here.)

*Needs:* §§2.1–2.3; Mathlib `LinearMap.baseChange`.

**Check.** For the cyclic matrix on $N$ nodes all $a_i$ are 1.

### 2.5 Finite-dimensional modules of type 1

Let $A$ be affine. A finite-dimensional $U'$-module is of type 1 if it is the sum of its weight
spaces $M_\mu=\lbrace v:k_iv=q_i^{\mu_i}v\text{ for all }i\rbrace$, with $\mu\in\mathbb Z^I$. Prove the following.

1. Tensor products, submodules, quotients and duals of type-1 modules are of type 1.
2. On a finite-dimensional module of type 1, $k_\delta$ acts as the identity.

For 2 use the theory of the subalgebra generated by $e_i,f_i,k_i^{\pm1}$, which gives
$\sum_\mu\mu_i\dim M_\mu=0$ for every $i$. The element $k_\delta$ is central and acts on $M_\mu$ as $q^m$ with
$m=\sum_ia_id_i\mu_i$. Its eigenspaces are therefore submodules on which $m$ is constant. The combination of
the sums over such a submodule with the coefficients $a_id_i$ is $m$ times its dimension, so $m=0$. Hence
$\sum_ia_id_i\mu_i=0$ for every weight $\mu$ of $M$.

(Derived here.)

*Needs:* §§2.3–2.4; KacMoodyPartII §1.1; Mathlib `Module.Finite`.

**Check.** Statement 2 needs type 1. For the cyclic matrix on two nodes and $2\neq0$ in $\mathbb F$, the one-dimensional
module with $e_i=f_i=0$, $k_0=-1$ and $k_1=1$ has $k_\delta=-1$.

### 2.6 The vector modules of type $A_{N-1}^{(1)}$

Let $N\geq2$ and let $A$ be the cyclic matrix $a_{ij}=2\delta_{ij}-\delta_{i,j+1}-\delta_{i,j-1}$ with indices
modulo $N$ and $d_i=1$. Prove that it is affine. For $x\in \mathbb F^\times$ define $V(x)$ and $\bar V(x)$ on $\mathbb F^N$ by

$$
\begin{aligned}
V(x):\quad & e_i=E_{i,i-1},\quad f_i=E_{i-1,i}\ (i\neq0),\quad e_0=xE_{0,N-1},\quad f_0=x^{-1}E_{N-1,0},\quad
k_iv_i=qv_i,\ k_iv_{i-1}=q^{-1}v_{i-1},\\
\bar V(x):\quad & e_i=E_{i-1,i},\quad f_i=E_{i,i-1}\ (i\neq0),\quad e_0=xE_{N-1,0},\quad f_0=x^{-1}E_{0,N-1},\quad
k_iv_i=q^{-1}v_i,\ k_iv_{i-1}=qv_{i-1},
\end{aligned}
$$

where $k_i$ fixes the other basis vectors. Prove that these are absolutely simple modules of type 1, and
that $V(x)\cong V(y)$ iff $x=y$. Prove that $V(x)\cong\bar V(y)$ iff $N=2$ and $x=y$. Prove that
the twist of $V(x)$ for the principal gradation is isomorphic to $V(xt^N)$, and that of $\bar V(x)$ to
$\bar V(xt^N)$, by a diagonal matrix.

For the left dual, on which $u\in U'$ acts by the transpose of $S(u)$, prove

$$
V(x)^\ast\cong\bar V((-1)^Nq^{-N}x),\qquad V(x)^{\ast\ast}\cong V(q^{-2N}x). \qquad\text{(2.2)}
$$

(Jimbo 1986 for the modules; (2.2) is derived here from §2.2.)

*Needs:* §§2.1–2.5.

**Check.** The product over all $i$ of the factors $q_i^{-2}$ in $S^2(e_i)$ is $q^{-2N}$, in agreement
with (2.2).

**Check.** The product $e_0e_{N-1}\cdots e_1$ maps $v_0$ to $xv_0$. So $V(x)$ has no grading by weights for which the
simple roots are linearly independent, and it is not the restriction of a weight module over an algebra on a full lattice.

### 2.7 Intertwiners of two vector modules

Let $A$ be affine with a node $0$ such that $a_0=1$, and let $U_0$ be the subalgebra of $U'$ generated by
$e_i,f_i,k_i^{\pm1}$ with $i\neq0$. For a $U'$-module $M$ and $x\in \mathbb F^\times$ let $M_x$ be the twist of $M$ by the
automorphism $\tau_x$ of §2.4 for the homogeneous gradation at the node $0$. On $M_x$ the elements $e_0$ and $f_0$ act as $x$
and $x^{-1}$ times their action on $M$.

Let $M$ be finite-dimensional of type 1. Suppose that $M\otimes M=\bigoplus_\nu W_\nu$ for finitely many $U_0$-submodules
$W_\nu$ that are absolutely simple and pairwise not isomorphic, with projections $P_\nu$. Let $T=\sum_\nu t_\nu P_\nu$ with
$t_\nu\in \mathbb F^\times$ satisfy

$$
T(e_0\otimes1)=(k_0\otimes e_0)T,\qquad T(1\otimes f_0)=(f_0\otimes k_0^{-1})T. \qquad\text{(2.3)}
$$

Prove that for $x,y\in \mathbb F^\times$ the space $\mathrm{Hom}_ {U'}(M_x\otimes M_y,M_y\otimes M_x)$ consists of the operators
$\sum_\nu\sigma_\nu P_\nu$ for which the edge relation (1.3) holds on every edge of the tensor product graphs of $e_0\otimes1$
and of $1\otimes f_0$. A map that is linear over $U_0$ is such a sum. On $M_x\otimes M_y$ the element $e_0$ acts as
$x(e_0\otimes1)+y(k_0\otimes e_0)$ and $f_0$ as $y^{-1}(1\otimes f_0)+x^{-1}(f_0\otimes k_0^{-1})$, and $k_0$ acts as an element
of $U_0$, by §2.5. Apply §1.3 to the first pair of operators with $(x,y)$, and to the second pair with $(y^{-1},x^{-1})$.

Now let $A$ be the cyclic matrix. Let $S$ and $\Lambda$ be the eigenspaces of $T$ in §1.4 for the eigenvalues $q$ and
$-q^{-1}$. Prove that they are spanned by $v_a\otimes v_a$ and $v_a\otimes v_b+qv_b\otimes v_a$, and by
$v_a\otimes v_b-q^{-1}v_b\otimes v_a$, with $a<b$. Prove that they are absolutely simple and not isomorphic over $U_0$. Prove
(2.3) for this $T$ and $M=V(1)$, and that $P_S(e_0\otimes1)P_\Lambda$ and $P_\Lambda(e_0\otimes1)P_S$ are nonzero. Deduce, for all $x,y\in \mathbb F^\times$,

$$
\mathrm{Hom}_ {U'}(V(x)\otimes V(y),V(y)\otimes V(x))=\mathbb F\cdot\check R(x/y),
\qquad\text{(2.4)}
$$

with $\check R$ as in §1.4. The graph has one edge, and the solution of §1.3 is $xT-yT^{-1}=y\check R(x/y)$. The two
coefficients $xq-yq^{-1}$ and $yq-xq^{-1}$ in (1.3) do not both vanish, because $q^4\neq1$.

Prove that $V(x)\otimes V(y)$ is absolutely simple iff $x/y\notin\lbrace q^2,q^{-2}\rbrace$. At $x/y=q^{-2}$ the
space $S$ is a submodule, and at $x/y=q^2$ the space $\Lambda$ is one. Prove that, for $x/y\notin\lbrace q^2,q^{-2}\rbrace$,
$V(x)\otimes V(y)$ is already absolutely simple over the subalgebra generated by $U_0$ and $e_0$. By (2.3),
$P_\Lambda e_0P_S=(x-q^{-2}y)P_\Lambda(e_0\otimes1)P_S$ and $P_Se_0P_\Lambda=(x-q^2y)P_S(e_0\otimes1)P_\Lambda$ on
$V(x)\otimes V(y)$.

Let $x,y\in \mathbb F^\times$ with $x/y\notin\lbrace q^2,q^{-2}\rbrace$, and let $z$ be transcendental over $\mathbb F$. Prove
that $V(x)\otimes V(y)\otimes V(z)$ is an absolutely simple module over $\mathbb F(z)$. Write it as $M\otimes V(z)$ with
$M=V(x)\otimes V(y)$. On it $e_0$ acts as $e_0\otimes1+z(k_0\otimes e_0)$ and $zf_0$ as
$z(f_0\otimes k_0^{-1})+1\otimes f_0$, where the second factors are those of $V(1)$. Prove that the action of $U_0$ and the two
operators $e_0\otimes1$ and $1\otimes f_0$ generate the algebra of all endomorphisms of $M\otimes V(1)$ over $\mathbb F$. A
nonzero subspace that is stable under them contains $m\otimes v_{N-1}$ for some $m\neq0$: lower the smallest index that occurs
in the second factor to $0$ with the $f_i$, and apply $1\otimes f_0$. The set $M'$ of all $m$ with $m\otimes v_{N-1}$ in the
subspace is stable under $e_0$, under $e_i$ and $k_i$ for $i\neq0$, and under $f_i$ for $i\neq0,N-1$. It is stable under
$f_{N-1}$, because

$$
(1\otimes f_0)\thinspace\Delta(f_1\cdots f_{N-2}\thinspace f_{N-1}^2)(m\otimes v_{N-1})=(q+q^{-1})\thinspace f_{N-1}m\otimes v_{N-1}.
$$

So $M'=M$, and the subspace is $M\otimes V(1)$. Let
$\mathcal B$ be the span over $\mathbb F(z)$ of the operators by which $U'$ acts. The elements of $\mathcal B$ whose matrix
entries are regular at $z=0$ reduce modulo $z$ to an algebra of the same dimension as $\mathcal B$, and it contains these
generators. So $\mathcal B$ is the algebra of all endomorphisms.

Deduce that the family $\check R$ of §1.4 satisfies the Yang–Baxter equation (1.1). Let $\mathbb F=\mathbb Q(q,v)$ and let
$u$ be transcendental over $\mathbb F$. Both sides of (1.1) at $x=u$ and $y=v$ are $U'$-linear maps
$V(v)\otimes V(1)\otimes V(u^{-1})\to V(u^{-1})\otimes V(1)\otimes V(v)$, by (2.4), and the left side is invertible. So they
are proportional. On $v_0\otimes v_0\otimes v_0$ both are $(uq-q^{-1})(uvq-q^{-1})(vq-q^{-1})$. The entries of both sides
are polynomials in $u$, $v$, $q$ and $q^{-1}$ with integer coefficients, so (1.1) holds over every commutative ring $R$,
for every unit $q$ and all $u,v\in R$.

(Jimbo 1986 for the intertwiner, and for the Yang–Baxter equation as a consequence of the simplicity of the triple product.
Delius–Gould–Zhang 1994 for the determination of the intertwiner by the relations (1.3); there $T$ is the R-matrix of the
subalgebra $U_0$, and its eigenvalues are given by the Casimir element. The statement for all $x$ and $y$ and the proof of
simplicity by reduction at $z=0$ are derived here.)

*Needs:* §§1.1, 1.3–1.4, 2.4–2.6.

**Check.** $e_0(v_{N-1}\otimes v_{N-1})=xv_0\otimes v_{N-1}+q^{-1}yv_{N-1}\otimes v_0$. It lies in $S$ iff
$x/y=q^{-2}$.

**Check.** The relations (2.3) fix the direction. For $N=2$, $T(k_0\otimes e_0)\neq(e_0\otimes1)T$ on $V(1)\otimes V(1)$.

**Check.** With the inner product in which the $\epsilon_i$ are orthonormal and $C(\lambda)=(\lambda,\lambda+2\rho)$ for
$\mathfrak{gl}_ N$, one has $C(\epsilon_1)=N$, $C(2\epsilon_1)=2N+2$ and $C(\epsilon_1+\epsilon_2)=2N-2$. So
$t_S=q^{(C(2\epsilon_1)-2C(\epsilon_1))/2}$ and $t_\Lambda=-q^{(C(\epsilon_1+\epsilon_2)-2C(\epsilon_1))/2}$, the values of
Delius–Gould–Zhang 1994.

**Check.** With the opposite coproduct the intertwiner $V(x)\otimes V(y)\to V(y)\otimes V(x)$ is $P\check R(y/x)P$. The operator
$P\check R(x/y)P$ is one only if $(x/y)^2=1$.

### 2.8 Intertwiners with the second vector module

Prove that $\mathrm{Hom}_ {U'}(\bar V(x)\otimes\bar V(y),\bar V(y)\otimes\bar V(x))$ is spanned by
$\check R^{\bar V\bar V}(x/y)$, with

$$
\check R^{\bar V\bar V}(u)=u\bar T-\bar T^{-1},\qquad \bar T=PTP .
$$

Put $z=(-q)^{-N}y/x$. Prove that $\mathrm{Hom}_ {U'}(V(x)\otimes\bar V(y),\bar V(y)\otimes V(x))$ is spanned by the operator
$\check R^{V\bar V}(x/y)$ that sends, for $a\neq b$,

$$
\begin{aligned}
v_a\otimes\bar v_b&\mapsto(z-1)\thinspace\bar v_b\otimes v_a,\\
v_a\otimes\bar v_a&\mapsto(qz-q^{-1})\thinspace\bar v_a\otimes v_a
+(q-q^{-1})\sum_{c<a}(-q)^{c-a}\thinspace\bar v_c\otimes v_c
+(q-q^{-1})z\sum_{c>a}(-q)^{c-a}\thinspace\bar v_c\otimes v_c .
\end{aligned}
$$

Prove that on the span of the $v_a\otimes\bar v_a$ its determinant is $q^N(z-1)^{N-1}(z-q^{-2N})$, and deduce that it is invertible iff
$z\notin\lbrace1,q^{-2N}\rbrace$. Where it is, define $\check R^{\bar VV}(y/x)$ as its inverse. Prove that the four
kinds of operators satisfy the Yang–Baxter equation of §1.1 for all triples of modules $V(x)$ and $\bar V(y)$ for which they are
defined. By (2.2) the operators with one factor $\bar V$ are, up to scalars, partial transposes of $\check R(u)$ or of its inverse,
and the equations follow from (1.1) by transposition. Deduce from (2.2) and the uniqueness of intertwiners that (1.4) holds
with some scalar on the right side.

(Derived here.)

*Needs:* §§1.5, 2.6–2.7.

**Check.** For $N=2$ the isomorphism $V(y)\cong\bar V(y)$ exchanges the basis vectors. It carries
$\check R^{V\bar V}(u)$ to a multiple of $\check R(u)$.

## Scope and ownership

This roadmap owns Yang–Baxter operators that depend on a spectral parameter, with their fusion and transfer matrices, and
the quantum affine algebra without derivation with its vector modules of type $A$ and their intertwiners.

QuantumEnvelopingAlgebras owns the quantized enveloping algebra on a full lattice, its Hopf structure,
triangular decomposition and Serre presentation, and the quantum integers. The algebra $U'$ of Layer 2 is compared with
it in §2.3, and its theory is deduced from that comparison. KacMoodyPartII owns integrable modules and their crystal and global bases.

HopfBraidingAndDoubles owns R-matrices that are elements of a Hopf algebra, and the constant Yang–Baxter equation that follows from
them. The families of Layer 1 are operators on given modules, and no completed R-matrix is used. TypeAHeckeAlgebras owns the
Hecke algebras, their traces and the representation by Jimbo's constant operator.

The following subjects lie outside this roadmap: the reflection equation and coideal subalgebras; the universal R-matrix of a
quantum affine algebra; solutions obtained from representations of Hecke, Temperley–Lieb and Birman–Murakami–Wenzl algebras by
inserting a parameter; Yangians and elliptic or rational solutions; R-matrices of the affine types other than
$A_{N-1}^{(1)}$; the classification of finite-dimensional modules by Drinfeld polynomials; quantum parameters that are roots of unity;
the diagonalisation of transfer matrices by the Bethe ansatz; and applications to statistical mechanics and quantum field theory.

## Exact supplier contracts

### From Mathlib

- `TensorProduct`, `TensorProduct.assoc`, `LinearMap.rTensor`, `LinearMap.lTensor`, `LinearMap.trace` and
  `Matrix.kroneckerMap` supply the linear algebra of Layer 1. Mathlib has no partial transpose and no partial trace. The
  partial transposes are defined in §1.5, and the partial trace of an operator in §1.7.
- `FreeAlgebra` and `RingQuot` supply presentations. `HopfAlgebra` supplies the structure of §2.2, and
  `IsSimpleModule` simplicity.
- `CompleteOrthogonalIdempotents` supplies the families of idempotents of §1.3, and `SimpleGraph` with `SimpleGraph.IsTree` the
  graphs. Mathlib has no statement about operators of the form $\sum_\nu\sigma_\nu P_\nu$ and the relation (1.3).
- Mathlib pull request [#40950](https://github.com/leanprover-community/mathlib4/pull/40950), which is open, defines the
  constant Yang–Baxter equation in braid form, as `LinearMap.YangBaxterEquation`, with the operators `LinearMap.rTensorMid` and
  `LinearMap.lTensorMid` on the first two and on the last two factors. The constant equation of §1.1 is built here with
  these names and in this form.

### From Tau Ceti

Paths are relative to `TauCeti/`.

- `LinearAlgebra/Matrix/Cartan/Symmetrizable.lean` supplies `TauCeti.SymmetrizableDatum`, the datum $(A,d)$, which does not
  require independent roots. `LinearAlgebra/Matrix/Cartan/Datum/Basic.lean` supplies `TauCeti.CartanDatum`, which does, with
  the elements $d_ih_i$ as `TauCeti.CartanDatum.simpleTorus`. Their linear independence, for §2.3, follows from that of the coroots.
- `QuantumGroups/QuantizedEnvelopingAlgebra/Basic.lean`, and `Hopf.lean` and `Antipode.lean` in the same directory, supply
  `TauCeti.QuantizedEnvelopingAlgebra` and its Hopf structure, for §§2.1–2.3.
- `QuantumGroups/QuantumInteger/Basic.lean` supplies `TauCeti.IsGenericQuantumParameter`.
- `Algebra/TypeAHeckeAlgebra/Finite.lean` supplies `TauCeti.TypeAHeckeAlgebra` with generators
  `TauCeti.TypeAHeckeAlgebra.T`, for §1.6.
- `Algebra/TypeAHeckeAlgebra/Symmetrizer/Basic.lean` supplies `TauCeti.TypeAHeckeAlgebra.parabolicEigenSum`, the sums
  $\sum_wa^{\ell(w)}T_w$ over a parabolic subgroup, with the eigenvalue equations `T_mul_parabolicEigenSum` and
  `parabolicEigenSum_mul_T`. At $a=q$ and $a=-q^{-1}$ they are the symmetrizers and antisymmetrizers of §1.6.
- `LinearAlgebra/Matrix/Trace/Partial.lean` supplies `Matrix.partialTraceLeft` and `Matrix.partialTraceRight`, the partial traces
  of a matrix indexed by a product, for §1.7.
- `KnotTheory/Jimbo/Basic.lean` supplies `TauCeti.KnotTheory.jimboGenerator`, with its quadratic and braid relations, for §1.4, and
  `Algebra/TypeAHeckeAlgebra/Jimbo/Basic.lean` supplies `TauCeti.TypeAHeckeAlgebra.jimbo`.

### From QuantumEnvelopingAlgebras

- §§0.1–0.2: the Cartan datum and quantum integers in a field.
- §§1.1–1.3 and 1.3a: the presentation, the Hopf structure, the triangular decomposition, and the Serre presentation at a
  parameter that is
  not a root of unity. They are used in §§2.1–2.3.

### From KacMoody and KacMoodyPartII

- KacMoody §0.3 supplies a full lattice pair for every symmetrizable generalized Cartan matrix on a finite set, for §2.3.
- KacMoodyPartII §1.1 supplies the decomposition of locally finite modules of type 1 over the subalgebra of rank one into strings, over
  every field and for every $q$ that is not a root of unity. It is used in §2.5.

### From TypeAHeckeAlgebras

- TypeAHeckeAlgebras §1.1 supplies the finite Hecke algebras and their bases, and §2.4 the representation by Jimbo's operators.

## References

- M. Jimbo, *Quantum R matrix for the generalized Toda system*, Communications in Mathematical Physics **102** (1986),
  537–547. The vector modules and their intertwiners.
- G. W. Delius, M. D. Gould and Y.-Z. Zhang, *On the construction of trigonometric solutions of the Yang–Baxter equation*,
  Nuclear Physics B **432** (1994), 377–403. The relations between the coefficients of the spectral decomposition, and the
  tensor product graph for two modules.
- R. B. Zhang, M. D. Gould and A. J. Bracken, *From representations of the braid group to solutions of the Yang–Baxter
  equation*, Nuclear Physics B **354** (1991), 625. The tensor product graph for a tensor square.
- V. G. Kac, *Infinite-dimensional Lie algebras*, third edition, Cambridge University Press, 1990. Affine matrices.
