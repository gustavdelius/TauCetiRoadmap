# Roadmap: reflection equations and coideal subalgebras of quantum affine algebras

**Summary.** An R-matrix is a family of operators $\check R(u)$ on $V\otimes V$ that solves the Yang–Baxter equation.
The reflection equation is the companion of that equation for a second family $K(x)$ on $V$,

$$
\check R(x/y)K_2(x)\check R(xy/p)K_2(y)=K_2(y)\check R(xy/p)K_2(x)\check R(x/y),
$$

with a constant $p$ and $K_2=1\otimes K$. Its solutions are called K-matrices. The Yang–Baxter equation describes
the scattering of two particles on a line, and the reflection equation adds a boundary that reflects them. Just as
R-matrices are intertwiners for a quantum affine algebra, K-matrices are intertwiners for a smaller
algebra inside it, a coideal subalgebra. This roadmap develops the equation, these subalgebras and their
intertwiners. The ground field is arbitrary, and the quantum parameter $q$ is not a root of unity.

The main results are these.

- *Diagonal solutions.* All invertible diagonal K-matrices for Jimbo's R-matrix of type $A$ are determined. They have at most
  three blocks.
- *Transfer matrices with boundary commute.* A solution of the reflection equation and one of its dual give commuting operators on
  $V^{\otimes L}$ for all $L$.
- *Coideal subalgebras.* For a symmetrizable generalized Cartan matrix, the elements
  $b_i=e_i+c_if_ik_i+s_ik_i$, with $c_i\neq0$ and $s_i$ in the field, generate a left coideal
  subalgebra $B_{c,s}$. If all off-diagonal entries of the matrix are at least $-2$, it is determined
  exactly when $B_{c,s}$ contains no element of the torus except scalars. In that case it has a basis
  of monomials and a presentation by inhomogeneous quantum Serre relations. For a connected simply
  laced diagram with at least two nodes the condition is that all $s_i$ vanish, or that
  $(1-q)(1-q^{-1})s_i^2=qc_i$ for all $i$.
- *Intertwiners solve the reflection equation.* A finite-dimensional absolutely simple module
  of type 1 over a quantum affine algebra stays simple over $B_{c,s}$ when its spectral parameter is
  generic. Intertwiners for $B_{c,s}$ therefore solve the reflection equation. They are computed for
  the vector module of type $A_{N-1}^{(1)}$: for $N=2$ they exist for all $c$ and $s$, and for $N\geq3$ exactly in the two
  cases above.

TrigonometricRMatrices supplies the Yang–Baxter equation with a parameter, Jimbo's R-matrix, the quantum affine algebras
without derivation, and the vector modules with their intertwiners. KacMoodyPartII supplies the modules of rank one.
SpidersAndWebs treats two other families of coideal subalgebras.

Layer 1 treats the reflection equation by linear algebra. Layer 2 treats the coideal subalgebras, and does not use Layer 1.
Layer 3 combines them, and computes the intertwiners.

## Conventions

These are the conventions of TrigonometricRMatrices, with the additions for $K$.

*Scalars.* In Layer 1, $R$ is a commutative ring and $q\in R$ is a unit. In Layers 2 and 3,
$\mathbb F$ is a field of any characteristic and $q\in \mathbb F$ is nonzero and not a root of unity. All modules are
left modules. Composition of operators is written as a product, and the right-most factor acts first.

*Tensor legs.* For an operator $X$ on $V\otimes V$, $X_{12}$ and $X_{23}$ act on $V\otimes V\otimes V$.
For an operator $K$ on $V$, $K_1=K\otimes1$ and $K_2=1\otimes K$. The flip is
$P(v\otimes w)=w\otimes v$, and $X_{21}=PX_{12}P$. The partial transposes $X^{t_1}$ and $X^{t_2}$ are
taken in a basis of a finite free module, as in TrigonometricRMatrices §1.5. The partial trace $\mathrm{tr}_ V$ is that of
TrigonometricRMatrices §1.7.

*Names.* The letter $K$ always denotes a reflection matrix. The field is $\mathbb F$, and $\mathbb F(x)$ is its field of rational
functions.

*Braid form and matrix form.* The symbol $\check R$ is used for operators that exchange the two factors,
$V\otimes W\to W\otimes V$. The symbol $R$ is used for operators that preserve them.

*Basis and indices.* The module $R^N$ has the basis $v_0,\dots,v_{N-1}$, with $N\geq2$. The nodes of
the cyclic diagram are $0,\dots,N-1$, and node indices are read modulo $N$. The matrix unit $E_{ab}$
sends $v_b$ to $v_a$.

*The algebra.* $U'=U'_ q(A)$ is the algebra of TrigonometricRMatrices §2.1 with generators $e_i,f_i,k_i^{\pm1}$.
Here $A=(a_{ij})$ is a symmetrizable generalized Cartan matrix on a finite set $I$, with positive integers $d_i$ such that $d_ia_{ij}=d_ja_{ji}$, and $q_i=q^{d_i}$. The
convention for rows is that of QuantumEnvelopingAlgebras, $a_{ij}=\langle\alpha_j,h_i\rangle$.

*Hopf structure.* The coproduct is that of QuantumEnvelopingAlgebras and Tau Ceti,
$\Delta(e_i)=e_i\otimes1+k_i\otimes e_i$ and $\Delta(f_i)=f_i\otimes k_i^{-1}+1\otimes f_i$, with $k_i$
group-like. Many papers use the opposite coproduct. Passing to it exchanges the two factors of every tensor product. A
braid-form operator $\check R_{st}$ is then replaced by $P\check R_{ts}P$, and left coideals become right coideals.

