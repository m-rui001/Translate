// =====================================================================
// 图 4.69 —— 末端烯烃的铂催化环氧化示意
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_69.png（432×89 px）
//
// 骨架结构式一律用 typed-smiles（SMILES → 骨架式）绘制，其余条件文字与
// 箭头用 CeTZ 按原图像素坐标摆放。
//
// 反应式：R-CH₂-CH=CH₂  --[Pt], H₂O₂ / water, surfactant-->
//         末端环氧化物（2-取代环氧乙烷；O-C 键用 !s 波浪键表示构型未定）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 原图键长 ≈ 37 px；令 CeTZ 画布单位 = 37 px（1 个 SMILES 键长）
// 画布宽 432 px → 12 cm，保持原图宽高比 432×89
#let bond-px = 37
#let px-cm = 12 / 432
#let L = bond-px * px-cm
#set page(width: 12cm, height: 89 * px-cm * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 16pt, lang: "en")

// 原图像素坐标（左上原点，y 向下）→ 画布单位（1 单位 = 1 个键长 = L cm）
#let P(x, y) = (x / bond-px, -y / bond-px)

#let mol-font = 15pt
#let bond-stroke = 1.7pt

#context canvas(length: L * 1cm, {
  // 白色底板，固定画布边界为原图全幅 432×89
  draw.rect(P(0, 0), P(432, 89), fill: white, stroke: none)

  // --- 1. 反应物：末端烯烃 R-CH₂-CH=CH₂ ---
  // mirror: "horizontal" 使 R 在右、双键在左，与原图布局一致
  smiles-cetz(
    "{R}CC=C",
    origin: P(60, 53), color: false, scale: 1.0,
    font-size: mol-font, bond-stroke: bond-stroke,
    mirror: "horizontal",
  )

  // --- 2. 反应箭头与条件（原图 y≈49） ---
  draw.line(P(116, 49), P(304, 49), stroke: 1.6pt)
  draw.line(P(291, 41), P(304, 49), stroke: 1.6pt)
  draw.line(P(291, 57), P(304, 49), stroke: 1.6pt)
  // 箭头上方：[Pt], H₂O₂
  draw.content(P(209, 26), text(size: 15pt)[[Pt], H#sub[2]O#sub[2]], anchor: "center")
  // 箭头下方：water, surfactant
  draw.content(P(206, 68), text(size: 14.5pt)[water, surfactant], anchor: "center")

  // --- 3. 产物：末端环氧化物（2-取代环氧乙烷） ---
  // rotation: -90deg 使 O 朝上、环氧环在下、碳链朝右上方接 R；
  // (!sO) 与 (!s1) 为两条 C-O 波浪键（对应原图的波浪键）
  smiles-cetz(
    "{R}CC1C!sO!s1",
    origin: P(360, 47), color: false, scale: 1.0,
    font-size: mol-font, bond-stroke: bond-stroke,
    rotation: -90deg,
  )
})
