import TauCeti.Algebra.TypeAHeckeAlgebra.Jimbo.Basic
import TauCeti.LinearAlgebra.Matrix.Cartan.Symmetrizable
import TauCeti.QuantumGroups.QuantizedEnvelopingAlgebra.Hopf
import TauCeti.QuantumGroups.QuantumInteger.Binomial
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.RingTheory.Idempotents

/-!
# Trigonometric R-matrices and quantum affine algebras

The roadmap is `README.md`, which is definitive. This file suggests forms for selected targets.
It is not an exhaustive checklist. Statements with `sorry` are goals.

Operators on tensor squares are written as matrices indexed by `Fin N × Fin N`, so that the formulas
of the README can be compared entry by entry. The basis-free form of the Yang–Baxter equation is
`IsYangBaxterFamily`. Nodes of the cyclic diagram are elements of `Fin N`, whose arithmetic is modulo `N`.

The following results of the README have no statement here.
* The product formula of §1.3 is stated for a chain, and not for a general tree. The uniqueness of the solution of
  the edge relations is not declared.
* The general statement of §2.7 for a module `M`, and the simplicity of the product of three vector modules, are not
  declared. The Yang–Baxter equation that follows from them is `jimboR_yangBaxter`.
* Fusion (§1.6) and transfer operators (§1.7) are not declared. The README defines the partial trace in §1.7.
* The comparison of §2.3 is stated only as the existence of an injective homomorphism.
* Modules of type 1 (§2.5) and the twist `M(t)` (§2.4) are not declared.
-/

open scoped TensorProduct Kronecker
open Matrix

namespace TrigonometricRMatrices

/-! ## Layer 1: Yang–Baxter operators with a parameter -/

section YangBaxter

variable {R V G : Type*} [CommRing R] [AddCommGroup V] [Module R V] [CommGroup G]

/-- An operator on the first two factors of `V ⊗ V ⊗ V`. The name and the form are those of
`LinearMap.rTensorMid` in Mathlib pull request #40950. -/
noncomputable def rTensorMid (X : Module.End R (V ⊗[R] V)) : Module.End R ((V ⊗[R] V) ⊗[R] V) :=
  X.rTensor V

/-- An operator on the last two factors of `V ⊗ V ⊗ V`, as `LinearMap.lTensorMid` in the same pull
request. -/
noncomputable def lTensorMid (X : Module.End R (V ⊗[R] V)) : Module.End R ((V ⊗[R] V) ⊗[R] V) :=
  (TensorProduct.assoc R V V V).symm.toLinearMap ∘ₗ X.lTensor V ∘ₗ
    (TensorProduct.assoc R V V V).toLinearMap

/-- The constant Yang–Baxter equation (§1.1), as `LinearMap.YangBaxterEquation` in the same pull request. -/
def YangBaxterEquation (B : Module.End R (V ⊗[R] V)) : Prop :=
  rTensorMid B ∘ₗ lTensorMid B ∘ₗ rTensorMid B = lTensorMid B ∘ₗ rTensorMid B ∘ₗ lTensorMid B

/-- The Yang–Baxter equation with a multiplicative parameter, in braid form (§1.1). -/
def IsYangBaxterFamily (S : G → Module.End R (V ⊗[R] V)) : Prop :=
  ∀ x y, rTensorMid (S x) * lTensorMid (S (x * y)) * rTensorMid (S y) =
    lTensorMid (S y) * rTensorMid (S (x * y)) * lTensorMid (S x)

/-- A constant family satisfies the equation with a parameter iff its value satisfies the constant
equation (§1.1). -/
theorem isYangBaxterFamily_const_iff (B : Module.End R (V ⊗[R] V)) :
    IsYangBaxterFamily (fun _ : G ↦ B) ↔ YangBaxterEquation B := by
  sorry

/-- Inversion of a family of invertible operators (§1.1). -/
theorem IsYangBaxterFamily.inv {S : G → (Module.End R (V ⊗[R] V))ˣ}
    (h : IsYangBaxterFamily fun x ↦ (S x : Module.End R (V ⊗[R] V))) :
    IsYangBaxterFamily fun x ↦ (↑(S x⁻¹)⁻¹ : Module.End R (V ⊗[R] V)) := by
  sorry

