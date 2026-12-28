import Nameless.Scenario.C6

-- 列娜塔：无物品
inductive C5S4C {gj : Bool} {aw : Bool} where
  | A : @C6S0 gj aw false → @C5S4C gj aw

-- 列娜塔：《般若心经》
inductive C5S4B {gj : Bool} {aw : Bool} where
  | A : @C6S0 gj aw true → @C5S4B gj aw

-- 列娜塔：旧佛像
inductive C5S4A {gj : Bool} {aw : Bool} where
  | A : @C6S0 gj aw true → @C5S4A gj aw

-- 列娜塔
inductive C5S4 {gj aw : Bool} : Ordering → Type where
  | A0 : @C5S4A gj aw → @C5S4 gj aw .gt
  | A1 : @C5S4B gj aw → @C5S4 gj aw .eq
  | A2 : @C5S4C gj aw → @C5S4 gj aw .lt

mutual

-- 你会舍生护经吗？
inductive C5S3C : {_ _ : Bool} → {_ : Ordering} → {_ _ _ _ : Bool} → Type where
  | A : @C5S0 gj aw wp e s w n → @C5S3C gj aw wp e s w n

-- 只能尽力而为
inductive C5S3B : {_ _ : Bool} → {_ : Ordering} → {_ _ _ _ : Bool} → Type where
  | A : @C5S0 gj aw wp e s w n → @C5S3B gj aw wp e s w n

-- 我们会坚守！
inductive C5S3A : {_ _ : Bool} → {_ : Ordering} → {_ _ _ _ : Bool} → Type where
  | A : @C5S0 gj aw wp e s w n → @C5S3A gj aw wp e s w n

-- 异乡旅人
inductive C5S3 : {_ _ : Bool} → {_ : Ordering} → {_ _ _ _ : Bool} → Type where
  | A : @C5S3A gj aw wp e s w n → @C5S3 gj aw wp e s w n
  | B : @C5S3B gj aw wp e s w n → @C5S3 gj aw wp e s w n
  | C : @C5S3C gj aw wp e s w n → @C5S3 gj aw wp e s w n

-- 平静随和
inductive C5S2C : {_ _ : Bool} → {_ : Ordering} → {_ _ _ _ : Bool} → Type where
  | A : @C5S0 gj aw wp e s w n → @C5S2C gj aw wp e s w n

-- 理性分析
inductive C5S2B : {_ _ : Bool} → {_ : Ordering} → {_ _ _ _ : Bool} → Type where
  | A : @C5S0 gj aw wp e s w n → @C5S2B gj aw wp e s w n

-- 严厉指责
inductive C5S2A : {_ _ : Bool} → {_ : Ordering} → {_ _ _ _ : Bool} → Type where
  | A : @C5S0 gj aw wp e s w n → @C5S2A gj aw wp e s w n

-- 年轻商贩
inductive C5S2 : {_ _ : Bool} → {_ : Ordering} → {_ _ _ _ : Bool} → Type where
  | A : @C5S2A gj aw wp e s w n → @C5S2 gj aw wp e s w n
  | B : @C5S2B gj aw wp e s w n → @C5S2 gj aw wp e s w n
  | C : @C5S2C gj aw wp e s w n → @C5S2 gj aw wp e s w n

-- 沉默不语
inductive C5S1C : {_ _ : Bool} → {_ : Ordering} → {_ _ _ _ : Bool} → Type where
  | A : @C5S0 gj false wp e s w n → @C5S1C gj aw wp e s w n

-- 指责老农
inductive C5S1B : {_ _ : Bool} → {_ : Ordering} → {_ _ _ _ : Bool} → Type where
  | A : @C5S0 gj false wp e s w n → @C5S1B gj aw wp e s w n

-- 安慰一下
inductive C5S1A : {_ _ : Bool} → {_ : Ordering} → {_ _ _ _ : Bool} → Type where
  | A : @C5S0 gj true wp e s w n → @C5S1A gj aw wp e s w n

