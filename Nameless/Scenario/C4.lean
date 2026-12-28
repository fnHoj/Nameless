import Nameless.Scenario.C5

-- 不携带任何物品
inductive C4S3C {gj : Bool} where
  | A : @C5S0 gj false .lt true true true true → @C4S3C gj

-- 携带一卷《般若心经》
inductive C4S3B {gj : Bool} where
  | A : @C5S0 gj false .eq true true true true → @C4S3B gj

-- 携带一尊旧佛像
inductive C4S3A {gj : Bool} where
  | A : @C5S0 gj false .gt true true true true → @C4S3A gj

-- 请求明确指示
inductive C4S2C {gj : Bool} where
  | A : @C4S3A gj → @C4S2C gj
  | B : @C4S3B gj → @C4S2C gj
  | C : @C4S3C gj → @C4S2C gj

-- 流露担忧
inductive C4S2B {gj : Bool} where
  | A : @C4S3A gj → @C4S2B gj
  | B : @C4S3B gj → @C4S2B gj
  | C : @C4S3C gj → @C4S2B gj

-- 表达决心
inductive C4S2A {gj : Bool} where
  | A : @C4S3A gj → @C4S2A gj
  | B : @C4S3B gj → @C4S2A gj
  | C : @C4S3C gj → @C4S2A gj

-- 接受任务
inductive C4S2 {gj : Bool} where
  | A : @C4S2A gj →@C4S2 gj
  | B : @C4S2B gj →@C4S2 gj
  | C : @C4S2C gj →@C4S2 gj

-- 沉默不语
inductive C4S1C {gj : Bool} where
  | A : @C4S2 gj → @C4S1C gj

-- 安慰师父
inductive C4S1B {gj : Bool} where
  | A : @C4S2 gj → @C4S1B gj

-- 询问师父
inductive C4S1A {gj : Bool} where
  | A : @C4S2 gj → @C4S1A gj

-- 玄弘法师
inductive C4S1 {gj : Bool} where
  | A : @C4S1A gj → @C4S1 gj
  | B : @C4S1B gj → @C4S1 gj
  | C : @C4S1C gj → @C4S1 gj

-- 莫高窟开场
inductive C4S0 {gj : Bool} where
  | A : @C4S1 gj → @C4S0 gj
