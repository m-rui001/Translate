// =====================================================================
// 图 4.67 —— 衣康酸酯在 Rh/水/表面活性剂体系中加氢生成甲基丁二酸酯
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_67.png（713×138 px）
//
// 骨架结构式一律用 typed-smiles（SMILES → 骨架式）绘制，其余条件文字与
// 箭头用 CeTZ 按原图像素坐标摆放。
//
// 反应式：
//   RO-C(=O)-C(=CH₂)-CH₂-C(=O)-OR  --[Rh], H₂ / water, surfactant-->
//   RO-C(=O)-CH(CH₃)-CH₂-C(=O)-OR
//   （{RO}/{OR} 为自定义原子标签；产物手性碳上的 CH₃ 用 !s 画成波浪键，
//     表示原图中的构型未定/外消旋）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 原图键长 ≈ 28 px；令 CeTZ 画布单位 = 28 px（1 个 SMILES 键长）
// 画布宽 713 px → 14 cm，保持原图宽高比 713×138
#let bond-px = 40
#let px-cm = 14 / 713
#let L = bond-px * px-cm
#set page(width: 14cm, height: 138 * px-cm * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")

// 原图像素坐标（左上原点，y 向下）→ 画布单位（1 单位 = 1 个键长 = L cm）
#let P(x, y) = (x / bond-px, -y / bond-px)

#let mol-font = 9.5pt
#let bond-stroke = 1.15pt

#context canvas(length: L * 1cm, {
  // 白色底板，固定画布边界为原图全幅 713×138
  draw.rect(P(0, 0), P(713, 138), fill: white, stroke: none)

  // --- 一、左侧底物：亚甲基丁二酸二酯 RO-C(=O)-C(=CH₂)-CH₂-C(=O)-OR ---
  // 默认朝向：RO 在左、左 C=O 朝上、=CH₂ 朝下、右 C=O 朝下、OR 朝右
  smiles-cetz(
    "{RO}C(=O)C(=C)CC(=O){OR}",
    origin: P(130, 73), color: false, scale: 1.0,
    font-size: mol-font, bond-stroke: bond-stroke,
  )

  // --- 二、反应箭头与条件（原图 y≈61.5） ---
  draw.line(P(258, 61.5), P(445, 61.5), stroke: 1.1pt)
  draw.line(P(445, 61.5), P(436, 55.5), stroke: 1.1pt)
  draw.line(P(445, 61.5), P(436, 67.5), stroke: 1.1pt)
  // 箭头上方：[Rh], H₂
  draw.content(P(348, 42), text(size: 10pt)[[Rh], H#sub[2]], anchor: "center")
  // 箭头下方：water, surfactant
  draw.content(P(350, 78), text(size: 10pt)[water, surfactant], anchor: "center")

  // --- 三、右侧产物：甲基丁二酸二酯 RO-C(=O)-CH(CH₃)-CH₂-C(=O)-OR ---
  // (!sC) 为波浪键（构型未定），对应原图手性碳上的波浪竖键
  smiles-cetz(
    "{RO}C(=O)C(!sC)CC(=O){OR}",
    origin: P(581, 73), color: false, scale: 1.0,
    font-size: mol-font, bond-stroke: bond-stroke,
  )
})
