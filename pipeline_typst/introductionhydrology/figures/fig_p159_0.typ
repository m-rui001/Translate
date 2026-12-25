// =====================================================================
// 图 p159_0 —— 四格漫画：大坝蓝图与急流保护的对照
// 原图：figures/fig_p159_0.png（591 × 386 px）
// 说明：原图为黑白漫画；用简化线描重绘四个分格、人物、急流、大坝与文字
//       「DAM BLUEPRINT」「PROTECTED」；人物为示意剪影。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11
#let H = 386 / 591 * W
#let u = W / 591
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(591, 386), fill: white, stroke: none)

  // 外框与十字分格
  draw.rect(P(4, 4), P(586, 378), stroke: 1.2pt)
  draw.line(P(296, 4), P(296, 378), stroke: 1.0pt)
  draw.line(P(4, 206), P(586, 206), stroke: 1.0pt)

  // ---------- 第一格：官员展示蓝图 ----------
  // 左侧人物（持卷轴）
  draw.circle(P(38, 70), radius: 16 * u, fill: white, stroke: 1.0pt)
  draw.line(P(26, 86), P(14, 150), P(54, 160), P(58, 96), close: true, fill: rgb("#222222"), stroke: 1.0pt)
  draw.line(P(24, 150), P(20, 196), stroke: 2.2pt)
  draw.line(P(46, 160), P(50, 196), stroke: 2.2pt)
  draw.rect(P(12, 110), P(34, 150), fill: white, stroke: 0.8pt)
  for i in range(5) {
    draw.line(P(16, 118 + i * 5), P(30, 118 + i * 5), stroke: 0.4pt)
  }
  // 中间人物与蓝图（斜放）
  draw.circle(P(116, 92), radius: 17 * u, fill: white, stroke: 1.0pt)
  draw.line(P(104, 112), P(96, 158), P(148, 162), P(146, 116), close: true, fill: rgb("#f0f0f0"), stroke: 1.0pt)
  draw.line(P(104, 162), P(100, 190), stroke: 2.4pt)
  draw.line(P(138, 162), P(142, 190), stroke: 2.4pt)
  // 蓝图
  draw.line(P(132, 44), P(210, 96), P(206, 170), P(140, 112), close: true, fill: white, stroke: 1.0pt)
  draw.content(P(166, 72), text(size: 7.5pt, weight: "bold")[DAM], anchor: "center")
  draw.content(P(176, 114), text(size: 7.5pt, weight: "bold")[蓝图], anchor: "center")

  // ---------- 第二格：急流中的渔人 ----------
  // 水波浪线
  for i in range(10) {
    let y = 26 + i * 18
    let pts = ()
    for j in range(13) {
      pts.push(P(308 + j * 21, y + 6 * calc.sin(j * 1.4 + i)))
    }
    draw.line(..pts, stroke: 0.8pt)
  }
  // 岩石
  draw.line(P(322, 196), P(346, 150), P(382, 136), P(418, 152), P(436, 196), stroke: 1.0pt)
  draw.line(P(352, 196), P(372, 164), P(402, 160), P(424, 196), stroke: 0.8pt)
  // 渔人
  draw.circle(P(396, 116), radius: 10 * u, fill: white, stroke: 1.0pt)
  draw.line(P(386, 108), P(396, 100), P(406, 108), stroke: 1.0pt)
  draw.line(P(394, 126), P(388, 170), P(404, 170), P(400, 126), close: true, fill: white, stroke: 1.0pt)
  draw.line(P(388, 118), P(368, 100), stroke: 0.8pt)
  draw.line(P(404, 118), P(424, 112), stroke: 0.8pt)
  // 甩竿曲线
  draw.line(P(368, 100), P(350, 60), P(332, 44), stroke: 0.5pt)

  // ---------- 第三格：急流与树木 ----------
  for i in range(6) {
    let y = 220 + i * 24
    let pts = ()
    for j in range(13) {
      pts.push(P(14 + j * 21, y + 7 * calc.sin(j * 1.3 + i * 0.7)))
    }
    draw.line(..pts, stroke: 0.8pt)
  }
  // 松树
  for (tx, ty) in ((28, 240), (60, 252), (100, 262)) {
    draw.line(P(tx, ty - 34), P(tx - 12, ty), P(tx + 12, ty), close: true, fill: rgb("#2b2b2b"), stroke: none)
    draw.line(P(tx, ty - 20), P(tx - 16, ty + 16), P(tx + 16, ty + 16), close: true, fill: rgb("#2b2b2b"), stroke: none)
    draw.line(P(tx, ty + 16), P(tx, ty + 28), stroke: 1.2pt)
  }
  // 河岸
  draw.line(P(4, 336), P(120, 320), P(210, 330), P(290, 320), stroke: 1.2pt)
  draw.line(P(4, 346), P(290, 340), stroke: 0.5pt)

  // ---------- 第四格：建成的大坝与 PROTECTED 牌 ----------
  // 坝体
  draw.line(P(306, 360), P(306, 300), P(400, 300), P(586, 290), P(586, 360), close: true,
    fill: rgb("#3a3a3a"), stroke: 1.0pt)
  // 坝顶闸门/立柱
  for i in range(7) {
    let x = 420 + i * 24
    draw.rect(P(x, 276), P(x + 10, 302), fill: rgb("#222222"), stroke: 0.8pt)
  }
  // 坝顶文字 PROTECTED
  draw.content(P(462, 300), text(size: 10pt, weight: "bold", fill: white)[受保护], anchor: "center")
  // 右岸小牌
  draw.line(P(560, 268), P(560, 290), stroke: 1.0pt)
  draw.rect(P(548, 254), P(574, 268), fill: white, stroke: 0.8pt)
  draw.content(P(561, 261), text(size: 5pt)[保护。], anchor: "center")
})
