import Nameless.Scenario.C10

-- 第五幕：莫高窟大殿

-- 结局（迁徙）：zb=是否有军队支援，cf=是否因抓捕窃贼延误
inductive C9M {gj aw : Bool} : (zb cf : Bool) → Type where
  | A : @C10S0 gj aw cf → @C9M gj aw zb cf

-- 结局（封存）：zb=大将军是否出兵（牵制敌军），cf=是否因抓捕窃贼延误（时间不足）
inductive C9K {gj aw : Bool} : (zb cf : Bool) → Type where
  | A : @C10S0 gj aw cf → @C9K gj aw zb cf

-- 结局（抗争）：wp=是否曾给予列娜塔物品（false表示关系破裂/叛变）；cf 不影响此场景
inductive C9R {gj aw : Bool} {cf : Bool} : (wp : Bool) → Type where
  | A : @C10S0 gj aw cf → @C9R gj aw cf wp

-- 选择：东行
inductive C9S1A {gj aw zb cf : Bool} : Type where
  | A : @C9M gj aw zb cf → @C9S1A gj aw zb cf

-- 选择：封存
inductive C9S1B {gj aw zb cf : Bool} : Type where
  | A : @C9K gj aw zb cf → @C9S1B gj aw zb cf

-- 选择：抗争
inductive C9S1C {gj aw wp : Bool} {cf : Bool} : Type where
  | A : @C9R gj aw cf wp → @C9S1C gj aw wp cf

-- 大殿抉择
inductive C9S0 {gj aw wp zb : Bool} {cf : Bool} : Type where
  | A : @C9S1A gj aw zb cf → @C9S0 gj aw wp zb cf
  | B : @C9S1B gj aw zb cf → @C9S0 gj aw wp zb cf
  | C : @C9S1C gj aw wp cf → @C9S0 gj aw wp zb cf
