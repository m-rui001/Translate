// =====================================================================
// 图 4.27 —— 末端烯烃 / 油酸甲酯的氢酯基化反应
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_27.png（1010×269 px）
//
// 上排：R–CH=CH₂ + MeOH，经 CO/[Pd] 生成直链酯 R(CH₂)₂CO₂Me 与
//       支链酯 RCH(CH₃)CO₂Me；
// 下排：油酸甲酯（methyl oleate，X = 65–76%）经 CO/[Pd]、MeOH/n-十二烷
//       （120°C，30 bar CO，16 h，3 次循环）生成直链、异构与支链二酯
//       （linear / iso / branched products，Y = 50%）。
//
// 分子骨架一律用 typed-smiles（SMILES → 骨架式）绘制，其余文字、箭头、
// 条件用 CeTZ 按原图像素坐标摆放。各分子说明：
//   1) 末端烯烃 R–CH=CH₂            SMILES  {R}C=C
//   2) 直链酯 R–CH₂CH₂–C(=O)–OMe    SMILES  {R}CCC({OMe})=O（mirror vertical 使 C=O 朝下）
//   3) 支链酯 R–CH(CH₃)–C(=O)–OMe   SMILES  {R}C(C)C({OMe})=O
//   4) 油酸甲酯                      SMILES  C{(CH_2)_(6)}C/C=C\C{(CH_2)_(6)}C(=O){MeO}
//      （mirror horizontal 使 MeO 朝左；/C=C\ 为顺式 Z 双键。
//        双键两侧各写一个显式 CH₂ 顶点以保证 120° 键角的顺式几何，
//        再加 (CH_2)_(6) 标签，亚甲基总数仍为每侧 7 个）
//      （/C=C\ 为顺式 Z 双键；(CH_2)_(7) 为七个亚甲基的缩略标签）
//   5) 直链二酯                      SMILES  {MeO}C(=O){(CH_2)_(17)}C({OMe})=O
//   6) 异构二酯                      SMILES  {MeO}C(=O){(CH_2)_(15)}C(C)C({OMe})=O
//   7) 支链二酯                      SMILES  {MeO}C(=O){(CH_2)_(15-x)}C(C({OMe})=O){(CH_2)_(x)}C
//      （mirror vertical：支链酯基朝上、右侧 (CH₂)x 链朝下，与原图一致）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布按原图比例 1010 : 269，宽 19 cm
#let W = 19
#let H = 269
#let u = W / 1010
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

// 分子键长（cm）：typed-smiles 在 CeTZ 中以 30pt × s 为一个键长单位
#let s = 0.43
#let LEN = 30pt * s
// 1 个画布单位对应的厘米数
#let F = s * 30 / 28.3464567
// 原图像素坐标 → 画布坐标（y 向上）
#let P(x, y) = (x * u / F, -y * u / F)

#let c-ink = rgb("#1D1D1B")

// 居中文字（px 为原图字号像素）
#let txt(x, y, px, body, weight: "regular", style: "normal") = {
  draw.content(P(x, y), anchor: "center",
    text(size: px * u * 1cm, fill: c-ink, weight: weight, style: style, body))
}

// 反应箭头 + 上方 CO / [Pd]
#let co-arrow(x0, x1, y) = {
  let st = stroke(paint: c-ink, thickness: 1.1pt)
  draw.line(P(x0, y), P(x1, y), stroke: st)
  draw.line(P(x1, y), P(x1 - 12, y - 7), stroke: st)
  draw.line(P(x1, y), P(x1 - 12, y + 7), stroke: st)
  draw.content(P((x0 + x1) / 2 - 2, y - 36), anchor: "center",
    text(size: 10pt, fill: c-ink)[CO])
  draw.content(P((x0 + x1) / 2 - 2, y - 14), anchor: "center",
    text(size: 10pt, fill: c-ink)[\[Pd\]])
}

#context canvas(length: LEN, {
  // 白色底板：固定整张原图范围
  draw.rect(P(0, 0), P(1010, 269), fill: white, stroke: none)

  // ===================================================================
  // 上排反应
  // ===================================================================
  // 末端烯烃 R–CH=CH₂
  smiles-cetz("{R}C=C", origin: P(84, 50), color: false, scale: s, font-size: 8pt)
  // + MeOH
  txt(125, 57, 19, [+])
  txt(159, 56, 19, [MeOH], weight: "bold")
  // 反应箭头与条件
  co-arrow(202, 355, 57)
  // 直链酯：R–CH₂–CH₂–C(=O)–OMe（C=O 朝下、OMe 朝右上）
  smiles-cetz("{R}CCC({OMe})=O", origin: P(436, 57), color: false, scale: s, font-size: 8pt,
    mirror: "vertical")
  // 加号
  txt(525, 48, 19, [+])
  // 支链酯：R–CH(CH₃)–C(=O)–OMe
  smiles-cetz("{R}C(C)C({OMe})=O", origin: P(598, 50), color: false, scale: s, font-size: 8pt)

  // ===================================================================
  // 下排反应：油酸甲酯氢酯基化
  // ===================================================================
  // --- 油酸甲酯：MeO–C(=O)–(CH₂)₇–CH=CH–(CH₂)₇–CH₃（顺式双键） ---
  smiles-cetz(
    "C{(CH_2)_(7)}/C=C\\C{(CH_2)_(7)}C(=O){MeO}",
    origin: P(101, 155), color: false, scale: s * 1.15, font-size: 8pt, mirror: "horizontal",
  )
  txt(98, 220, 18, [methyl oleate], weight: "bold")
  txt(95, 241, 17, [X = 65-76%])

  // --- 反应箭头、条件与溶剂 ---
  co-arrow(205, 358, 164)
  draw.content(P(300, 203), anchor: "center",
    text(size: 10pt, fill: c-ink)[
      #text(weight: "bold")[MeOH]/#text(style: "italic")[n]-dodecane
    ])
  txt(300, 225, 17, [120°C, 30 bar CO,])
  txt(300, 247, 17, [16 h, 3 runs])

  // --- 直链二酯产物：MeO–C(=O)–(CH₂)₁₇–C(=O)–OMe ---
  smiles-cetz(
    "{MeO}C(=O){(CH_2)_(17)}C({OMe})=O",
    origin: P(437, 158), color: false, scale: s, font-size: 8pt,
  )
  txt(466, 220, 18, [linear product], weight: "bold")

  // 加号
  txt(554, 172, 19, [+])

  // --- 异构二酯产物：MeO–C(=O)–(CH₂)₁₅–CH(CH₃)–C(=O)–OMe ---
  smiles-cetz(
    "{MeO}C(=O)C(C){(CH_2)_(15)}C(=O){OMe}",
    origin: P(642, 152), color: false, scale: s, font-size: 8pt,
  )
  txt(644, 220, 18, [iso product], weight: "bold")

  // 加号
  txt(735, 172, 19, [+])

  // --- 支链二酯产物：MeO–C(=O)–(CH₂)₁₅₋ₓ–CH(C(=O)OMe)–(CH₂)ₓ–CH₃ ---
  smiles-cetz(
    "{MeO}C(=O){(CH_2)_(15-x)}C(C({OMe})=O){(CH_2)_(x)}C",
    origin: P(832, 152), color: false, scale: s, font-size: 8pt, mirror: "vertical",
  )
  txt(824, 220, 18, [branched products], weight: "bold")
  txt(830, 241, 17, [Y = 50%])
  txt(959, 155, 17, [x = 1 to 15])
})
