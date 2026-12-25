// =====================================================================
// 图 ch05_shedding —— 马匹排卵强度分区：低度/中度/高度（epg 范围）
// 原图：ch05_shedding.png（1000 × 1000 px）
// 浅灰大圆内以两块深浅扇形表示中/高排卵区，中央为红马剪影（黄色外描边）
// =====================================================================
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 12 / 1000
#let P(x, y) = (x * u, -y * u)

// 配色
#let base-grey = rgb("#dadada")
#let wedge-mid = rgb("#b5b5b5")
#let wedge-dark = rgb("#9b9b9b")
#let maroon = rgb("#a01030")
#let gold = rgb("#ffd24a")
#let label-ink = rgb("#8a1220")

// 扇形：圆心 (cx,cy)、半径 r、角度 a1..a2（数学角：0°向右、逆时针为正）
#let wedge(cx, cy, r, a1, a2, fill) = {
  let pts = (P(cx, cy),)
  let n = 24
  for i in range(n + 1) {
    let a = (a1 + (a2 - a1) * i / n) * 1deg
    pts.push(P(cx + r * calc.cos(a), cy - r * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: none)
}

// 马的剪影（面朝左），dx,dy 为整体偏移，fill 为填充色
#let horse(dx, dy, fill, with-eye: false) = {
  let Q(x, y) = P(x + dx, y + dy)
  // 尾巴（长而下垂）
  draw.catmull(
    Q(716, 476), Q(744, 520), Q(750, 584), Q(744, 650), Q(748, 694),
    Q(730, 686), Q(718, 640), Q(712, 580), Q(704, 520), close: true, fill: fill, stroke: none,
  )
  // 躯干 + 颈 + 头（面朝左）
  draw.catmull(
    Q(296, 428), Q(300, 398), Q(322, 372), Q(346, 352), Q(360, 348),
    Q(378, 368), Q(410, 376), Q(470, 382), Q(540, 388), Q(620, 404),
    Q(692, 436), Q(732, 480), Q(722, 532), Q(668, 558), Q(590, 550),
    Q(510, 540), Q(460, 536), Q(430, 502), Q(412, 466), Q(386, 468),
    Q(360, 476), Q(332, 470), Q(306, 462), close: true, fill: fill, stroke: none,
  )
  // 耳朵
  draw.line(Q(346, 358), Q(336, 336), Q(362, 352), close: true, fill: fill, stroke: none)
  // 颈鬃（左侧一簇）
  draw.catmull(Q(368, 372), Q(376, 396), Q(398, 410), Q(380, 416), Q(360, 392), close: true, fill: fill, stroke: none)
  // 前腿（近）
  draw.catmull(Q(424, 500), Q(420, 574), Q(430, 652), Q(416, 692), Q(430, 708), Q(458, 704), Q(464, 676), Q(452, 600), Q(456, 524), close: true, fill: fill, stroke: none)
  // 前腿（远）
  draw.catmull(Q(462, 520), Q(470, 590), Q(484, 654), Q(480, 690), Q(496, 710), Q(522, 702), Q(516, 668), Q(502, 598), Q(498, 536), close: true, fill: fill, stroke: none)
  // 后腿（近）
  draw.catmull(Q(620, 540), Q(632, 604), Q(622, 660), Q(600, 690), Q(614, 710), Q(652, 708), Q(670, 686), Q(650, 662), Q(650, 600), Q(658, 536), close: true, fill: fill, stroke: none)
  // 后腿（远）
  draw.catmull(Q(674, 540), Q(700, 602), Q(702, 660), Q(690, 696), Q(708, 714), Q(746, 704), Q(752, 682), Q(730, 662), Q(726, 604), Q(716, 524), close: true, fill: fill, stroke: none)
  if with-eye {
    draw.circle(Q(328, 402), radius: 6 * u, fill: gold, stroke: none)
  }
}

// 黄色标签框 + 两行文字
#let label-box(x1, y1, x2, y2, l1, l2) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: gold, stroke: none)
  let cx = (x1 + x2) / 2
  draw.content(P(cx, y1 + 38), anchor: "center", text(size: 10pt, weight: "bold", fill: label-ink)[#l1])
  draw.content(P(cx, y1 + 72), anchor: "center", text(size: 9.6pt, fill: label-ink)[#l2])
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1000, 1000), fill: white, stroke: none)

  // 浅灰大圆（低度区为底色）
  draw.circle(P(490, 525), radius: 306 * u, fill: base-grey, stroke: none)
  // 中度排卵区：左上方较浅扇形（115.7° → 90°）
  wedge(490, 525, 306, 90, 116, wedge-mid)
  // 高度排卵区：右上方较深扇形（90° → 50.5°）
  wedge(490, 525, 306, 50.5, 90, wedge-dark)

  // 马的黄色外描边（右下偏移）与酒红主体
  horse(12, 8, gold)
  horse(0, 0, maroon, with-eye: true)

  // 三个黄色标签框
  label-box(110, 140, 460, 228, "中度排卵马匹", "（200 – 500 epg）")
  label-box(540, 145, 830, 228, "高度排卵马匹", "（>500 epg）")
  label-box(355, 805, 645, 900, "低度排卵马匹", "（0 – 200 epg）")
})
