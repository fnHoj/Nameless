import Nameless.Scenario.C2

mutual

-- 官方辞令
inductive C1S5C : {_ : Bool} → Type where
  | A : @C1S2 ls → @C1S5C ls

-- 诉苦求助
inductive C1S5B : {_ : Bool} → Type where
  | A : @C1S2 ls → @C1S5B ls

-- 展现信心
inductive C1S5A : {_ : Bool} → Type where
  | A : @C1S2 ls → @C1S5A ls

-- 张庶长对话
inductive C1S5 : {_ : Bool} → Type where
  | A : @C1S5A ls → @C1S5 ls
  | B : @C1S5B ls → @C1S5 ls
  | C : @C1S5C ls → @C1S5 ls

-- 无视离开
inductive C1S4C : {_ : Bool} → Type where
  | A : @C1S2 ls → @C1S4C ls

-- 强硬反击
inductive C1S4B : {_ : Bool} → Type where
  | A : @C1S2 ls → @C1S4B ls

-- 谦逊回应
inductive C1S4A : {_ : Bool} → Type where
  | A : @C1S2 ls → @C1S4A ls

-- 赵斛对话
inductive C1S4 : {_ : Bool} → Type where
  | A : @C1S4A ls → @C1S4 ls
  | B : @C1S4B ls → @C1S4 ls
  | C : @C1S4C ls → @C1S4 ls

-- 李斯提及赵斛或张庶长
inductive C1S3 : Bool → Type where
  | A0 : @C1S2 true → C1S3 false
  | A1 : @C1S2 false → C1S3 true

-- 广场
inductive C1S2 : {_ : Bool} → Type where
  | A : @C2S0 false false .first → @C1S2 ls
  | B : C1S3 ls → @C1S2 ls
  | C : @C1S4 ls → @C1S2 ls
  | D : @C1S5 ls → @C1S2 ls

end

-- 表达压力
inductive C1S1C where
  | A : @C1S2 false → C1S1C

-- 请教策略
inductive C1S1B where
  | A : @C1S2 false → C1S1B

-- 表态保证
inductive C1S1A where
  | A : @C1S2 false → C1S1A

-- 广场李斯对话
inductive C1S0 where
  | A : C1S1A → C1S0
  | B : C1S1B → C1S0
  | C : C1S1C → C1S0
