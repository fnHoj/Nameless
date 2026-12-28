-- 最终幕：审判

-- 终局：最好
inductive C10Good : Type where
  | A : C10Good

-- 终局：中等-作为种子
inductive C10MidB : Type where
  | A : C10MidB

-- 终局：中等-共存亡（后半）
inductive C10MidA2 : Type where
  | A : C10MidA2

-- 终局：中等-共存亡（前半）
inductive C10MidA : Type where
  | A : C10MidA2 → C10MidA

-- 终局：中等（后半）
inductive C10Mid2 : Type where
  | A : C10MidA → C10Mid2
  | B : C10MidB → C10Mid2

-- 终局：中等（前半）
inductive C10Mid : Type where
  | A : C10Mid2 → C10Mid

-- 终局：最差-否认
inductive C10EndDeny : Type where
  | A : C10EndDeny

-- 终局：最差-承认
inductive C10EndConfess : Type where
  | A : C10EndConfess

-- 最后的挣扎（两种最坏情况汇聚）
inductive C10Struggle : Type where
  | A : C10EndConfess → C10Struggle
  | B : C10EndDeny → C10Struggle

-- 最差：极端现实主义（B-B-B）——后半
inductive C10BadReal2 : Type where
  | A : C10Struggle → C10BadReal2

-- 最差：极端现实主义（B-B-B）——前半
inductive C10BadReal : Type where
  | A : C10BadReal2 → C10BadReal

-- 最差：极端理想主义（A-A-A）——后半
inductive C10BadIdeal2 : Type where
  | A : C10Struggle → C10BadIdeal2

-- 最差：极端理想主义（A-A-A）——前半
inductive C10BadIdeal : Type where
  | A : C10BadIdeal2 → C10BadIdeal

-- 回看：文物贩子
inductive C10R3 : {_ _ : Bool} → Bool → Type where
  | A0 : C10Good → @C10R3 false false false
  | A1 : C10BadIdeal → @C10R3 true false true
  | A2 : C10BadReal → @C10R3 false true false
  | A3 : C10Mid → @C10R3 true aw false
  | A4 : C10Mid → @C10R3 false aw true
  | A5 : C10Mid → @C10R3 true true true

-- 回看：敦煌市集
inductive C10R2 {gj : Bool} (aw : Bool) {cf : Bool} : Type where
  | A : @C10R3 gj aw cf → @C10R2 gj aw cf

-- 回看：兵马俑
inductive C10R1 (gj : Bool) {aw cf : Bool} : Type where
  | A : @C10R2 gj aw cf → @C10R1 gj aw cf

-- 暴走丸登场
inductive C10R0 {gj aw cf : Bool} : Type where
  | A : @C10R1 gj aw cf → @C10R0 gj aw cf

-- 审判室：判官召唤暴走丸
inductive C10S4 {gj aw cf : Bool} : Type where
  | A : @C10R0 gj aw cf → @C10S4 gj aw cf

-- 审判室：为何不看帝王将相
inductive C10S3 {gj aw cf : Bool} : Type where
  | A : @C10S4 gj aw cf → @C10S3 gj aw cf

-- 审判室：为何穿越
inductive C10S2 {gj aw cf : Bool} : Type where
  | A : @C10S3 gj aw cf → @C10S2 gj aw cf

-- 审判室：评估与观察者
inductive C10S1 {gj aw cf : Bool} : Type where
  | A : @C10S2 gj aw cf → @C10S1 gj aw cf

-- 审判室：进入
inductive C10S0 {gj aw cf : Bool} : Type where
  | A : @C10S1 gj aw cf → @C10S0 gj aw cf
