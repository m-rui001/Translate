// =====================================================================
// 图 3.51 —— 主要细胞功能及高频基因示意图
// DNA 损伤应答、细胞周期检查点、MAPK 级联、肌动蛋白成核、
// 线粒体凋亡与角质形成细胞分化；基因名保留原缩写。
// 原为 fig_3.51.png（933×721 px），现重绘为中文标注的可编辑矢量图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 933
#set page(width: W * 1cm, height: 721 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8.5pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

#let c-dk = rgb("#4a2a6a")
#let c-lt = rgb("#ece7f2")
#let c-ed = rgb("#8a6aa8")
#let c-blue = rgb("#5a7ab0")

#let gbox(x0, x1, y0, y1, lab, dark: true, size: 8.5pt) = {
  if dark {
    draw.rect(P(x0, y0), P(x1, y1), fill: c-dk, stroke: (paint: rgb("#2e1848"), thickness: 1pt), radius: 4 * u)
    T((x0 + x1) / 2, (y0 + y1) / 2, lab, size: size, fill: white, weight: "bold")
  } else {
    draw.rect(P(x0, y0), P(x1, y1), fill: c-lt, stroke: (paint: c-ed, thickness: 1pt), radius: 4 * u)
    T((x0 + x1) / 2, (y0 + y1) / 2, lab, size: size, fill: rgb("#3a2a5a"))
  }
}
#let lbox(x0, x1, y0, y1, lab, size: 8.5pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#f8f4ff"), stroke: (paint: c-ed, thickness: 1.2pt), radius: 5 * u)
  T((x0 + x1) / 2, (y0 + y1) / 2, lab, size: size, fill: rgb("#3a2a5a"))
}
#let arrow(x0, y0, x1, y1, col: rgb("#7a6a90"), w: 1.3pt, dash: none) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: (paint: col, thickness: w, dash: dash))
  let ang = calc.atan2(y1 - y0, x1 - x0)
  for da in (150deg, -150deg) {
    let a = ang + da
    draw.line(P(x1, y1), P(x1 + 9 * calc.cos(a), y1 + 9 * calc.sin(a)), stroke: (paint: col, thickness: w))
  }
}
#let tbar(x0, y0, x1, y1, col: rgb("#7a6a90"), w: 1.3pt) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: (paint: col, thickness: w))
  let ang = calc.atan2(y1 - y0, x1 - x0) + 90deg
  draw.line(P(x1 - 9 * calc.cos(ang), y1 - 9 * calc.sin(ang)), P(x1 + 9 * calc.cos(ang), y1 + 9 * calc.sin(ang)), stroke: (paint: col, thickness: w))
}

