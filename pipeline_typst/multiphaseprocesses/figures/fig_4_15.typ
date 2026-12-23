// =====================================================================
// 图 4.15 —— 1-十二烯氢甲酰化制十三醛与支链醛（typed-smiles 重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_15.png（1001×149 px）
//
// 全部有机骨架用社区化学库 typed-smiles（SMILES → 骨架式）绘制：
//   1-十二烯      CH2=CH-(CH2)9-CH3          SMILES: C=CCCCCCCCCCC
//   十三醛        OH C(=O)-(CH2)11-CH3        SMILES: CCCCCCCCCCCCC=O
//   2-甲基十二醛  CH3(CH2)9-CH(CH3)-CHO       SMILES: CCCCCCCCCCC(C)C=O
// 文字、反应箭头、条件标注仍用 CeTZ 按原图像素坐标摆放。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布：原图 1001×149，宽 15 cm，保持原图宽高比
#let W = 15
#let u = W / 1001
#set page(width: W * 1cm, height: 149 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")

// 原图像素坐标（左上原点，y 向下）→ 画布坐标（cm，y 向上）
// 画布单位长度 L（cm）= 原图一个键长（22 px ≈ 0.33 cm）；
// smiles-cetz 在外部 canvas 中键长恒为 1 个画布单位，故把画布单位设为
// 目标键长，再用 P() 把原图像素坐标换算为“画布单位”。
#let L = 0.33
#let P(x, y) = (x * u / L, -y * u / L)

// 键长：原图锯齿键长约 22 px → 22·u ≈ 0.33 cm
#let sc = L / (30pt / 1cm)
#let mol-scale = sc
#let mol-font = 9pt
#let c-ink = rgb("#1A1A1A")

// 标签（粗体衬线）与反应条件（无衬线）
#let label(x, y, body) = draw.content(P(x, y), text(font: "Times New Roman", size: 9pt, weight: "bold", fill: c-ink, body), anchor: "center")
#let cond(x, y, body) = draw.content(P(x, y), text(size: 8.5pt, fill: c-ink, body), anchor: "center")

#context canvas(length: L * 1cm, {
  // 白色底板，固定画布边界
  draw.rect(P(0, 0), P(1001, 149), fill: white, stroke: none)

  // --- 反应物：1-十二烯 C=CCCCCCCCCCC（末端 C=C 在右端） ---
  smiles-cetz(
    "C=CCCCCCCCCCC",
    origin: P(126, 64), color: false, scale: mol-scale, font-size: mol-font,
    bond-stroke: 1pt, mirror: "horizontal",
  )
  label(125.5, 98, [1-dodecene])

  // --- 反应箭头 ---
  draw.line(P(257, 67.5), P(393, 67.5), stroke: stroke(paint: c-ink, thickness: 1.1pt))
  draw.line(P(404, 67.5), P(393, 60), stroke: stroke(paint: c-ink, thickness: 1.1pt))
  draw.line(P(404, 67.5), P(393, 75), stroke: stroke(paint: c-ink, thickness: 1.1pt))

  // --- 箭头上下条件 ---
  cond(329, 27, [CO/H#sub[2] (1:1)])
  cond(329, 45, [[Rh]])
  cond(334, 86, [DMF/#emph[n]-decane])
  cond(334, 107, [T = 90°C])
  cond(334, 128, [p = 21 bar])

  // --- 产物 1：十三醛 CH3(CH2)11-CHO（醛基在右端，O 朝右上） ---
  smiles-cetz(
    "CCCCCCCCCCCCC=O",
    origin: P(573, 60), color: false, scale: mol-scale, font-size: mol-font,
    bond-stroke: 1pt,
  )
  label(561, 98, [tridecanal])
  label(561, 119, [Y = 60%])

  // --- 加号 ---
  draw.content(P(730, 63), text(size: 12pt, fill: c-ink)[+], anchor: "center")

  // --- 产物 2：2-甲基十二醛 CH3(CH2)9-CH(CH3)-CHO（CHO 朝上、甲基朝右下） ---
  smiles-cetz(
    "CCCCCCCCCCC(C=O)C",
    origin: P(882, 56), color: false, scale: mol-scale, font-size: mol-font,
    bond-stroke: 1pt,
  )
  label(866, 100, [branched aldehyde])
})
