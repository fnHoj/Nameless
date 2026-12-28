import Nameless.Scenario.C8

-- 大将军是否出兵相助（zb = true 表示出兵）
inductive C7S4 {gj : Bool} {aw : Bool} {wp : Bool} (zb : Bool) : Type where
  | A : @C8S0 gj aw wp zb → @C7S4 gj aw wp zb

-- 结局节点
inductive C7S3AA {gj : Bool} {aw : Bool} {wp : Bool} : Type where
  | A : @C7S4 gj aw wp false → @C7S3AA gj aw wp

inductive C7S3AB {gj : Bool} {aw : Bool} {wp : Bool} : Type where
  | A : @C7S4 gj aw wp false → @C7S3AB gj aw wp

inductive C7S3BA {gj : Bool} {aw : Bool} {wp : Bool} : Type where
  | A : @C7S4 gj aw wp true → @C7S3BA gj aw wp

inductive C7S3BB {gj : Bool} {aw : Bool} {wp : Bool} : Type where
  | A : @C7S4 gj aw wp false → @C7S3BB gj aw wp

inductive C7S3CA {gj : Bool} {aw : Bool} {wp : Bool} : Type where
  | A : @C7S4 gj aw wp false → @C7S3CA gj aw wp

inductive C7S3CB {gj : Bool} {aw : Bool} {wp : Bool} : Type where
  | A : @C7S4 gj aw wp true → @C7S3CB gj aw wp

-- 第二轮：情感路线
inductive C7S2C {gj : Bool} {aw : Bool} {wp : Bool} : Type where
  | A : @C7S3CA gj aw wp → @C7S2C gj aw wp
  | B : @C7S3CB gj aw wp → @C7S2C gj aw wp

-- 第二轮：现实路线
inductive C7S2B {gj : Bool} {aw : Bool} {wp : Bool} : Type where
  | A : @C7S3BA gj aw wp → @C7S2B gj aw wp
  | B : @C7S3BB gj aw wp → @C7S2B gj aw wp

-- 第二轮：大义路线
inductive C7S2A {gj : Bool} {aw : Bool} {wp : Bool} : Type where
  | A : @C7S3AA gj aw wp → @C7S2A gj aw wp
  | B : @C7S3AB gj aw wp → @C7S2A gj aw wp

-- 第一轮选择
inductive C7S1 {gj : Bool} {aw : Bool} {wp : Bool} : Type where
  | A : @C7S2A gj aw wp → @C7S1 gj aw wp
  | B : @C7S2B gj aw wp → @C7S1 gj aw wp
  | C : @C7S2C gj aw wp → @C7S1 gj aw wp

-- 大将军地宫
inductive C7S0 {gj : Bool} {aw : Bool} {wp : Bool} : Type where
  | A : @C7S1 gj aw wp → @C7S0 gj aw wp
