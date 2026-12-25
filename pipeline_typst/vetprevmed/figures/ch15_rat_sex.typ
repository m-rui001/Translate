// =====================================================================
// 图 ch15_rat_sex —— 大鼠性别鉴定：仰卧保定下雌性（左）与雄性（右）外生殖器
// 原图：ch15_rat_sex.png（1382 × 692 px）
// 黑白线描；左下标“雌性”、右下标“雄性”
// =====================================================================
#set page(width: 12cm, height: 692 / 1382 * 12cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 12 / 1382
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#111111")
#let ln = (paint: ink, thickness: 1.8pt)
#let ln-thin = (paint: ink, thickness: 1.3pt)

// 仰卧大鼠线描：ox,oy 原点偏移，male 是否雄性
#let rat-under(ox, oy, male: false) = {
  let Q(x, y) = P(ox + x, oy + y)

  // 身体外轮廓（四肢向上张开，躯干向下收窄至尾根）
  draw.catmull(
    Q(120, 140), Q(170, 100), Q(230, 120), Q(256, 200), Q(270, 280),
    Q(282, 240), Q(300, 150), Q(340, 110), Q(420, 120), Q(464, 190),
    Q(460, 290), Q(420, 360), Q(370, 410), Q(330, 450), Q(320, 500),
    Q(290, 520), Q(260, 500), Q(248, 450), Q(200, 400), Q(150, 340),
    Q(116, 260), close: true, fill: white, stroke: ln,
  )
  // 尾根（向下伸出）
  draw.line(Q(270, 505), Q(262, 552), stroke: ln)
  draw.line(Q(300, 512), Q(304, 556), stroke: ln)

  // 四只爪（向上，带趾）
  // 左外爪
  draw.catmull(Q(120, 140), Q(96, 90), Q(100, 46), Q(126, 30), Q(156, 46), Q(170, 96), Q(166, 150), close: true, fill: white, stroke: ln)
  for i in range(4) {
    draw.line(Q(108 + i * 14, 46), Q(102 + i * 14, 18), stroke: ln-thin)
  }
  // 左内爪
  draw.catmull(Q(250, 150), Q(232, 96), Q(238, 44), Q(266, 26), Q(296, 44), Q(308, 96), Q(296, 154), close: true, fill: white, stroke: ln)
  for i in range(4) {
    draw.line(Q(246 + i * 14, 44), Q(240 + i * 14, 14), stroke: ln-thin)
  }
  // 右内爪
  draw.catmull(Q(310, 150), Q(300, 96), Q(312, 44), Q(342, 28), Q(372, 46), Q(380, 98), Q(360, 156), close: true, fill: white, stroke: ln)
  for i in range(4) {
    draw.line(Q(322 + i * 14, 44), Q(316 + i * 14, 14), stroke: ln-thin)
  }
  // 右外爪
  draw.catmull(Q(452, 170), Q(466, 110), Q(488, 56), Q(516, 36), Q(538, 54), Q(536, 100), Q(500, 162), Q(470, 198), close: true, fill: white, stroke: ln)
  for i in range(4) {
    draw.line(Q(498 + i * 11, 54), Q(500 + i * 11, 24), stroke: ln-thin)
  }

  if male {
    // 雄性：阴囊（大椭圆，带分隔线）+ 肛门小点
    draw.catmull(Q(272, 404), Q(288, 384), Q(312, 384), Q(326, 404), Q(320, 436), Q(298, 450), Q(278, 434), close: true, fill: white, stroke: ln)
    draw.line(Q(300, 386), Q(300, 446), stroke: ln-thin)
    draw.circle(Q(300, 360), radius: 5 * u, fill: ink, stroke: none)
  } else {
    // 雌性：两列乳头（6 个黑点）+ 尿道乳头
    for (dx, dy) in ((258, 340), (300, 336), (336, 342), (264, 388), (302, 386), (340, 392)) {
      draw.circle(Q(dx, dy), radius: 7 * u, fill: ink, stroke: none)
    }
    draw.circle(Q(300, 448), radius: 7 * u, fill: ink, stroke: none)
    draw.circle(Q(300, 456), radius: 3.5 * u, fill: ink, stroke: none)
  }
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1382, 692), fill: white, stroke: none)

  // 左：雌性
  rat-under(60, 30, male: false)
  draw.content(P(78, 610), anchor: "west", text(size: 13.5pt, fill: ink)[雌性])

  // 右：雄性
  rat-under(790, 30, male: true)
  draw.content(P(1100, 610), anchor: "west", text(size: 13.5pt, fill: ink)[雄性])
})
