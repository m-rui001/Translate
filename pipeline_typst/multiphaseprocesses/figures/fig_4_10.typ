// =====================================================================
// 图 4.10 —— 三类钯/铜催化偶联反应示例（Cross-Coupling / Click-Reaction / Heck）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_10.png（1011×493 px）
//
// 三行反应式自上而下（有机骨架全部用 typed-smiles 由 SMILES 生成）：
//   1. Cross-Coupling：邻碘苯基苯基脲 + 特戊腈，[Pd] 催化生成
//      2-苯胺基喹唑啉-4(3H)-酮，Y = 82%；
//   2. Click-Reaction：苯乙炔 + 对溴苄基叠氮，[Cu] 催化生成
//      1-(4-溴苄基)-4-苯基-4,5-二氢-1H-1,2,3-三唑（按原图双键画法），Y = 88%；
//   3. Heck reaction：6-氯-2-乙烯基喹啉的烯丙醇衍生物 + 2-碘苯甲酸甲酯，
//      [Pd] 催化生成二羰基偶联产物，Y = 82%。
//
// 坐标沿用原图像素（左上为原点，y 向下），由 P(x, y) 换算到画布（cm，y 向上）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

#let W = 18
#let u = W / 1011
#set page(width: W * 1cm, height: 493 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9.5pt, lang: "en")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#000000")
#let ar-st = stroke(paint: c-ink, thickness: 1.1pt)

// 反应箭头：水平直线 + 实心箭头头部
#let rxn-arrow(x0, x1, y) = {
  draw.line(P(x0, y), P(x1 - 8, y), stroke: ar-st)
  draw.line(
    P(x1, y), P(x1 - 14, y - 7), P(x1 - 14, y + 7),
    close: true, fill: c-ink, stroke: none,
  )
}

// 居中文字（px 为原图像素位置；size 为字号）
#let atom(x, y, body, size: 9pt, weight: "regular") = {
  draw.content(P(x, y), text(size: size, weight: weight, fill: c-ink, body), anchor: "center")
}

// typed-smiles 分子：`s` 为键长（cm），同时作为 CeTZ 缩放因子
#let mol(smiles, x, y, s, font-size: 8pt, rotation: 0deg, mirror: none, abbreviate: none) = {
  draw.group({
    draw.translate(P(x, y))
    draw.scale(s)
    if mirror == none and abbreviate == none {
      smiles-cetz(smiles, origin: (0, 0), color: false, scale: s, font-size: font-size, rotation: rotation)
    } else if abbreviate == none {
      smiles-cetz(smiles, origin: (0, 0), color: false, scale: s, font-size: font-size, rotation: rotation, mirror: mirror)
    } else if mirror == none {
      smiles-cetz(smiles, origin: (0, 0), color: false, scale: s, font-size: font-size, rotation: rotation, abbreviate: abbreviate)
    } else {
      smiles-cetz(smiles, origin: (0, 0), color: false, scale: s, font-size: font-size, rotation: rotation, mirror: mirror, abbreviate: abbreviate)
    }
  })
}

// 原图苯环约 21 px 的键长 → 0.375 cm
#let s-mol = 0.375

