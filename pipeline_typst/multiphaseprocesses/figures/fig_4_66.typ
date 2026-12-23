// =====================================================================
// 图 4.66 —— 脂肪酸甲酯皂化（表面活性剂溶液中的碱性水解）反应式
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_66.png（906×99 px）
//
// 骨架结构式一律用社区专业化学库 typed-smiles（SMILES → 骨架式，由
// Rust/WASM 插件完成键长、键角与原子标注排版），其余文字与箭头用 CeTZ
// 按原图像素坐标摆放。
//
// 反应式（癸酸甲酯 → 癸酸钠）：
//   CH₃(CH₂)₈C(=O)OMe  --[NaOH / surfactant solution]-->
//   CH₃(CH₂)₈C(=O)O⁻ Na⁺
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 原图键长 ≈ 30 px；令 CeTZ 画布单位 = 30 px（即 1 个 SMILES 键长）
// 画布宽 906 px → 18 cm，保持原图宽高比 906×99
#let bond-px = 30
#let px-cm = 18 / 906
#let L = bond-px * px-cm
#set page(width: 18cm, height: 99 * px-cm * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")

// 原图像素坐标（左上原点，y 向下）→ 画布单位（1 单位 = 1 个键长 = L cm）
#let P(x, y) = (x / bond-px, -y / bond-px)

#let mol-font = 9pt
#let bond-stroke = 1.1pt

#context canvas(length: L * 1cm, {
  // 白色底板，固定画布范围
  draw.rect(P(0, 0), P(906, 99), fill: white, stroke: none)

  // --- 反应物：癸酸甲酯 CH₃(CH₂)₈C(=O)OMe（癸酸甲酯，辛基 + 羰基） ---
  // mirror: "horizontal" 使长链朝左、C=O 朝上、OMe 朝右，与原图布局一致
  smiles-cetz(
    "COC(=O)CCCCCCCCC",
    origin: P(163, 55), color: false, scale: 1.0,
    font-size: mol-font, bond-stroke: bond-stroke,
    mirror: "horizontal", abbreviate: ("OMe",),
  )

  // --- 反应箭头（原图 x=340 → 530，y≈60） ---
  draw.line(P(340, 59.5), P(530, 59.5), stroke: 1.2pt)
  draw.line(P(523, 67), P(530, 59.5), stroke: 1.2pt)
  draw.line(P(523, 52), P(530, 59.5), stroke: 1.2pt)

  // --- 箭头上方：NaOH ---
  draw.content(P(430, 39), text(size: 10pt)[NaOH], anchor: "center")
  // --- 箭头下方：surfactant solution ---
  draw.content(P(442, 77), text(size: 10pt)[surfactant solution], anchor: "center")

  // --- 产物：癸酸钠 CH₃(CH₂)₈C(=O)O⁻ Na⁺ ---
  // 默认朝向即为长链朝左、C=O 朝上、羧酸根 O⁻ 朝右；
  // charge-style: "circled" 用圆圈负号（与原图一致）
  // SMILES 反向书写 + mirror: "horizontal" 使长链朝左、C=O 朝上、O⁻ 朝右
  smiles-cetz(
    "[O]C(=O)CCCCCCCCC",
    origin: P(690, 55), color: false, scale: 1.0,
    font-size: mol-font, bond-stroke: bond-stroke,
    mirror: "horizontal",
  )
  // 羧酸根 O⁻ 的圆圈负号（原图为右上角上标圆圈，按实测位置绘制）
  draw.circle(P(837.5, 53.5), radius: 8.5 / bond-px, fill: white, stroke: 1pt)
  draw.line(P(833.5, 53.5), P(841.5, 53.5), stroke: 0.9pt)
  // 钠离子 Na⁺（无机离子，按原图用文字 + 圆圈正号绘制）
  draw.content(P(864.5, 71), text(size: 10pt)[Na], anchor: "center")
  draw.circle(P(884, 53.5), radius: 9.2 / bond-px, fill: white, stroke: 1pt)
  draw.line(P(879.5, 53.5), P(888.5, 53.5), stroke: 0.9pt)
  draw.line(P(884, 49), P(884, 58), stroke: 0.9pt)
})
