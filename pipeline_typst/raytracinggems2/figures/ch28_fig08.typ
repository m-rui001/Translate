// ============================================================
// 图 28-8：公告板射线起点修正 / 球体最近距离示意图
// 原图 ch28_fig08.png（849×380）：从视点 O 沿方向 d̂ 发出射线，
// 命中球体（球心 C、半径 r）附近的两点 w（间距 Δs），竖线 l 为球心
// 到射线方向的垂距；右侧灰色 “Opaque” 物体边界距射线最近距离为 Z_far。
// 左下为绿色参考线与 t 标记，底部为深绿色分隔线。
// ============================================================
#set page(width: 849pt, height: 380pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let green = rgb(112, 172, 56)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 380), fill: white, stroke: none)

  // ===== 绿色辅助线 =====
  draw.line(P(106, 112), P(592, 112), stroke: 1.2pt + green)
  // 左端小竖线（t 的标记）
  draw.line(P(294, 102), P(294, 124), stroke: 0.8pt + rgb(150, 190, 110))

  // ===== 射线：O 点与方向箭头 =====
  draw.line(P(106, 102), P(302, 102), stroke: 2.6pt + black,
    mark: (end: "stealth", scale: 0.9, fill: black))
  draw.circle(P(106, 102), radius: 4, fill: black, stroke: none)
  // 虚线延伸（穿过球体与不透明物体）
  draw.line(P(302, 102), P(748, 102), stroke: (paint: black, thickness: 1.3pt, dash: (5pt, 4pt)))

  // ===== 右侧不透明物体（灰色锯齿边界） =====
  let opaque = ((584, 330), (598, 308), (594, 282), (580, 268), (588, 244), (578, 222),
    (588, 200), (578, 178), (586, 158), (578, 138), (588, 118), (580, 104), (590, 92),
    (600, 80), (594, 66), (606, 52), (604, 36), (620, 20), (652, 18), (750, 18),
    (750, 330))
  let qo = ()
  for p in opaque { qo += (P(p.at(0), p.at(1)),) }
  draw.line(..qo, close: true, fill: rgb(198, 198, 198), stroke: 2.8pt + rgb(20, 20, 20))
  draw.content(P(642, 30), anchor: "north-west", text(size: 20pt, fill: black, font: ("Arial", "Noto Sans SC"))[Opaque])

  // ===== 球体与球心 C =====
  draw.circle(P(487, 186), radius: 138, fill: none, stroke: 2pt + rgb(20, 20, 20))
  // 径向线 r
  draw.line(P(487, 186), P(372, 102), stroke: 2.2pt + rgb(20, 20, 20))
  // 垂距 l
  draw.line(P(487, 102), P(487, 186), stroke: 2.2pt + rgb(20, 20, 20))
  // 直角标记与中心小圆点
  draw.line(P(474, 102), P(474, 115), P(487, 115), stroke: 1.4pt + rgb(20, 20, 20))
  draw.circle(P(480, 110), radius: 2.6, fill: black, stroke: none)
  draw.circle(P(487, 186), radius: 5.5, fill: black, stroke: none)
  // 射线与球的左交点
  draw.circle(P(372, 102), radius: 3.4, fill: black, stroke: none)

  // ===== 水平线段 w—w（弦段）与 Z_far 竖线 =====
  draw.line(P(372, 102), P(555, 102), stroke: 1.8pt + rgb(20, 20, 20))
  draw.line(P(555, 102), P(555, 225), stroke: 1.8pt + rgb(20, 20, 20))
  draw.circle(P(555, 102), radius: 3.4, fill: black, stroke: none)
  // Z_far 指示箭头（文字 → 竖线）
  draw.line(P(574, 154), P(562, 126), stroke: 1.6pt + black,
    mark: (end: "stealth", scale: 0.5, fill: black))

  // ===== 文字标注 =====
  draw.content(P(104, 84), anchor: "center", text(size: 16pt, fill: black)[$O$])
  draw.content(P(298, 72), anchor: "center", text(size: 15pt, fill: black)[$hat(bold(d))$])
  draw.content(P(300, 136), anchor: "center", text(size: 14pt, fill: green)[$t$])
  draw.content(P(410, 78), anchor: "center", text(size: 14pt, fill: black)[$w$])
  draw.content(P(552, 78), anchor: "center", text(size: 14pt, fill: black)[$w$])
  draw.content(P(456, 130), anchor: "center", text(size: 14pt, fill: black)[$Delta s$])
  draw.content(P(420, 132), anchor: "center", text(size: 14pt, fill: black)[$r$])
  draw.content(P(498, 130), anchor: "center", text(size: 14pt, fill: black)[$l$])
  draw.content(P(504, 204), anchor: "center", text(size: 15pt, fill: black)[$C$])
  draw.content(P(578, 160), anchor: "west", text(size: 14pt, fill: black)[$Z_("far")$])

  // ===== 底部深绿色分隔线 =====
  draw.line(P(14, 370), P(836, 370), stroke: 5pt + rgb(0, 71, 49))
})
