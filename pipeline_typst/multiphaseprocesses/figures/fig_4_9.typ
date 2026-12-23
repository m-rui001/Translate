// =====================================================================
// 图 4.9 —— 10-十一烯酸甲酯与三乙氧基硅烷的硅氢加成反应式（typed-smiles 重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_9.png（941×164 px）
//
// 反应：
//   CH₂=CH–(CH₂)₈–C(=O)OCH₃ + HSi(OEt)₃ --(H₂PtCl₆, 80°C)-->
//   (EtO)₃Si–(CH₂)₁₀–C(=O)OCH₃，收率 Y = 80%（15 s）。
//
// 绘制约定：
//   * 有机骨架用 typed-smiles 由 SMILES 生成：
//       - 10-十一烯酸甲酯：COC(=O)CCCCCCCCC=C（末端 C=C 在左、甲酯在右）；
//       - 硅氢加成产物：COC(=O)CCCCCCCCCC[Si](OCC)(OCC)(OCC)
//         （Si 上三个乙氧基 –OCH₂CH₃ 显式画出，与原文一致）；
//   * HSi(OEt)₃ 在原文中以缩写分子式给出，故保留 CeTZ 文本；
//   * 坐标沿用原图像素值（左上角为原点，y 向下），由 P(x, y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布：原图比例 941 : 164，宽 16 cm
#let u = 16 / 941
#set page(width: 16cm, height: 164 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10.5pt, lang: "en")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#111111") // 原图为纯黑线条与文字
#let bond-stroke = stroke(paint: c-ink, thickness: 1.05pt) // 箭头/文字用线宽

// 说明文字（居中放置）
#let caption-text(x, y, body, size: 10.5pt) = draw.content(
  P(x, y),
  text(size: size, fill: c-ink, body),
  anchor: "center",
)

// typed-smiles 分子：`s` 为键长（cm），同时作为 CeTZ 缩放因子
#let mol(smiles, x, y, s, font-size: 10pt, rotation: 0deg, mirror: none) = {
  draw.group({
    draw.translate(P(x, y))
    draw.scale(s)
    if mirror == none {
      smiles-cetz(smiles, origin: (0, 0), color: false, scale: s, font-size: font-size, rotation: rotation)
    } else {
      smiles-cetz(smiles, origin: (0, 0), color: false, scale: s, font-size: font-size, rotation: rotation, mirror: mirror)
    }
  })
}

#place(top + left, context canvas({
  // 铺满整页的白色底，固定画布边界
  draw.rect(P(0, 0), P(941, 164), fill: white, stroke: none)

  // ===================================================================
  // 一、反应物：10-十一烯酸甲酯 CH2=CH-(CH2)8-C(=O)OCH3
  //     SMILES: COC(=O)CCCCCCCCC=C（mirror: horizontal 使 C=C 在左、酯基在右）
  // ===================================================================
  mol("COC(=O)CCCCCCCCC=C", 141, 69, 0.41, font-size: 10pt, mirror: "horizontal")

  // ===================================================================
  // 二、第二种反应物：+ HSi(OEt)3（原文缩写分子式，保留文本）
  // ===================================================================
  caption-text(288, 77, [+], size: 11pt)
  caption-text(345, 76, [HSi(OEt)#sub[3]], size: 11pt)

  // ===================================================================
  // 三、反应箭头与条件
  // ===================================================================
  {
    // 长箭头：y = 77，x 397 → 586，箭头尖为开口 V 形
    let ay = 77
    draw.line(P(397, ay), P(583, ay), stroke: bond-stroke)
    draw.line(P(570, ay - 5), P(588, ay), P(570, ay + 5), stroke: bond-stroke)
    // 催化剂（箭头上方）
    caption-text(491, 50, [H#sub[2]PtCl#sub[6]], size: 10.5pt)
    // 溶剂与温度（箭头下方三行）
    caption-text(495, 100, [propylene carbonate/])
    caption-text(495, 123, [toluene/cyclohexane])
    caption-text(482, 145, [T = 80°C])
  }

  // ===================================================================
  // 四、产物：(EtO)3Si-(CH2)10-C(=O)OCH3
  //     SMILES: COC(=O)CCCCCCCCCC[Si](OCC)(OCC)(OCC)
  //     mirror: horizontal 使 Si 在左、碳链与甲酯向右延伸
  // ===================================================================
  mol("COC(=O)CCCCCCCCCC[Si](OCC)(OCC)(OCC)", 740, 76, 0.417, font-size: 10pt, mirror: "horizontal")

  // 收率与反应时间标注
  caption-text(785, 112, text(weight: "bold")[Y = 80%], size: 10.5pt)
  caption-text(785, 137, text(weight: "bold")[after 15 seconds], size: 10.5pt)
}))
