// =====================================================================
// 图 4.12（书中图 4.11）—— 亚油酸与乙烯的共低聚：完整图页（typed-smiles 重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_12.png（1037×600 px）
//
// 上半部与图 4.11 同一反应式：
//   亚油酸甲酯（cis,cis-9,12-十八碳二烯酸甲酯）
//     SMILES: COC(=O)CCCCCCC/C=C\C/C=C\CCCCC
//   共轭二烯酸甲酯（9,11-二烯，双键间单键为波浪键）
//     SMILES: COC(=O)CCCCCCCC=C!sC=CCCCCCC
//   乙烯插入产物（乙烯基支链，支化碳–烯碳单键为波浪键）
//     SMILES: COC(=O)CCCCCCCCC(C=C)!sC=CCCCCCC
// 下半部（1,3-丁二烯与乙烯共低聚）：
//   1,3-丁二烯      CH2=CH-CH=CH2            SMILES: C=CC=C
//   乙烯            CH2=CH2                 SMILES: C=C
//   2,4-己二烯（E,E）CH3CH=CHCH=CHCH3        SMILES: C/C=C/C=C/C
//   1,4-己二烯（Z） CH2=CHCH2CH=CHCH3        SMILES: C=CC/C=C\C
// 文字、箭头、条件标注仍用 CeTZ 按原图像素坐标摆放。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布：原图 1037×600，宽 21 cm，保持原图宽高比
#let W = 21
#let H = 600 - 494
#let u = W / 1037
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let c-ink = rgb("#1A1A1A")

// 画布单位长度 L（cm）= 目标键长（原图键长约 26 px ≈ 0.55 cm）。
// smiles-cetz 在外部 canvas 中键长恒为 1 个画布单位，故把画布单位设为
// 目标键长，再用 P() 把原图像素坐标换算为“画布单位”。
#let L = 0.55
#let sc = L / (30pt / 1cm)
#let P(x, y) = (x * u / L, -(y - 494) * u / L)

// 原子标签字号与键线宽
#let mol-font = 11pt
#let mol-stroke = 1.2pt

#let bold-label(body, size: 10pt) = text(weight: "bold", size: size, fill: c-ink, body)
#let plain-label(body, size: 10pt) = text(size: size, fill: c-ink, body)

#context canvas(length: L * 1cm, {
  // 白色底板，固定画布边界
  draw.rect(P(0, 494), P(1037, 600), fill: white, stroke: none)

  // ===================================================================
  // 三、下半部：1,3-丁二烯 + 乙烯 → 2,4-己二烯 + 1,4-己二烯
  // ===================================================================
  // 丁二烯 CH2=CH-CH=CH2
  smiles-cetz(
    "C=CC=C",
    origin: P(64, 531), color: false, scale: sc, font-size: mol-font, bond-stroke: mol-stroke,
  )
  // +
  draw.content(P(113, 529), text(size: 12pt, fill: c-ink)[+], anchor: "center")
  // 乙烯 CH2=CH2（骨架式：两条平行键线）
  smiles-cetz(
    "C=C",
    origin: P(146, 531), color: false, scale: sc, font-size: mol-font, bond-stroke: mol-stroke,
    rotation: -68deg,
  )
  // 反应箭头
  draw.line(P(178, 523), P(330, 523), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(318, 516), P(330, 523), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(318, 530), P(330, 523), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.content(P(247, 509), plain-label([[Rh]], size: 10pt), anchor: "center")
  draw.content(P(248, 552), plain-label([PEG1000/water], size: 10.5pt), anchor: "center")
  draw.content(P(247, 574), plain-label([T = 70°C], size: 10.5pt), anchor: "center")

  // 产物 1：2,4-己二烯（E,E）
  smiles-cetz(
    "C/C=C/C=C/C",
    origin: P(405, 528), color: false, scale: sc, font-size: mol-font, bond-stroke: mol-stroke,
  )
  // +
  draw.content(P(480, 527), text(size: 12pt, fill: c-ink)[+], anchor: "center")
  // 产物 2：1,4-己二烯（Z）
  smiles-cetz(
    "C=CC/C=C\\C",
    origin: P(560, 529), color: false, scale: sc, font-size: mol-font, bond-stroke: mol-stroke,
  )

  // 转化率 / 选择性
  draw.content(P(12, 574), bold-label([X = 30-80%], size: 11.5pt), anchor: "west")
  draw.content(P(407, 574), bold-label([S = >90%], size: 11.5pt), anchor: "center")
})