*Quantum numbers.* $[n]_ i=(q_i^n-q_i^{-n})/(q_i-q_i^{-1})$, and the Gaussian binomials in $q_i$ are
the symmetric ones of QuantumEnvelopingAlgebras.

*Sources.* A paragraph in parentheses before a *Needs:* line gives the source of the results, by author
and year. Derived here means that the statement or the argument is not quoted from a source.

## Layer 1: the reflection equation

### 1.1 Definition

Let $\check R$ be a Yang–Baxter family on $V$ with group $G$, and let $p\in G$. A solution of the reflection
equation with centre $p$ is a map $K:G\to\mathrm{End}(V)$ with

$$
\check R(x/y)K_2(x)\check R(xy/p)K_2(y)=K_2(y)\check R(xy/p)K_2(x)\check R(x/y) \qquad\text{(1.1)}
$$

for all $x,y$. The operator $K(x)$ is thought of as a map from $V(x)$ to $V(p/x)$. Define the equation for
families $(V_s)$ as in TrigonometricRMatrices §1.1 with an involution $s\mapsto s'$ of the index set and operators $K_s:V_s\to V_{s'}$:

$$
\check R_{t's'}K_{s,2}\check R_{st'}K_{t,2}=K_{t,2}\check R_{ts'}K_{s,2}\check R_{st}
\qquad\text{on }V_s\otimes V_t . \qquad\text{(1.2)}
$$

Prove that (1.1) is the special case $s'=p/s$.

Prove that the following operations preserve solutions: multiplication of $K$ by a function; passing to $x\mapsto K(g^{-1}x)$
for $g\in G$, which changes the centre to $pg^2$;
and $K(x)\mapsto hK(x)h^{-1}$ if $h\otimes h$ commutes with every $\check R(u)$. For constant $\check R$ and $K$ the equation is
$\check RK_2\check RK_2=K_2\check RK_2\check R$. Prove the matrix form

$$
R'_ {12}(x/y)K_1(x)R'_ {21}(xy/p)K_2(y)=K_2(y)R'_ {12}(xy/p)K_1(x)R'_ {21}(x/y), \qquad\text{(1.3)}
$$

with $R'=\check RP$ as in TrigonometricRMatrices §1.2. A solution is *regular* if $K(x_0)$ is a unit times the identity for some $x_0$ with
$x_0^2=p$, and *unitary* if $K(p/x)K(x)$ is a scalar for all $x$.

(Cherednik 1984 and Sklyanin 1988.)

*Needs:* TrigonometricRMatrices §§1.1–1.2.

**Check.** At $x=y$ with $\check R$ regular, (1.1) holds for every $K$. At $x=p/y$ it is
$\check R(p/y^2)(K(p/y)K(y))_ 2=(K(y)K(p/y))_ 2\check R(p/y^2)$, which holds if $K$ is unitary and $K(p/y)$ commutes with $K(y)$.

**Check.** $K=1$ satisfies (1.1) iff $\check R(x/y)$ commutes with $\check R(xy/p)$. This holds for the
family of TrigonometricRMatrices §1.4, whose values are combinations of $T$ and the identity.

### 1.2 Diagonal solutions for Jimbo's R-matrix

Let $\check R$ be the family of TrigonometricRMatrices §1.4 and let $K$ be diagonal. Prove that (1.1) holds on every
$v_a\otimes v_a$. For $a<b$ put $\alpha(x)=xK_{aa}(x)$ and $\beta(x)=K_{bb}(x)$. Prove that (1.1) with centre $p$ holds on the
span of $v_a\otimes v_b$ and $v_b\otimes v_a$ if

$$
\bigl(x\beta(x)-\alpha(x)\bigr)\bigl(y\alpha(y)-p\beta(y)\bigr)=\bigl(y\beta(y)-\alpha(y)\bigr)\bigl(x\alpha(x)-p\beta(x)\bigr),
$$

and only if, when $q-q^{-1}$ is not a zero divisor. This is the separated form of the reflection equation. On this span
$\check R(u)$ and $K_2$ are symmetric matrices, so the two sides of (1.1) are transposes of each other. The difference of their
off-diagonal entries is $\pm(q-q^{-1})/(py)$ times the difference of the two sides of the separated form.

Let $0\leq l\leq N$ and let $\xi\in R$. Deduce that

$$
K(x)=\mathrm{diag}(\underbrace{\xi px^{-1}-1,\dots,\xi px^{-1}-1}_ {l},\underbrace{\xi x-1,\dots,\xi x-1}_ {N-l})
\qquad\text{(1.4)}
$$

solves (1.1) with centre $p$. For $a$ in the first block and $b$ in the second, $x\beta-\alpha=\xi(x^2-p)$ and
$x\alpha-p\beta=-(x^2-p)$. Prove that it is unitary, with $K(p/x)K(x)=(\xi x-1)(\xi p/x-1)$.

