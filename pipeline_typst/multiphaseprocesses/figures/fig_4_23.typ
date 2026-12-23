// =====================================================================
// 图 4.23 —— 脂肪酶催化对硝基苯酯水解反应式（CeTZ 重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_23.png（905×108 px）
//
// 有机骨架全部由社区专业化学库 typed-smiles（SMILES → 骨架式）绘制，
// 硝基用 abbreviate: ("NO2",) 画作 O₂N 缩写标签；
// 长链按原图用“(CH₂)₁₄”缩写法：只画 CH₂–CH₃ 两碳骨架，再叠画括号与下标 14；
// 加号、反应箭头、条件文字与收率用 CeTZ 按原图像素坐标摆放。
//
// 各 SMILES 对应分子：
//   反应物 1：棕榈酸对硝基苯酯（p-O2N-C6H4-O-C(=O)-(CH2)14-CH3）
//             SMILES: O=C(Oc1ccc(cc1)[N+](=O)[O-])CC  （链端画 CH2-CH3，长度以 ( )14 表示）
//   反应物 2：水 H2O（文字）
//   产  物 1：对硝基苯酚 p-O2N-C6H4-OH
//             SMILES: Oc1ccc(cc1)[N+](=O)[O-]（abbreviate NO2 → O₂N-）
//   产  物 2：棕榈酸 HO-C(=O)-(CH2)14-CH3
//             SMILES: O=C(O)CC（同样以 ( )14 简写长链）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布：原图 905×108，宽 18 cm，保持原图宽高比
#let W = 18
#let u = W / 905
#set page(width: W * 1cm, height: 108 * u * 1cm, margin: 0pt)
#let c-ink = rgb("#000000")
#set text(font: ("Arial", "Noto Sans SC"), size: 9.5pt, fill: c-ink, lang: "en")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 缩放后的分子：bond = 键长（cm），(x, y) 为分子中心（原图像素坐标）
// name 供 CeTZ 锚点（name.atom-N）定位重复单元括号用。
#let molecule(smi, x, y, name: none, bond: 0.32, fs: 8pt, rot: 0deg, mir: none, ab: none) = {
  draw.scale(bond, origin: P(x, y))
  smiles-cetz(
    smi, name: name, origin: P(x, y), color: false, font-size: fs,
    rotation: rot, mirror: mir, abbreviate: ab,
  )
  draw.scale(1 / bond, origin: P(x, y))
}

#let ln(x1, y1, x2, y2, w: 1.2pt) = draw.line(P(x1, y1), P(x2, y2), stroke: w)

// 在指定锚点附近叠画长链重复单元括号 “( )” 及下标 14
//   px, py：相对锚点的偏移（cm，画布 y 向上）
#let repeat-14(anchor, px: -0.26, py: 0.04) = {
  draw.content((rel: (px, py), to: anchor), text(size: 16pt)[(], anchor: "center")
  draw.content((rel: (px + 0.42, py), to: anchor), text(size: 16pt)[)], anchor: "center")
  draw.content((rel: (px + 0.46, py - 0.30), to: anchor), text(size: 8pt)[14], anchor: "west")
}

#context canvas({
  // 白色底板，固定画布范围
  draw.rect(P(0, 0), P(905, 108), fill: white, stroke: none)

  // ===================================================================
  // 反应物 1：棕榈酸对硝基苯酯
  //   rot -90° + 垂直镜像：O₂N 在左、苯环水平、酯 O 在右、C=O 朝下、
  //   链 CH₂ 峰朝上、CH₃ 朝右下，与原图一致；链中用 ( )₁₄ 简写。
  // ===================================================================
  molecule(
    "O=C(Oc1ccc(cc1)[N+](=O)[O-])CC",
    111, 47, name: "r1", bond: 0.52, fs: 8.5pt, rot: -90deg, mir: "vertical", ab: ("NO2",),
  )
  // 重复单元括号：围住 CH₂ 峰（atom-12），CH₃ 为 atom-13
  repeat-14("r1.atom-12")

  // 加号与 H2O
  draw.content(P(231, 46), text(size: 12pt)[+], anchor: "center")
  draw.content(P(263, 46), text(size: 9.5pt)[H#sub[2]O], anchor: "center")

  // ===================================================================
  // 反应箭头与条件
  // ===================================================================
  ln(296, 46, 523, 46, w: 1.2pt)
  ln(523, 46, 509, 39)
  ln(523, 46, 509, 53)
  draw.content(P(407, 25), text(size: 10pt)[#("\"")#("Amano lipase PS")#("\"")], anchor: "center")
  draw.content(P(407, 64), text(size: 9.5pt)[water/methanol/1-hexanol], anchor: "center")
  draw.content(P(407, 81), text(size: 9.5pt)[T = 45 °C], anchor: "center")

  // ===================================================================
  // 产物 1：对硝基苯酚（O₂N 在左、OH 在右）
  // ===================================================================
  molecule(
    "Oc1ccc(cc1)[N+](=O)[O-]",
    609, 46, bond: 0.53, fs: 9pt, rot: -90deg, ab: ("NO2",),
  )

  // 加号
  draw.content(P(711, 46), text(size: 12pt)[+], anchor: "center")

  // ===================================================================
  // 产物 2：棕榈酸 HO-C(=O)-(CH₂)₁₄-CH₃（HO 在左、C=O 朝上、链向右）
  //   rot 90° + 垂直镜像：HO 在左、O 朝上、CH₂ 谷朝下、CH₃ 朝右上。
  // ===================================================================
  molecule(
    "O=C(O)CC",
    782, 52, name: "p2", bond: 0.48, fs: 8.5pt, rot: 90deg, mir: "vertical",
  )
  // 重复单元括号：围住 CH₂ 谷（atom-3），CH₃ 为 atom-4
  repeat-14("p2.atom-3", px: -0.10)

  // 收率
  draw.content(P(861, 49), text(size: 10.5pt, weight: "bold")[Y = 98%], anchor: "center")
})
