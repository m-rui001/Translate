// =====================================================================
// 图 ch09_equine_reinforcement —— 负强化（上，粉红框）与正强化（下，黄框）
// 原图：ch09_equine_reinforcement.png（1000 × 1000 px）
// =====================================================================
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 12 / 1000
#let P(x, y) = (x * u, -y * u)

// 配色
#let maroon = rgb("#7a0018")
#let pink = rgb("#e8566f")
#let yellow = rgb("#f9ba0b")
#let white = rgb("#ffffff")

// 负强化马剪影（面朝右）：局部 270×240，映射到 (ox,oy)
#let horse-right(ox, oy, sc, fill) = {
  let Q(x, y) = P(ox + x * sc, oy + y * sc)
  // 尾
  draw.catmull(Q(34, 68), Q(10, 104), Q(0, 150), Q(6, 205), Q(14, 230), Q(20, 198), Q(18, 158), Q(28, 118), Q(42, 90), close: true, fill: fill, stroke: none)
  // 躯干 + 颈 + 头
  draw.catmull(
    Q(30, 72), Q(70, 42), Q(140, 38), Q(175, 42), Q(200, 34), Q(220, 16),
    Q(238, 10), Q(250, 26), Q(264, 46), Q(260, 60), Q(246, 62), Q(236, 78),
    Q(228, 100), Q(212, 128), Q(185, 134), Q(130, 122), Q(80, 118), Q(42, 106), Q(26, 88),
    close: true, fill: fill, stroke: none,
  )
  // 耳
  draw.line(Q(234, 12), Q(242, 0), Q(252, 16), close: true, fill: fill, stroke: none)
  // 前腿（近、远）
  draw.catmull(Q(186, 116), Q(182, 160), Q(188, 205), Q(178, 228), Q(190, 236), Q(208, 230), Q(202, 190), Q(204, 150), Q(206, 116), close: true, fill: fill, stroke: none)
  draw.catmull(Q(210, 112), Q(214, 170), Q(220, 212), Q(214, 232), Q(228, 236), Q(242, 228), Q(236, 180), Q(234, 130), Q(232, 106), close: true, fill: fill, stroke: none)
  // 后腿（近、远）
  draw.catmull(Q(42, 98), Q(36, 140), Q(48, 180), Q(38, 215), Q(28, 234), Q(46, 240), Q(62, 232), Q(58, 180), Q(66, 140), Q(80, 108), close: true, fill: fill, stroke: none)
  draw.catmull(Q(80, 108), Q(88, 160), Q(88, 210), Q(84, 232), Q(102, 238), Q(116, 230), Q(106, 180), Q(108, 130), Q(108, 104), close: true, fill: fill, stroke: none)
}

// 正强化马剪影（低头吃草，面朝左）：局部 270×240
#let horse-graze(ox, oy, sc, fill) = {
  let Q(x, y) = P(ox + x * sc, oy + y * sc)
  // 尾
  draw.catmull(Q(238, 72), Q(256, 100), Q(262, 150), Q(256, 200), Q(248, 228), Q(240, 196), Q(242, 150), Q(234, 106), close: true, fill: fill, stroke: none)
  // 躯干
  draw.catmull(Q(78, 60), Q(120, 44), Q(180, 46), Q(230, 62), Q(250, 96), Q(242, 132), Q(210, 142), Q(160, 128), Q(110, 126), Q(80, 112), close: true, fill: fill, stroke: none)
  // 颈 + 低头
  draw.catmull(Q(96, 54), Q(70, 72), Q(48, 104), Q(34, 140), Q(26, 170), Q(36, 180), Q(48, 164), Q(56, 140), Q(74, 116), Q(98, 98), Q(112, 74), close: true, fill: fill, stroke: none)
  // 耳
  draw.line(Q(56, 74), Q(62, 52), Q(72, 68), close: true, fill: fill, stroke: none)
  // 前腿（近、远）
  draw.catmull(Q(86, 112), Q(84, 150), Q(90, 188), Q(84, 210), Q(96, 216), Q(112, 210), Q(106, 182), Q(108, 148), Q(110, 114), close: true, fill: fill, stroke: none)
  draw.catmull(Q(116, 110), Q(118, 152), Q(122, 192), Q(118, 214), Q(132, 220), Q(146, 212), Q(140, 184), Q(138, 148), Q(140, 110), close: true, fill: fill, stroke: none)
  // 后腿（近、远）
  draw.catmull(Q(196, 118), Q(192, 152), Q(200, 184), Q(194, 208), Q(206, 216), Q(222, 210), Q(216, 184), Q(218, 150), Q(224, 116), close: true, fill: fill, stroke: none)
  draw.catmull(Q(228, 112), Q(234, 150), Q(238, 190), Q(234, 214), Q(248, 220), Q(262, 212), Q(256, 184), Q(252, 146), Q(250, 108), close: true, fill: fill, stroke: none)
}

