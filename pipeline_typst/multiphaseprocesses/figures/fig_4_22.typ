// =====================================================================
// 图 4.22 —— β-月桂烯与吗啉的 1,4-加成反应式
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_22.png（673×278 px）
//
// 有机骨架全部由社区专业化学库 typed-smiles（SMILES → 骨架式）绘制，
// 波浪键用 typed-smiles 的 "!s" 扩展（表示双键 E/Z 未定的混合构型），
// 加号、反应箭头、条件文字与底部收率/名称用 CeTZ 按原图像素坐标摆放。
//
// 各 SMILES 对应分子：
//   反应物 1：β-月桂烯（7-甲基-3-亚甲基-1,6-辛二烯）
//             CH2=CH-C(=CH2)-CH2-CH2-CH=C(CH3)2
//             SMILES: C=CC(=C)CCC=C(C)C
//   反应物 2：吗啉（六元环，O 与 NH 对位）
//             SMILES: C1COCCN1
//   产物 1 ：吗啉加成在末端碳上的 1,4-加成物
//             morpholine-N-CH2-C(=CH-CH3)-CH2-CH2-CH=C(CH3)2
//             SMILES: C!sC=C(CN1CCOCC1)CCC=C(C)C
//             （!s 标在 CH3–CH= 键上，表示该双键几何未定）
//   产物 2 ：吗啉加成在另一个末端碳上的 1,4-加成物
//             CH3-C(=CH-CH2-N-morpholine)-CH2-CH2-CH=C(CH3)2
//             SMILES: CC(=C!sCN1CCOCC1)CCC=C(C)C
//             （!s 标在 =CH–CH2 键上，表示该双键几何未定）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布：原图 673×278，宽 12.5 cm，保持原图宽高比
#let W = 12.5
#let u = W / 673
#set page(width: W * 1cm, height: 278 * u * 1cm, margin: 0pt)
#let c-ink = rgb("#1A1A1A")
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, fill: c-ink, lang: "en")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 缩放后的分子：bond = 键长（cm），(x, y) 为分子中心（原图像素坐标）
#let molecule(smi, x, y, bond: 0.35, fs: 9pt, rot: 0deg, mir: none) = {
  draw.group({
    draw.scale(bond, origin: P(x, y))
    smiles-cetz(
      smi, origin: P(x, y), color: false, font-size: fs,
      rotation: rot, mirror: mir,
    )
  })
}

#context canvas({
  // 白色底板：固定整幅图的画布边界
  draw.rect(P(0, 0), P(673, 278), fill: white, stroke: none)

  // ===================================================================
  // 1) 反应物：β-月桂烯（CH2=CH-C(=CH2)-CH2-CH2-CH=C(CH3)2）
  //    原图竖向摆放：末端 =CH2 在上，异丙烯基在下
  // ===================================================================
  molecule("C=CC(=C)CCC=C(C)C", 55, 127, bond: 0.36, fs: 7.6pt, rot: -90deg)

  // ===================================================================
  // 2) 反应物：吗啉（O 在上、NH 在下）
  // ===================================================================
  molecule("C1COCCN1", 167, 142, bond: 0.53, fs: 8.6pt, rot: 120deg)

  // 加号
  draw.content(P(112, 150), text(size: 12pt, weight: "bold")[+], anchor: "center")

  // ===================================================================
  // 3) 反应箭头与条件
  // ===================================================================
  draw.line(P(214, 144), P(336, 144), stroke: 1.5pt)
  draw.line(P(334, 144), P(322, 137), stroke: 1.5pt)
  draw.line(P(334, 144), P(322, 151), stroke: 1.5pt)
  // 箭头上方：催化剂 [Pd]
  draw.content(P(280, 123), text(size: 9.5pt)[[Pd]], anchor: "center")
  // 箭头下方三行：溶剂、温度、时间
  draw.content(P(275, 163), text(size: 9.5pt)[DMF/#text(style: "italic")[n]-heptane], anchor: "center")
  draw.content(P(275, 186), text(size: 9.5pt)[T = 110°C], anchor: "center")
  draw.content(P(275, 207), text(size: 9.5pt)[t = 6 h], anchor: "center")

  // ===================================================================
  // 4) 产物一：吗啉基在链端的 1,4-加成物（双键旁为波浪键）
  // ===================================================================
  molecule("C!sC=C(CN1CCOCC1)CCC=C(C)C", 418, 104, bond: 0.40, fs: 8.2pt, rot: 180deg)

  // 产物之间的加号
  draw.content(P(497, 135), text(size: 12pt, weight: "bold")[+], anchor: "center")

  // ===================================================================
  // 5) 产物二：吗啉基在链中段的 1,4-加成物（双键旁为波浪键）
  // ===================================================================
  molecule("CC(=C!sCN1CCOCC1)CCC=C(C)C", 600, 128, bond: 0.35, fs: 8.2pt)

  // ===================================================================
  // 6) 底部说明文字
  // ===================================================================
  draw.content(P(76, 235), text(size: 9.5pt, weight: "bold")[β-myrcene], anchor: "center")
  draw.content(P(65, 256), text(size: 9.5pt, weight: "bold")[X = 82%], anchor: "center")
  draw.content(P(187, 237), text(size: 9.5pt, weight: "bold")[morpholine], anchor: "center")
  draw.content(P(418, 235), text(size: 9.5pt, weight: "bold")[1,4-adducts], anchor: "center")
  draw.content(P(430, 256), text(size: 9.5pt, weight: "bold")[Y = 80%], anchor: "center")
})
