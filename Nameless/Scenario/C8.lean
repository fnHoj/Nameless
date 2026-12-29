import Nameless.Scenario.C9

-- 归案
inductive C8S1A {gj aw wp zb : Bool} : Type where
  | A : @C9S0 gj aw wp zb true → @C8S1A gj aw wp zb

-- 放走
inductive C8S1B {gj aw wp zb : Bool} : Type where
  | A : @C9S0 gj aw wp zb false → @C8S1B gj aw wp zb

-- 质问窃贼
inductive C8S1Q {gj aw wp zb : Bool} : Type where
  | A : @C8S1A gj aw wp zb → @C8S1Q gj aw wp zb
  | B : @C8S1B gj aw wp zb → @C8S1Q gj aw wp zb

-- 发现窃贼
inductive C8S1 {gj aw wp zb : Bool} : Type where
  | A : @C8S1Q gj aw wp zb → @C8S1 gj aw wp zb

-- 归途
inductive C8S0 {gj aw wp zb : Bool} : Type where
  | A : @C8S1 gj aw wp zb → @C8S0 gj aw wp zb
