// =====================================================================
// 图 4.106 —— 体积传质系数 k_L a 随水相体积分数 / 颗粒质量分数的变化
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_106.png（1058×579 px）
//
// 两个并排散点图（含内嵌图例表格）：
//   (a) k_L a – 水体积分数 φ_w（0–30 vol%）：不同压力 p（40/30/15 bar）、体系
//       w/o 与 PE（0.5 wt%）、搅拌转速 n（1000/615 min⁻¹）对应的菱形/方形/圆形标记；
//   (b) k_L a – 颗粒质量分数 w（0–1.0 wt%）：不同 φ_w（25/20/10 vol%）的
//       菱形（w/o）与方形（PE）标记。
// 数据点、轴与表格位置均按原图像素直接量取绘制。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let u = 20 / 1058
#set page(width: 20cm, height: 579 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let lw(px) = px * u * 28.346 * 1pt

// 调色板（取自原图图例）
#let ink  = rgb("#1A1A1A")
#let blue  = rgb("#18B4E4")
#let green = rgb("#8CC63F")
#let orange = rgb("#F5C13D")
#let red   = rgb("#E8433F")
#let graymk = rgb("#9A9A9A")

// ---------------------------------------------------------------------
// 标记 helper（均以原图像素坐标为中心）
// ---------------------------------------------------------------------
#let diamond(x, y, r: 9, fill: ink, w: 1.3) = draw.line(
  P(x, y - r), P(x + r, y), P(x, y + r), P(x - r, y),
  close: true, fill: fill, stroke: stroke(paint: ink, thickness: lw(w)),
)
#let sq(x, y, r: 7, fill: ink, w: 1.3) = draw.rect(P(x - r, y - r), P(x + r, y + r),
  fill: fill, stroke: stroke(paint: ink, thickness: lw(w)))
#let cir(x, y, r: 7, fill: ink, w: 1.3) = draw.circle(P(x, y), radius: r * u,
  fill: fill, stroke: stroke(paint: ink, thickness: lw(w)))

