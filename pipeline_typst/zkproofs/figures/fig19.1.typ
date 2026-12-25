// =====================================================================
// 图 19.1 —— 实用 SNARK 设计方法分类图
// 原图：figures/fig19.1.png（1427×379）
// 层级：根 → 2 个二级分支 → 各子类 → 代表方案（共 5 层）。
// 说明：方框位置按原图像素量取，连接线为无箭头的正交总线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 1427
#let H = 379
#let k = kit(W, H, wcm: 16.0)
#let (P, rect, ln, txt) = (k.P, k.rect, k.ln, k.txt)

#set page(width: 16.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 7pt, lang: "zh", region: "cn")

#let bfill = rgb("#e7e9ff")
#let bline = rgb("#3f4fc4")
#let wire = rgb("#6f7fd0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let bs = st(bline, 1.2pt)
  let ws = st(wire, 0.9pt)
  // 所有节点框：(x0, y0, x1, y1, 文本)
  let nodes = (
    // 第 1 层
    (750, 8, 1020, 42, [实用 SNARK 设计方法]),
    // 第 2 层
    (318, 82, 710, 117, [多项式 IOP + 多项式承诺方案]),
    (1125, 85, 1418, 117, [线性 PCP + 配对密码学]),
    // 第 3 层
    (105, 160, 305, 195, [多项式 IOP 方法]),
    (652, 160, 910, 195, [多项式承诺方法]),
    (1252, 160, 1340, 195, [Groth16]),
    // 第 4 层
    (15, 235, 80, 270, [基于 IP]),
    (123, 235, 205, 270, [基于 MIP]),
    (216, 235, 458, 270, [常数轮多项式 IOP]),
    (477, 235, 567, 270, [基于 IOP]),
    (680, 235, 911, 270, [离散对数（透明）]),
    (913, 235, 1115, 270, [配对（非透明）]),
    // 第 5 层
    (8, 315, 99, 350, [GKR 协议]),
    (120, 315, 200, 350, [Clover]),
    (206, 315, 276, 350, [Spartan]),
    (278, 315, 350, 350, [Marlin]),
    (360, 315, 438, 350, [PLONK]),
    (446, 315, 502, 350, [FRI]),
    (510, 315, 658, 350, [Ligero/Brakedown]),
    (666, 315, 758, 350, [Hyax 承诺]),
    (770, 315, 876, 350, [Bulletproofs]),
    (885, 315, 965, 350, [Dory]),
    (983, 315, 1045, 350, [KZG]),
  )
  for (x0, y0, x1, y1, lab) in nodes {
    rect(x0, y0, x1, y1, fill: bfill, stroke: bs, radius: 5pt)
    txt((x0 + x1) / 2, (y0 + y1) / 2, lab, size: 5.2pt)
  }

  // ---------------- 正交连接线 ----------------
  // 根 → 第 2 层
  ln((885, 42), (885, 64), stroke: ws)
  ln((415, 64), (1300, 64), stroke: ws)
  ln((415, 64), (415, 82), stroke: ws)
  ln((1300, 64), (1300, 85), stroke: ws)
  // 第 2 层左 → 第 3 层两个分支
  ln((514, 117), (514, 140), stroke: ws)
  ln((205, 140), (781, 140), stroke: ws)
  ln((205, 140), (205, 160), stroke: ws)
  ln((781, 140), (781, 160), stroke: ws)
  // 第 2 层右 → Groth16
  ln((1296, 117), (1296, 160), stroke: ws)
  // Polynomial IOP approaches → 第 4 层
  ln((205, 195), (205, 214), stroke: ws)
  ln((47, 214), (337, 214), stroke: ws)
  ln((47, 214), (47, 235), stroke: ws)
  ln((164, 214), (164, 235), stroke: ws)
  ln((337, 214), (337, 235), stroke: ws)
  // Polynomial Commitment Approaches → 第 4 层
  ln((781, 195), (781, 214), stroke: ws)
  ln((522, 214), (1014, 214), stroke: ws)
  ln((522, 214), (522, 235), stroke: ws)
  ln((795, 214), (795, 235), stroke: ws)
  ln((1014, 214), (1014, 235), stroke: ws)
  // IP-based → GKR
  ln((47, 270), (47, 315), stroke: ws)
  // MIP-based → Clover/Spartan
  ln((164, 270), (164, 292), stroke: ws)
  ln((160, 292), (241, 292), stroke: ws)
  ln((160, 292), (160, 315), stroke: ws)
  ln((241, 292), (241, 315), stroke: ws)
  // Constant-round → Marlin/PLONK
  ln((337, 270), (337, 292), stroke: ws)
  ln((314, 292), (399, 292), stroke: ws)
  ln((314, 292), (314, 315), stroke: ws)
  ln((399, 292), (399, 315), stroke: ws)
  // IOP-based → FRI/Ligero
  ln((522, 270), (522, 292), stroke: ws)
  ln((474, 292), (584, 292), stroke: ws)
  ln((474, 292), (474, 315), stroke: ws)
  ln((584, 292), (584, 315), stroke: ws)
  // Discrete-log-based → Hyax/Bulletproofs/Dory
  ln((795, 270), (795, 292), stroke: ws)
  ln((714, 292), (925, 292), stroke: ws)
  ln((714, 292), (714, 315), stroke: ws)
  ln((823, 292), (823, 315), stroke: ws)
  ln((925, 292), (925, 315), stroke: ws)
  // Pairing-based → KZG
  ln((1014, 270), (1014, 315), stroke: ws)
})
