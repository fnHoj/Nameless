import Nameless.Scenario.C4

inductive XWResult where
  | forced
  | reject
  | accept

-- 失败结局
inductive C3S7C : {_ : Bool} → Type where
  | A : @C4S0 gj → @C3S7C gj

-- 失败结局：受罚
inductive C3S6C : {_ : Bool} → Type where
  | A : @C3S7C gj → @C3S6C gj

-- 失败结局：批斗
inductive C3S5C : {_ : Bool} → Type where
  | A : @C3S6C gj → @C3S5C gj

-- 失败结局：咸阳宫大殿
inductive C3S4C : {_ : Bool} → Type where
  | A : @C3S5C gj → @C3S4C gj

-- 苟安结局
inductive C3S7B : {_ : Bool} → Type where
  | A : @C4S0 gj → @C3S7B gj

-- 苟安结局：贬官
inductive C3S6B : {_ : Bool} → Type where
  | A : @C3S7B gj → @C3S6B gj

-- 苟安结局：功过争执
inductive C3S5B : {_ : Bool} → Type where
  | A : @C3S6B gj → @C3S5B gj

-- 苟安结局：咸阳宫大殿
inductive C3S4B : {_ : Bool} → Type where
  | A : @C3S5B gj → @C3S4B gj

-- 史实结局
inductive C3S7A : {_ : Bool} → Type where
  | A : @C4S0 gj → @C3S7A gj

-- 史实结局：全面工程
inductive C3S6A : {_ : Bool} → Type where
  | A : @C3S7A gj → @C3S6A gj

-- 史实结局：人殉废除
inductive C3S5A : {_ : Bool} → Type where
  | A : @C3S6A gj → @C3S5A gj

-- 史实结局：咸阳宫大殿
inductive C3S4A : {_ : Bool} → Type where
  | A : @C3S5A gj → @C3S4A gj

-- 全面否定（没有工匠）
inductive C3S3H : {_ : Bool} → Type where
  | A : @C3S4C gj → @C3S3H gj

-- 全面否定（工匠不满）
inductive C3S3G : {_ : Bool} → Type where
  | A : @C3S4C gj → @C3S3G gj

-- 全面否定
inductive C3S3F : {_ : Bool} → Type where
  | A : @C3S4C gj → @C3S3F gj

-- 工匠不满
inductive C3S3E : {_ : Bool} → Type where
  | A : @C3S4B gj → @C3S3E gj

-- 粗制滥造
inductive C3S3D : {_ : Bool} → Type where
  | A : @C3S4B gj → @C3S3D gj

-- 工人暴乱
inductive C3S3C : {_ : Bool} → Type where
  | A : @C3S4B gj → @C3S3C gj

-- 完美
inductive C3S3B : {_ : Bool} → Type where
  | A : @C3S4A gj → @C3S3B gj

-- 耗费财力
inductive C3S3A : {_ : Bool} → Type where
  | A : @C3S4B gj → @C3S3A gj

inductive C3S2 : {_ : XWResult} → {_ : Ordering} → Ordering → Type where
  | A0 : @C3S3A true → @C3S2 .accept .gt .gt
  | A1 : @C3S3B false → @C3S2 .accept .gt .eq
  | A2 : @C3S3C false → @C3S2 .accept .gt .lt
  | A3 : @C3S3B false → @C3S2 .accept .eq .gt
  | A4 : @C3S3B false → @C3S2 .accept .eq .eq
  | A5 : @C3S3C false → @C3S2 .accept .eq .lt
  | A6 : @C3S3D false → @C3S2 .accept .lt .gt
  | A7 : @C3S3D false → @C3S2 .accept .lt .eq
  | A8 : @C3S3F false → @C3S2 .accept .lt .lt
  | A9 : @C3S3A true → @C3S2 .forced .gt .gt
  | A10 : @C3S3B false → @C3S2 .forced .gt .eq
  | A11 : @C3S3C false → @C3S2 .forced .gt .lt
  | A12 : @C3S3B false → @C3S2 .forced .eq .gt
  | A13 : @C3S3E false → @C3S2 .forced .eq .eq
  | A14 : @C3S3F false → @C3S2 .forced .eq .lt
  | A15 : @C3S3D false → @C3S2 .forced .lt .gt
  | A16 : @C3S3G false → @C3S2 .forced .lt .eq
  | A17 : @C3S3G false → @C3S2 .forced .lt .lt
  | A18 : @C3S3H true → @C3S2 .reject .gt .gt
  | A19 : @C3S3H false → @C3S2 .reject .gt .eq
  | A20 : @C3S3H false → @C3S2 .reject .gt .lt
  | A21 : @C3S3H false → @C3S2 .reject .eq .gt
  | A22 : @C3S3H false → @C3S2 .reject .eq .eq
  | A23 : @C3S3H false → @C3S2 .reject .eq .lt
  | A24 : @C3S3H false → @C3S2 .reject .lt .gt
  | A25 : @C3S3H false → @C3S2 .reject .lt .eq
  | A26 : @C3S3H false → @C3S2 .reject .lt .lt

inductive C3S1 : XWResult → {_ : Ordering} → Type where
  | A : @C3S2 xw tt .gt → @C3S1 xw tt
  | B : @C3S2 xw tt .eq → @C3S1 xw tt
  | C : @C3S2 xw tt .lt → @C3S1 xw tt

inductive C3S0 : XWResult → Type where
  | A : @C3S1 xw .gt → C3S0 xw
  | B : @C3S1 xw .eq → C3S0 xw
  | C : @C3S1 xw .lt → C3S0 xw
