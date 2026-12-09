import Mathlib

namespace TwoModeFermions

inductive Mode
  | left
  | right
deriving DecidableEq, Fintype, Repr

inductive Generator
  | annihilation (mode : Mode)
  | creation (mode : Mode)
deriving DecidableEq, Fintype, Repr

def Generator.dagger : Generator → Generator
  | .annihilation m => .creation m
  | .creation m => .annihilation m

theorem Generator.dagger_dagger (g : Generator) :
    g.dagger.dagger = g := by
  cases g
  · rfl
  · rfl

def getmode : Generator → Mode
  | .annihilation m => m
  | .creation m => m

theorem Generator.mode_dagger_dagger (g : Generator) :
        getmode g.dagger.dagger = getmode g := by
          cases g <;> rfl

-- #eval getmode (Generator.annihilation .left)

-- This is a free associative algebra apparently
abbrev FreeExpr := FreeAlgebra ℂ Generator

-- Actually uses generators to generate an algebra
def ofGenerator (g : Generator) : FreeExpr :=
  FreeAlgebra.ι ℂ g

-- #check ofGenerator (Generator.annihilation .left)

-- Just some shorthand notation
def annihilator (m : Mode) : FreeExpr :=
  ofGenerator (.annihilation m)

def creator (m : Mode) : FreeExpr :=
  ofGenerator (.creation m)

def aL : FreeExpr := annihilator Mode.left
def aR : FreeExpr := annihilator Mode.right

def adagL : FreeExpr := creator Mode.left
def adagR : FreeExpr := creator Mode.right

def Generator.toFreeExpr : Generator → FreeExpr
  | g => ofGenerator g


theorem toFreeExpr_dagger_annihilation (m : Mode) :
    Generator.toFreeExpr (.dagger (.annihilation m))
      = creator m := by
  rfl

theorem toFreeExpr_dagger_creation (m : Mode) :
    Generator.toFreeExpr (.dagger (.creation m))
      = annihilator m := by
  rfl

example : FreeExpr :=
  annihilator Mode.left * creator Mode.right
    + annihilator Mode.right

example : FreeExpr :=
  creator Mode.left * annihilator Mode.right

-- This section introduces dagger into the algebra

-- I wrote myCompHom as an exercise. Just ignore it as it's not used
-- anywhere
abbrev myCompHom
    {R S A : Type*}
    [CommSemiring R] [CommSemiring S]
    [Semiring A] [Algebra R A]
    (f : S →+* R) : Algebra S A where
      -- smul s a := f s • a
    smul s a := f s • a
    algebraMap := (algebraMap R A).comp f
    commutes' s a := Algebra.commutes (f s) a
    smul_def' s a := Algebra.smul_def (f s) a
    
def generatorDaggerMap (g : Generator) : FreeExprᵐᵒᵖ :=
  MulOpposite.op (ofGenerator (Generator.dagger g))

def daggerOpHom : FreeExpr →+* FreeExprᵐᵒᵖ := by
  -- This way scalars transform by conjugating under the dagger
  -- operator
  letI : Algebra ℂ (FreeExprᵐᵒᵖ) :=
    -- myCompHom (R := ℂ)
    --           (S := ℂ)
    --           (A := FreeExprᵐᵒᵖ)
    --           (starRingEnd ℂ)
    Algebra.compHom
      (FreeExprᵐᵒᵖ)
      (starRingEnd ℂ)
  -- Specify where each generator goes, then extend
  -- that assignment to the entire free algebra.
  exact (FreeAlgebra.lift ℂ generatorDaggerMap).toRingHom

local instance instDaggerAlgebra : Algebra ℂ FreeExprᵐᵒᵖ :=
  Algebra.compHom
      (FreeExprᵐᵒᵖ)
      (starRingEnd ℂ)
  -- myCompHom (R := ℂ) (S := ℂ) (A := FreeExprᵐᵒᵖ)
  --   (starRingEnd ℂ)

theorem daggerOpHom_on_generator (g : Generator) :
    daggerOpHom (ofGenerator g) =
      generatorDaggerMap g := by
    unfold daggerOpHom
    unfold ofGenerator
    rw [AlgHom.toRingHom_eq_coe]
    rw [AlgHom.coe_toRingHom]
    rw [FreeAlgebra.lift_ι_apply]
    -- exact FreeAlgebra.lift_ι_apply generatorDaggerMap g
    -- rw [FreeAlgebra.lift_ι_apply]
    -- rw [FreeAlgebra.lift_ι_apply]
    -- unfold generatorDaggerMap
  -- simp [daggerOpHom, ofGenerator, generatorDaggerMap]


-- theorem daggerOpHom_on_generator (g : Generator) :
    -- daggerOpHom (ofGenerator g) =
      -- MulOpposite.op (ofGenerator (Generator.dagger g)) := by
  -- rw [← FreeAlgebra.lift_ι_apply daggerOpHom]
  -- rw [← Generator.toFreeExpr.dagger]

