import Mathlib.RingTheory.Algebraic.Basic
import TauCetiRoadmap.TrigonometricRMatrices.Suggested

/-!
# Reflection equations and coideal subalgebras of quantum affine algebras

The roadmap is `README.md`, which is definitive. This file suggests forms for selected targets.
It is not an exhaustive checklist. Statements with `sorry` are goals.

The R-matrices, the algebra `Derived` and the vector modules are those of `TrigonometricRMatrices`, as
matrices indexed by `Fin N` and `Fin N × Fin N`.

The following results of the README have no statement here.
* Dressing (§1.3), the dual reflection equation and the transfer operators (§1.4) need partial traces and
  iterated tensor products whose design is left to the implementer.
* The basis and the presentation in §2.4 are not stated.
* Modules of type 1 are not declared. The theorems of §§2.5 and 2.6 therefore have no general statement,
  and appear only through their consequences in Layer 3.
-/

open scoped TensorProduct Kronecker
open Matrix TrigonometricRMatrices

namespace ReflectionEquations

/-! ## Layer 1: the reflection equation -/

section Reflection

variable {K : Type*} [Field K] {N : ℕ}

/-- The reflection equation with centre `p`, with `K` acting on the second factor (§1.1). -/
def IsReflectionSolution (S : K → TwoSite N K) (p : K) (M : K → Matrix (Fin N) (Fin N) K) : Prop :=
  ∀ x y, x ≠ 0 → y ≠ 0 →
    S (x / y) * (1 ⊗ₖ M x) * S (x * y / p) * (1 ⊗ₖ M y) =
      (1 ⊗ₖ M y) * S (x * y / p) * (1 ⊗ₖ M x) * S (x / y)

/-- The diagonal solutions with two blocks (§1.2). -/
theorem isReflectionSolution_diagonal (q : Kˣ) {p : K} (hp : p ≠ 0) (ξ : K) (l : ℕ) :
    IsReflectionSolution (jimboR N q) p fun x ↦
      diagonal fun a ↦ if (a : ℕ) < l then ξ * p / x - 1 else ξ * x - 1 := by
  sorry

/-- A diagonal solution with three blocks (§1.2). -/
theorem isReflectionSolution_diagonal_three (q : Kˣ) {p : K} (hp : p ≠ 0) (ξ : K) (l m : ℕ)
    (hlm : l ≤ m) :
    IsReflectionSolution (jimboR N q) p fun x ↦ diagonal fun a ↦
      if (a : ℕ) < l then p / x * (ξ * p / x - 1)
      else if (a : ℕ) < m then p / x * (ξ * x - 1) else x * (ξ * p / x - 1) := by
  sorry

end Reflection

/-! ## Layer 2: coideal subalgebras -/

section Coideal

variable {I K : Type*} [DecidableEq I] [Field K]

/-- A left coideal subalgebra (§2.1), for an algebra homomorphism `Δ` as coproduct. -/
def IsLeftCoideal {H : Type*} [Ring H] [Algebra K H] (Δ : H →ₐ[K] H ⊗[K] H)
    (B : Subalgebra K H) : Prop :=
  ∀ b ∈ B, Δ b ∈ LinearMap.range (B.toSubmodule.subtype.lTensor H)

variable (A : TauCeti.SymmetrizableDatum I) (q : K) (c s : I → K)

/-- The generator `b_i = e_i + c_i f_i k_i + s_i k_i` (§2.2). -/
noncomputable def boundaryGen (i : I) : Derived A q :=
  Derived.e A q i + c i • (Derived.f A q i * Derived.k A q i) + s i • Derived.k A q i

/-- The subalgebra `B_{c,s}` (§2.2). -/
noncomputable def boundarySubalgebra : Subalgebra K (Derived A q) :=
  Algebra.adjoin K (Set.range (boundaryGen A q c s))

/-- The coproduct of a generator (§2.2). -/
theorem comul_boundaryGen (i : I) :
    Derived.comul A q (boundaryGen A q c s i) =
      (boundaryGen A q c s i - s i • Derived.k A q i) ⊗ₜ[K] 1 +
        Derived.k A q i ⊗ₜ[K] boundaryGen A q c s i := by
  sorry

/-- `B_{c,s}` is a left coideal (§2.2). -/
theorem isLeftCoideal_boundarySubalgebra :
    IsLeftCoideal (Derived.comul A q) (boundarySubalgebra A q c s) := by
  sorry

variable {A q c s}