#context canvas({
  // 外框
  draw.rect(P(6, 6), P(927, 715), fill: rgb("#fcfbfd"), stroke: (paint: c-dk, thickness: 1.8pt), radius: 16 * u)

  // ================= 左上：细胞周期检查点 =================
  let wx = 108
  let wy = 92
  let wr = 40
  for k in range(4) {
    let a0 = (k * 90 - 90) * 1deg
    let a1 = ((k + 1) * 90 - 90) * 1deg
    let pts = ()
    for i in range(13) {
      let a = a0 + (a1 - a0) * i / 12
      pts.push(P(wx + wr * calc.cos(a), wy + wr * calc.sin(a)))
    }
    let col = (rgb("#6aa8e0"), rgb("#e8a05a"), rgb("#7fc07a"), rgb("#b07ac0")).at(k)
    draw.line(..pts, stroke: (paint: col, thickness: 6pt))
  }
  draw.circle(P(wx, wy), radius: 17 * u, fill: white, stroke: rgb("#888888") + 0.8pt)
  T(wx, wy, [周期], size: 8pt)
  T(wx, 154, [G₁/S 检查点], size: 9pt, weight: "bold", fill: c-dk)
  arrow(148, 106, 246, 170, col: c-blue)

  // ================= 顶部中央：DNA 损伤 =================
  // 闪电
  let bolt = ((290, 112), (308, 112), (292, 138), (306, 138), (284, 168), (295, 144), (281, 144))
  for i in range(bolt.len() - 1) {
    draw.line(P(bolt.at(i).at(0), bolt.at(i).at(1)), P(bolt.at(i + 1).at(0), bolt.at(i + 1).at(1)), stroke: (paint: rgb("#e0a020"), thickness: 2.4pt))
  }
  // DNA 双螺旋
  let d1 = ()
  let d2 = ()
  for i in range(41) {
    let xx = 236 + i * 3
    let ph = i / 40 * 2 * calc.pi * 2
    d1.push(P(xx, 188 + 14 * calc.sin(ph)))
    d2.push(P(xx, 188 - 14 * calc.sin(ph)))
  }
  draw.line(..d1, stroke: (paint: rgb("#6a5a9a"), thickness: 2pt))
  draw.line(..d2, stroke: (paint: rgb("#6a5a9a"), thickness: 2pt))
  for i in (0, 5, 10, 15, 20, 25, 30, 35, 40) {
    draw.line(d1.at(i), d2.at(i), stroke: (paint: rgb("#b0a4c8"), thickness: 1pt))
  }
  T(295, 240, [DNA 损伤], size: 11pt, weight: "bold", fill: c-dk)

  // DNA 损伤应答基因簇
  T(490, 48, [DNA 损伤应答], size: 9pt, weight: "bold", fill: c-dk)
  gbox(430, 550, 66, 92, [TP53BP1], dark: true)
  gbox(430, 550, 100, 126, [RAD17], dark: true)
  gbox(430, 550, 134, 160, [DDB2], dark: true)
  gbox(430, 550, 168, 194, [PRKDC], dark: true)
  arrow(360, 196, 426, 155, col: c-blue)

  // ================= 右上：线粒体与凋亡 =================
  // 线粒体
  draw.circle(P(782, 138), radius: (72 * u, 38 * u), fill: rgb("#f2c8d6"), stroke: rgb("#a05a7a") + 1.6pt)
  let cr = ()
  for i in range(31) {
    let xx = 730 + i * 3.4
    let yy = 138 + 22 * calc.sin(i / 30 * 4 * calc.pi)
    cr.push(P(xx, yy))
  }
  draw.line(..cr, stroke: (paint: rgb("#c27a96"), thickness: 1.8pt))
  T(782, 92, [线粒体], size: 9pt, weight: "bold", fill: c-dk)
  arrow(558, 116, 706, 132, col: c-blue, dash: "dashed")
  // BAX / BCL2L2
  gbox(708, 782, 204, 230, [BAX], dark: false)
  gbox(800, 886, 204, 230, [BCL2L2], dark: true)
  arrow(760, 178, 744, 202)
  arrow(800, 178, 842, 202)
  lbox(790, 882, 272, 306, [细胞凋亡], size: 9pt)
  arrow(745, 232, 824, 268)
  arrow(844, 232, 846, 268)

  // ================= 中左：DNA 修复 =================
  gbox(38, 104, 270, 296, [UBE2B], dark: false)
  gbox(132, 204, 270, 296, [PCNA], dark: true)
  tbar(104, 283, 130, 283)
  arrow(252, 222, 168, 266, col: c-blue)
  T(170, 324, [DNA 修复], size: 8.5pt, fill: c-dk)

  // ================= 中部：TP53 / GADD45A / PPMD1 =================
  gbox(300, 372, 302, 328, [TP53], dark: false)
  arrow(295, 248, 326, 299, col: c-blue)
  gbox(428, 514, 302, 328, [GADD45A], dark: true)
  arrow(374, 315, 424, 315)
  gbox(630, 706, 302, 328, [PPMD1], dark: true)
  arrow(516, 315, 626, 315)

  // MEKK4 / MAPK 级联
  gbox(520, 602, 390, 416, [MEKK4], dark: true)
  arrow(468, 330, 552, 388)
  gbox(398, 500, 470, 496, [MAPK8/9], dark: false)
  T(449, 514, [（JNK1/2）], size: 8pt, fill: rgb("#555555"))
  arrow(444, 330, 446, 466)
  gbox(624, 716, 470, 496, [MAPK14], dark: false)
  T(670, 514, [（p38）], size: 8pt, fill: rgb("#555555"))
  arrow(564, 418, 652, 468)
  tbar(668, 330, 670, 462)

  // PRKCH / CEBPA
  gbox(790, 872, 470, 496, [PRKCH], dark: true)
  gbox(790, 872, 560, 586, [CEBPA], dark: true)
  arrow(700, 498, 806, 556)
  arrow(831, 498, 831, 556)

  // 结局
  lbox(350, 574, 596, 636, [增殖、存活与分化调控], size: 8.5pt)
  arrow(448, 498, 462, 594)
  lbox(752, 916, 630, 672, [角质形成细胞分化], size: 8pt)
  arrow(831, 588, 836, 628)

  // ================= 左下：肌动蛋白成核 =================
  T(112, 374, [肌动蛋白成核], size: 9pt, weight: "bold", fill: c-dk)
  gbox(38, 146, 394, 420, [WASL], dark: false)
  gbox(38, 146, 438, 464, [ARPC1B], dark: true)
  gbox(38, 186, 482, 512, [Arp2/3 复合物], dark: false, size: 7.5pt)
  arrow(92, 422, 92, 436)
  arrow(100, 466, 100, 480)
  // 肌动蛋白丝（小球链）
  for i in range(6) {
    draw.circle(P(214 + i * 17, 492 - i * 5), radius: 6 * u, fill: rgb("#b0a0c8"), stroke: rgb("#7a6a90") + 0.6pt)
  }
  arrow(190, 494, 207, 492)
  T(270, 474, [肌动蛋白丝], size: 8pt, fill: rgb("#555555"))
  arrow(268, 258, 186, 390, col: c-blue, dash: "dashed")

  // ================= 图例 =================
  gbox(32, 178, 678, 708, [模型中的基因], dark: true, size: 8.5pt)
  draw.rect(P(198, 678), P(342, 708), fill: c-lt, stroke: (paint: c-ed, thickness: 1pt), radius: 4 * u)
  T(270, 693, [模型外的基因], size: 8.5pt, fill: rgb("#3a2a5a"))
})
