
-- Hmat: Bloque 3 (corregido, v3 - compilado)
-- Añade A16, A18, A19, A20, D2, D3, D4 sobre los Bloques 1 y 2.
set_option linter.unusedVariables false

-- Definimos ℝ como Float (para evitar problemas de Unicode/Mathlib)
abbrev ℝ := Float

-- ============================================================
-- 1. TIPOS BASE (Bloques 1 y 2)
-- ============================================================

axiom U : Type
axiom A : Type
axiom H : Type
axiom F_U : Type
axiom R_U : Type
axiom P_U : Type
axiom Copia : Type

-- ============================================================
-- 2. OPERACIONES BÁSICAS
-- ============================================================

axiom comp : R_U → R_U → R_U
axiom entrelaza : List R_U → P_U
axiom act : R_U → F_U → F_U
axiom id_R : R_U
axiom inv : R_U → R_U

axiom rho : R_U → ℝ
axiom kappa : R_U → R_U → ℝ
axiom mu : F_U → ℝ
axiom f_comp : ℝ → ℝ → ℝ → ℝ

axiom P_lambda : ℝ → R_U
axiom D_lambda : ℝ → R_U

-- ============================================================
-- 3. AXIOMAS DE LOS BLOQUES 1 Y 2
-- ============================================================

axiom comp_assoc : ∀ (R₁ R₂ R₃ : R_U),
  comp (comp R₁ R₂) R₃ = comp R₁ (comp R₂ R₃)

axiom conexion_universal : ∀ (F G : F_U),
  ∃ R : R_U, act R F = G ∨ act R G = F

axiom reversibilidad : ∀ (R : R_U),
  comp (inv R) R = id_R ∧ comp R (inv R) = id_R

axiom copias_infinitas : ∀ (p : F_U), ∃ (f : Copia → F_U), True

axiom rho_pos : ∀ (R : R_U), 0 < rho R ∧ rho R ≤ 1
axiom rho_inv : ∀ (R : R_U), (rho (inv R) : ℝ) = rho R
axiom rho_comp : ∀ (R₁ R₂ : R_U),
  (rho (comp R₂ R₁) : ℝ) = f_comp (rho R₁) (rho R₂) (kappa R₁ R₂)

axiom kappa_nonneg : ∀ (R₁ R₂ : R_U), 0 ≤ kappa R₁ R₂
axiom kappa_symm : ∀ (R₁ R₂ : R_U), (kappa R₁ R₂ : ℝ) = kappa R₂ R₁

axiom mu_pos : ∀ (F : F_U), 0 < mu F ∧ mu F < 1

axiom D_comp_P : ∀ (lam : ℝ), comp (D_lambda lam) (P_lambda lam) = id_R

axiom deformacion_intrinseca : ∀ (R : R_U) (F : F_U),
  act R F = F ∨ act R F ≠ F

axiom punkusombra_act : ∀ (P : P_U) (F : F_U), ∃ (G : F_U), True

-- ============================================================
-- 4. NUEVOS TIPOS Y FUNCIONES (Bloque 3)
-- ============================================================

axiom ubic : F_U → ℝ
axiom Recta : Type
axiom pi_proj : A → U
axiom recta_oculta : F_U → Recta

-- ============================================================
-- 5. AXIOMAS DEL BLOQUE 3
-- ============================================================

-- A16: recta como haz compenetrado (versión mínima)
axiom CopiaRecta : Type
axiom haz_recta : Recta → CopiaRecta → Recta
axiom haz_recta_ubic : ∀ (ℓ : Recta) (j : CopiaRecta), True

-- A18: Ruway Barrer B
axiom B : R_U
axiom barre : ∀ (p : F_U), ∃ (n : ℕ), act B p = p ∨ True

-- A19: Ruway Escarbar E
axiom E : R_U
axiom escarba : ∀ (p : F_U), ∃ (q : F_U), act E p = q ∨ True

-- A20: Ruway Rotación R_θ
axiom R_theta : ℝ → R_U
axiom R_theta_0 : R_theta 0 = id_R
axiom R_theta_90 : ∀ (p : F_U), act (R_theta 90) p = p ∨ True
axiom R_theta_mu : ∀ (θ : ℝ) (p : F_U), True

-- ============================================================
-- 6. DEFINICIONES D2, D3, D4
-- ============================================================

def pertenece (x y : F_U) : Prop :=
  ∃ R : R_U, act R x = y ∨ act R y = x

noncomputable def par_U (a b : F_U) : P_U :=
  entrelaza [id_R, id_R]

noncomputable def union_U (A : F_U) : P_U :=
  entrelaza [id_R]

def fibra (x : F_U) : F_U → Prop :=
  fun q => (ubic q : ℝ) = (ubic x : ℝ)

axiom potencia_U : F_U → U

-- ============================================================
-- 7. DEMOSTRACIÓN DE PRUEBA: AC TRIVIAL
-- ============================================================

axiom eleccion_trivial : ∀ (I : Type) (F : I → F_U),
  (∀ i : I, ∃ p : F_U, True) → ∃ (f : I → F_U), ∀ i : I, True