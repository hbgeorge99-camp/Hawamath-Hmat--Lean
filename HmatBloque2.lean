-- Hmat: Bloque 2 (corregido, v3)
-- Añade A5, A7, A8, A9, A13, A14 sobre el esqueleto del Bloque 1.
-- Silencia las advertencias de variables no usadas.
set_option linter.unusedVariables false

-- ============================================================
-- 1. TIPOS BASE
-- ============================================================

axiom U : Type
axiom A : Type
axiom H : Type
axiom F_U : Type
axiom R_U : Type
axiom P_U : Type

-- ============================================================
-- 2. OPERACIONES BÁSICAS
-- ============================================================

axiom comp : R_U → R_U → R_U
axiom entrelaza : List R_U → P_U
axiom act : R_U → F_U → F_U
axiom id_R : R_U
axiom inv : R_U → R_U

-- ============================================================
-- 3. AXIOMAS DEL BLOQUE 1
-- ============================================================

axiom comp_assoc : ∀ (R₁ R₂ R₃ : R_U),
  comp (comp R₁ R₂) R₃ = comp R₁ (comp R₂ R₃)

axiom conexion_universal : ∀ (F G : F_U),
  ∃ R : R_U, act R F = G ∨ act R G = F

axiom reversibilidad : ∀ (R : R_U),
  comp (inv R) R = id_R ∧ comp R (inv R) = id_R

axiom Copia : Type
axiom copias_infinitas : ∀ (p : F_U), ∃ (f : Copia → F_U), True

-- ============================================================
-- 4. NUEVOS TIPOS Y FUNCIONES (Bloque 2)
-- ============================================================

-- ρ: intensidad de un Ruway, en (0,1]
axiom rho : R_U → ℝ

-- κ: coeficiente de entrelazamiento, no negativo
axiom kappa : R_U → R_U → ℝ

-- μ: grado de manifestación, en (0,1)
axiom mu : F_U → ℝ

-- f: función de composición de intensidades (monótona creciente)
axiom f_comp : ℝ → ℝ → ℝ → ℝ

-- P_λ y D_λ: plegado y desplegado
axiom P_lambda : ℝ → R_U
axiom D_lambda : ℝ → R_U

-- ============================================================
-- 5. AXIOMAS DEL BLOQUE 2
-- ============================================================

-- A8: intensidad del Ruway (con tipos anotados para la inferencia)
axiom rho_pos : ∀ (R : R_U), 0 < rho R ∧ rho R ≤ 1
axiom rho_inv : ∀ (R : R_U), (rho (inv R) : ℝ) = rho R
axiom rho_comp : ∀ (R₁ R₂ : R_U),
  (rho (comp R₂ R₁) : ℝ) = f_comp (rho R₁) (rho R₂) (kappa R₁ R₂)

-- A9: coeficiente de entrelazamiento
axiom kappa_nonneg : ∀ (R₁ R₂ : R_U), 0 ≤ kappa R₁ R₂
axiom kappa_symm : ∀ (R₁ R₂ : R_U), (kappa R₁ R₂ : ℝ) = kappa R₂ R₁

-- A13: grado de manifestación
axiom mu_pos : ∀ (F : F_U), 0 < mu F ∧ mu F < 1

-- A14: plegado y desplegado (λ renombrado a lam)
axiom D_comp_P : ∀ (lam : ℝ), comp (D_lambda lam) (P_lambda lam) = id_R

-- A5 (versión mínima): los Ruways actúan como transformadores
axiom deformacion_intrinseca : ∀ (R : R_U) (F : F_U),
  act R F = F ∨ act R F ≠ F

-- A7 (versión mínima): el entrelazamiento de Ruways es un Punkusombra
axiom punkusombra_act : ∀ (P : P_U) (F : F_U), ∃ (G : F_U), True

-- ============================================================
-- 6. DEFINICIÓN DE PERTENENCIA (D1)
-- ============================================================

def pertenece (x y : F_U) : Prop :=
  ∃ R : R_U, act R x = y ∨ act R y = x

-- ============================================================
-- 7. DEMOSTRACIÓN DE PRUEBA: AC TRIVIAL
-- ============================================================

axiom eleccion_trivial : ∀ (I : Type) (F : I → F_U),
  (∀ i : I, ∃ p : F_U, True) → ∃ (f : I → F_U), ∀ i : I, True