/-- The relation for an entry `0` (§2.3). -/
theorem serrePoly_boundaryGen_of_cartan_eq_zero (hq : TauCeti.IsGenericQuantumParameter q) {i j : I}
    (h : A.cartan i j = 0) :
    serrePoly A q i j (boundaryGen A q c s i) (boundaryGen A q c s j) = 0 := by
  sorry

/-- The relation for an entry `-1`, with the torus element that obstructs closure (§2.3). -/
theorem serrePoly_boundaryGen_of_cartan_eq_neg_one (hq : TauCeti.IsGenericQuantumParameter q)
    {i j : I} (h : A.cartan i j = -1) :
    let t := q ^ A.symmetrizer i
    serrePoly A q i j (boundaryGen A q c s i) (boundaryGen A q c s j) =
      (t * c i) • boundaryGen A q c s j +
        (s j * ((1 - t) * (1 - t⁻¹) * s i ^ 2 - t * c i)) •
          (Derived.k A q i ^ 2 * Derived.k A q j) := by
  sorry

/-- The relation for an entry `-2`, for all parameters (§2.3). -/
theorem serrePoly_boundaryGen_of_cartan_eq_neg_two (hq : TauCeti.IsGenericQuantumParameter q)
    {i j : I} (h : A.cartan i j = -2) :
    let t := q ^ A.symmetrizer i
    serrePoly A q i j (boundaryGen A q c s i) (boundaryGen A q c s j) =
      (t * c i * (t + t⁻¹) ^ 2) • (boundaryGen A q c s i * boundaryGen A q c s j -
        boundaryGen A q c s j * boundaryGen A q c s i) := by
  sorry

variable (A q c s) in
/-- Admissible parameters (§2.4). -/
def Admissible : Prop :=
  ∀ i j, A.cartan i j = -1 →
    s j = 0 ∨ (1 - q ^ A.symmetrizer i) * (1 - (q ^ A.symmetrizer i)⁻¹) * s i ^ 2 =
      q ^ A.symmetrizer i * c i

/-- The criterion on the torus (§2.4). -/
theorem admissible_iff_inf_torus_eq_bot [Finite I] (hq : TauCeti.IsGenericQuantumParameter q)
    (hc : ∀ i, c i ≠ 0) (hA : ∀ i j, i ≠ j → -2 ≤ A.cartan i j) :
    Admissible A q c s ↔
      boundarySubalgebra A q c s ⊓
        Algebra.adjoin K (Set.range (Derived.k A q) ∪ Set.range (Derived.kInv A q)) = ⊥ := by
  sorry

/-- Admissible parameters for the cyclic diagram on at least three nodes (§2.4). -/
theorem admissible_cyclic_iff {N : ℕ} [NeZero N] (hN : 3 ≤ N)
    {A : TauCeti.SymmetrizableDatum (Fin N)} (hA : A.cartan = cyclicMatrix N)
    (hd : ∀ i, A.symmetrizer i = 1) {q : K}
    (hq : TauCeti.IsGenericQuantumParameter q) {c s : Fin N → K} (hc : ∀ i, c i ≠ 0) :
    Admissible A q c s ↔
      (∀ i, s i = 0) ∨ ∀ i, (1 - q) * (1 - q⁻¹) * s i ^ 2 = q * c i := by
  sorry

end Coideal

/-! ## Layer 3: intertwiners for coideal subalgebras -/

section Intertwiners

variable {K : Type*} [Field K] {N : ℕ} [NeZero N]

/-- The matrix of `b_i` in a module given by matrices. -/
noncomputable def boundaryAct (ρ : FreeAlgebra K (Gen (Fin N)) →ₐ[K] Matrix (Fin N) (Fin N) K)
    (c s : Fin N → K) (i : Fin N) : Matrix (Fin N) (Fin N) K :=
  ρ (.ι K (.e i)) + c i • (ρ (.ι K (.f i)) * ρ (.ι K (.k i))) + s i • ρ (.ι K (.k i))

/-- The reflection matrix for `N = 2` (§3.2). -/
def reflectionTwo (q : K) (c s : Fin 2 → K) (x : K) : Matrix (Fin 2) (Fin 2) K :=
  let p := q ^ 2 * c 0 * c 1
  !![(q - q⁻¹) * (q * c 1 * s 0 + p / x * s 1), q * c 1 * (x - p / x);
     x - p / x, (q - q⁻¹) * (q * c 1 * s 0 + x * s 1)]

