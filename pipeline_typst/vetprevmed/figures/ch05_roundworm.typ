// =====================================================================
// 图 ch05_roundworm —— 肺线虫（圆线虫）生活史循环示意图
// 原图：ch05_roundworm.png（499 × 505 px）
// 线描循环：犬咳出虫卵 → 粪便中 L1/L2 → 草地 L3 → 经胃淋巴至肺 → 成虫产卵
// =====================================================================
#set page(width: 11cm, height: 505 / 499 * 11cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 11 / 499
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#111111")
#let line-col = (paint: ink, thickness: 1.3pt)
#let thin = (paint: ink, thickness: 0.9pt)

// 直线箭头
#let arrow(x1, y1, x2, y2, sw: 1.4pt) = {
  draw.line(P(x1, y1), P(x2, y2), mark: (end: ">", fill: ink, scale: 1.7), stroke: (paint: ink, thickness: sw))
}
// 弯曲箭头
#let carrow(a, b, c, sw: 1.4pt) = {
  draw.catmull(a, b, c, mark: (end: ">", fill: ink, scale: 1.7), stroke: (paint: ink, thickness: sw))
}

// 一个幼虫圆：cx,cy 圆心 r 半径，larva 曲线控制点
#let larva-circle(cx, cy, r, wobble) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: line-col)
  // 圆内几条弯曲幼虫线（示意）
  for k in range(wobble) {
    let oy = (k - (wobble - 1) / 2) * (r * 0.5)
    draw.catmull(
      P(cx - r * 0.55, cy + oy + r * 0.18),
      P(cx - r * 0.2, cy + oy - r * 0.2),
      P(cx + r * 0.15, cy + oy + r * 0.14),
      P(cx + r * 0.52, cy + oy - r * 0.12),
      stroke: (paint: ink, thickness: 1.1pt),
    )
  }
}

