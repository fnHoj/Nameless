import Nameless.Scenario.C7

-- 地下迷宫
mutual

inductive C6M0 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M7 gj aw wp → @C6M0 gj aw wp

inductive C6M1 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M2 gj aw wp → @C6M1 gj aw wp

inductive C6M2 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M3 gj aw wp → @C6M2 gj aw wp
  | B : @C6M8 gj aw wp → @C6M2 gj aw wp
  | C : @C6M1 gj aw wp → @C6M2 gj aw wp

inductive C6M3 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M10 gj aw wp → @C6M3 gj aw wp
  | B : @C6M2 gj aw wp → @C6M3 gj aw wp

inductive C6M4 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M5 gj aw wp → @C6M4 gj aw wp
  | B : @C6M20 gj aw wp → @C6M4 gj aw wp

inductive C6M5 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M6 gj aw wp → @C6M5 gj aw wp
  | B : @C6M11 gj aw wp → @C6M5 gj aw wp
  | C : @C6M4 gj aw wp → @C6M5 gj aw wp

inductive C6M6 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M13 gj aw wp → @C6M6 gj aw wp
  | B : @C6M5 gj aw wp → @C6M6 gj aw wp

inductive C6M7 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M8 gj aw wp → @C6M7 gj aw wp
  | B : @C6M0 gj aw wp → @C6M7 gj aw wp

inductive C6M8 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M7 gj aw wp → @C6M8 gj aw wp
  | B : @C6M2 gj aw wp → @C6M8 gj aw wp

inductive C6M9 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M10 gj aw wp → @C6M9 gj aw wp
  | B : @C6M35 gj aw wp → @C6M9 gj aw wp

inductive C6M10 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M9 gj aw wp → @C6M10 gj aw wp
  | B : @C6M3 gj aw wp → @C6M10 gj aw wp

inductive C6M11 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M12 gj aw wp → @C6M11 gj aw wp
  | B : @C6M5 gj aw wp → @C6M11 gj aw wp

inductive C6M12 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M22 gj aw wp → @C6M12 gj aw wp
  | B : @C6M11 gj aw wp → @C6M12 gj aw wp

inductive C6M13 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M6 gj aw wp → @C6M13 gj aw wp

inductive C6M14 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M15 gj aw wp → @C6M14 gj aw wp
  | B : @C6M38 gj aw wp → @C6M14 gj aw wp

inductive C6M15 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M24 gj aw wp → @C6M15 gj aw wp
  | B : @C6M14 gj aw wp → @C6M15 gj aw wp

inductive C6M16 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M17 gj aw wp → @C6M16 gj aw wp

inductive C6M17 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M18 gj aw wp → @C6M17 gj aw wp
  | B : @C6M25 gj aw wp → @C6M17 gj aw wp
  | C : @C6M16 gj aw wp → @C6M17 gj aw wp

inductive C6M18 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M17 gj aw wp → @C6M18 gj aw wp

inductive C6M19 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M20 gj aw wp → @C6M19 gj aw wp
  | B : @C6M36 gj aw wp → @C6M19 gj aw wp

inductive C6M20 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M21 gj aw wp → @C6M20 gj aw wp
  | B : @C6M19 gj aw wp → @C6M20 gj aw wp
  | C : @C6M4 gj aw wp → @C6M20 gj aw wp

inductive C6M21 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M20 gj aw wp → @C6M21 gj aw wp

inductive C6M22 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M23 gj aw wp → @C6M22 gj aw wp
  | B : @C6M12 gj aw wp → @C6M22 gj aw wp

inductive C6M23 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M31 gj aw wp → @C6M23 gj aw wp
  | B : @C6M22 gj aw wp → @C6M23 gj aw wp

inductive C6M24 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M25 gj aw wp → @C6M24 gj aw wp
  | B : @C6M15 gj aw wp → @C6M24 gj aw wp

inductive C6M25 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M33 gj aw wp → @C6M25 gj aw wp
  | B : @C6M24 gj aw wp → @C6M25 gj aw wp
  | C : @C6M17 gj aw wp → @C6M25 gj aw wp

inductive C6M26 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M27 gj aw wp → @C6M26 gj aw wp
  | B : @C6M47 gj aw wp → @C6M26 gj aw wp

inductive C6M27 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M34 gj aw wp → @C6M27 gj aw wp
  | B : @C6M26 gj aw wp → @C6M27 gj aw wp

inductive C6M28 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M29 gj aw wp → @C6M28 gj aw wp
  | B : @C6M42 gj aw wp → @C6M28 gj aw wp

inductive C6M29 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M51 gj aw wp → @C6M29 gj aw wp
  | B : @C6M28 gj aw wp → @C6M29 gj aw wp

inductive C6M30 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M31 gj aw wp → @C6M30 gj aw wp
  | B : @C6M43 gj aw wp → @C6M30 gj aw wp

inductive C6M31 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M37 gj aw wp → @C6M31 gj aw wp
  | B : @C6M30 gj aw wp → @C6M31 gj aw wp
  | C : @C6M23 gj aw wp → @C6M31 gj aw wp