/-- It intertwines `V(x)` and `V(p / x)` (§3.2). -/
theorem reflectionTwo_intertwines {q : K} (hq : TauCeti.IsGenericQuantumParameter q)
    {c : Fin 2 → K} (hc : ∀ i, c i ≠ 0) (s : Fin 2 → K) {x : K} (hx : x ≠ 0) (i : Fin 2) :
    reflectionTwo q c s x * boundaryAct (vectorRep q x) c s i =
      boundaryAct (vectorRep q (q ^ 2 * c 0 * c 1 / x)) c s i * reflectionTwo q c s x := by
  sorry

/-- It solves the reflection equation (§3.2). -/
theorem isReflectionSolution_reflectionTwo (q : Kˣ)
    (hq : TauCeti.IsGenericQuantumParameter (q : K)) {c : Fin 2 → K} (hc : ∀ i, c i ≠ 0)
    (s : Fin 2 → K) :
    IsReflectionSolution (jimboR 2 q) ((q : K) ^ 2 * c 0 * c 1) (reflectionTwo (q : K) c s) := by
  sorry

/-- The centre `p = ∏ q c_i` (§3.3). -/
def centre (q : K) (c : Fin N → K) : K := ∏ i, q * c i

/-- The product of `(1 - q) s_i` over the path from `b` to `a` in the direction of increasing index,
for `a ≠ b` (§3.3). The node `b` is left out and the node `a` is included. -/
def pathProd (q : K) (s : Fin N → K) (a b : Fin N) : K :=
  ∏ i with (if b < a then b < i ∧ i ≤ a else b < i ∨ i ≤ a), (1 - q) * s i

/-- The reflection matrix at the special parameters (§3.3). -/
def reflectionSpecial (q : K) (c s : Fin N → K) (x : K) : Matrix (Fin N) (Fin N) K := .of fun a b ↦
  (∏ i with 0 < i ∧ i ≤ b, q * c i) *
    if a = b then q + x / centre q c * ∏ i, (1 - q) * s i
    else (1 + q) * (if a < b then x / centre q c else 1) * pathProd q s a b

/-- Existence at the special parameters (§3.3). -/
theorem reflectionSpecial_intertwines (hN : 2 ≤ N) {q : K}
    (hq : TauCeti.IsGenericQuantumParameter q) {c s : Fin N → K} (hc : ∀ i, c i ≠ 0)
    (hs : ∀ i, (1 - q) * (1 - q⁻¹) * s i ^ 2 = q * c i) {x : K} (hx : x ≠ 0) (i : Fin N) :
    reflectionSpecial q c s x * boundaryAct (vectorRep q x) c s i =
      boundaryAct (vectorRep' q (centre q c / x)) c s i * reflectionSpecial q c s x := by
  sorry

/-- The classification for `N ≥ 3` (§3.3), with `x` transcendental over the field of the parameters. -/
theorem exists_intertwiner_iff_admissible (hN : 3 ≤ N) {A : TauCeti.SymmetrizableDatum (Fin N)}
    (hA : A.cartan = cyclicMatrix N) (hd : ∀ i, A.symmetrizer i = 1) {F : Type*} [Field F]
    [Algebra K F] {q : K}
    (hq : TauCeti.IsGenericQuantumParameter q) {c s : Fin N → K} (hc : ∀ i, c i ≠ 0) {x : F}
    (hx : Transcendental K x) :
    let φ := algebraMap K F
    (∃ M : Matrix (Fin N) (Fin N) F, M ≠ 0 ∧ ∀ i,
        M * boundaryAct (vectorRep (φ q) x) (φ ∘ c) (φ ∘ s) i =
          boundaryAct (vectorRep' (φ q) (φ (centre q c) / x)) (φ ∘ c) (φ ∘ s) i * M) ↔
      Admissible A q c s := by
  sorry

/-- The twisted reflection equation (§3.4) at the special parameters. -/
theorem twisted_reflection (hN : 2 ≤ N) (q : Kˣ) (hq : TauCeti.IsGenericQuantumParameter (q : K))
    {c s : Fin N → K} (hc : ∀ i, c i ≠ 0)
    (hs : ∀ i, (1 - (q : K)) * (1 - (↑q⁻¹ : K)) * s i ^ 2 = q * c i) {x y : K} (hx : x ≠ 0)
    (hy : y ≠ 0) :
    let M := reflectionSpecial (q : K) c s
    let S := mixedR N (q : K) ((-(q : K)) ^ (-(N : ℤ)) * centre (q : K) c / (x * y))
    flip N K * jimboR N q (x / y) * flip N K * (1 ⊗ₖ M x) * S * (1 ⊗ₖ M y) =
      (1 ⊗ₖ M y) * S * (1 ⊗ₖ M x) * jimboR N q (x / y) := by
  sorry

end Intertwiners

end ReflectionEquations