// 面板坐标轴：y 范围 0–0.4，y0=500，y1=92；横向网格（0.1 步长）为浅灰
#let axes(x0, x1, xstep, xticks, xlabs) = {
  for k in range(0, 4) {
    let yy = 500 - k * 102
    draw.line(P(x0, yy), P(x1, yy), stroke: stroke(paint: rgb("#BFBFBF"), thickness: lw(1.0)))
  }
  draw.line(P(x0, 92), P(x0, 500), stroke: stroke(paint: ink, thickness: lw(1.8)))
  draw.line(P(x0, 500), P(x1, 500), stroke: stroke(paint: ink, thickness: lw(1.8)))
  let ylabs = ("0.0", "0.1", "0.2", "0.3", "0.4")
  for k in range(0, 5) {
    let yy = 500 - k * 102
    draw.line(P(x0 - 7, yy), P(x0, yy), stroke: stroke(paint: ink, thickness: lw(1.4)))
    draw.content(P(x0 - 12, yy), text(size: 11pt, ylabs.at(k)), anchor: "east")
  }
  for (i, v) in xticks.enumerate() {
    let xx = x0 + (x1 - x0) * v / xticks.last()
    draw.line(P(xx, 500), P(xx, 507), stroke: stroke(paint: ink, thickness: lw(1.4)))
    draw.content(P(xx, 522), text(size: 11pt, xlabs.at(i)), anchor: "center")
  }
  // 纵轴标题（旋转）
  draw.content(P(x0 - 64, 300), box(width: 18pt, height: 230pt,
    align(center + horizon, rotate(-90deg, origin: center,
      box(width: 250pt, text(size: 11.5pt)[Vol. mass transfer coeff. k#sub[L] a [s#super[-1]]])))), anchor: "center")
}
#let tag(x, y, letter) = {
  draw.circle(P(x, y), radius: 15 * u, fill: none, stroke: stroke(paint: ink, thickness: lw(1.6)))
  draw.content(P(x, y), text(size: 14pt, style: "italic", weight: "bold", letter), anchor: "center")
}
// 圆角图例框
#let roundbox(x0, y0, x1, y1) = draw.rect(P(x0, y0), P(x1, y1), radius: 8 * u,
  fill: white, stroke: stroke(paint: ink, thickness: lw(1.8)))

#canvas({
  draw.rect(P(0, 0), P(1058, 579), fill: white, stroke: none)

  // ================= 面板 (a) =================
  tag(32, 32, "a")
  axes(88, 523, 1, (0, 10, 20, 30), ("0", "10", "20", "30"))
  draw.content(P(305, 561), text(size: 11.5pt)[Volume fraction water φ#sub[w] [vol%]], anchor: "center")

  // 数据点
  // x = 0：w/o 菱形
  diamond(88, 296, fill: ink)
  // x = 10
  diamond(233, 302, fill: ink)
  sq(233, 326, fill: graymk)
  sq(233, 334, fill: red)
  cir(233, 446, fill: blue)
  cir(233, 458, fill: red)
  // x = 20
  diamond(379, 338, fill: ink)
  sq(379, 326, fill: graymk)
  sq(379, 345, fill: red)
  cir(379, 450, fill: blue)
  cir(379, 462, fill: red)
  // x = 25（含误差棒）
  draw.line(P(452, 316), P(452, 330), stroke: stroke(paint: ink, thickness: lw(1.4)))
  draw.line(P(446, 316), P(458, 316), stroke: stroke(paint: ink, thickness: lw(1.4)))
  sq(452, 336, fill: graymk)
  sq(452, 350, fill: red)
  cir(452, 432, fill: blue)
  cir(451, 445, fill: red)
  // x = 30
  diamond(523, 378, fill: ink)

  // 图例框（左上）
  roundbox(95, 95, 238, 248)
  let legend-a = ("water", "1-dodecene", "HDK H20", "hydrogen", "T = 90°C")
  for (i, line) in legend-a.enumerate() {
    draw.content(P(108, 122 + i * 26), text(size: 10.5pt, line), anchor: "west")
  }
  // 参数表格（右上）
  roundbox(238, 95, 523, 248)
  draw.line(P(238, 124), P(440, 124), stroke: stroke(paint: ink, thickness: lw(1.4)))
  draw.line(P(238, 150), P(523, 150), stroke: stroke(paint: ink, thickness: lw(1.4)))
  draw.line(P(238, 184), P(523, 184), stroke: stroke(paint: ink, thickness: lw(1.4)))
  draw.line(P(238, 217), P(523, 217), stroke: stroke(paint: ink, thickness: lw(1.4)))
  draw.line(P(350, 95), P(350, 248), stroke: stroke(paint: ink, thickness: lw(1.4)))
  draw.line(P(440, 95), P(440, 248), stroke: stroke(paint: ink, thickness: lw(1.4)))
  // 表头：p [bar] 与 40/30/15
  draw.content(P(294, 109), text(size: 10pt)[p [bar]], anchor: "center")
  draw.content(P(263, 137), text(size: 10pt)[40], anchor: "center")
  draw.content(P(292, 137), text(size: 10pt)[30], anchor: "center")
  draw.content(P(326, 137), text(size: 10pt)[15], anchor: "center")
  draw.content(P(395, 112), text(size: 10pt)[system], anchor: "center")
  draw.content(P(481, 109), text(size: 10pt)[n], anchor: "center")
  draw.content(P(481, 137), text(size: 10pt)[[min#super[-1]]], anchor: "center")
  // 行：w/o
  draw.content(P(395, 167), text(size: 10pt)[w/o], anchor: "center")
  diamond(263, 167, r: 8, fill: ink)
  // 行：PE（两行标记）+ 转速
  draw.content(P(395, 198), text(size: 10pt)[PE], anchor: "center")
  draw.content(P(395, 212), text(size: 10pt)[(0.5 wt%)], anchor: "center")
  sq(292, 192, r: 6.5, fill: red)
  sq(326, 192, r: 6.5, fill: graymk)
  cir(292, 226, r: 6.5, fill: red)
  cir(326, 226, r: 6.5, fill: graymk)
  draw.content(P(481, 200), text(size: 10pt)[1000], anchor: "center")
  draw.content(P(481, 232), text(size: 10pt)[615], anchor: "center")

  // ================= 面板 (b) =================
  tag(545, 32, "b")
  axes(621, 1036, 1, (0, 0.5, 1.0), ("0.0%", "0.5%", "1.0%"))
  draw.content(P(828, 561), text(size: 11.5pt)[Particle mass fraction w [wt%]], anchor: "center")

  // 数据点：x=0 菱形
  diamond(622, 323, r: 9, fill: green)
  diamond(622, 352, r: 9, fill: orange)
  diamond(622, 383, r: 9, fill: blue)
  // x=0.5 方形
  sq(828, 331, r: 8, fill: green)
  sq(828, 342, r: 8, fill: blue)
  sq(828, 354, r: 8, fill: orange)
  // x=1.0 方形
  sq(1036, 406, r: 8, fill: blue)
  sq(1036, 419, r: 8, fill: green)
  sq(1036, 448, r: 8, fill: orange)

  // 图例框（左上）
  roundbox(645, 95, 773, 248)
  let legend-b = ("water", "1-dodecene", "HDK H20", "hydrogen", "T = 90°C", [n = 1000 min#super[−1]])
  for (i, line) in legend-b.enumerate() {
    draw.content(P(656, 119 + i * 22), text(size: 9pt, line), anchor: "west")
  }
  // 参数表格（右上）
  roundbox(773, 95, 1035, 248)
  draw.line(P(773, 148), P(1035, 148), stroke: stroke(paint: ink, thickness: lw(1.4)))
  draw.line(P(873, 95), P(873, 248), stroke: stroke(paint: ink, thickness: lw(1.4)))
  draw.line(P(965, 95), P(965, 248), stroke: stroke(paint: ink, thickness: lw(1.4)))
  draw.content(P(823, 112), text(size: 10pt)[w/o], anchor: "center")
  draw.content(P(823, 131), text(size: 9.5pt)[[40 bar]], anchor: "center")
  draw.content(P(919, 112), text(size: 10pt)[PE], anchor: "center")
  draw.content(P(919, 131), text(size: 9.5pt)[[30 bar]], anchor: "center")
  draw.content(P(1000, 106), text(size: 10pt)[φ#sub[w]], anchor: "center")
  draw.content(P(1000, 131), text(size: 9.5pt)[[vol%]], anchor: "center")
  // 行：25 / 20 / 10
  diamond(823, 178, r: 8, fill: blue)
  sq(919, 178, r: 7, fill: blue)
  draw.content(P(1000, 178), text(size: 10pt)[25], anchor: "center")
  diamond(823, 206, r: 8, fill: orange)
  sq(919, 206, r: 7, fill: orange)
  draw.content(P(1000, 206), text(size: 10pt)[20], anchor: "center")
  diamond(823, 234, r: 8, fill: green)
  sq(919, 234, r: 7, fill: green)
  draw.content(P(1000, 234), text(size: 10pt)[10], anchor: "center")
})
