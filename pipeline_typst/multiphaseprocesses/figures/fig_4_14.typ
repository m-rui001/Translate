// =====================================================================
// 图 4.14 —— 对取代苄醇与末端烯烃的 Rh 催化氧化偶联（酮的合成）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_14.png（699×155 px）
//
// 骨架结构式一律用社区专业化学库 typed-smiles（SMILES → 骨架式，
// 由 Rust/WASM 插件完成键长、键角、芳环与原子标注排版）绘制，
// 其余文字、箭头、条件用 CeTZ 按原图像素坐标摆放。
//
// 反应式：
//   p-R¹-C₆H₄-CH₂OH  +  CH₂=CH-R²
//     --[Rh]/4-DPBA, 2-amino-4-picoline, 4,4'-dipyridyl/phenol, 150°C, 6 h-->
//   p-R¹-C₆H₄-C(=O)-CH₂-CH₂-R²
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布：原图 699×155，宽 16 cm，保持原图宽高比
#let W = 16
#let u = W / 699 // 1 原图像素 = u cm
#set page(width: W * 1cm, height: 155 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")

// typed-smiles 的键长由画布单位 `length` 决定（= 1 个 SMILES 键长）。
// 原图苯环键长约 25 px → 令画布 1 单位 = 25 px，P() 直接以「键长」为单位，
// 这样 SMILES 生成的键长/键角天然与原图像素尺度一致。
#let bond-px = 25
#let L = bond-px * u
#let P(x, y) = (x / bond-px, -y / bond-px)

// 原子标签字号与键线粗细（按原图观感）
#let mol-font = 8pt
#let bond-stroke = 1.1pt

#context canvas(length: L * 1cm, {
  // 白色底板，固定画布范围
  draw.rect(P(0, 0), P(699, 155), fill: white, stroke: none)

  // --- 反应物 1：对取代苄醇 p-R¹-C₆H₄-CH₂OH ---
  // {R^(1)} 为自定义原子标签（R 的上标 1）；rotation: 90deg 使 R¹ 朝左、CH₂OH 朝右
  smiles-cetz(
    "{R^(1)}c1ccc(CO)cc1",
    origin: P(80, 76), color: false, font-size: mol-font, bond-stroke: bond-stroke, rotation: 90deg,
  )

  // --- 加号 ---
  draw.content(P(198, 75), text(size: 13pt, weight: "bold")[+], anchor: "center")

  // --- 反应物 2：末端烯烃 CH₂=CH-R² ---
  smiles-cetz(
    "C=C{R^(2)}",
    origin: P(272, 74), color: false, font-size: mol-font, bond-stroke: bond-stroke,
  )

  // --- 反应箭头 ---
  draw.line(P(345, 74), P(517, 74), stroke: 1.2pt)
  draw.line(P(520, 74), P(507, 67), stroke: 1.2pt)
  draw.line(P(520, 74), P(507, 81), stroke: 1.2pt)

  // --- 箭头上下方的反应条件（逐行按原位摆放） ---
  draw.content(P(410, 39), text(size: 10pt, weight: "bold")[[Rh]/4-DPBA], anchor: "center")
  draw.content(P(410, 56), text(size: 10pt)[2-amino-4-picoline], anchor: "center")
  draw.content(P(410, 100), text(size: 10pt)[4,4'-dipyridyl/phenol], anchor: "center")
  draw.content(P(418, 118), text(size: 10pt)[150°C, 6 h], anchor: "center")

  // --- 产物：对取代芳基酮 p-R¹-C₆H₄-C(=O)-CH₂-CH₂-R² ---
  // rotation: -90deg 使 R¹ 朝左下、羰基朝上、侧链朝右下（与原图一致）
  smiles-cetz(
    "{R^(1)}c1ccc(C(=O)CC{R^(2)})cc1",
    origin: P(612, 82), color: false, font-size: mol-font, bond-stroke: bond-stroke, rotation: -90deg, mirror: "horizontal",
  )
})