Now let $R=\mathbb F$ be a field with $q^2\neq1$, and let $x,y$ be transcendental.
Determine all invertible diagonal matrices over $\mathbb F(x)$
that satisfy (1.1) as an identity over $\mathbb F(x,y)$. Put $\rho_\xi(x)=(\xi p/x-1)/(\xi x-1)$ for $\xi\in \mathbb F$, and
$\rho_\infty(x)=p/x^2$. Prove that (1.1) holds iff for all $a<b$ the ratio $K_{aa}/K_{bb}$ is $\rho_\xi$ for some
$\xi\in \mathbb F\cup\lbrace\infty\rbrace$, which may depend on $a$ and $b$. For the ratio $\rho$ the separated form is
$f(x)g(y)=f(y)g(x)$ with $f(x)=x(1-\rho(x))$ and $g(x)=x^2\rho(x)-p$. So $g=0$, or $f/g$ lies in
$\mathbb F(x)\cap\mathbb F(y)=\mathbb F$. Deduce that $\rho\in\mathbb F(x)^\times$ has the form $\rho_\xi$ iff $x(\rho-1)$ and
$x^2\rho-p$ are linearly dependent over $\mathbb F$, and use this test for the products.
Prove that $\rho_\xi\rho_\eta$ with $\xi,\eta\in \mathbb F^\times$ is again of this form
iff $\xi\eta p=1$, and then it is $\rho_\infty$. Prove that $\rho_\infty\rho_\eta$ is not of this form for
$\eta\in \mathbb F^\times\cup\lbrace\infty\rbrace$. Deduce that up to multiplication by a function $K$ is the identity, or has
two blocks with ratio $\rho_\xi$ for some $\xi\in \mathbb F^\times\cup\lbrace\infty\rbrace$, or has three blocks with the
consecutive ratios $\rho_\xi$ and $\rho_{1/(\xi p)}$ for some $\xi\in \mathbb F^\times$.

(De Vega–González-Ruiz 1993 for two blocks, in other conventions. The separated form and the classification are
derived here.)

*Needs:* TrigonometricRMatrices §§1.4, 2.7; §1.1.

**Check.** For $K=1$, $\alpha=x\beta$ and both sides of the separated form vanish.

**Check.** Exchanging the two blocks in (1.4) gives a solution only for $l=0$ and $l=N$, if $\xi\neq0$ and $q^2\neq1$
in a field.

**Check.** For $N=2$, $\mathrm{diag}(p,x^2)$ is a solution. Its ratio is $\rho_\infty$, and no multiple of it by a function has the form (1.4).

**Check.** For $N=3$, $\mathrm{diag}\bigl(\tfrac px(\tfrac{\xi p}x-1),\tfrac px(\xi x-1),x(\tfrac{\xi p}x-1)\bigr)$ is a
solution with three blocks.

### 1.3 Dressing

Let $M(x)$ be a monodromy operator on $V\otimes Q$ as in TrigonometricRMatrices §1.7 for the matrix $R'$, with $M(x)$ invertible, and let $K$ solve
(1.3). Prove that

$$
\mathcal K(x)=M(x)K_1(x)M(p/x)^{-1} \qquad\text{(1.5)}
$$

