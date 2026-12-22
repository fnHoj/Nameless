-- 迷宫入口（第三幕第一部分结束，止于地下迷宫前）
inductive C4S36 {gj : Bool} {aw : Bool} {wp : Ordering} : Type where

-- 小将军反应：观察试探
inductive C4S35 {gj : Bool} {aw : Bool} {wp : Ordering} where
  | A : @C4S36 gj aw wp → @C4S35 gj aw wp

-- 小将军反应：抬出法师
inductive C4S34 {gj : Bool} {aw : Bool} {wp : Ordering} where
  | A : @C4S36 gj aw wp → @C4S34 gj aw wp

-- 小将军反应：恳请通报
inductive C4S33 {gj : Bool} {aw : Bool} {wp : Ordering} where
  | A : @C4S36 gj aw wp → @C4S33 gj aw wp

-- 与小将军的对话
inductive C4S32 {gj : Bool} {aw : Bool} {wp : Ordering} where
  | A : @C4S33 gj aw wp → @C4S32 gj aw wp
  | B : @C4S34 gj aw wp → @C4S32 gj aw wp
  | C : @C4S35 gj aw wp → @C4S32 gj aw wp

-- 抵达将军府
inductive C4S31 {gj : Bool} {aw : Bool} {wp : Ordering} where
  | A : @C4S32 gj aw wp → @C4S31 gj aw wp

-- 前往将军府
inductive C4S30 {gj : Bool} {aw : Bool} {wp : Ordering} where
  | A : @C4S31 gj aw wp → @C4S30 gj aw wp

-- 列娜塔：无物品
inductive C4S29 {gj : Bool} {aw : Bool} where
  | A : @C4S30 gj aw .lt → @C4S29 gj aw

-- 列娜塔：《般若心经》
inductive C4S28 {gj : Bool} {aw : Bool} where
  | A : @C4S30 gj aw .eq → @C4S28 gj aw

-- 列娜塔：旧佛像
inductive C4S27 {gj : Bool} {aw : Bool} where
  | A : @C4S30 gj aw .gt → @C4S27 gj aw

-- 列娜塔
inductive C4S26 {gj aw : Bool} : Ordering → Type where
  | A : @C4S27 gj aw → @C4S26 gj aw .gt
  | B : @C4S28 gj aw → @C4S26 gj aw .eq
  | C : @C4S29 gj aw → @C4S26 gj aw .lt

mutual

-- 你会舍生护经吗？
inductive C4S24 : {_ _ : Bool} → {_ : Ordering} → {_ _ _ _ : Bool} → Type where
  | A : @C4S12 gj aw wp e s w n → @C4S24 gj aw wp e s w n

-- 只能尽力而为
inductive C4S23 : {_ _ : Bool} → {_ : Ordering} → {_ _ _ _ : Bool} → Type where
  | A : @C4S12 gj aw wp e s w n → @C4S23 gj aw wp e s w n

-- 我们会坚守！
inductive C4S22 : {_ _ : Bool} → {_ : Ordering} → {_ _ _ _ : Bool} → Type where
  | A : @C4S12 gj aw wp e s w n → @C4S22 gj aw wp e s w n

-- 异乡旅人
inductive C4S21 : {_ _ : Bool} → {_ : Ordering} → {_ _ _ _ : Bool} → Type where
  | A : @C4S22 gj aw wp e s w n → @C4S21 gj aw wp e s w n
  | B : @C4S23 gj aw wp e s w n → @C4S21 gj aw wp e s w n
  | C : @C4S24 gj aw wp e s w n → @C4S21 gj aw wp e s w n

-- 平静随和
inductive C4S20 : {_ _ : Bool} → {_ : Ordering} → {_ _ _ _ : Bool} → Type where
  | A : @C4S12 gj aw wp e s w n → @C4S20 gj aw wp e s w n

-- 理性分析
inductive C4S19 : {_ _ : Bool} → {_ : Ordering} → {_ _ _ _ : Bool} → Type where
  | A : @C4S12 gj aw wp e s w n → @C4S19 gj aw wp e s w n

-- 严厉指责
inductive C4S18 : {_ _ : Bool} → {_ : Ordering} → {_ _ _ _ : Bool} → Type where
  | A : @C4S12 gj aw wp e s w n → @C4S18 gj aw wp e s w n

-- 年轻商贩
inductive C4S17 : {_ _ : Bool} → {_ : Ordering} → {_ _ _ _ : Bool} → Type where
  | A : @C4S18 gj aw wp e s w n → @C4S17 gj aw wp e s w n
  | B : @C4S19 gj aw wp e s w n → @C4S17 gj aw wp e s w n
  | C : @C4S20 gj aw wp e s w n → @C4S17 gj aw wp e s w n

-- 沉默不语
inductive C4S16 : {_ _ : Bool} → {_ : Ordering} → {_ _ _ _ : Bool} → Type where
  | A : @C4S12 gj false wp e s w n → @C4S16 gj aw wp e s w n

-- 指责老农
inductive C4S15 : {_ _ : Bool} → {_ : Ordering} → {_ _ _ _ : Bool} → Type where
  | A : @C4S12 gj false wp e s w n → @C4S15 gj aw wp e s w n

-- 安慰一下
inductive C4S14 : {_ _ : Bool} → {_ : Ordering} → {_ _ _ _ : Bool} → Type where
  | A : @C4S12 gj true wp e s w n → @C4S14 gj aw wp e s w n

-- 老农投降求生
inductive C4S13 : {_ _ : Bool} → {_ : Ordering} → {_ _ _ _ : Bool} → Type where
  | A : @C4S14 gj aw wp e s w n → @C4S13 gj aw wp e s w n
  | B : @C4S15 gj aw wp e s w n → @C4S13 gj aw wp e s w n
  | C : @C4S16 gj aw wp e s w n → @C4S13 gj aw wp e s w n