#place(top + left, context canvas({
  // 白色底板，固定画布范围
  draw.rect(P(0, 0), P(1011, 493), fill: white, stroke: none)

  // ===================================================================
  // 第 1 行：Cross-Coupling
  // ===================================================================
  atom(53, 55, text(size: 12pt, weight: "bold", [Cross-]))
  atom(53, 82, text(size: 12pt, weight: "bold", [Coupling]))

  // --- 原料 1：1-(2-碘苯基)-3-苯基脲 ---
  // SMILES: O=C(Nc1ccccc1)Nc1ccccc1I
  mol("O=C(Nc1ccccc1)Nc1ccccc1I", 264, 59, s-mol, font-size: 8.5pt, rotation: 90deg)

  // 加号
  atom(360, 64, text(size: 14pt, weight: "bold", [+]))

  // --- 原料 2：特戊腈 (CH₃)₃C–CN ---
  // SMILES: CC(C)(C){NC}，氰基以自定义标签 NC 显示
  mol("CC(C)(C){NC}", 400, 55, 0.40, font-size: 8.5pt, rotation: 90deg)

  // --- 反应箭头与条件 ---
  rxn-arrow(498, 660, 60)
  atom(577, 46, text(size: 10pt, weight: "bold", [[Pd]]))
  atom(584, 83, [DMF/decane], size: 9pt)
  atom(584, 108, [18h], size: 9pt)
  atom(869, 33, text(size: 11pt, weight: "bold", [Y = 82%]))

  // --- 产物：2-苯胺基喹唑啉-4(3H)-酮 ---
  // SMILES: O=c1[nH]c(Nc2ccccc2)nc2ccccc12
  mol("O=c1[nH]c(Nc2ccccc2)nc2ccccc12", 743, 62, s-mol, font-size: 8.5pt, rotation: -120deg)

  // ===================================================================
  // 第 2 行：Click-Reaction
  // ===================================================================
  atom(38, 224, text(size: 12pt, weight: "bold", [Click-]))
  atom(52, 249, text(size: 12pt, weight: "bold", [Reaction]))

  // --- 原料 1：苯乙炔 ---
  // SMILES: C#Cc1ccccc1
  mol("C#Cc1ccccc1", 321, 247, 0.36, font-size: 8.5pt, rotation: 0deg)

  atom(362, 230, text(size: 14pt, weight: "bold", [+]))

  // --- 原料 2：对叠氮甲基溴苯 ---
  // SMILES: Brc1ccc(C{N_3})cc1（末端叠氮基以 N₃ 标签显示）
  mol("Brc1ccc(C{N_3})cc1", 406, 239, 0.40, font-size: 8.5pt, rotation: 180deg)

  // --- 反应箭头与条件 ---
  rxn-arrow(498, 660, 240)
  atom(584, 227, text(size: 10pt, weight: "bold", [[Cu]]))
  atom(584, 262, [DMF/decane], size: 9pt)
  atom(584, 285, [10 h], size: 9pt)
  atom(833, 240, text(size: 11pt, weight: "bold", [Y = 88%]))

  // --- 产物：1-(4-溴苄基)-4-苯基-4,5-二氢-1H-1,2,3-三唑 ---
  // SMILES: Brc1ccc(CN2N=NC(c3ccccc3)C2)cc1
  mol("Brc1ccc(CN2N=NC(c3ccccc3)C2)cc1", 718, 246, 0.42, font-size: 8.5pt, rotation: 180deg)

  // ===================================================================
  // 第 3 行：Heck reaction
  // ===================================================================
  atom(36, 399, text(size: 12pt, weight: "bold", [Heck]))
  atom(50, 424, text(size: 12pt, weight: "bold", [reaction]))

  // --- 原料 1：6-氯-2-[(E)-2-(3-(1-羟基烯丙基)苯基)乙烯基]喹啉 ---
  // SMILES: C=CC(O)c1cccc(/C=C/c2ccc3cc(Cl)ccc3n2)c1
  mol("C=CC(O)c1cccc(/C=C/c2ccc3cc(Cl)ccc3n2)c1", 226, 414, 0.35, font-size: 8.5pt, rotation: 90deg, mirror: "vertical")

  atom(370, 415, text(size: 14pt, weight: "bold", [+]))

  // --- 原料 2：2-碘苯甲酸甲酯 ---
  // SMILES: {>OMe}C(=O)c1ccccc1I（甲酯以 OMe 标签显示）
  mol("{>OMe}C(=O)c1ccccc1I", 433, 417, 0.40, font-size: 8.5pt, rotation: -90deg)

  // --- 反应箭头与条件 ---
  rxn-arrow(498, 660, 409)
  atom(577, 388, text(size: 10pt, weight: "bold", [[Pd]]))
  atom(579, 429, [NEt#sub[3], DMF/decane], size: 9pt)
  atom(562, 448, [6 h], size: 9pt)
  atom(805, 480, text(size: 11pt, weight: "bold", [Y = 82%]))

  // --- 产物 ---
  // SMILES: Clc1ccc2nc(/C=C/c3cccc(C(=O)CCc4ccccc4C(=O){>OMe})c3)ccc2c1
  //         （反向书写：6-氯喹啉–CH=CH–苯基–C(=O)–CH₂CH₂–苯基–C(=O)OMe）
  mol("Clc1ccc2nc(/C=C/c3cccc(C(=O)CCc4ccccc4C(=O){OMe})c3)ccc2c1", 840, 418, 0.40, font-size: 8.5pt, rotation: -90deg)
}))