-- #check FreeAlgebra.lift_ι_apply  
-- #check ofGenerator
-- #check DFunLike.coe
-- #check DFunLike.coe
--   ((FreeAlgebra.lift ℂ) generatorDaggerMap)
-- #print SMul
-- #print Semiring
-- #print CommSemiring
-- #print Algebra
-- #print FreeAlgebra

@[simp]
def dagger (x : FreeExpr) : FreeExpr :=
  MulOpposite.unop (α := FreeExpr) (daggerOpHom x)

@[simp]
theorem dagger_ofGenerator (g : Generator) :
    dagger (ofGenerator g) =
      ofGenerator (Generator.dagger g) := by
  unfold dagger
  rw [daggerOpHom_on_generator]
  rw [generatorDaggerMap]
  simp

theorem dagger_add (x y : FreeExpr) :
    dagger (x + y) = dagger x + dagger y := by
      unfold dagger
      rw [RingHom.map_add]
      rfl

theorem dagger_mul (x y : FreeExpr) :
    dagger (x * y) = dagger y * dagger x := by
      unfold dagger
      rw [RingHom.map_mul]
      rfl

@[simp]
theorem dagger_annihilator (m : Mode) :
    dagger (annihilator m) = creator m := by
    unfold annihilator
    unfold creator
    rw [dagger_ofGenerator]
    unfold Generator.dagger
    rfl

@[simp]
theorem dagger_creator (m : Mode) :
    dagger (creator m) = annihilator m := by
    unfold annihilator creator
    rw [dagger_ofGenerator]
    unfold Generator.dagger
    rfl

def testExpr : FreeExpr :=
  (annihilator Mode.left + creator Mode.right) *
  (annihilator Mode.right + creator Mode.left)

example : dagger testExpr = 
        (creator Mode.right + annihilator Mode.left) *
        (creator Mode.left + annihilator Mode.right) := by
    unfold testExpr
    simp_rw [dagger_mul, dagger_add, dagger_annihilator, dagger_creator]

theorem dagger_triple (x y z : FreeExpr) :
    dagger ((x * y) * z) =
      dagger z * (dagger y * dagger x) := by
    simp_rw [dagger_mul]

theorem dagger_dagger_generator (g : Generator) :
    dagger (dagger (ofGenerator g)) =
      ofGenerator g := by
    simp_rw [dagger_ofGenerator]
    rw [Generator.dagger_dagger]
    
theorem dagger_dagger_generator_product
    (g h : Generator) :
    dagger (dagger (ofGenerator g * ofGenerator h)) =
      ofGenerator g * ofGenerator h := by
    simp_rw [dagger_mul, dagger_ofGenerator, Generator.dagger_dagger]

theorem dagger_dagger_generator_sum
    (g h : Generator) :
    dagger (dagger (ofGenerator g + ofGenerator h)) =
      ofGenerator g + ofGenerator h := by 
    simp_rw [dagger_add, dagger_ofGenerator, Generator.dagger_dagger]

theorem Generator.toFreeExpr.dagger (g : Generator) :
    toFreeExpr (Generator.dagger g) =
      TwoModeFermions.dagger (toFreeExpr g) := by
    simp_rw [Generator.toFreeExpr, TwoModeFermions.dagger_ofGenerator]
    
  -- simp [Generator.toFreeExpr, TwoModeFermions.dagger_ofGenerator]

@[simp]
theorem dagger_zero :
  dagger (0 : FreeExpr) = (0 : FreeExpr) := by
    simp [dagger]

@[simp]
theorem dagger_one :
  dagger (1 : FreeExpr) = (1 : FreeExpr) := by
    simp [dagger]

@[simp]
theorem dagger_algebraMap (c : ℂ) :
    dagger (algebraMap ℂ FreeExpr c) =
      algebraMap ℂ FreeExpr (star c) := by
    unfold dagger
    unfold daggerOpHom
    rw [AlgHom.toRingHom_eq_coe]
    rw [AlgHom.coe_toRingHom]
    rw [((FreeAlgebra.lift ℂ) generatorDaggerMap).commutes c]
    rfl

@[simp]
theorem dagger_smul (c : ℂ) (x : FreeExpr) :
    dagger (c • x) = star c • dagger x := by
    -- unfold dagger
    simp_rw [Algebra.smul_def]
    rw [dagger_mul, dagger_algebraMap, Algebra.commutes]

@[simp]
theorem dagger_involution (x : FreeExpr) :
    dagger (dagger x) = x := by
  induction x using FreeAlgebra.induction with
  | grade0 c =>
      rw [dagger_algebraMap]
      rw [dagger_algebraMap]
      simp
  | grade1 g =>
      simpa [ofGenerator] using dagger_dagger_generator g
  | mul a b ha hb =>
      rw [dagger_mul, dagger_mul]
      rw [ha, hb]
  | add a b ha hb =>
      rw [dagger_add, dagger_add]
      rw [ha, hb]

end TwoModeFermions