satisfies (1.3) with values in $\mathrm{End}(V)\otimes\mathrm{End}(Q)$. Here the operators on $Q$ multiply in the order in
which they are written. Prove the corresponding statement for a solution $K$ that already has values in
$\mathrm{End}(V)\otimes\mathrm{End}(Q')$, so that dressing can be iterated.

(Sklyanin 1988.)

*Needs:* TrigonometricRMatrices §1.7; §1.1.

**Check.** For $Q=R$ and $M(x)=g$ constant, (1.5) is the conjugation by $g$ in §1.1.

### 1.4 Double-row transfer matrices

Let $V$ be finite and free. Assume that $R'_ {21}(x)^{t_1}$ and $R'_ {12}(x)^{t_2}$ are invertible for $x$ in a given set,
and put

$$
X(x)=((R'_ {21}(x)^{t_1})^{-1})^{t_1},\qquad Y(x)=((R'_ {12}(x)^{t_2})^{-1})^{t_2}.
$$

A solution of the dual reflection equation is a map $K^+$ with

$$
R'_ {21}(x/y)K^+_2(y)X(xy/p)K^+_1(x)=K^+_1(x)Y(xy/p)K^+_2(y)R'_ {12}(x/y). \qquad\text{(1.6)}
$$

For $\mathcal K$ as in (1.5) put $t(x)=\mathrm{tr}_ V(K^+(x)\mathcal K(x))$. Prove $t(x)t(y)=t(y)t(x)$ whenever $R'(x/y)$ is
invertible and $X(xy/p)$ and $Y(xy/p)$ are defined. The proof transposes the first factor, inserts $X$ and its inverse, and
uses (1.3) once.

For the family of TrigonometricRMatrices §1.4, prove that $K^+=\mathrm{diag}(1,q^2,\dots,q^{2(N-1)})$ solves (1.6).

(Sklyanin 1988 for families with more symmetry; the form (1.6) is derived here.)

*Needs:* TrigonometricRMatrices §§1.4–1.5, 1.7, 2.7; §§1.1–1.3.

**Check.** For $N=2$, two sites and generic parameters, the operators $t(x)$ do not commute if $K^+$ is replaced by the
identity.

## Layer 2: coideal subalgebras

### 2.1 Left coideal subalgebras

Let $H$ be a bialgebra over $\mathbb F$. A left coideal subalgebra is a subalgebra $B$ with $\Delta(B)\subseteq H\otimes B$. Here
$H\otimes B$ is a subspace of $H\otimes H$, since $\mathbb F$ is a field. Prove that intersections of
left coideal subalgebras, subalgebras generated by left coideals, and images under bialgebra homomorphisms
are of this kind, and that it is enough to check the condition on generators of an algebra.

Let $M$ be an $H$-module and $W,W'$ be $B$-modules. Construct the $B$-module $M\otimes W$, prove that it is the restriction of
the tensor product if $W$ is the restriction of an $H$-module, and prove that $1\otimes\phi$ is $B$-linear
for every $B$-linear $\phi:W\to W'$, and $\psi\otimes1$ for every $H$-linear $\psi:M\to M'$. Construct the
opposite notion and the exchange of the two by the opposite coproduct.

(Derived here.)

*Needs:* Mathlib `Bialgebra`, `Subalgebra` and tensor products.

**Check.** In the group algebra of a group, the left coideal subalgebras are the spans of the submonoids.

### 2.2 The subalgebras $B_{c,s}$

Let $A$ be as in the Conventions, $c\in(\mathbb F^\times)^I$ and $s\in \mathbb F^I$.
Define $B_{c,s}\subseteq U'$ as the subalgebra generated by

$$
b_i=e_i+c_if_ik_i+s_ik_i\qquad(i\in I). \qquad\text{(2.1)}
$$

Prove

$$
\Delta(b_i)=(b_i-s_ik_i)\otimes1+k_i\otimes b_i,
$$

and deduce that $B_{c,s}$ is a left coideal subalgebra. Prove that the automorphism $e_i\mapsto t_ie_i$ of TrigonometricRMatrices §2.1 maps
$B_{c,s}$ to $B_{c',s'}$ with $c'_ i=t_i^{-2}c_i$ and $s'_ i=t_i^{-1}s_i$, so that $s_i^2/c_i$ is
invariant.

(Delius–MacKay 2003 for affine $A$ of untwisted type with $c_i=q_i^{-1}$. Kolb 2014 treats the corresponding right
coideal subalgebras for all quantum symmetric pairs, over a field of rational functions in $q$. The
present case is that of the Chevalley involution.)

*Needs:* TrigonometricRMatrices §§2.1–2.2; §2.1.

**Check.** In rank one $B_{c,s}$ is a polynomial ring in $b$ for all $c$ and $s$. It does not contain $k$, so
$\Delta(b)\notin B_{c,s}\otimes U'$.

### 2.3 Inhomogeneous quantum Serre relations

For $i\neq j$ and arbitrary $c$ and $s$, prove with the quantum Serre polynomial $F_{ij}$ of TrigonometricRMatrices §2.1

$$
\begin{aligned}
a_{ij}=0:\quad & F_{ij}(b_i,b_j)=b_ib_j-b_jb_i=0,\\
a_{ij}=-1:\quad & F_{ij}(b_i,b_j)=q_ic_ib_j+s_j\bigl((1-q_i)(1-q_i^{-1})s_i^2-q_ic_i\bigr)k_i^2k_j,\\
a_{ij}=-2:\quad & F_{ij}(b_i,b_j)=q_ic_i(q_i+q_i^{-1})^2(b_ib_j-b_jb_i).
\end{aligned}
\qquad\text{(2.2)}
$$

The proof is a computation in the algebra without the Serre relations. There $F_{ij}(b_i,b_j)$ equals the right
side of (2.2) plus $F_{ij}(e_i,e_j)$ plus $c_i^{1-a_{ij}}c_jF_{ij}(f_ik_i,f_jk_j)$. The last two terms vanish in
$U'$. The value of $a_{ji}$ enters only through the symmetrizer.

(Kolb 2014, Theorem 7.4, for the parameters allowed there. For these, the coefficient of $k_i^2k_j$ vanishes
because $s_j=0$. Baseilhac–Belliard 2010, Proposition 2.1, find the condition under which it vanishes, for
affine $A$. The formula for all $s$ is derived here.)

*Needs:* TrigonometricRMatrices §§2.1–2.3; §2.2.

**Check.** For $A$ of type $A_1^{(1)}$, with $b_0,b_1$ and all $s_0,s_1$, this is the pair of relations of the
$q$-Onsager algebra, $b_0^3b_1-[3]b_0^2b_1b_0+[3]b_0b_1b_0^2-b_1b_0^3=qc_0(q+q^{-1})^2(b_0b_1-b_1b_0)$ and the one
with $0$ and $1$ exchanged.

**Check.** For $a_{ij}=-1$ and $s_i=0$, $s_j\neq0$ the coefficient of $k_i^2k_j$ is $-q_ic_is_j\neq0$.

### 2.4 The torus, a basis and a presentation

Call $(c,s)$ *admissible* if for all $i\neq j$ with $a_{ij}=-1$

$$
s_j=0\quad\text{or}\quad(1-q_i)(1-q_i^{-1})s_i^2=q_ic_i .
$$

Choose a set $J$ of words in $I$ such that the monomials $e_w$, $w\in J$, form a basis of $U'^+$. For a word
$w=i_1\dots i_n$ put $b_w=b_{i_1}\cdots b_{i_n}$. Assume $a_{ij}\geq-2$ for all $i\neq j$. Prove that the following are
equivalent.

1. $(c,s)$ is admissible.
2. The $b_w$ with $w\in J$ form a basis of $B_{c,s}$.
3. $B_{c,s}\cap \mathbb F[k_i^{\pm1}:i\in I]=\mathbb F$.

Under these conditions prove that $B_{c,s}$ is presented by the generators $b_i$ and the relations (2.2), and
that its associated graded algebra for the filtration by the degree in the $b_i$ is $U'^+$.

Filter $U'$ by the height of the degree in TrigonometricRMatrices §2.1. The leading term of $b_w$ is $e_w$, so the $b_w$ with $w\in J$ are always
linearly independent. If $(c,s)$ is admissible, (2.2) lets one rewrite every $b_w$ by shorter words and the $b_{w'}$ with
$w'\in J$, and the same rewriting holds in the algebra with the given presentation. A combination of the $b_w$ that lies in
the torus is a scalar, by comparing leading terms. If $(c,s)$ is not admissible, then (2.2) gives $k_i^2k_j\in B_{c,s}$ for
some $i$ and $j$.

Let $A$ be symmetric with entries in $\lbrace2,0,-1\rbrace$, $d_i=1$, and connected with $|I|\geq2$. Deduce that
$(c,s)$ is admissible iff all $s_i$ vanish or $(1-q)(1-q^{-1})s_i^2=qc_i$ for all $i$.

(Kolb 2014, Proposition 6.2 and Theorem 7.1, for the basis and the presentation with the parameters allowed there. The
equivalence is derived here.)

*Needs:* TrigonometricRMatrices §2.3; §§2.2–2.3; Tau Ceti `TauCeti.Algebra.wordFiltration`.

**Check.** For $A$ of type $A_2$ with $s=(0,1)$ and $c=(1,1)$, $k_1^2k_2\in B_{c,s}$, where the nodes are $1,2$.
For type $A_1^{(1)}$ every
$(c,s)$ is admissible.

**Check.** For type $B_2$, with $a_{12}=-1$ and $a_{21}=-2$, the condition involves only the pair $(1,2)$, so $s_1$ is
arbitrary if $s_2=0$.

### 2.5 Simplicity over the raising operators

Let $A$ be affine, and let modules of type 1 be as in TrigonometricRMatrices §2.5. Prove the following.

1. Let $W$ be a subspace of a finite-dimensional $U'$-module $M$ of type 1 that is stable under all $e_i$ and
   all $k_i$. Then $W$ is a submodule.
2. Let $M$ be finite-dimensional, of type 1 and absolutely simple, and let $E\subseteq U'$ be the
   subalgebra generated by the $e_i$. Then $\mathrm{End}_ E(M)=\mathbb F$, and $M$ is a simple $E$-module.

For 1 use the modules of the subalgebra generated by $e_i,f_i,k_i^{\pm1}$. There $e_i^m:M_\mu\to M_{\mu+m\alpha_i}$ is
bijective if $\mu_i=-m\leq0$. So $e_i^m$ is injective on $W_\mu$, which gives $\sum_\mu\mu_i\dim W_\mu\geq0$ for each $i$. By
TrigonometricRMatrices §2.5, $\sum_ia_id_i\mu_i=0$ for all weights of $M$. The combination of these sums with the
coefficients $a_id_i$ is therefore zero, so each of them is zero and $e_i^m:W_\mu\to W_{\mu+m\alpha_i}$ is bijective. Then $W$ is
the sum of the spaces $e_i^r(W_\mu\cap\ker e_i^{m+1})$ with $\mu_i=-m\leq0$ and $0\leq r\leq m$. These are spanned by
vectors in strings of $M$ that begin with a vector killed by $f_i$, so $W$ is stable under $f_i$.

For 2 split an endomorphism into its components $\Phi_\nu$, which shift weights by $\nu$. Each of them
commutes with $E$, and its kernel is stable under all $e_i$ and $k_i$, so it is zero or bijective. A
bijective shift of a finite set of weights has $\nu=0$. The component $\Phi_0$ commutes with $E$ and the
torus, and is a scalar, because the kernel of $\Phi_0-\lambda$ over an extension field is a submodule. Finally,
if $W$ is a simple $E$-submodule, then the sum of its translates by the torus is $M$. So $M$ is a
semisimple $E$-module, and it is simple because its endomorphism ring is $\mathbb F$.

(For other proofs of 2 see Appel–Vlaar 2025, §6.2, who cite Hernandez–Jimbo 2012 and Bowman 2007 for
the corresponding statement on a larger subalgebra. The argument above is derived here.)

*Needs:* TrigonometricRMatrices §§2.1, 2.3–2.5; KacMoodyPartII §1.1; Mathlib `IsSimpleModule` and `Module.Finite`.

**Check.** Statement 1 fails for the quantized enveloping algebra of $\mathfrak{sl}_ 2$. The highest weight line of
the two-dimensional module is stable under $e$ and $k$ and not under $f$.

**Check.** Statement 2 fails without the assumption that $M$ is simple, for the sum of two trivial modules.

### 2.6 Restriction of modules with a generic parameter

Let $A$ be affine, $(c,s)$ arbitrary, and $M$ a finite-dimensional absolutely simple $U'$-module of type 1. Let
$M(t)$ be the module over $\mathbb F(t)$ of TrigonometricRMatrices §2.4, with $t$ an indeterminate. Prove that $M(t)$ is an absolutely simple module over
$\mathbb F(t)\otimes B_{c,s}$. In particular its endomorphisms are the scalars.

On $M(t)$ the element $t^{-1}b_i$ acts as $e_i+t^{-1}s_ik_i+t^{-2}c_if_ik_i$. The entries are polynomials in $t^{-1}$, and the
value at $t^{-1}=0$ is $e_i$. The dimension of the solution space of the linear system for an
endomorphism can only grow under this specialization, so it is 1 by §2.5. A proper nonzero submodule
has a lattice over the local ring at $t^{-1}=0$, whose reduction is a proper nonzero subspace of $M$ stable under all
$e_i$, and this contradicts §2.5.

(Appel–Vlaar 2025, Corollary 6.1.2, for all quantum symmetric pairs over a field of characteristic zero. The
argument is the same in outline.)

*Needs:* TrigonometricRMatrices §2.4; §§2.2, 2.5; Mathlib `RatFunc` and ranks of matrices over local rings.

**Check.** The parameter must be generic. Let $N=2$, $s=0$ and $x\in \mathbb F^\times$ with $x^2=q^2c_0c_1$. On the module $V(x)$ of
TrigonometricRMatrices §2.6 the elements $b_1$ and $b_0$ act as $E_{10}+qc_1E_{01}$ and as $x/(qc_1)$ times this matrix. If
$r^2=qc_1$ with $r\in \mathbb F$, the vector $rv_0+v_1$ spans a $B_{c,s}$-submodule.

## Layer 3: intertwiners for coideal subalgebras

### 3.1 The reflection equation from intertwiners

Let $B$ be a left coideal subalgebra of a bialgebra $H$. Let $(M_s)$ be a family of finite-dimensional $H$-modules with
an involution $s\mapsto s'$ of the index set, $H$-linear maps $\check R_{st}:M_s\otimes M_t\to M_t\otimes M_s$ and $B$-linear
maps $K_s:M_s\to M_{s'}$. Prove that
both sides of (1.2) are $B$-linear maps $M_s\otimes M_t\to M_{s'}\otimes M_{t'}$. Prove that they are
proportional if $\mathrm{End}_ B(M_s\otimes M_t)=\mathbb F$ and one of them is invertible.

Prove the following criterion for equality. Let $L=\mathbb F(u,t)$, and suppose that the two sides are matrices over $L$ of size
$n\geq1$ that are related by a factor $\lambda\in L^\times$ and have the same nonzero determinant. Then $\lambda^n=1$, so
$\lambda$ is algebraic over $\mathbb F$ and lies in $\mathbb F$.
If both sides are defined at $u=1$, and are equal and nonzero there, then $\lambda=1$.

(Delius–George 2002, §3, give this argument, with a specialization at which the deformation is trivial. The
specialization at $u=1$ is derived here.)

*Needs:* §§1.1, 2.1; Mathlib `RatFunc`.

**Check.** The maps $K\otimes1$ are in general not $B$-linear. This is why $K$ acts on the last factor for a left
coideal.

### 3.2 The vector module for $N=2$

Let $A$ be of type $A_1^{(1)}$, and let $c_0,c_1\in \mathbb F^\times$ and $s_0,s_1\in \mathbb F$. Put $p=q^2c_0c_1$.
Prove that, for $x,y\in \mathbb F^\times$ with $y\neq x$, there is a nonzero $B_{c,s}$-linear map $V(x)\to V(y)$ iff
$y=p/x$, and that it is then a multiple of

$$
K(x)=\begin{pmatrix}
(q-q^{-1})\bigl(qc_1s_0+\tfrac pxs_1\bigr) & qc_1\bigl(x-\tfrac px\bigr)\\
x-\tfrac px & (q-q^{-1})\bigl(qc_1s_0+xs_1\bigr)
\end{pmatrix}. \qquad\text{(3.1)}
$$

On $V(x)$ the generator $b_1$ acts by a matrix $\beta_1$ that does not depend on $x$ and is not a scalar,

$$
\beta_1=\begin{pmatrix}s_1q^{-1} & qc_1\\ 1 & s_1q\end{pmatrix},
$$

so an intertwiner has the form $\lambda+\mu\beta_1$ with $\lambda,\mu\in \mathbb F$. The diagonal entries of the condition for
$b_0$ give $y=p/x$, and the other two entries give

$$
K(x)=\bigl(x-\tfrac px\bigr)\beta_1+\sigma(x),\qquad \sigma(x)=(q-q^{-1})qc_1s_0+s_1\bigl(\tfrac{qp}x-q^{-1}x\bigr),
$$

which is (3.1).

Prove that $K$ solves (1.1) with centre $p$ for the R-matrix of TrigonometricRMatrices §1.4, as an identity of matrices over
$\mathbb F(x,y)$ by §3.1 and hence for all $x$ and $y$. Prove that $K(p/x)=\mathrm{tr}K(x)-K(x)$, and deduce
$K(p/x)K(x)=\det K(x)$.
Deduce from §1.4 a family of commuting operators on $V^{\otimes L}$ for all $c$ and $s$.

(Derived here. Delius–MacKay 2003 give the case $c_0=c_1=q^{-1}$ in the principal gradation.)

*Needs:* TrigonometricRMatrices §§1.4, 2.6–2.7; §§1.1, 1.4, 2.2, 2.6, 3.1.

**Check.** For $s=0$, $K(x)$ is $x-p/x$ times the constant matrix $\beta_1$, which then has zero diagonal.

**Check.** The statement needs $y\neq x$. The scalars are $B_{c,s}$-linear maps $V(x)\to V(x)$ for every $x$, also when
$x^2\neq p$.

**Check.** If $x_0\in \mathbb F^\times$ is a zero of $\det K(x)$ with $K(x_0)\neq0$, the kernel of $K(x_0)$ is a proper nonzero
$B_{c,s}$-submodule of $V(x_0)$. So the parameter in §2.6 must be generic.

**Check.** At $x^2=p$ the matrix is $(q-q^{-1})(qc_1s_0+xs_1)$ times the identity, so $K$ is regular if this factor is not
zero.

### 3.3 The vector module for $N\geq3$

Let $N\geq3$ and let $A$ be of type $A_{N-1}^{(1)}$. Put $p=\prod_i(qc_i)$ and $g_b=\prod_{i=1}^b(qc_i)$, so that $g_0=1$.
Let $x$ be transcendental over $\mathbb F$. Prove that
a nonzero $B_{c,s}$-linear map $V(x)\to\bar V(p/x)$ exists iff $(c,s)$ is admissible in the sense of §2.4, that is, in the
following two cases, and that it is unique up to a scalar.

1. If $s=0$, it is $K=\mathrm{diag}(g_0,\dots,g_{N-1})$.
2. If $(1-q)(1-q^{-1})s_i^2=qc_i$ for all $i$, put $r_i=(1-q)s_i$. Then

$$
K(x)_ {ab}=g_b\cdot
\begin{cases}
q+xp^{-1}\prod_ir_i & a=b,\\
(1+q)\thinspace r_{b+1}r_{b+2}\cdots r_a & a>b,\\
(1+q)\thinspace xp^{-1}\thinspace r_{b+1}\cdots r_{N-1}r_0r_1\cdots r_a & a<b.
\end{cases}
\qquad\text{(3.2)}
$$

In the second case $r_i^2=-q^2c_i$, and each off-diagonal entry is the product of the $r_i$ along the path from $b$ to $a$
in the direction of increasing node index.

For existence compare matrix entries. For uniqueness and the converse, let $K\neq0$ be an intertwiner. By §2.6 the module
$V(x)$ is simple over $B_{c,s}$ and its endomorphisms are scalars, so $K$ is invertible and unique up to a scalar. Suppose
that $(c,s)$ is not admissible. By (2.2) there are nodes $i$ and $j=i\pm1$ with $k_i^2k_j\in B_{c,s}$. Then $K$ conjugates the
action of $k_i^2k_j$ on $V(x)$ into its action on $\bar V(p/x)$. For $j=i+1$ the eigenvalues on $V(x)$ are $q^{-2}$ on
$v_{i-1}$, $q$ on $v_i$ and on $v_{i+1}$, and $1$ on the other basis vectors. For $j=i-1$ they are $q^{-1}$ on $v_{i-2}$ and on
$v_{i-1}$, $q^2$ on $v_i$, and $1$ on the others. On $\bar V(p/x)$ they are the inverses of these. Since $q$ is not a root of
unity, the two lists differ.

(The matrices for $c_i=q^{-1}$ are in Delius–MacKay 2003. The proof of the converse and the formula for all $c$ are derived here.)

*Needs:* TrigonometricRMatrices §2.6; §§2.2–2.4, 2.6.

**Check.** For $N=2$ no two nodes have $a_{ij}=-1$, so (2.2) puts no element $k_i^2k_j$ into $B_{c,s}$. This is why §3.2 has
no condition on $s$.

**Check.** For $N=3$ the element $k_1^2k_2$ has the eigenvalues $q^{-2},q,q$ on $V(x)$ and $q^2,q^{-1},q^{-1}$ on $\bar V(y)$.

**Check.** For $N=3$ with $s_0=0$ and $s_1,s_2$ as in case 2 there is no intertwiner.

### 3.4 The twisted reflection equation

For $K$ in either case of §3.3 prove, as an identity of matrices over $\mathbb F(x,y)$,

$$
\check R^{\bar V\bar V}(x/y)K_2(x)\check R^{V\bar V}(xy/p)K_2(y)=K_2(y)\check R^{V\bar V}(xy/p)K_2(x)\check R(x/y),
\qquad\text{(3.3)}
$$

with the operators of TrigonometricRMatrices §2.8. Both sides are intertwiners $V(x)\otimes V(y)\to\bar V(p/x)\otimes\bar V(p/y)$ for
$B_{c,s}$. Put $x=ut^N$ and $y=t^N$. By §2.6 and TrigonometricRMatrices §2.7 the endomorphisms of $V(x)\otimes V(y)$ over $B_{c,s}$ and $\mathbb F(u,t)$
are scalars. Since $\check R^{\bar V\bar V}(u)$ and $\check R(u)$ have the same determinant and are both $q-q^{-1}$ at $u=1$, the
criterion in §3.1 applies.

Prove that an intertwiner $\bar V(x)\to V(p/x)$ is $K(p/x)^{-1}$, and deduce (1.2) for the family of all $V(x)$ and
$\bar V(x)$, with the
involution that exchanges $V(x)$ and $\bar V(p/x)$.

(Delius–MacKay 2003 for the derivation in outline. The determination of the factor is derived here.)

*Needs:* TrigonometricRMatrices §§2.7–2.8; §§1.1, 2.6, 3.1, 3.3.

**Check.** For $s=0$ and $c_i=q^{-1}$, $K=1$ and $p=1$, and (3.3) is an identity between R-matrices.

## Scope and ownership

This roadmap owns the reflection equation in all its forms, left coideal subalgebras of bialgebras, the
coideal subalgebras $B_{c,s}$ with their intertwiners, and the simplicity of modules over the subalgebra generated by the $e_i$.

TrigonometricRMatrices owns Yang–Baxter operators that depend on a spectral parameter, the algebra $U'$, its modules of type 1 and
its vector modules of type $A$. Nothing about them is restated as a target here.

SpidersAndWebs §9.1 owns the coideal subalgebras $U'_ q(\mathfrak{so}_ n)$ and $U'_ q(\mathfrak{sp}_ n)$ of $U_q(\mathfrak{gl}_ n)$ and
their webs. The algebras $B_{c,s}$ here are subalgebras of $U'_ q(A)$ for all $A$, with the parameters $c$ and $s$, and no webs are treated.

The following subjects lie outside this roadmap: the universal K-matrix of a
quantum symmetric pair; reflection equations for Yangians and for elliptic or rational R-matrices; K-matrices for the affine types
other than $A_{N-1}^{(1)}$; coideal subalgebras for involutions other than
the one in §2.2; the relations (2.2) for $a_{ij}<-2$; quantum parameters that are roots of unity; the
diagonalisation of transfer matrices by the Bethe ansatz; and applications to statistical mechanics and quantum field theory.

## Exact supplier contracts

### From Mathlib

- `TensorProduct`, `LinearMap.trace` and `Matrix.kroneckerMap` supply the linear algebra of Layer 1.
- `Bialgebra` and `Subalgebra` supply the structures of Layer 2.
- `RatFunc` and `IsSimpleModule` supply the generic parameter and simplicity.

### From Tau Ceti

Paths are relative to `TauCeti/`.

- `LinearAlgebra/Matrix/Cartan/Symmetrizable.lean` supplies `TauCeti.SymmetrizableDatum`, the datum $(A,d)$.
- `QuantumGroups/QuantumInteger/Basic.lean` supplies `TauCeti.IsGenericQuantumParameter`.
- `Algebra/WordFiltration/Basic.lean` supplies `TauCeti.Algebra.wordFiltration` for §2.4.

### From TrigonometricRMatrices

- §§1.1–1.2: the Yang–Baxter equation for families of modules and its matrix form, for §1.1.
- §§1.4–1.5: Jimbo's R-matrix, the partial transposes and the crossing relation, for §§1.2, 1.4 and 3.2. Its Yang–Baxter
  equation is proved in §2.7 there.
- §1.7: the partial trace and monodromy operators, for §§1.3–1.4.
- §§2.1–2.3: the algebra $U'$, its Hopf structure, its triangular decomposition and the presentation of $U'^+$, for §§2.2–2.5.
- §§2.4–2.5: affine matrices, the twist $M(t)$, and modules of type 1 with the identity $\sum_ia_id_i\mu_i=0$ for their weights, for §§2.5–2.6.
- §§2.6–2.8: the modules $V(x)$ and $\bar V(x)$ and the intertwiners of their tensor products, for Layer 3.

### From KacMoodyPartII

- §1.1 supplies the decomposition of locally finite modules of type 1 over the subalgebra of rank one into strings, over
  every field and for every $q$ that is not a root of unity. It is used in §2.5.

## References

- A. Appel and B. Vlaar, *Trigonometric K-matrices for finite-dimensional representations of quantum affine algebras*, Journal
  of the European Mathematical Society, 2025, arXiv:2203.16503. Generic irreducibility over coideal subalgebras.
- P. Baseilhac and S. Belliard, *Generalized q-Onsager algebras and boundary affine Toda field theories*, Letters in
  Mathematical Physics **93** (2010), 213–228. The constraint on the parameters $s_i$.
- J. Bowman, *Irreducible modules for the quantum affine algebra* $U_q(\mathfrak g)$ *and its Borel subalgebra*
  $U_q(\mathfrak g)^{\geq0}$, Journal of Algebra **316** (2007), 231–253. Further reading for §2.5.
- I. V. Cherednik, *Factorizing particles on a half-line and root systems*, Theoretical and Mathematical Physics **61** (1984),
  977–983. The reflection equation with a parameter.
- G. W. Delius and A. George, *Quantum affine reflection algebras of type* $d_n^{(1)}$ *and reflection matrices*, Letters in
  Mathematical Physics **62** (2002), 211–217. The derivation of the reflection equation from intertwiners.
- G. W. Delius and N. J. MacKay, *Quantum group symmetry in sine-Gordon and affine Toda field theories on the half-line*,
  Communications in Mathematical Physics **233** (2003), 173–190. The coideal subalgebras of §2.2 and the matrices of Layer 3.
- H. J. de Vega and A. González-Ruiz, *Boundary K-matrices for the six vertex and the* $n(2n-1)$ $A_{n-1}$ *vertex
  models*, Journal of Physics A **26** (1993), L519–L524. Diagonal solutions.
- D. Hernandez and M. Jimbo, *Asymptotic representations and Drinfeld rational fractions*, Compositio Mathematica **148**
  (2012), 1593–1623. Further reading for §2.5.
- S. Kolb, *Quantum symmetric Kac–Moody pairs*, Advances in Mathematics **267** (2014), 395–469. Coideal subalgebras, their
  bases and presentations.
- E. K. Sklyanin, *Boundary conditions for integrable quantum systems*, Journal of Physics A **21** (1988), 2375–2389. Dressing and
  double-row transfer matrices.