inductive C6M32 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M33 gj aw wp → @C6M32 gj aw wp

inductive C6M33 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M40 gj aw wp → @C6M33 gj aw wp
  | B : @C6M32 gj aw wp → @C6M33 gj aw wp
  | C : @C6M25 gj aw wp → @C6M33 gj aw wp

inductive C6M34 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M35 gj aw wp → @C6M34 gj aw wp
  | B : @C6M27 gj aw wp → @C6M34 gj aw wp

inductive C6M35 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M34 gj aw wp → @C6M35 gj aw wp
  | B : @C6M9 gj aw wp → @C6M35 gj aw wp

inductive C6M36 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M19 gj aw wp → @C6M36 gj aw wp

inductive C6M37 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M31 gj aw wp → @C6M37 gj aw wp

inductive C6M38 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M39 gj aw wp → @C6M38 gj aw wp
  | B : @C6M53 gj aw wp → @C6M38 gj aw wp
  | C : @C6M14 gj aw wp → @C6M38 gj aw wp

inductive C6M39 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M46 gj aw wp → @C6M39 gj aw wp
  | B : @C6M38 gj aw wp → @C6M39 gj aw wp

inductive C6M40 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M33 gj aw wp → @C6M40 gj aw wp

inductive C6M41 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M42 gj aw wp → @C6M41 gj aw wp
  | B : @C6M48 gj aw wp → @C6M41 gj aw wp

inductive C6M42 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M41 gj aw wp → @C6M42 gj aw wp
  | B : @C6M28 gj aw wp → @C6M42 gj aw wp

inductive C6M43 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M44 gj aw wp → @C6M43 gj aw wp
  | B : @C6M52 gj aw wp → @C6M43 gj aw wp
  | C : @C6M30 gj aw wp → @C6M43 gj aw wp

inductive C6M44 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M57 gj aw wp → @C6M44 gj aw wp
  | B : @C6M43 gj aw wp → @C6M44 gj aw wp

inductive C6M45 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M54 gj aw wp → @C6M45 gj aw wp

inductive C6M46 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M47 gj aw wp → @C6M46 gj aw wp
  | B : @C6M39 gj aw wp → @C6M46 gj aw wp

inductive C6M47 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M46 gj aw wp → @C6M47 gj aw wp
  | B : @C6M26 gj aw wp → @C6M47 gj aw wp

inductive C6M48 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M49 gj aw wp → @C6M48 gj aw wp
  | B : @C6M41 gj aw wp → @C6M48 gj aw wp

inductive C6M49 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M55 gj aw wp → @C6M49 gj aw wp
  | B : @C6M48 gj aw wp → @C6M49 gj aw wp

inductive C6M50 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M51 gj aw wp → @C6M50 gj aw wp
  | B : @C6M56 gj aw wp → @C6M50 gj aw wp

inductive C6M51 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M50 gj aw wp → @C6M51 gj aw wp
  | B : @C6M29 gj aw wp → @C6M51 gj aw wp

inductive C6M52 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M43 gj aw wp → @C6M52 gj aw wp

inductive C6M53 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M54 gj aw wp → @C6M53 gj aw wp
  | B : @C6M38 gj aw wp → @C6M53 gj aw wp

inductive C6M54 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M55 gj aw wp → @C6M54 gj aw wp
  | B : @C6M53 gj aw wp → @C6M54 gj aw wp
  | C : @C6M45 gj aw wp → @C6M54 gj aw wp

inductive C6M55 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M54 gj aw wp → @C6M55 gj aw wp
  | B : @C6M49 gj aw wp → @C6M55 gj aw wp

inductive C6M56 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M57 gj aw wp → @C6M56 gj aw wp
  | B : @C6M50 gj aw wp → @C6M56 gj aw wp

inductive C6M57 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6M56 gj aw wp → @C6M57 gj aw wp
  | B : @C6M44 gj aw wp → @C6M57 gj aw wp
  | C : @C7S0 gj aw wp → @C6M57 gj aw wp

end

-- 迷宫入口
inductive C6S3 {gj : Bool} {aw : Bool} {wp : Bool} : Type where
  | A : @C6M0 gj aw wp → @C6S3 gj aw wp

-- 小将军反应：观察试探
inductive C6S2C {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6S3 gj aw wp → @C6S2C gj aw wp

-- 小将军反应：抬出法师
inductive C6S2B {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6S3 gj aw wp → @C6S2B gj aw wp

-- 小将军反应：恳请通报
inductive C6S2A {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6S3 gj aw wp → @C6S2A gj aw wp

-- 与小将军的对话
inductive C6S2 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6S2A gj aw wp → @C6S2 gj aw wp
  | B : @C6S2B gj aw wp → @C6S2 gj aw wp
  | C : @C6S2C gj aw wp → @C6S2 gj aw wp

-- 抵达将军府
inductive C6S1 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6S2 gj aw wp → @C6S1 gj aw wp

-- 前往将军府
inductive C6S0 {gj : Bool} {aw : Bool} {wp : Bool} where
  | A : @C6S1 gj aw wp → @C6S0 gj aw wp