-- 老农投降求生
inductive C5S1 : {_ _ : Bool} → {_ : Ordering} → {_ _ _ _ : Bool} → Type where
  | A : @C5S1A gj aw wp e s w n → @C5S1 gj aw wp e s w n
  | B : @C5S1B gj aw wp e s w n → @C5S1 gj aw wp e s w n
  | C : @C5S1C gj aw wp e s w n → @C5S1 gj aw wp e s w n

-- 进入集市
inductive C5S0 : {_ _ : Bool} → {_ : Ordering} →
    Bool → Bool → Bool → Bool → Type where
  | A0 : @C5S1 gj aw wp false true true true → @C5S0 gj aw wp true true true true
  | B0 : @C5S1 gj aw wp true false true true → @C5S0 gj aw wp true true true true
  | C0 : @C5S1 gj aw wp true true false true → @C5S0 gj aw wp true true true true
  | D : @C5S1 gj aw wp true true true false → @C5S0 gj aw wp true true true true
  | A1 : @C5S2 gj aw wp false true true false → @C5S0 gj aw wp true true true false
  | B1 : @C5S2 gj aw wp true false true false → @C5S0 gj aw wp true true true false
  | C1 : @C5S2 gj aw wp true true false false → @C5S0 gj aw wp true true true false
  | A2 : @C5S2 gj aw wp false true false true → @C5S0 gj aw wp true true false true
  | B2 : @C5S2 gj aw wp true false false true → @C5S0 gj aw wp true true false true
  | C2 : @C5S2 gj aw wp true true false false → @C5S0 gj aw wp true true false true
  | A3 : @C5S2 gj aw wp false false true true → @C5S0 gj aw wp true false true true
  | B3 : @C5S2 gj aw wp true false false true → @C5S0 gj aw wp true false true true
  | C3 : @C5S2 gj aw wp true false true false → @C5S0 gj aw wp true false true true
  | A4 : @C5S2 gj aw wp false false true true → @C5S0 gj aw wp false true true true
  | B4 : @C5S2 gj aw wp false true false true → @C5S0 gj aw wp false true true true
  | C4 : @C5S2 gj aw wp false true true false → @C5S0 gj aw wp false true true true
  | A5 : @C5S3 gj aw wp false true false false → @C5S0 gj aw wp true true false false
  | B5 : @C5S3 gj aw wp true false false false → @C5S0 gj aw wp true true false false
  | A6 : @C5S3 gj aw wp false false true false → @C5S0 gj aw wp true false true false
  | B6 : @C5S3 gj aw wp true false false false → @C5S0 gj aw wp true false true false
  | A7 : @C5S3 gj aw wp false false true false → @C5S0 gj aw wp false true true false
  | B7 : @C5S3 gj aw wp false true false false → @C5S0 gj aw wp false true true false
  | A8 : @C5S3 gj aw wp false false false true → @C5S0 gj aw wp true false false true
  | B8 : @C5S3 gj aw wp true false false false → @C5S0 gj aw wp true false false true
  | A9 : @C5S3 gj aw wp false false false true → @C5S0 gj aw wp false true false true
  | B9 : @C5S3 gj aw wp false true false false → @C5S0 gj aw wp false true false true
  | A10 : @C5S3 gj aw wp false false false true → @C5S0 gj aw wp false false true true
  | B10 : @C5S3 gj aw wp false false true false → @C5S0 gj aw wp false false true true
  | A11 : @C5S0 gj aw wp false false false false → @C5S0 gj aw wp true false false false
  | A12 : @C5S0 gj aw wp false false false false → @C5S0 gj aw wp false true false false
  | A13 : @C5S0 gj aw wp false false false false → @C5S0 gj aw wp false false true false
  | A14 : @C5S0 gj aw wp false false false false → @C5S0 gj aw wp false false false true
  | A15 : @C5S4 gj aw wp → @C5S0 gj aw wp false false false false

end
