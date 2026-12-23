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
#let H = 600
#let u = W / 1037
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let c-ink = rgb("#1A1A1A")

// 画布单位长度 L（cm）= 目标键长（原图键长约 26 px ≈ 0.55 cm）。
// smiles-cetz 在外部 canvas 中键长恒为 1 个画布单位，故把画布单位设为
// 目标键长，再用 P() 把原图像素坐标换算为“画布单位”。
#let L = 0.55
#let sc = L / (30pt / 1cm)
#let P(x, y) = (x * u / L, -y * u / L)

// 原子标签字号与键线宽
#let mol-font = 11pt
#let mol-stroke = 1.2pt

#let bold-label(body, size: 10pt) = text(weight: "bold", size: size, fill: c-ink, body)
#let plain-label(body, size: 10pt) = text(size: size, fill: c-ink, body)

#context canvas(length: L * 1cm, {
  // 白色底板，固定画布边界
  draw.rect(P(0, 0), P(1037, 600), fill: white, stroke: none)

  // ===================================================================
  // 一、上半部：亚油酸甲酯异构化 + 乙烯共二聚（同图 4.11）
  // ===================================================================
  // 1. 左上：亚油酸甲酯（两个顺式双键）
  smiles-cetz(
    "COC(=O)CCCCCCC/C=C\\C/C=C\\CCCCC",
    origin: P(190, 68), color: false, scale: sc, font-size: mol-font, bond-stroke: mol-stroke,
    abbreviate: ("OMe",),
  )

  // 2. 上中：异构化箭头（[Rh] / isomerization）
  draw.line(P(410, 52), P(538, 52), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(526, 45), P(538, 52), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(526, 59), P(538, 52), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.content(P(470, 34), plain-label([[Rh]], size: 10pt), anchor: "center")
  draw.content(P(470, 76), bold-label([isomerization]), anchor: "center")

  // 3. 右上：共轭二烯酸甲酯（9,11-二烯）
  smiles-cetz(
    "COC(=O)CCCCCCCC=C!sC=CCCCCCC",
    origin: P(790, 48), color: false, scale: sc, font-size: mol-font, bond-stroke: mol-stroke,
    abbreviate: ("OMe",),
  )

  // 4. 右中：竖直向下箭头（+ 乙烯，[Rh] / codimerization）
  draw.line(P(795, 74), P(795, 152), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(789, 141), P(795, 152), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(801, 141), P(795, 152), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.content(P(741, 113), text(size: 13pt, fill: c-ink)[+], anchor: "center")
  smiles-cetz(
    "C=C",
    origin: P(768, 110), color: false, scale: sc, font-size: mol-font, bond-stroke: mol-stroke,
  )
  draw.content(P(807, 99), plain-label([[Rh]], size: 10pt), anchor: "west")
  draw.content(P(807, 120), bold-label([codimerization]), anchor: "west")

  // 5. 右下：乙烯插入产物（乙烯基支链）
  smiles-cetz(
    "COC(=O)CCCCCCCCC(C=C)!sC=CCCCCCC",
    origin: P(795, 190), color: false, scale: sc, font-size: mol-font, bond-stroke: mol-stroke,
    abbreviate: ("OMe",),
  )

  // 6. 下中：左向异构化 / 共低聚箭头
  draw.line(P(560, 210), P(230, 210), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(242, 203), P(230, 210), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(242, 217), P(230, 210), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.content(P(400, 193), plain-label([[Rh]], size: 10pt), anchor: "center")
  draw.content(P(392, 232), bold-label([isomerization / cooligomerization], size: 9.5pt), anchor: "center")
  draw.content(P(204, 206), text(weight: "bold", size: 15pt, fill: c-ink)[...], anchor: "center")

  // 7. 底部：间歇与连续操作条件（原样保留原文拼写）
  let cond(y, body, bold: false) = draw.content(
    P(12, y),
    text(weight: if bold { "bold" } else { "regular" }, size: 11.5pt, fill: c-ink, body),
    anchor: "west",
  )
  cond(277, [conditions:], bold: true)
  cond(299, [batch:], bold: true)
  cond(322, [TMS: polyethylene glycol/toluene Promotor: cynammyl chloride, T = 70°C, p(ethylene) = 10 bar, X = 95%, S = 98%])
  cond(343, [continuous:], bold: true)
  cond(365, [TMS: 1,4-dioxane/propylene carbonate Promotor: crotyl chloride, T = 80 °C, p(ethylene) = 30 bar, Y = 22%])

  // ===================================================================
  // 二、图题
  // ===================================================================
  draw.content(
    P(14, 432),
    text(size: 12.5pt, weight: "bold", fill: c-ink)[Figure 4.11: Co-oligomerization of linoleic acid with ethylene [96].],
    anchor: "west",
  )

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
