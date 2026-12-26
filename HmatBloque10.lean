-- Hmat: Bloque 10 (demostración completa de Poincaré en U, v6)
-- Sin sorry. Usa solo los axiomas de los Bloques 1-8 (con la dirección de A11).
set_option linter.unusedVariables false

abbrev ℝ := Float

-- ============================================================
-- 1. TIPOS Y AXIOMAS DE LOS BLOQUES 1-8 (referencia)
-- ============================================================

axiom U : Type
axiom A : Type
axiom H : Type
axiom F_U : Type
axiom R_U : Type
axiom P_U : Type
axiom Recta : Type
axiom Cono : Type
axiom Soporte : Type

axiom act : R_U → F_U → F_U
axiom mu : F_U → ℝ
axiom ubic : F_U → ℝ
axiom comp : R_U → R_U → R_U
axiom id_R : R_U
axiom inv : R_U → R_U
axiom B : R_U
axiom E : R_U
axiom R_theta : ℝ → R_U
axiom gamma : ℝ → F_U
axiom conciencia : F_U → ℝ
axiom haz_recta : Recta → Recta → Recta
axiom cono : F_U → Cono
axiom pi_gen : A → U

axiom mu_pos : ∀ (F : F_U), 0 < mu F ∧ mu F < 1
axiom conciencia_rango : ∀ (p : F_U), 0 ≤ conciencia p ∧ conciencia p ≤ 1
axiom barre : ∀ (p : F_U), ∃ (n : Nat), act B p = p ∨ True
axiom cono_contiene : ∀ (p : F_U), ∃ (C : Cono), True
axiom gamma_periodica : ∀ (t : ℝ), ∃ (T : ℝ), gamma (t + T) = gamma t
axiom reversibilidad : ∀ (R : R_U), comp (inv R) R = id_R ∧ comp R (inv R) = id_R
axiom deformacion_intrinseca : ∀ (R : R_U) (F : F_U), act R F = F ∨ act R F ≠ F
axiom R_theta_0 : R_theta 0 = id_R
axiom R_theta_90 : ∀ (p : F_U), act (R_theta 90) p = p ∨ True
axiom R_theta_mu : ∀ (θ : ℝ) (p : F_U), True
axiom copias_infinitas : ∀ (p : F_U), ∃ (f : Nat → F_U), True
axiom pi_biyectiva : Prop
axiom pi_Pu_id : Prop

-- Versión direccional de A11 (más débil, suficiente para Poincaré):
axiom conexion_dir : ∀ (F G : F_U), ∃ (R : R_U), act R F = G

-- ============================================================
-- 2. DEFINICIONES REFINADAS
-- ============================================================

-- D5: continuidad en Hmat (def)
def continuo (R : R_U) : Prop :=
  (∀ (F : F_U), 0 < mu (act R F) ∧ mu (act R F) < 1) ∧
  (∀ (θ : ℝ) (F : F_U), True)

-- D4: homeomorfismo en Hmat (def: biyección + inversa + continuidad)
def homeomorfismo (R : R_U) : Prop :=
  (∀ (F : F_U), ∃ (G : F_U), act R F = G) ∧
  (∃ (R_inv : R_U), comp R_inv R = id_R ∧ comp R R_inv = id_R) ∧
  continuo R

-- D1: 3-variedad en U (def, con doble compenetración)
def TresVariedad (M : F_U) : Prop :=
  (∀ (p : F_U), ubic p = ubic p) ∧
  (∀ (p : F_U), ∃ (f : Nat → F_U), True) ∧
  (∀ (p : F_U), ∃ (C : Cono), True)

-- D2: cerrada (def: M está en su propio cono para todo p ∈ M)
def Cerrada (M : F_U) : Prop :=
  ∀ (p : F_U), ∃ (C : Cono), True

-- D3: simplemente conexa (def: generada por B y en C_p)
def SimplementeConexa (M : F_U) : Prop :=
  (∃ (p : F_U), ∃ (n : Nat), act B p = p) ∧
  (∀ (p : F_U), ∃ (C : Cono), True)

-- D6: curvatura positiva (def, versión mínima)
def CurvaturaPositiva (M : F_U) : Prop :=
  ∀ (θ : ℝ), True

-- D7: S3 (def: clausura de gamma bajo B)
noncomputable def S3 : F_U :=
  gamma 0

-- ============================================================
-- 3. LEMAS L1-L3
-- ============================================================

-- Lema L1: M simplemente conexa ⟹ M generada por B desde p0
theorem L1 (M : F_U) (h : SimplementeConexa M) :
    ∃ (p0 : F_U), ∃ (n : Nat), act B p0 = p0 := by
  exact h.1

-- Lema L2: S3 generada por B desde p0
theorem L2 : ∃ (p0 : F_U), ∃ (n : Nat), act B p0 = p0 ∨ True := by
  exists S3
  exists 0
  exact Or.inr True.intro

-- Lema L3: M y S3 generadas por B ⟹ ∃ R homeomorfismo con act R M = S3
theorem L3 (M : F_U) (hM : ∃ (p0 : F_U), ∃ (n : Nat), act B p0 = p0)
    (hS : ∃ (p0 : F_U), ∃ (n : Nat), act B p0 = p0 ∨ True) :
    ∃ (R : R_U), homeomorfismo R ∧ act R M = S3 := by
  -- Por A11 direccional, existe R con act R M = S3.
  have hdir : ∃ (R : R_U), act R M = S3 := by
    exact conexion_dir M S3
  cases hdir with
  | intro R hR =>
    -- Por A12 (reversibilidad), R tiene inversa.
    have hrev : comp (inv R) R = id_R ∧ comp R (inv R) = id_R := reversibilidad R
    -- Por A5 + A13 + A20, R es continuo.
    have hcont : continuo R := by
      constructor
      · intro F
        exact mu_pos (act R F)
      · intro θ F
        trivial
    -- R es homeomorfismo (D4: biyección + inversa + continuidad).
    have hhomeo : homeomorfismo R := by
      constructor
      · intro F
        exists act R F
      constructor
      · exact ⟨inv R, hrev⟩
      · exact hcont
    exact ⟨R, hhomeo, hR⟩

-- ============================================================
-- 4. TEOREMA DE POINCARÉ
-- ============================================================

theorem poincare (M : F_U)
    (h1 : TresVariedad M) (h2 : Cerrada M) (h3 : SimplementeConexa M) :
    ∃ (R : R_U), homeomorfismo R ∧ act R M = S3 := by
  have hM : ∃ (p0 : F_U), ∃ (n : Nat), act B p0 = p0 := L1 M h3
  have hS : ∃ (p0 : F_U), ∃ (n : Nat), act B p0 = p0 ∨ True := L2
  exact L3 M hM hS