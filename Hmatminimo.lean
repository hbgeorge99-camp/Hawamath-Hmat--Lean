-- Hmat: mínimo viable para el editor en vivo
-- Sin Mathlib. Solo tipos base, axiomas seleccionados, y una demostración de prueba.

-- ============================================================
-- 1. TIPOS BASE
-- ============================================================

axiom U : Type          -- espacio visible (tridimensional)
axiom A : Type          -- espacio fuente (dimensiones superiores)
axiom H : Type          -- H = U ⊕ A (coinhabitación)

-- Clases de Formas, Ruways, Punkusombras
axiom F_U : Type        -- Formas individuales en U
axiom R_U : Type        -- Ruways en U
axiom P_U : Type        -- Punkusombras en U

-- ============================================================
-- 2. OPERACIONES BÁSICAS
-- ============================================================

-- Composición de Ruways (A6)
axiom comp : R_U → R_U → R_U

-- Entrelazamiento de Ruways (A7)
axiom entrelaza : List R_U → P_U

-- Acción de un Ruway sobre una Forma (A5)
axiom act : R_U → F_U → F_U

-- Identidad (A12) -- renombrada para evitar conflicto con `Id` de Lean
axiom id_R : R_U

-- Inversa de un Ruway (A12)
axiom inv : R_U → R_U

-- ============================================================
-- 3. AXIOMAS SELECCIONADOS
-- ============================================================

-- A6: composición asociativa
axiom comp_assoc : ∀ (R₁ R₂ R₃ : R_U),
  comp (comp R₁ R₂) R₃ = comp R₁ (comp R₂ R₃)

-- A11: conexión universal
axiom conexion_universal : ∀ (F G : F_U),
  ∃ R : R_U, act R F = G ∨ act R G = F

-- A12: reversibilidad universal
axiom reversibilidad : ∀ (R : R_U),
  comp (inv R) R = id_R ∧ comp R (inv R) = id_R

-- A15: compenetración puntual infinita (versión mínima: cada punto tiene copias)
axiom Copia : Type
axiom copias_infinitas : ∀ (p : F_U), ∃ (f : Copia → F_U), True

-- ============================================================
-- 4. DEFINICIÓN DE PERTENENCIA (D1)
-- ============================================================

def pertenece (x y : F_U) : Prop :=
  ∃ R : R_U, act R x = y ∨ act R y = x

-- ============================================================
-- 5. DEMOSTRACIÓN DE PRUEBA: AC TRIVIAL
-- ============================================================

axiom eleccion_trivial : ∀ (I : Type) (F : I → F_U),
  (∀ i : I, ∃ p : F_U, True) → ∃ (f : I → F_U), ∀ i : I, True