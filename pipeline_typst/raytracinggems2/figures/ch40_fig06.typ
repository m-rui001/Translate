// ============================================================
// 图 40-6：光线依次穿过三个球与四块区域（849×359 像素）
// 左侧：S0/S1/S2 与 M0–M3，灰度为球、深灰为三重交叠；
// 右侧 V0–V3 为各球可见区域与对应膜区域示意。
// ============================================================
#set page(width: 849pt, height: 359pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fighelpers.typ": *
#let gray = rgb(190, 190, 190)
#let g217 = rgb(217, 217, 217)
#let g177 = rgb(177, 177, 177)
#let g86 = rgb(86, 86, 86)
#let green = rgb(148, 193, 30)
// 三重交叠区域多边形（由隐式边界量取）
#let triple = ((160.6, 168.3), (162.8, 162.2), (165.4, 156.2), (168.5, 150.5), (171.9, 145.0),
  (175.7, 139.7), (179.9, 134.8), (184.4, 130.1), (189.2, 125.8), (194.3, 121.8),
  (199.7, 118.1), (205.3, 114.9), (211.3, 119.9), (214.5, 125.0), (217.3, 130.3),
  (219.7, 135.8), (221.8, 141.4), (223.4, 147.2), (224.7, 153.1), (225.5, 159.0),
  (225.9, 165.0), (225.9, 171.0), (225.5, 177.0), (224.7, 182.9), (223.4, 188.8),
  (221.8, 194.6), (219.7, 200.2), (217.3, 205.7), (214.5, 211.0), (211.3, 216.1),
  (207.8, 220.9), (203.9, 225.5), (199.7, 229.9), (194.5, 226.4), (188.6, 221.7),
  (183.0, 216.7), (177.7, 211.3), (172.9, 205.5), (168.5, 199.4), (164.5, 193.0),
  (160.9, 186.3), (157.9, 179.5), (158.8, 174.5))