end YangBaxter

section Exchange

variable {R W ι : Type*} [CommRing R] [AddCommGroup W] [Module R W] [Fintype ι]

/-- The operator `∑ ν, σ ν • P ν` for a family of idempotents `P` (§1.3). -/
def spectralSum (P : ι → Module.End R W) (σ : ι → R) : Module.End R W := ∑ ν, σ ν • P ν

/-- The edge relation (1.3) for the pair `ν`, `ν'`. -/
def EdgeRel (t σ : ι → R) (x y : R) (ν ν' : ι) : Prop :=
  σ ν * (x * t ν' + y * t ν) = σ ν' * (x * t ν + y * t ν')

omit [Fintype ι] in
/-- The edge relation is symmetric (§1.3). -/
theorem EdgeRel.symm {t σ : ι → R} {x y : R} {ν ν' : ι} (h : EdgeRel t σ x y ν ν') :
    EdgeRel t σ x y ν' ν :=
  Eq.symm h

/-- The blocks of the equation `Ř (x X + y Y) = (y X + x Y) Ř` for `Ř = ∑ ν, σ ν • P ν`, where `T X = Y T` for
`T = ∑ ν, t ν • P ν` (§1.3). -/
theorem exchange_block {P : ι → Module.End R W} (hP : CompleteOrthogonalIdempotents P) (t σ : ι → R)
    {X Y : Module.End R W} (h : spectralSum P t * X = Y * spectralSum P t) (x y : R) (ν ν' : ι) :
    t ν' • (P ν * (spectralSum P σ * (x • X + y • Y) - (y • X + x • Y) * spectralSum P σ) * P ν') =
      (σ ν * (x * t ν' + y * t ν) - σ ν' * (x * t ν + y * t ν')) • (P ν * X * P ν') := by
  sorry

/-- The equation holds if the edge relation holds on every edge of the tensor product graph of `X` (§1.3). -/
theorem exchange_of_edgeRel {P : ι → Module.End R W} (hP : CompleteOrthogonalIdempotents P) {t σ : ι → R}
    (ht : ∀ ν, IsUnit (t ν)) {X Y : Module.End R W} (h : spectralSum P t * X = Y * spectralSum P t)
    {x y : R} (hσ : ∀ ν ν', P ν * X * P ν' ≠ 0 → EdgeRel t σ x y ν ν') :
    spectralSum P σ * (x • X + y • Y) = (y • X + x • Y) * spectralSum P σ := by
  sorry

/-- The solution of the edge relations on a chain with the vertices `0, …, n` (§1.3). For the edge between `i` and
`i + 1` the end nearer to `k` is `i + 1` if `i < k`, and `i` otherwise. -/
def chainSolution {n : ℕ} (t : Fin (n + 1) → R) (x y : R) (k : Fin (n + 1)) : R :=
  ∏ i : Fin n, if (i : ℕ) < (k : ℕ) then x * t i.succ + y * t i.castSucc
    else x * t i.castSucc + y * t i.succ

/-- The chain solution satisfies the edge relations (§1.3). -/
theorem chainSolution_edgeRel {n : ℕ} (t : Fin (n + 1) → R) (x y : R) (i : Fin n) :
    EdgeRel t (chainSolution t x y) x y i.castSucc i.succ := by
  sorry

/-- The unitarity factor on a chain (§1.3). It does not depend on the vertex. -/
theorem chainSolution_mul_swap {n : ℕ} (t : Fin (n + 1) → R) (x y : R) (k : Fin (n + 1)) :
    chainSolution t x y k * chainSolution t y x k =
      ∏ i : Fin n, (x * t i.castSucc + y * t i.succ) * (x * t i.succ + y * t i.castSucc) := by
  sorry

/-- Regularity on a chain (§1.3). -/
theorem chainSolution_self {n : ℕ} (t : Fin (n + 1) → R) (x : R) (k : Fin (n + 1)) :
    chainSolution t x x k = x ^ n * ∏ i : Fin n, (t i.castSucc + t i.succ) := by
  sorry

end Exchange

section Jimbo

variable {R : Type*} [CommRing R] {N : ℕ}

/-- An operator on a tensor square, as a matrix. The entry at `(c, d), (a, b)` is the coefficient of
`v_c ⊗ v_d` in the image of `v_a ⊗ v_b`. -/
abbrev TwoSite (N : ℕ) (R : Type*) := Matrix (Fin N × Fin N) (Fin N × Fin N) R

/-- Jimbo's constant operator `T` (§1.4). -/
def jimboT (N : ℕ) (q : Rˣ) : TwoSite N R := .of fun o i ↦
  if i.1 = i.2 then (if o = i then (q : R) else 0)
  else (if o = i.swap then 1 else 0) + if o = i ∧ i.2 < i.1 then (q : R) - ↑q⁻¹ else 0

/-- Jimbo's R-matrix with a parameter, in braid form (§1.4). -/
def jimboR (N : ℕ) (q : Rˣ) (u : R) : TwoSite N R := .of fun o i ↦
  if i.1 = i.2 then (if o = i then u * (q : R) - ↑q⁻¹ else 0)
  else (if o = i.swap then u - 1 else 0) +
    if o = i then (if i.1 < i.2 then 1 else u) * ((q : R) - ↑q⁻¹) else 0

/-- The flip. -/
def flip (N : ℕ) (R : Type*) [CommRing R] : TwoSite N R :=
  .of fun o i ↦ if o = i.swap then 1 else 0

/-- The quadratic relation (§1.4). -/
theorem jimboT_mul_self (q : Rˣ) :
    jimboT N q * jimboT N q = ((q : R) - ↑q⁻¹) • jimboT N q + 1 := by
  sorry

/-- Jimbo's R-matrix is `u T - T⁻¹` (§1.4). The inverse of `T` is `T - (q - q⁻¹)`. -/
theorem jimboR_eq (q : Rˣ) (u : R) :
    jimboR N q u = u • jimboT N q - (jimboT N q - ((q : R) - ↑q⁻¹) • 1) := by
  sorry

/-- Unitarity (§1.4). -/
theorem jimboR_mul_jimboR_inv (q u : Rˣ) :
    jimboR N q u * jimboR N q (↑u⁻¹ : R) = ((q : R) ^ 2 + (↑q⁻¹ : R) ^ 2 - u - ↑u⁻¹) • 1 := by
  sorry

/-- Regularity (§1.4). -/
theorem jimboR_one (q : Rˣ) : jimboR N q 1 = ((q : R) - ↑q⁻¹) • 1 := by
  sorry

/-- An operator on the first two of three sites. -/
def onFirst (X : TwoSite N R) : Matrix ((Fin N × Fin N) × Fin N) ((Fin N × Fin N) × Fin N) R :=
  X ⊗ₖ (1 : Matrix (Fin N) (Fin N) R)

/-- An operator on the last two of three sites. -/
def onLast (X : TwoSite N R) : Matrix ((Fin N × Fin N) × Fin N) ((Fin N × Fin N) × Fin N) R :=
  ((1 : Matrix (Fin N) (Fin N) R) ⊗ₖ X).submatrix (Equiv.prodAssoc (Fin N) (Fin N) (Fin N))
    (Equiv.prodAssoc (Fin N) (Fin N) (Fin N))

/-- The Yang–Baxter equation for Jimbo's R-matrix, over every commutative ring. It is proved in §2.7 from the
intertwiners of the vector modules. -/
theorem jimboR_yangBaxter (q : Rˣ) (u v : R) :
    onFirst (jimboR N q u) * onLast (jimboR N q (u * v)) * onFirst (jimboR N q v) =
      onLast (jimboR N q v) * onFirst (jimboR N q (u * v)) * onLast (jimboR N q u) := by
  sorry

/-- Comparison with the operators of Tau Ceti (§1.4): on words of length two, `jimboT` is
`TauCeti.KnotTheory.jimboGenerator`. -/
theorem jimboGenerator_apply_eq_jimboT (q : Rˣ) (o i : Fin N × Fin N) :
    TauCeti.KnotTheory.jimboGenerator (ι := Fin N) q (0 : Fin 2) 1 (Finsupp.single ![i.1, i.2] 1)
      ![o.1, o.2] = jimboT N q o i := by
  sorry

/-- The partial transpose in the first factor. -/
def partialTranspose (X : TwoSite N R) : TwoSite N R := .of fun o i ↦ X (i.1, o.2) (o.1, i.2)

/-- Crossing (§1.5), for an inverse `Y` of the partial transpose of `R(u) = P Ř(u)`. -/
theorem crossing (q u : Rˣ) {Y : TwoSite N R}
    (hY : Y * partialTranspose (flip N R * jimboR N q u) = 1) :
    let D : Matrix (Fin N) (Fin N) R := diagonal fun a ↦ (↑q⁻¹ : R) ^ (2 * (a : ℕ))
    let D' : Matrix (Fin N) (Fin N) R := diagonal fun a ↦ (q : R) ^ (2 * (a : ℕ))
    let w : R := q ^ (2 * N) * u
    (((u : R) - 1) * (w - 1)) • ((D ⊗ₖ 1) * partialTranspose Y * (D' ⊗ₖ 1) *
        (flip N R * jimboR N q w)) =
      ((q * w - ↑q⁻¹) * (↑q⁻¹ * w - q)) • 1 := by
  sorry

end Jimbo

/-! ## Layer 2: quantum affine algebras without derivation -/

section Derived

variable {I K : Type*} [DecidableEq I] [Field K]

/-- Generators of the derived algebra. -/
inductive Gen (I : Type*)
  | e (i : I)
  | f (i : I)
  | k (i : I)
  | kInv (i : I)

/-- The quantum Serre polynomial `F_ij` with exponent `m = 1 - a_ij` (§2.1). -/
noncomputable def serrePoly {B : Type*} [Ring B] [Algebra K B] (A : TauCeti.SymmetrizableDatum I)
    (q : K) (i j : I) (x y : B) : B :=
  let m := (1 - A.cartan i j).toNat
  ∑ r ∈ Finset.range (m + 1), ((-1 : K) ^ r * TauCeti.quantumBinomial (q ^ A.symmetrizer i) m r) •
    (x ^ (m - r) * y * x ^ r)

open FreeAlgebra in
/-- The defining relations of the derived algebra (§2.1). -/
inductive Derived.Rel (A : TauCeti.SymmetrizableDatum I) (q : K) :
    FreeAlgebra K (Gen I) → FreeAlgebra K (Gen I) → Prop
  | k_mul_kInv (i) : Rel A q (ι K (.k i) * ι K (.kInv i)) 1
  | kInv_mul_k (i) : Rel A q (ι K (.kInv i) * ι K (.k i)) 1
  | k_comm (i j) : Rel A q (ι K (.k i) * ι K (.k j)) (ι K (.k j) * ι K (.k i))
  | k_e (i j) : Rel A q (ι K (.k i) * ι K (.e j))
      ((q ^ A.symmetrizer i) ^ A.cartan i j • (ι K (.e j) * ι K (.k i)))
  | k_f (i j) : Rel A q (ι K (.k i) * ι K (.f j))
      ((q ^ A.symmetrizer i) ^ (-A.cartan i j) • (ι K (.f j) * ι K (.k i)))
  | e_f (i j) : Rel A q (ι K (.e i) * ι K (.f j) - ι K (.f j) * ι K (.e i))
      (if i = j then (q ^ A.symmetrizer i - (q ^ A.symmetrizer i)⁻¹)⁻¹ •
        (ι K (.k i) - ι K (.kInv i)) else 0)
  | serre_e {i j} (h : i ≠ j) : Rel A q (serrePoly A q i j (ι K (.e i)) (ι K (.e j))) 0
  | serre_f {i j} (h : i ≠ j) : Rel A q (serrePoly A q i j (ι K (.f i)) (ι K (.f j))) 0

/-- The derived algebra `U'` of a symmetrizable generalized Cartan matrix, without derivation (§2.1). -/
abbrev Derived (A : TauCeti.SymmetrizableDatum I) (q : K) : Type _ := RingQuot (Derived.Rel A q)

namespace Derived

variable (A : TauCeti.SymmetrizableDatum I) (q : K)

/-- The image of a generator. -/
noncomputable def gen (g : Gen I) : Derived A q := RingQuot.mkAlgHom K (Rel A q) (FreeAlgebra.ι K g)

/-- The generators `e_i`, `f_i` and `k_i`. -/
noncomputable abbrev e (i : I) : Derived A q := gen A q (.e i)
noncomputable abbrev f (i : I) : Derived A q := gen A q (.f i)
noncomputable abbrev k (i : I) : Derived A q := gen A q (.k i)
noncomputable abbrev kInv (i : I) : Derived A q := gen A q (.kInv i)

/-- The coproduct (§2.2). -/
noncomputable def comul : Derived A q →ₐ[K] Derived A q ⊗[K] Derived A q :=
  RingQuot.liftAlgHom K ⟨FreeAlgebra.lift K fun
    | .e i => e A q i ⊗ₜ 1 + k A q i ⊗ₜ e A q i
    | .f i => f A q i ⊗ₜ kInv A q i + 1 ⊗ₜ f A q i
    | .k i => k A q i ⊗ₜ k A q i
    | .kInv i => kInv A q i ⊗ₜ kInv A q i, by sorry⟩

/-- The counit (§2.2). -/
noncomputable def counit : Derived A q →ₐ[K] K :=
  RingQuot.liftAlgHom K ⟨FreeAlgebra.lift K fun
    | .e _ => 0
    | .f _ => 0
    | .k _ => 1
    | .kInv _ => 1, by sorry⟩

/-- Coassociativity (§2.2). With the next two statements it gives `Bialgebra.ofAlgHom`. -/
theorem comul_coassoc :
    (Algebra.TensorProduct.assoc K K K (Derived A q) (Derived A q) (Derived A q)).toAlgHom.comp
        ((Algebra.TensorProduct.map (comul A q) (AlgHom.id K (Derived A q))).comp (comul A q)) =
      (Algebra.TensorProduct.map (AlgHom.id K (Derived A q)) (comul A q)).comp (comul A q) := by
  sorry

/-- The counit on the left factor (§2.2). -/
theorem counit_comul_left :
    (Algebra.TensorProduct.map (counit A q) (AlgHom.id K (Derived A q))).comp (comul A q) =
      (Algebra.TensorProduct.lid K (Derived A q)).symm.toAlgHom := by
  sorry

/-- The counit on the right factor (§2.2). -/
theorem counit_comul_right :
    (Algebra.TensorProduct.map (AlgHom.id K (Derived A q)) (counit A q)).comp (comul A q) =
      (Algebra.TensorProduct.rid K K (Derived A q)).symm.toAlgHom := by
  sorry

/-- The antipode (§2.2). -/
theorem exists_antipode : ∃ S : Derived A q ≃ₗ[K] Derived A q,
    (∀ x y, S (x * y) = S y * S x) ∧
    (∀ i, S (e A q i) = -(kInv A q i * e A q i) ∧ S (f A q i) = -(f A q i * k A q i) ∧
      S (k A q i) = kInv A q i) ∧
    (∀ x, LinearMap.mul' K _ (S.toLinearMap.rTensor _ (comul A q x)) =
      algebraMap K _ (counit A q x)) ∧
    ∀ x, LinearMap.mul' K _ (S.toLinearMap.lTensor _ (comul A q x)) =
      algebraMap K _ (counit A q x) := by
  sorry

/-- Comparison with the quantized enveloping algebra on a full lattice (§2.3). -/
theorem exists_injective_toQuantizedEnvelopingAlgebra [Finite I] {X Y : Type*} [AddCommGroup X]
    [AddCommGroup Y] (D : TauCeti.CartanDatum I X Y) (hA : D.cartan = A.cartan)
    (hd : D.symmetrizer = A.symmetrizer) (hq : TauCeti.IsGenericQuantumParameter q) :
    ∃ φ : Derived A q →ₐ[K] TauCeti.QuantizedEnvelopingAlgebra D q, Function.Injective φ ∧
      ∀ i, φ (e A q i) = TauCeti.QuantizedEnvelopingAlgebra.e D q i ∧
        φ (f A q i) = TauCeti.QuantizedEnvelopingAlgebra.f D q i ∧
        φ (k A q i) = TauCeti.QuantizedEnvelopingAlgebra.k D q (D.simpleTorus i) := by
  sorry

end Derived

end Derived

section Vector

variable {K : Type*} [Field K] {N : ℕ} [NeZero N]

/-- The cyclic matrix of type `A_{N-1}^{(1)}`, for `N ≥ 2` (§2.6). For `N = 2` the off-diagonal entries
are `-2`. -/
def cyclicMatrix (N : ℕ) [NeZero N] : Matrix (Fin N) (Fin N) ℤ := .of fun i j ↦
  2 * (if i = j then 1 else 0) - (if i = j + 1 then 1 else 0) - if i + 1 = j then 1 else 0

/-- The cyclic matrix with symmetrizer `1` is a symmetrizable datum (§2.6). The statements
below take such a datum as a variable `A`. -/
theorem exists_cyclicDatum (hN : 2 ≤ N) : ∃ A : TauCeti.SymmetrizableDatum (Fin N),
    A.cartan = cyclicMatrix N ∧ ∀ i, A.symmetrizer i = 1 := by
  sorry

variable (hN : 2 ≤ N) (q : K)

/-- The vector module `V(x)` (§2.6). -/
noncomputable def vectorRep (x : K) :
    FreeAlgebra K (Gen (Fin N)) →ₐ[K] Matrix (Fin N) (Fin N) K :=
  FreeAlgebra.lift K fun
    | .e i => single i (i - 1) (if i = 0 then x else 1)
    | .f i => single (i - 1) i (if i = 0 then x⁻¹ else 1)
    | .k i => diagonal fun a ↦ if a = i then q else if a = i - 1 then q⁻¹ else 1
    | .kInv i => diagonal fun a ↦ if a = i then q⁻¹ else if a = i - 1 then q else 1

/-- The second vector module `V̄(x)` (§2.6). -/
noncomputable def vectorRep' (x : K) :
    FreeAlgebra K (Gen (Fin N)) →ₐ[K] Matrix (Fin N) (Fin N) K :=
  FreeAlgebra.lift K fun
    | .e i => single (i - 1) i (if i = 0 then x else 1)
    | .f i => single i (i - 1) (if i = 0 then x⁻¹ else 1)
    | .k i => diagonal fun a ↦ if a = i then q⁻¹ else if a = i - 1 then q else 1
    | .kInv i => diagonal fun a ↦ if a = i then q else if a = i - 1 then q⁻¹ else 1

/-- The relations hold in `V(x)` (§2.6). -/
theorem vectorRep_rel {A : TauCeti.SymmetrizableDatum (Fin N)}
    (hA : A.cartan = cyclicMatrix N) (hd : ∀ i, A.symmetrizer i = 1)
    (hq : TauCeti.IsGenericQuantumParameter q) {x : K} (hx : x ≠ 0)
    ⦃a b : FreeAlgebra K (Gen (Fin N))⦄ (h : Derived.Rel A q a b) :
    vectorRep q x a = vectorRep q x b := by
  sorry

/-- The relations hold in `V̄(x)` (§2.6). -/
theorem vectorRep'_rel {A : TauCeti.SymmetrizableDatum (Fin N)}
    (hA : A.cartan = cyclicMatrix N) (hd : ∀ i, A.symmetrizer i = 1)
    (hq : TauCeti.IsGenericQuantumParameter q) {x : K} (hx : x ≠ 0)
    ⦃a b : FreeAlgebra K (Gen (Fin N))⦄ (h : Derived.Rel A q a b) :
    vectorRep' q x a = vectorRep' q x b := by
  sorry

/-- The action of a generator on the tensor product of two modules given by matrices. -/
noncomputable def tensorAct (ρ σ : FreeAlgebra K (Gen (Fin N)) →ₐ[K] Matrix (Fin N) (Fin N) K) :
    Gen (Fin N) → TwoSite N K
  | .e i => ρ (.ι K (.e i)) ⊗ₖ 1 + ρ (.ι K (.k i)) ⊗ₖ σ (.ι K (.e i))
  | .f i => ρ (.ι K (.f i)) ⊗ₖ σ (.ι K (.kInv i)) + 1 ⊗ₖ σ (.ι K (.f i))
  | .k i => ρ (.ι K (.k i)) ⊗ₖ σ (.ι K (.k i))
  | .kInv i => ρ (.ι K (.kInv i)) ⊗ₖ σ (.ι K (.kInv i))

/-- The first relation (2.3) for Jimbo's constant operator and the vector module (§2.7). -/
theorem jimboT_mul_e_zero (hN : 2 ≤ N) (q : Kˣ) :
    jimboT N q * (vectorRep (q : K) 1 (.ι K (.e 0)) ⊗ₖ 1) =
      (vectorRep (q : K) 1 (.ι K (.k 0)) ⊗ₖ vectorRep (q : K) 1 (.ι K (.e 0))) * jimboT N q := by
  sorry

/-- The second relation (2.3) (§2.7). -/
theorem jimboT_mul_f_zero (hN : 2 ≤ N) (q : Kˣ) :
    jimboT N q * (1 ⊗ₖ vectorRep (q : K) 1 (.ι K (.f 0))) =
      (vectorRep (q : K) 1 (.ι K (.f 0)) ⊗ₖ vectorRep (q : K) 1 (.ι K (.kInv 0))) * jimboT N q := by
  sorry

/-- The intertwiners of two vector modules are the multiples of Jimbo's R-matrix, for all parameters
(§2.7). -/
theorem intertwines_iff_exists_smul_jimboR (hN : 2 ≤ N) (q : Kˣ)
    (hq : TauCeti.IsGenericQuantumParameter (q : K)) {x y : K} (hx : x ≠ 0) (hy : y ≠ 0)
    (X : TwoSite N K) :
    (∀ g, X * tensorAct (vectorRep (q : K) x) (vectorRep (q : K) y) g =
        tensorAct (vectorRep (q : K) y) (vectorRep (q : K) x) g * X) ↔
      ∃ c : K, X = c • jimboR N q (x / y) := by
  sorry

/-- The R-matrix `V(x) ⊗ V̄(y) → V̄(y) ⊗ V(x)` at `z = (-q)^(-N) y / x` (§2.8). -/
def mixedR (N : ℕ) (q z : K) : TwoSite N K := .of fun o i ↦
  if i.1 ≠ i.2 then (if o = i.swap then z - 1 else 0)
  else if o.1 ≠ o.2 then 0
  else if o.1 = i.1 then q * z - q⁻¹
  else (q - q⁻¹) * (-q) ^ ((o.1 : ℤ) - (i.1 : ℤ)) * if i.1 < o.1 then z else 1

/-- The intertwiners `V(x) ⊗ V̄(y) → V̄(y) ⊗ V(x)` (§2.8). -/
theorem intertwines_iff_exists_smul_mixedR (hN : 2 ≤ N)
    (hq : TauCeti.IsGenericQuantumParameter q) {x y : K} (hx : x ≠ 0) (hy : y ≠ 0)
    (X : TwoSite N K) :
    (∀ g, X * tensorAct (vectorRep q x) (vectorRep' q y) g =
        tensorAct (vectorRep' q y) (vectorRep q x) g * X) ↔
      ∃ c : K, X = c • mixedR N q ((-q) ^ (-(N : ℤ)) * y / x) := by
  sorry

end Vector

end TrigonometricRMatrices