-- 进入集市
inductive C4S12 : {_ _ : Bool} → {_ : Ordering} →
    Bool → Bool → Bool → Bool → Type where
  | A0 : @C4S13 gj aw wp false true true true → @C4S12 gj aw wp true true true true
  | B0 : @C4S13 gj aw wp true false true true → @C4S12 gj aw wp true true true true
  | C0 : @C4S13 gj aw wp true true false true → @C4S12 gj aw wp true true true true
  | D : @C4S13 gj aw wp true true true false → @C4S12 gj aw wp true true true true
  | A1 : @C4S17 gj aw wp false true true false → @C4S12 gj aw wp true true true false
  | B1 : @C4S17 gj aw wp true false true false → @C4S12 gj aw wp true true true false
  | C1 : @C4S17 gj aw wp true true false false → @C4S12 gj aw wp true true true false
  | A2 : @C4S17 gj aw wp false true false true → @C4S12 gj aw wp true true false true
  | B2 : @C4S17 gj aw wp true false false true → @C4S12 gj aw wp true true false true
  | C2 : @C4S17 gj aw wp true true false false → @C4S12 gj aw wp true true false true
  | A3 : @C4S17 gj aw wp false false true true → @C4S12 gj aw wp true false true true
  | B3 : @C4S17 gj aw wp true false false true → @C4S12 gj aw wp true false true true
  | C3 : @C4S17 gj aw wp true false true false → @C4S12 gj aw wp true false true true
  | A4 : @C4S17 gj aw wp false false true true → @C4S12 gj aw wp false true true true
  | B4 : @C4S17 gj aw wp false true false true → @C4S12 gj aw wp false true true true
  | C4 : @C4S17 gj aw wp false true true false → @C4S12 gj aw wp false true true true
  | A5 : @C4S21 gj aw wp false true false false → @C4S12 gj aw wp true true false false
  | B5 : @C4S21 gj aw wp true false false false → @C4S12 gj aw wp true true false false
  | A6 : @C4S21 gj aw wp false false true false → @C4S12 gj aw wp true false true false
  | B6 : @C4S21 gj aw wp true false false false → @C4S12 gj aw wp true false true false
  | A7 : @C4S21 gj aw wp false false true false → @C4S12 gj aw wp false true true false
  | B7 : @C4S21 gj aw wp false true false false → @C4S12 gj aw wp false true true false
  | A8 : @C4S21 gj aw wp false false false true → @C4S12 gj aw wp true false false true
  | B8 : @C4S21 gj aw wp true false false false → @C4S12 gj aw wp true false false true
  | A9 : @C4S21 gj aw wp false false false true → @C4S12 gj aw wp false true false true
  | B9 : @C4S21 gj aw wp false true false false → @C4S12 gj aw wp false true false true
  | A10 : @C4S21 gj aw wp false false false true → @C4S12 gj aw wp false false true true
  | B10 : @C4S21 gj aw wp false false true false → @C4S12 gj aw wp false false true true
  | A11 : @C4S12 gj aw wp false false false false → @C4S12 gj aw wp true false false false
  | A12 : @C4S12 gj aw wp false false false false → @C4S12 gj aw wp false true false false
  | A13 : @C4S12 gj aw wp false false false false → @C4S12 gj aw wp false false true false
  | A14 : @C4S12 gj aw wp false false false false → @C4S12 gj aw wp false false false true
  | A15 : @C4S26 gj aw wp → @C4S12 gj aw wp false false false false

end

-- 不携带任何物品
inductive C4S11 {gj : Bool} where
  | A : @C4S12 gj false .lt true true true true → @C4S11 gj

-- 携带一卷《般若心经》
inductive C4S10 {gj : Bool} where
  | A : @C4S12 gj false .eq true true true true → @C4S10 gj

-- 携带一尊旧佛像
inductive C4S9 {gj : Bool} where
  | A : @C4S12 gj false .gt true true true true → @C4S9 gj

-- 请求明确指示
inductive C4S8 {gj : Bool} where
  | A : @C4S9 gj → @C4S8 gj
  | B : @C4S10 gj → @C4S8 gj
  | C : @C4S11 gj → @C4S8 gj

-- 流露担忧
inductive C4S7 {gj : Bool} where
  | A : @C4S9 gj → @C4S7 gj
  | B : @C4S10 gj → @C4S7 gj
  | C : @C4S11 gj → @C4S7 gj

-- 表达决心
inductive C4S6 {gj : Bool} where
  | A : @C4S9 gj → @C4S6 gj
  | B : @C4S10 gj → @C4S6 gj
  | C : @C4S11 gj → @C4S6 gj

-- 接受任务
inductive C4S5 {gj : Bool} where
  | A : @C4S6 gj →@C4S5 gj
  | B : @C4S7 gj →@C4S5 gj
  | C : @C4S8 gj →@C4S5 gj

-- 沉默不语
inductive C4S4 {gj : Bool} where
  | A : @C4S5 gj → @C4S4 gj

-- 安慰师父
inductive C4S3 {gj : Bool} where
  | A : @C4S5 gj → @C4S3 gj

-- 询问师父
inductive C4S2 {gj : Bool} where
  | A : @C4S5 gj → @C4S2 gj

-- 玄弘法师
inductive C4S1 {gj : Bool} where
  | A : @C4S2 gj → @C4S1 gj
  | B : @C4S3 gj → @C4S1 gj
  | C : @C4S4 gj → @C4S1 gj

-- 莫高窟开场
inductive C4S0 {gj : Bool} where
  | A : @C4S1 gj → @C4S0 gj