// 旋转绿色方块
#let rot-square(cx, cy, w, ang, label, fs: 14pt) = {
  let pts = ()
  for (dx, dy) in ((-w / 2, -w / 2), (w / 2, -w / 2), (w / 2, w / 2), (-w / 2, w / 2)) {
    pts.push(P(cx + dx * calc.cos(ang) - dy * calc.sin(ang), cy + dx * calc.sin(ang) + dy * calc.cos(ang)))
  }
  draw.line(..pts, close: true, fill: green, stroke: (paint: black, thickness: 1.1pt, dash: (4pt, 3pt)))
  draw.content(P(cx, cy), anchor: "center", text(size: fs, style: "italic")[#label])
}

// 叶片形区域（用于 V2/V1）
#let leaf(cx, cy, s) = {
  let q(dx, dy) = P(cx + dx * s, cy + dy * s)
  let pts = ()
  let segs = (
    ((0, -43), (17, -18), (8, -35), (17, -25)),
    ((17, -18), (7, 0), (17, -10), (12, -4)),
    ((7, 0), (18, 18), (10, 5), (18, 8)),
    ((18, 18), (0, 43), (18, 28), (9, 43)),
    ((0, 43), (-15, 22), (-6, 43), (-13, 34)),
    ((-15, 22), (-17, 0), (-17, 14), (-17, 6)),
    ((-17, 0), (-15, -22), (-17, -8), (-17, -14)),
    ((-15, -22), (0, -43), (-13, -34), (-6, -43)),
  )
  for (st, en, c1, c2) in segs {
    // 用采样点近似三次贝塞尔，避免依赖 out 参数
    for i in range(9) {
      let t = i / 8
      let x = (1 - t) * (1 - t) * (1 - t) * st.at(0) + 3 * (1 - t) * (1 - t) * t * c1.at(0) + 3 * (1 - t) * t * t * c2.at(0) + t * t * t * en.at(0)
      let y = (1 - t) * (1 - t) * (1 - t) * st.at(1) + 3 * (1 - t) * (1 - t) * t * c1.at(1) + 3 * (1 - t) * t * t * c2.at(1) + t * t * t * en.at(1)
      pts.push(q(x, y))
    }
  }
  draw.line(..pts, close: true, fill: gray, stroke: 1.2pt + black)
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 359), fill: white, stroke: none)

  // ============ 左侧：三球与膜区域 ============
  draw.rect(P(21, 16), P(419, 310), fill: none, stroke: 1.2pt + black)
  // 三球填色（先灰底，再两两交叠与三重交叠）
  for (cx, cy, r) in ((140, 168, 86), (258, 139, 108), (249, 197, 93)) {
    draw.circle(P(cx, cy), radius: r, fill: g217, stroke: none)
  }
  draw.line(..lens-path(140, 168, 86, 258, 139, 108), close: true, fill: g177, stroke: none)
  draw.line(..lens-path(140, 168, 86, 249, 197, 93), close: true, fill: g177, stroke: none)
  draw.line(..lens-path(258, 139, 108, 249, 197, 93), close: true, fill: g177, stroke: none)
  let tp = ()
  for p in triple { tp.push(P(p.at(0), p.at(1))) }
  draw.line(..tp, close: true, fill: g86, stroke: none)
  // 圆轮廓
  for (cx, cy, r) in ((140, 168, 86), (258, 139, 108), (249, 197, 93)) {
    draw.circle(P(cx, cy), radius: r, fill: none, stroke: 1.4pt + black)
  }
  // 光照方向线与沿线的交点小箭头
  draw.line(P(28, 165), P(425, 165), stroke: 1.8pt + black)
  for x in (46, 160, 180, 220, 280, 330, 380, 422) {
    draw.line(..(P(x - 7, 160), P(x + 5, 165), P(x - 7, 170)), close: true, fill: black, stroke: none)
  }
  // 四块膜（绿色虚线方块）
  rot-square(113, 174, 31, -0.41, $M_3$)
  rot-square(185, 132, 31, -0.41, $M_1$)
  rot-square(255, 176, 31, -0.41, $M_2$)
  rot-square(393, 165, 30, -0.41, $M_0$)
  // 球标签
  draw.content(P(100, 82), anchor: "center", text(size: 15pt, style: "italic")[$S_0$])
  draw.content(P(298, 66), anchor: "center", text(size: 15pt, style: "italic")[$S_2$])
  draw.content(P(330, 289), anchor: "center", text(size: 15pt, style: "italic")[$S_1$])

  // ============ 右侧四面板 ============
  // V0：灰底白圆
  draw.rect(P(432, 16), P(624, 156), fill: gray, stroke: 1.2pt + black)
  draw.circle(P(492, 88), radius: 42, fill: white, stroke: 1.2pt + black)
  rot-square(611, 90, 18, -0.41, $M_0$, fs: 10pt)
  draw.content(P(447, 32), anchor: "west", text(size: 15pt, style: "italic")[$V_0$])

  // V2：白底叶片与 M2
  draw.rect(P(635, 16), P(828, 156), fill: white, stroke: 1.2pt + black)
  leaf(711, 90, 1.0)
  rot-square(745, 88, 18, -0.41, $M_2$, fs: 10pt)
  draw.content(P(712, 92), anchor: "center", text(size: 13pt, style: "italic")[$V_2$])
  draw.content(P(650, 32), anchor: "west", text(size: 15pt, style: "italic")[$V_2$])

  // V1：白底叶片与 M1
  draw.rect(P(432, 166), P(624, 307), fill: white, stroke: 1.2pt + black)
  leaf(516, 248, 0.72)
  rot-square(500, 200, 18, -0.41, $M_1$, fs: 10pt)
  draw.content(P(514, 250), anchor: "center", text(size: 13pt, style: "italic")[$V_1$])
  draw.content(P(447, 184), anchor: "west", text(size: 15pt, style: "italic")[$V_1$])

  // V3：灰底白圆（右侧双缺口）与 M3
  draw.rect(P(635, 166), P(828, 306), fill: gray, stroke: 1.2pt + black)
  draw.circle(P(676, 240), radius: 44, fill: white, stroke: 1.2pt + black)
  draw.circle(P(736, 220), radius: 24, fill: gray, stroke: none)
  draw.circle(P(736, 262), radius: 24, fill: gray, stroke: none)
  rot-square(672, 238, 18, -0.41, $M_3$, fs: 10pt)
  draw.content(P(650, 184), anchor: "west", text(size: 15pt, style: "italic")[$V_3$])

  // 底部绿色分隔线
  draw.line(P(14, 344), P(836, 344), stroke: 5pt + rgb(0, 71, 49))
})