// 同心圆靶标：cx,cy 中心，色 col
#let target(cx, cy, col) = {
  for r in (25, 16, 7) {
    draw.circle(P(cx, cy), radius: r * u, fill: none, stroke: (paint: col, thickness: 2.2pt))
  }
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1000, 1000), fill: white, stroke: none)

  // ================= 上：负强化（粉红框） =================
  // 粉红外框 + 白色内框
  draw.rect(P(48, 48), P(956, 498), radius: 6 * u, fill: pink, stroke: none)
  draw.rect(P(68, 68), P(932, 478), fill: white, stroke: none)
  // 标题
  draw.content(P(520, 120), anchor: "center", text(size: 15pt, weight: "bold", fill: maroon)[负强化])
  // 分隔线
  draw.line(P(102, 154), P(900, 154), stroke: (paint: maroon, thickness: 2.6pt))
  // 马剪影（朝右）
  horse-right(125, 188, 1.0, maroon)
  // 两处压力靶标（肩部与头部）
  target(252, 290, pink)
  target(356, 248, pink)
  draw.circle(P(356, 248), radius: 5 * u, fill: white, stroke: none)
  // 四条步骤文字
  let neg-lines = (
    "1. 施加稳定、轻度的压力",
    "2. 增加压力的强度和频率",
    "3. 等待马做出反应",
    "4. 立即释放",
  )
  for (i, s) in neg-lines.enumerate() {
    draw.content(P(410, 232 + i * 60), anchor: "west", text(size: 9.6pt, fill: maroon)[#s])
  }

  // ================= 下：正强化（黄框） =================
  // 黄色外框 + 白色内框
  draw.rect(P(48, 545), P(956, 952), radius: 6 * u, fill: yellow, stroke: none)
  draw.rect(P(68, 562), P(932, 932), fill: white, stroke: none)
  // 标题
  draw.content(P(510, 618), anchor: "center", text(size: 15pt, weight: "bold", fill: maroon)[正强化])
  // 分隔线
  draw.line(P(102, 648), P(900, 648), stroke: (paint: maroon, thickness: 2.6pt))
  // 文字（两段，自动折行）
  draw.content(P(95, 708), anchor: "west", text(size: 9.6pt, fill: maroon)[1. 使用响片或口头#linebreak()　 指令])
  draw.content(P(95, 815), anchor: "west", text(size: 9.6pt, fill: maroon)[2. 用零食或挠痒甲、#linebreak()　 额头奖励])
  // 低头吃草的马（黄色）
  horse-graze(628, 680, 0.96, yellow)
  // 两个苹果 + 叶子
  draw.catmull(P(530, 866), P(544, 858), P(560, 866), P(562, 886), P(548, 898), P(532, 890), close: true, fill: yellow, stroke: none)
  draw.catmull(P(545, 860), P(552, 846), P(560, 860), close: true, fill: yellow, stroke: none)
  draw.catmull(P(600, 852), P(614, 844), P(630, 852), P(632, 872), P(618, 884), P(602, 876), close: true, fill: rgb("#f0c450"), stroke: none)
  draw.catmull(P(610, 846), P(616, 832), P(624, 846), close: true, fill: rgb("#e6c05a"), stroke: none)
  draw.catmull(P(566, 872), P(574, 862), P(582, 876), P(573, 882), close: true, fill: yellow, stroke: none)
  draw.catmull(P(638, 862), P(646, 850), P(654, 864), P(645, 870), close: true, fill: yellow, stroke: none)
})