// 草丛：x1..x2 基部，y 地面，高 h，几簇尖叶
#let grass(x1, x2, y, h, n) = {
  let w = (x2 - x1) / n
  for i in range(n) {
    let bx = x1 + i * w
    let hh = h * (0.7 + 0.3 * calc.abs(calc.sin(i * 1.7 + 0.4)))
    draw.line(P(bx, y), P(bx + w * 0.30, y - hh), P(bx + w * 0.62, y - hh * 0.45), P(bx + w * 0.86, y - hh * 0.9), P(bx + w * 0.95, y), close: true, fill: ink, stroke: none)
  }
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(499, 505), fill: white, stroke: none)

  // ============ 左上：犬头侧面（咳出虫卵被吞下） ============
  draw.catmull(
    P(84, 136), P(84, 92), P(98, 62), P(118, 56), P(134, 64), P(148, 78),
    P(166, 90), P(182, 106), P(178, 120), P(160, 122), P(150, 134),
    P(132, 144), P(108, 146), P(92, 142),
    close: true, fill: white, stroke: line-col,
  )
  // 耳朵
  draw.line(P(108, 58), P(108, 38), P(126, 56), close: true, fill: white, stroke: line-col)
  // 眼
  draw.circle(P(132, 88), radius: 2.6 * u, fill: ink, stroke: none)
  // 口腔 → 食道下行的弯箭头（被吞下）
  draw.catmull(P(160, 130), P(142, 152), P(128, 172), mark: (end: ">", fill: ink, scale: 1.6), stroke: thin)

  // ============ 上方：两只放牧动物线描（宿主） ============
  // 左侧动物
  draw.catmull(P(182, 118), P(200, 104), P(250, 102), P(300, 108), P(322, 124), P(322, 156), P(300, 172), P(250, 176), P(200, 172), P(184, 152), close: true, fill: white, stroke: line-col)
  draw.line(P(200, 170), P(196, 248), P(214, 248), P(216, 172), stroke: line-col)
  draw.line(P(288, 172), P(290, 246), P(310, 246), P(308, 168), stroke: line-col)
  draw.catmull(P(320, 132), P(340, 128), P(352, 140), P(340, 152), P(322, 152), close: true, fill: white, stroke: line-col)
  // 右侧动物（面向左）
  draw.catmull(P(352, 124), P(380, 112), P(430, 112), P(474, 120), P(486, 140), P(484, 172), P(450, 186), P(400, 186), P(360, 180), P(350, 156), close: true, fill: white, stroke: line-col)
  draw.line(P(368, 180), P(364, 254), P(384, 254), P(384, 180), stroke: line-col)
  draw.line(P(450, 184), P(452, 252), P(472, 252), P(470, 176), stroke: line-col)
  draw.catmull(P(350, 132), P(330, 130), P(318, 144), P(332, 154), P(352, 152), close: true, fill: white, stroke: line-col)

  // ============ 右上：肺（螺旋状线条） ============
  draw.circle(P(392, 138), radius: 46 * u, fill: white, stroke: line-col)
  // 肺部螺旋（由外向内）
  let spiral = ()
  for i in range(40) {
    let t = i / 39
    let ang = t * 2.1 * 360deg
    let r = 40 * (1 - 0.82 * t)
    spiral.push(P(392 + r * calc.cos(ang), 138 + r * 0.82 * calc.sin(ang)))
  }
  draw.line(..spiral, stroke: (paint: ink, thickness: 1.5pt))
  // 胃/肠道虚线箭头：左动物 → 肺
  draw.catmull(P(322, 140), P(348, 152), P(370, 160), stroke: (paint: ink, thickness: 1.0pt, dash: "dashed"))
  // 肺 → 上行虚线箭头
  draw.catmull(P(420, 100), P(432, 70), P(420, 44), mark: (end: ">", fill: ink, scale: 1.6), stroke: thin)

  // ============ 中部左侧：L3 感染性幼虫圆 ============
  draw.circle(P(84, 258), radius: 30 * u, fill: white, stroke: line-col)
  // 黑色新月形（露滴阴影）
  draw.catmull(P(76, 232), P(100, 244), P(108, 268), P(94, 286), P(78, 280), P(72, 256), close: true, fill: ink, stroke: none)
  // 圆内幼虫
  draw.catmull(P(80, 252), P(90, 246), P(86, 262), P(96, 268), stroke: (paint: white, thickness: 1.6pt))
  // 纵向长箭头（草地 → 露滴）
  arrow(88, 444, 88, 296, sw: 2.2pt)
  // 露滴 → 上方 / 横向循环箭头
  arrow(60, 238, 74, 180, sw: 1.6pt)

  // ============ 中下部：三个幼虫圆 ============
  // 草地上的 L3 幼虫
  larva-circle(126, 344, 37, 3)
  // 粪块上的 L2 幼虫
  larva-circle(210, 350, 37, 3)
  // 真菌上的 L1 幼虫
  larva-circle(390, 362, 37, 4)

  // ============ 底部：草地 + 羊与粪便 ============
  // 草丛（三簇）
  grass(52, 190, 484, 70, 5)
  grass(200, 340, 484, 72, 5)
  grass(348, 470, 484, 66, 4)
  // 底部地平线
  draw.line(P(40, 486), P(472, 486), stroke: (paint: ink, thickness: 1.4pt))
  // 草地 → L3 圆的箭头（左下）
  arrow(104, 430, 126, 384, sw: 1.3pt)
  // 草地 → L2 圆的箭头
  arrow(232, 430, 214, 390, sw: 1.3pt)
  // 草地 → L1 圆的箭头（右）
  arrow(420, 436, 398, 392, sw: 1.3pt)
  // 底部横向箭头（草地间）
  arrow(196, 470, 150, 470, sw: 2.0pt)

  // 右下：羊（白色云朵形身体 + 黑头 + 腿）
  draw.catmull(
    P(400, 448), P(412, 430), P(436, 426), P(456, 436), P(476, 430), P(490, 448),
    P(486, 468), P(464, 480), P(438, 474), P(414, 478), P(398, 466), close: true, fill: white, stroke: line-col,
  )
  draw.catmull(P(398, 452), P(384, 448), P(374, 462), P(382, 474), P(398, 470), close: true, fill: white, stroke: line-col)
  draw.line(P(420, 476), P(418, 492), stroke: line-col)
  draw.line(P(470, 476), P(472, 492), stroke: line-col)
  // 羊粪落到 L1 圆的弯箭头
  draw.catmull(P(402, 420), P(396, 392), P(394, 386), mark: (end: ">", fill: ink, scale: 1.6), stroke: thin)
  // 右侧上行长弧箭头（L1 → 宿主）
  draw.catmull(P(446, 390), P(490, 320), P(486, 200), mark: (end: ">", fill: ink, scale: 2.0), stroke: (paint: ink, thickness: 1.6pt))

  // ============ 文字标注（与原图逐条对应） ============
  // 左上：咳出虫卵
  draw.content(P(80, 30), anchor: "center", text(size: 6.8pt)[虫卵从肺部#linebreak()咳至口腔#linebreak()并被吞下])
  // 上方：虫卵孵化
  draw.content(P(368, 44), anchor: "center", text(size: 6.8pt)[虫卵经过肠道时#linebreak()孵化成为幼虫])
  // 中部：成虫寄生
  draw.content(P(196, 138), anchor: "center", text(size: 6.8pt)[成虫寄生于肺部#linebreak()并产卵])
  // 中部右：移行至肺
  draw.content(P(366, 214), anchor: "center", text(size: 6.8pt)[摄入的幼虫穿过胃，#linebreak()经淋巴移行至肺])
  // 左侧：露滴中的 L3
  draw.content(P(86, 214), anchor: "center", text(size: 6.8pt)[露滴中的#linebreak()感染性 L3 幼虫])
  // 三个圆的标签
  draw.content(P(150, 306), anchor: "center", text(size: 6.8pt)[草地上的 L3 幼虫])
  draw.content(P(238, 305), anchor: "center", text(size: 6.8pt)[粪块上的 L2 幼虫])
  draw.content(P(392, 302), anchor: "center", text(size: 6.8pt)[真菌上的 L1 幼虫#linebreak()在粪块中生长])
})
