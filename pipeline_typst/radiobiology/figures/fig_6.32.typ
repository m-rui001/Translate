// =====================================================================
// 图 6.32 —— 基于射频四极场（RFQ）/漂移管（SCDTL/CCL）的离子加速结构
// 原图：fig_6.32.png（934×1276 px）
// 纯 CeTZ 手绘：(a) 交变电压漂移管与加速间隙示意；(b) 低/中/高能段
// 加速结构串列；(c) 耦合腔加速结构剖面；(d) 耦合腔与加速腔剖面。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 934
#let H = 1276
#let wcm = 14
#let u = wcm / W * 1cm
#set page(width: wcm * 1cm, height: H * u, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 蓝/橙小箭头
#let sarr(x1, y1, x2, y2, color, thick: 2.4pt) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: color, thickness: thick))
  let dx = x2 - x1
  let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  draw.line(P(x2, y2), P(x2 - ux * 10, y2 - uy * 10 - 5), stroke: (paint: color, thickness: thick))
  draw.line(P(x2, y2), P(x2 - ux * 10, y2 - uy * 10 + 5), stroke: (paint: color, thickness: thick))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 漂移管加速 =================
  T(14, 32, [*a*], size: 12pt)
  T(130, 20, [无场], size: 11pt)
  T(130, 38, [漂移空间], size: 11pt)
  T(520, 20, [加速], size: 11pt, anchor: "west")
  // 四个漂移管
  for k in range(4) {
    let x = 70 + k * 112
    draw.rect(P(x, 88), P(x + 86, 148), fill: rgb("#9a9a9a"), stroke: rgb("#555555"))
    let s = if calc.rem(k, 2) == 0 { "−" } else { "+" }
    T(x + 43, 104, s, size: 16pt, fill: rgb("#2a4a9a"))
    let s2 = if calc.rem(k, 2) == 0 { "+" } else { "−" }
    T(x + 43, 136, s2, size: 16pt, fill: rgb("#d97a2a"))
  }
  // 间隙中的相反方向箭头
  for k in range(3) {
    let x = 160 + k * 112
    sarr(x + 4, 106, x + 26, 106, rgb("#2a4a9a"))
    sarr(x + 26, 132, x + 4, 132, rgb("#d97a2a"))
  }
  // 束流虚线 + 右箭头
  for j in range(36) {
    draw.line(P(20 + j * 22, 118), P(38 + j * 22, 118), stroke: (paint: rgb("#333333"), thickness: 1.4pt))
  }
  draw.line(P(820, 118), P(856, 118), stroke: (paint: black, thickness: 2.4pt))
  draw.line(P(856, 118), P(840, 108), stroke: 2.4pt)
  draw.line(P(856, 118), P(840, 128), stroke: 2.4pt)
  // 底部连接线与电压源
  let yb = 176
  for k in range(4) {
    let x = 70 + k * 112 + 43
    draw.line(P(x, 148), P(x, yb), stroke: (paint: rgb("#555555"), thickness: 1.6pt))
  }
  draw.line(P(70, yb), P(822, yb), stroke: (paint: rgb("#555555"), thickness: 1.6pt))
  draw.line(P(120, yb), P(120, 200), stroke: (paint: rgb("#555555"), thickness: 1.6pt))
  draw.line(P(510, yb), P(510, 200), stroke: (paint: rgb("#555555"), thickness: 1.6pt))
  draw.line(P(120, 200), P(510, 200), stroke: (paint: rgb("#555555"), thickness: 1.6pt))
  draw.circle(P(120, 218), radius: 16 * u, fill: white, stroke: (paint: rgb("#555555"), thickness: 1.6pt))
  let sp = ()
  for i in range(16) {
    let t = i / 15
    sp.push(P(110 + t * 20, 218 - 6 * calc.sin(t * 360deg)))
  }
  draw.line(..sp, stroke: (paint: rgb("#555555"), thickness: 1.6pt))
  T(100, 244, [V], size: 10pt, anchor: "east")

  // ================= (b) 加速器串列 =================
  T(14, 296, [*b*], size: 12pt)
  draw.line(P(40, 360), P(886, 360), stroke: (paint: black, thickness: 3.4pt))
  draw.line(P(886, 360), P(866, 350), stroke: 3.4pt)
  draw.line(P(886, 360), P(866, 370), stroke: 3.4pt)
  // 离子源
  draw.rect(P(34, 346), P(48, 374), fill: rgb("#111111"), stroke: none)
  let ion = ()
  for i in range(16) {
    let t = i / 16
    ion.push(P(34, 374 + t * 62))
  }
  draw.line(..ion, stroke: (paint: black, thickness: 2pt))
  // 文字竖排 Ion source
  draw.content(P(20, 432), text(size: 10pt, rotate(-90deg, reflow: true)[离子源]), anchor: "center")
  // RFQ
  draw.rect(P(60, 344), P(100, 376), fill: rgb("#3a4a9a"), stroke: none, radius: 4pt)
  T(80, 328, [RFQ], size: 10pt)
  // SCDTL 绿色块
  for k in range(3) {
    draw.rect(P(126 + k * 52, 344), P(168 + k * 52, 376), fill: rgb("#1a9a4a"), stroke: rgb("#0a5a2a"))
  }
  T(252, 328, [SCDTL 结构], size: 11pt)
  // CCL 橙色块
  for k in range(16) {
    draw.rect(P(300 + k * 34, 344), P(326 + k * 34, 376), fill: rgb("#e08a2a"), stroke: rgb("#9a5a1a"))
  }
  T(618, 328, [CCL 结构], size: 11pt)
  // 能量文字
  T(86, 406, [低能], size: 10pt)
  T(232, 406, [中能], size: 10pt)
  T(620, 406, [高能], size: 10pt)
  T(86, 452, "<5MeV", size: 10pt)
  T(222, 452, [5MeV - 70 MeV], size: 10pt)
  T(618, 452, [70MeV - 250 MeV], size: 10pt)
  // 引线
  draw.line(P(520, 46), P(520, 86), stroke: (paint: black, thickness: 1.4pt))
  T(520, 40, [加速], size: 10pt)

  // ================= (c) 耦合腔剖面 =================
  T(14, 520, [*c*], size: 12pt)
  // 外壁灰框
  draw.rect(P(32, 500), P(388, 800), fill: rgb("#e8e8e8"), stroke: (paint: rgb("#333333"), thickness: 2pt))
  // 橙色加速腔体：下方大腔 + 三个上方柱状耦合腔
  draw.rect(P(46, 690), P(374, 770), fill: rgb("#f2c06a"), stroke: rgb("#b88a2a"))
  for k in range(3) {
    let x = 46 + k * 110
    draw.rect(P(x + 8, 512), P(x + 100, 690), fill: rgb("#f2c06a"), stroke: rgb("#b88a2a"))
  }
  // 中间漂移管间隙（灰色圆凸）
  for k in range(4) {
    let x = 46 + k * 110
    draw.circle(P(x, 664), radius: 44 * u, fill: rgb("#c8c8c8"), stroke: rgb("#777777"))
  }
  for k in range(3) {
    let x = 138 + k * 110
    draw.circle(P(x, 690), radius: 30 * u, fill: rgb("#d8d8d8"), stroke: rgb("#777777"))
  }
  // 蓝色束流线（向右箭头）
  for j in range(30) {
    draw.line(P(22 + j * 13, 660), P(30 + j * 13, 660), stroke: (paint: rgb("#2a4a9a"), thickness: 2pt))
  }
  draw.line(P(496, 660), P(500, 660), stroke: 2pt)
  // 标注
  T(470, 690, [无场], size: 13pt, anchor: "west")
  T(470, 718, [漂移空间], size: 13pt, anchor: "west")
  draw.line(P(440, 700), P(408, 700), stroke: (paint: black, thickness: 1.6pt))
  T(286, 848, [加速腔], size: 13pt)
  draw.line(P(216, 824), P(216, 780), stroke: (paint: black, thickness: 1.6pt))

  // ================= (d) 耦合腔与加速腔剖面 =================
  T(14, 920, [*d*], size: 12pt)
  // 外壁灰框（带上下凸起）
  let outline = (
    P(44, 980), P(180, 980), P(180, 942), P(260, 942), P(260, 972), P(382, 972), P(382, 1130),
    P(274, 1130), P(274, 1190), P(274, 1270), P(44, 1270),
  )
  // 简化：主灰块 + 上下橙色腔
  draw.rect(P(36, 976), P(388, 1170), fill: rgb("#e0e0e0"), stroke: (paint: rgb("#333333"), thickness: 2pt))
  // 四个橙色加速腔（圆角大腔）
  for k in range(4) {
    let x = 46 + k * 86
    draw.circle(P(x + 43, 1070), radius: 40 * u, fill: rgb("#f2c06a"), stroke: rgb("#b88a2a"))
    draw.rect(P(x + 6, 1070), P(x + 80, 1160), fill: rgb("#f2c06a"), stroke: rgb("#b88a2a"))
  }
  // 中央耦合腔上凸
  draw.rect(P(180, 946), P(274, 1040), fill: rgb("#f2c06a"), stroke: rgb("#b88a2a"))
  draw.circle(P(227, 1060), radius: 34 * u, fill: rgb("#c8c8c8"), stroke: rgb("#777777"))
  // 漂移管间隙
  for k in range(3) {
    let x = 172 + k * 64
    draw.circle(P(x, 1060), radius: 20 * u, fill: rgb("#c8c8c8"), stroke: rgb("#777777"))
  }
  // 蓝色束流
  for j in range(34) {
    draw.line(P(8 + j * 14, 1058), P(16 + j * 14, 1058), stroke: (paint: rgb("#2a4a9a"), thickness: 2pt))
  }
  draw.line(P(488, 1058), P(520, 1058), stroke: 2pt)
  // 标注
  T(146, 916, [耦合腔], size: 13pt)
  draw.line(P(210, 932), P(226, 984), stroke: (paint: black, thickness: 1.6pt))
  T(480, 1054, [加速腔], size: 13pt, anchor: "west")
  draw.line(P(446, 1054), P(408, 1054), stroke: (paint: black, thickness: 1.6pt))
  T(230, 1232, [无场], size: 13pt)
  T(230, 1260, [漂移空间], size: 13pt)
  draw.line(P(170, 1220), P(148, 1090), stroke: (paint: black, thickness: 1.6pt))
})
