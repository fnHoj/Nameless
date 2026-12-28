import Nameless.Scenario.C3

inductive XWState where
  | first
  | second
  | good
  | bad

-- 放弃
inductive C2S8B where
  | A : @C3S0 .reject → C2S8B

-- 最后通牒
inductive C2S8A where
  | A : @C3S0 .forced → C2S8A

-- 继续保证
inductive C2S7 where
  | A : C2S8A → C2S7
  | B : C2S8B → C2S7

-- 利诱
inductive C2S3C where
  | A : C2S8A → C2S3C
  | B : C2S8B → C2S3C

-- 直接表明身份
inductive C2S3A where
  | A : C2S8A → C2S3A
  | B : C2S8B → C2S3A

-- 诉诸仁心（奚翁回答）
inductive C2S6A : Bool → Type where
  | A0 : @C3S0 .accept → C2S6A true
  | A1 : C2S8A → C2S6A false
  | B1 : C2S8B → C2S6A false

-- 诉诸仁心
inductive C2S6 : Bool → Type where
  | A : C2S6A xw → C2S6 xw

-- 奚翁第三轮（不好）
inductive C2S5B where
  | A : C2S6 false → C2S5B
  | B : C2S8A → C2S5B

-- 奚翁第三轮（好）
inductive C2S5A where
  | A : C2S6 true → C2S5A
  | B : C2S7 → C2S5A
  | C : C2S8A → C2S5A

mutual

-- 提及往事
inductive C2S4C : {_ : Bool} → Type where
  | A : @C2S0 tt true .good → @C2S4C tt

-- 技术保证
inductive C2S4B : {_ _ : Bool} → Type where
  | A : @C2S0 tt ep .bad → @C2S4B tt ep

-- 诚恳请求
inductive C2S4A : Bool → {_ : Bool} → Type where
  | A0 : @C2S0 true ep .good → @C2S4A true ep
  | A1 : @C2S0 false ep .bad → @C2S4A false ep

-- 奚翁第二轮
inductive C2S4 : {_ : Bool} → Bool → Type where
  | A : @C2S4A tt ep → @C2S4 tt ep
  | B : @C2S4B tt ep → @C2S4 tt ep
  | C : @C2S4C tt → @C2S4 tt true

-- 继续隐瞒
inductive C2S3BB : {_ _ : Bool} → Type where
  | A : @C2S0 tt ep .second → @C2S3BB tt ep

-- 坦诚相对
inductive C2S3BA : {_ _ : Bool} → Type where
  | A : @C2S0 tt ep .second → @C2S3BA tt ep

-- 谦逊求教
inductive C2S3B : {_ _ : Bool} → Type where
  | A : @C2S3BA tt ep → @C2S3B tt ep
  | B : @C2S3BB tt ep → @C2S3B tt ep

-- 奚翁首轮
inductive C2S3 : {_ _ : Bool} → Type where
  | A : C2S3A → C2S3
  | B : @C2S3B tt ep → @C2S3 tt ep
  | C : C2S3C → C2S3

-- 聆听故事
inductive C2S2C : {_ _ : Bool} → {_ : XWState} → Type where
  | A : @C2S0 tt ep xw → @C2S2C tt ep xw

-- 不再追问
inductive C2S2BB : {_ _ : Bool} → {_ : XWState} → Type where
  | A : @C2S0 tt ep xw → @C2S2BB tt ep xw

-- 追问阿房宫
inductive C2S2BA : {_ : Bool} → {_ : XWState} → Type where
  | A : @C2S0 tt true xw → @C2S2BA tt xw

-- 打听奚翁
inductive C2S2B : {_ _ : Bool} → {_ : XWState} → Type where
  | A : @C2S2BA tt xw → @C2S2B tt ep xw
  | B : @C2S2BB tt ep xw → @C2S2B tt ep xw

-- 否认目的
inductive C2S2AB : {_ _ : Bool} → {_ : XWState} → Type where
  | A : @C2S0 tt ep xw → @C2S2AB tt ep xw

-- 承认目的
inductive C2S2AA : {_ _ : Bool} → {_ : XWState} → Type where
  | A : @C2S0 tt ep xw → @C2S2AA tt ep xw

-- 搭话请教
inductive C2S2A : {_ _ : Bool} → {_ : XWState} → Type where
  | A : @C2S2AA tt ep xw → @C2S2A tt ep xw
  | B : @C2S2AB tt ep xw → @C2S2A tt ep xw

-- 邹衍对话
inductive C2S2 : {_ _ : Bool} → {_ : XWState} → Type where
  | A : @C2S2A tt ep xw → @C2S2 tt ep xw
  | B : @C2S2B tt ep xw → @C2S2 tt ep xw
  | C : @C2S2C tt ep xw → @C2S2 tt ep xw

-- 离开
inductive C2S1C : {_ _ : Bool} → {_ : XWState} → Type where
  | A : @C2S0 tt ep xw → @C2S1C tt ep xw

-- 询问陶土
inductive C2S1B : {_ : Bool} → {_ : XWState} → Type where
  | A : @C2S0 true ep xw → @C2S1B ep xw

-- 隐瞒目的
inductive C2S1AB : {_ _ : Bool} → {_ : XWState} → Type where
  | A : @C2S0 tt ep xw → @C2S1AB tt ep xw

-- 如实相告
inductive C2S1AA : {_ _ : Bool} → {_ : XWState} → Type where
  | A : @C2S0 tt ep xw → @C2S1AA tt ep xw

-- 打听工匠
inductive C2S1A : {_ _ : Bool} → {_ : XWState} → Type where
  | A : @C2S1AA tt ep xw → @C2S1A tt ep xw
  | B : @C2S1AB tt ep xw → @C2S1A tt ep xw

-- 稷对话
inductive C2S1 : {_ _ : Bool} → {_ : XWState} → Type where
  | A : @C2S1A tt ep xw → @C2S1 tt ep xw
  | B : @C2S1B tt xw → @C2S1 tt ep xw
  | C : @C2S1C tt ep xw → @C2S1 tt ep xw

-- 集市
inductive C2S0 : {_ _ : Bool} → {_ : XWState} → Type where
  | A : @C2S1 tt ep xw → @C2S0 tt ep xw
  | B : @C2S2 tt ep xw → @C2S0 tt ep xw
  | C0 : @C2S3 tt ep → @C2S0 tt ep .first
  | C1 : @C2S4 tt ep → @C2S0 tt ep .second
  | C2 : C2S5A → @C2S0 tt ep .good
  | C3 : C2S5B → @C2S0 tt ep .bad

end
