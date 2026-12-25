// ============================================================
// 图 33-1：复动力系统 Julia 集渲染与轨道控制点/连线
// 原图 ch33_fig01.png（849×421）：灰色渐变矩形区域内为橙色、黑边、
// 带螺旋卷曲的 Julia 集分形；其上叠加蓝色圆点/方块、绿色方块/圆点
// 与黑色连线（控制点及轨道关系）。底部深绿色分隔线。
// 分形为矢量几何示意近似（保留主螺旋位置与配色）。
// ============================================================
#set page(width: 849pt, height: 421pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let orange = rgb(246, 166, 36)
#let edge = rgb(34, 30, 24)

// 椭圆
#let oval(cx, cy, rx, ry, fill, stroke: none, w: 0pt) = {
  let pts = ()
  for i in range(24) {
    let t = i / 24 * 2 * calc.pi
    pts += (P(cx + rx * calc.cos(t), cy + ry * calc.sin(t)),)
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}
// 椭圆弧（用于卷曲的小钩/螺旋）
#let arc(cx, cy, rx, ry, a0, a1, col, w) = {
  let pts = ()
  let n = 14
  for k in range(n + 1) {
    let a = (a0 + (a1 - a0) * k / n) * calc.pi / 180
    pts += (P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)),)
  }
  draw.catmull(..pts, stroke: (paint: col, thickness: w, cap: "round"))
}
// 双色螺旋（先黑边后橙色）
#let spiral(cx, cy, r0, r1, turns, a0: 0deg, w: 7pt) = {
  let pts = ()
  let n = 44
  for k in range(n + 1) {
    let t = k / n
    let a = a0.rad() + t * turns * 2 * calc.pi
    let r = r0 + (r1 - r0) * t
    pts += (P(cx + r * calc.cos(a), cy + r * calc.sin(a) * 0.92),)
  }
  draw.catmull(..pts, stroke: (paint: edge, thickness: w + 3.2pt, cap: "round"))
  draw.catmull(..pts, stroke: (paint: orange, thickness: w, cap: "round"))
}
// 闭合橙色卷曲块（黑边）
#let lobe(pts, w: 2.2pt) = {
  let q = ()
  for p in pts { q += (P(p.at(0), p.at(1)),) }
  draw.catmull(..q, close: true, fill: orange, stroke: w + edge)
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 421), fill: white, stroke: none)

  // ===== 灰度渐变背景面板（x 200..640, y 15..390） =====
  draw.rect(P(200, 15), P(640, 390), fill: rgb(196, 196, 196), stroke: none)
  draw.rect(P(200, 15), P(640, 390), fill: rgb(188, 188, 188), stroke: none)
  for i in range(9) {
    let t = i / 8
    let c = 176 - 58 * t
    oval(420, 202, 210 - i * 21, 178 - i * 17, rgb(int(c), int(c), int(c)))
  }

  // ===== 橙色 Julia 集主体（先画连通骨架，再叠螺旋与边缘卷钩） =====
  // 中央连通块
  lobe(((330, 68), (372, 40), (430, 34), (470, 54), (500, 82), (540, 78), (590, 96),
    (620, 140), (628, 190), (610, 236), (626, 276), (640, 314), (616, 348), (582, 372),
    (564, 360), (560, 320), (544, 300), (510, 312), (470, 320), (430, 300), (410, 270),
    (376, 290), (340, 300), (306, 286), (284, 252), (270, 214), (284, 172),
    (268, 130), (286, 88)))
  // 白色/灰色螺旋空腔（内含橙色螺旋臂）
  for s in (
    (326, 104, 34, 30, 1.8, 150deg), (324, 212, 34, 32, 1.8, 20deg),
    (478, 198, 36, 34, 1.7, 200deg), (456, 92, 22, 20, 1.5, 80deg),
    (560, 300, 30, 28, 1.7, 250deg), (560, 236, 20, 18, 1.5, 120deg),
    (596, 168, 22, 20, 1.5, 300deg), (384, 148, 15, 14, 1.4, 40deg),
    (494, 282, 16, 15, 1.4, 180deg), (438, 250, 13, 12, 1.3, 10deg),
  ) {
    oval(s.at(0), s.at(1), s.at(2) + 4, s.at(3) + 4, rgb(150, 150, 150), stroke: 2pt + edge)
    spiral(s.at(0), s.at(1), s.at(2) * 0.28, s.at(2) * 0.94, s.at(4), a0: s.at(5), w: 6pt)
    // 螺旋中心小灰孔
    draw.circle(P(s.at(0), s.at(1)), radius: s.at(2) * 0.16, fill: rgb(170, 170, 170), stroke: 1.4pt + edge)
  }
  // 边缘大量小卷钩（橙色小圆/弧，黑边）
  for i in range(72) {
    let th = i * 2.399963
    let base-x = 452
    let base-y = 200
    let rx = 150 + 38 * calc.sin(i * 1.3)
    let ry = 148 + 36 * calc.cos(i * 1.9)
    let x = base-x + rx * calc.cos(th)
    let y = base-y + ry * calc.sin(th)
    if x > 262 and x < 640 and y > 22 and y < 386 {
      let r = 4.5 + 3.5 * calc.abs(calc.sin(i * 1.7))
      draw.circle(P(x, y), radius: r, fill: orange, stroke: 1.8pt + edge)
      draw.circle(P(x - r * 0.15, y - r * 0.15), radius: r * 0.32, fill: rgb(160, 160, 160), stroke: 1pt + edge)
    }
  }
  // 几处突出的螺旋触角（上、左、下、右）
  spiral(352, 44, 4, 20, 1.6, a0: 200deg, w: 6pt)
  spiral(290, 196, 4, 18, 1.5, a0: 90deg, w: 6pt)
  spiral(572, 372, 4, 22, 1.6, a0: 300deg, w: 6pt)
  spiral(624, 132, 4, 16, 1.4, a0: 160deg, w: 6pt)

  // ===== 黑色连线（控制点/轨道连接） =====
  let lines = (
    ((480, 52), (470, 122)), ((480, 52), (588, 62)), ((588, 62), (642, 118)),
    ((372, 120), (470, 122)), ((470, 122), (500, 136)), ((500, 136), (516, 170)),
    ((470, 122), (516, 170)), ((516, 170), (552, 188)), ((552, 188), (578, 214)),
    ((552, 188), (540, 236)), ((560, 132), (578, 214)), ((470, 122), (432, 342)),
    ((432, 342), (402, 204)), ((432, 342), (470, 190)), ((402, 204), (470, 190)),
    ((402, 204), (430, 220)), ((430, 220), (470, 190)), ((404, 160), (392, 148)),
    ((404, 160), (470, 190)), ((404, 160), (430, 220)), ((530, 244), (552, 188)),
    ((530, 244), (516, 262)), ((540, 236), (530, 244)), ((470, 190), (516, 182)),
    ((516, 182), (538, 172)), ((538, 172), (552, 188)), ((516, 170), (516, 182)),
    ((436, 228), (430, 220)), ((436, 228), (470, 190)), ((436, 228), (530, 244)),
    ((540, 236), (520, 252)), ((520, 252), (516, 262)), ((402, 204), (430, 220)),
    ((516, 170), (538, 172)), ((430, 220), (470, 190)), ((432, 342), (530, 244)),
  )
  for l in lines {
    draw.line(P(l.at(0).at(0), l.at(0).at(1)), P(l.at(1).at(0), l.at(1).at(1)),
      stroke: 2.0pt + rgb(16, 16, 16))
  }

  // ===== 蓝色控制点（圆点与方块） =====
  for c in ((480, 52), (588, 62), (470, 122), (560, 132), (578, 214), (432, 342)) {
    draw.circle(P(c.at(0), c.at(1)), radius: 8, fill: rgb(56, 108, 236), stroke: 1.8pt + rgb(16, 26, 70))
    draw.circle(P(c.at(0) - 2.5, c.at(1) - 2.5), radius: 2.6, fill: rgb(150, 190, 255), stroke: none)
  }
  draw.rect(P(365, 113), P(379, 127), fill: rgb(56, 108, 236), stroke: 1.8pt + rgb(16, 26, 70))

  // ===== 绿色控制点（方块与圆点） =====
  for s in ((392, 148), (404, 160), (500, 136)) {
    draw.rect(P(s.at(0) - 7, s.at(1) - 7), P(s.at(0) + 7, s.at(1) + 7),
      fill: rgb(92, 226, 78), stroke: 1.6pt + rgb(18, 60, 18))
  }
  let greens = ((516, 170), (538, 172), (516, 182), (552, 188), (470, 190),
    (402, 204), (430, 220), (436, 228), (540, 236), (530, 244), (520, 252),
    (516, 262), (544, 242), (560, 186), (466, 194), (476, 194), (410, 200),
    (436, 222), (524, 258))
  for g in greens {
    draw.circle(P(g.at(0), g.at(1)), radius: 7, fill: rgb(92, 226, 78), stroke: 1.6pt + rgb(18, 60, 18))
    draw.circle(P(g.at(0) - 2, g.at(1) - 2), radius: 2.2, fill: rgb(196, 255, 178), stroke: none)
  }

  // ===== 底部深绿色分隔线 =====
  draw.line(P(14, 400), P(836, 400), stroke: 5pt + rgb(0, 71, 49))
})
