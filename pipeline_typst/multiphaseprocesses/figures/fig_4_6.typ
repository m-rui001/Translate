// =====================================================================
// 图 4.6 —— 聚合物负载配体催化烯烃加氢
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_6.png（672×320 px）
//
// 有机分子骨架全部由 typed-smiles（SMILES → 骨架式）绘制：
//   1-辛烯  CH2=CH-(CH2)5-CH3                 SMILES: C=CCCCCCC
//   正辛烷  CH3-(CH2)6-CH3                    SMILES: CCCCCCCC
//   配体单元 1（重复 3 次）：苯乙烯主链 –CH(CONH-CH2-CH2-PPh2)–CH2–
//         模型分子 CH3-CH(CONH-CH2-CH2-PPh2)-CH3
//                                 SMILES: CC(C(=O)NCCP(c1ccccc1)c1ccccc1)C
//   配体单元 2（重复 2 次）：–CH(CONH2)–CH2–
//         模型分子 CH3-CH(CONH2)-CH3       SMILES: CC(C(N)=O)C
//   配体单元 3（重复 50 次）：–CH(CONH-iPr)–CH2–
//         模型分子 CH3-CH(CONHCH(CH3)2)-CH3 SMILES: CC(C(=O)NC(C)C)C
//   聚合物方括号与重复次数 3/2/50 用 CeTZ 标注，箭头、条件文字同样用 CeTZ。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

#let W = 14
#let u = W / 672
#set page(width: W * 1cm, height: 320 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5.01pt, lang: "en")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#000000")
#let bond = stroke(paint: ink, thickness: 1.25pt)
#let t-main(body) = text(size: 6.01pt, fill: ink, body)
#let t-label(body) = text(weight: "bold", size: 6.76pt, fill: ink, body)
#let t-atom(body) = text(size: 7.52pt, fill: ink, body)

// 用 CeTZ group scale 缩放 typed-smiles 分子（键长 cm ≈ 缩放系数）
#let mol(smi, x, y, s, mirror: none, fs: 9pt) = draw.group({
  draw.scale(s, origin: P(x, y))
  smiles-cetz(smi, origin: P(x, y), color: false, mirror: mirror, font-size: fs, bond-stroke: 2.2pt)
})
// 折线（像素坐标）
#let chain(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: bond)

#context canvas({
  // 白色底板
  draw.rect(P(0, 0), P(672, 320), fill: white, stroke: none)

  // ---------------------------------------------------------------
  // 1. 上方反应式：1-辛烯 → 正辛烷
  // ---------------------------------------------------------------
  // 1-辛烯（SMILES: C=CCCCCCC）
  mol("C=CCCCCCC", 148, 73, 0.90, fs: 11pt, mirror: "horizontal")

  // 反应箭头
  draw.line(P(307, 70), P(380, 70), stroke: bond)
  chain(((368, 63), (380, 70), (368, 77)))

  // 箭头上方条件：H2 / [Rh/L]
  draw.content(P(332, 22), anchor: "center", text(size: 6.51pt, fill: ink)[H#sub[2]])
  draw.content(P(332, 48), anchor: "center", t-main("[Rh/L]"))
  // 箭头下方：溶剂与条件
  draw.content(P(343, 98), anchor: "center", t-main[H#sub[2]O/EtOH/heptane])
  draw.content(P(339, 124), anchor: "center", t-main[T = 70°C, 4 runs])

  // 正辛烷（SMILES: CCCCCCCC）
  mol("CCCCCCCC", 533, 73, 0.94, fs: 11pt)

  // ---------------------------------------------------------------
  // 2. 下方：聚合物负载配体（Ligand）结构式
  //    主链为连续锯齿链，三个重复单元用方括号 + 下标 3/2/50 标注
  // ---------------------------------------------------------------
  draw.content(P(44, 212), anchor: "west", t-label[配体：])

  // 苯环（顶点上下朝向，三根交替内双键）
  let phenyl(cx, cy, r: 25) = {
    let vs = range(0, 6).map(i => {
      let a = (-90 + i * 60) * 1deg
      (cx + r * calc.cos(a), cy + r * calc.sin(a))
    })
    draw.line(..vs.map(((x, y)) => P(x, y)), close: true, stroke: bond)
    for i in (0, 2, 4) {
      let (xa, ya) = vs.at(i)
      let (xb, yb) = vs.at(calc.rem(i + 1, 6))
      draw.line(P(cx + (xa - cx) * 0.74, cy + (ya - cy) * 0.74),
        P(cx + (xb - cx) * 0.74, cy + (yb - cy) * 0.74), stroke: stroke(paint: ink, thickness: 0.9pt))
    }
  }

  // 主链（锯齿链）
  chain(((240, 164), (294, 177), (342, 164), (396, 177), (444, 165),
    (498, 177), (550, 165), (596, 177)))

  // 方括号：[ 或 ]
  let sym-brk(x, dir) = {
    let dx = 9 * dir
    chain(((x + dx, 140), (x, 140), (x, 188), (x + dx, 188)))
  }
  sym-brk(242, 1)
  sym-brk(330, -1)
  sym-brk(346, 1)
  sym-brk(463, -1)
  sym-brk(480, 1)
  sym-brk(580, -1)
  // 重复次数（下标 3 / 2 / 50）
  draw.content(P(338, 193), anchor: "center", text(size: 5.51pt, fill: ink)[3])
  draw.content(P(470, 193), anchor: "center", text(size: 5.51pt, fill: ink)[2])
  draw.content(P(592, 193), anchor: "center", text(size: 5.51pt, fill: ink)[50])

  // --- 单元 1 侧链：–CO–NH–CH2–CH2–PPh2（接在主链 (294,177) 处）---
  // C=O
  chain(((294, 177), (292, 202)))
  draw.content(P(316, 215), anchor: "center", t-atom[O])
  chain(((297, 203), (309, 210)))
  chain(((294, 207), (306, 214)))
  // C–N(H)
  chain(((292, 202), (280, 210)))
  draw.content(P(264, 213), anchor: "center", t-atom[HN])
  // N–CH2–CH2–P
  chain(((271, 222), (271, 235)))
  chain(((271, 235), (246, 257)))
  chain(((246, 257), (232, 248)))
  draw.content(P(223, 243), anchor: "center", t-atom[P])
  // P–两个苯环
  chain(((218, 237), (209, 219)))
  phenyl(187, 206)
  chain(((218, 249), (201, 258)))
  phenyl(187, 282)

  // --- 单元 2 侧链：–CONH2（接在主链 (396,177) 处）---
  chain(((396, 177), (396, 202)))
  draw.content(P(415, 215), anchor: "center", t-atom[O])
  chain(((400, 203), (412, 210)))
  chain(((397, 207), (409, 214)))
  chain(((396, 202), (382, 209)))
  draw.content(P(360, 216), anchor: "center", t-atom[H#sub[2]N])

  // --- 单元 3 侧链：–CONH–CH(CH3)2（接在主链 (498,177) 处）---
  chain(((498, 177), (498, 202)))
  draw.content(P(519, 215), anchor: "center", t-atom[O])
  chain(((502, 203), (514, 210)))
  chain(((499, 207), (511, 214)))
  chain(((498, 202), (484, 209)))
  draw.content(P(470, 214), anchor: "center", t-atom[HN])
  chain(((474, 222), (474, 245)))
  chain(((474, 246), (455, 256)))
  chain(((474, 246), (493, 256)))
})
