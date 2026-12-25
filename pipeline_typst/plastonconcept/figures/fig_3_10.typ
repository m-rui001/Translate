// =====================================================================
// 图 3.10 —— 几何必需晶界与有限位错阵列的 TEM/MD 对比
// 原图：figures/fig_3_10.png（1016×438）
// (a)(b) 几何必需晶界（GNB）显微组织与晶格像 (c)；(d)(e) 有限位错阵列与
// 部分向错模型，(f) 原子像。带 θ、γ 楔形标记；灰阶图像为矢量示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 1016
#let H = 438
#let wcm = 15.0
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman",), size: 4.4pt, lang: "en")

#let c-ink = rgb("#111111")

// “⊥” 位错符号（短竖线 + 横帽）
#let perp(x, y, s: 3.2, rot: 0deg) = {
  let dx = s * calc.cos(rot)
  let dy = s * calc.sin(rot)
  // 竖线
  draw.line(P(x, y), P(x + 2 * s * calc.sin(rot), y + 2 * s * calc.cos(rot)), stroke: black + 1.3pt)
  // 横帽（垂直于竖线）
  draw.line(P(x - dx, y + dy), P(x + dx, y - dy), stroke: black + 1.3pt)
}

// 角度楔形标记（竖直线 + 斜线 + γ 标签）
#let wedge(x, y, txt-val, tilt: 10deg) = {
  draw.line(P(x, y), P(x, y + 42), stroke: black + 0.9pt)
  draw.line(P(x, y), P(x + 42 * calc.tan(tilt), y + 42), stroke: black + 0.9pt)
  draw.line(P(x, y), P(x, y + 42), stroke: black + 0.9pt)
  txt(x - 10, y + 14, [$gamma$], size: 5.0pt)
  txt(x + 8, y + 30, txt-val, size: 4.7pt)
}

// 原子晶格点阵（用于 (c)(f) 插图的六角亮斑点）
#let atom-grid(x0, y0, x1, y1, step: 6.2, col: rgb("#c8c8c8"), skip: none) = {
  let rows = int((y1 - y0) / (step * 0.87))
  for j in range(0, rows) {
    let y = y0 + j * step * 0.87
    let off = if calc.rem(j, 2) == 1 { step / 2 } else { 0 }
    let cols = int((x1 - x0) / step)
    for i in range(0, cols) {
      let x = x0 + i * step + off
      if x < x1 {
        circ(x, y, 2.0, fill: col, stroke: none)
      }
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // =================== (a) ===================
  rect(12, 10, 336, 246, fill: rgb("#5a5a5a"), stroke: black + 1.0pt)
  // 微观组织灰阶块：上部暗、下部亮
  ln(((12, 10), (336, 10), (336, 110), (250, 130), (180, 100), (90, 120), (12, 90)),
     close: true, fill: rgb("#3a3a3a"), stroke: none)
  ln(((12, 90), (90, 120), (180, 100), (250, 130), (336, 110), (336, 246), (12, 246)),
     close: true, fill: rgb("#a8a8a8"), stroke: none)
  ln(((60, 150), (160, 135), (250, 150), (300, 190), (200, 240), (70, 225)),
     close: true, fill: rgb("#8e8e8e"), stroke: none)
  ln(((200, 115), (300, 135), (336, 175), (336, 246), (230, 220), (170, 170)),
     close: true, fill: rgb("#c4c4c4"), stroke: none)
  // 白色虚线椭圆
  ell(76, 86, 56, 21, fill: none, stroke: (paint: white, thickness: 1.8pt, dash: (4pt, 2.2pt)))
  txt(48, 23, [几何必需晶界], size: 5.6pt, fill: white, anchor: "west")
  // 右上圆形图案插图
  rect(250, 10, 336, 130, fill: white, stroke: none)
  circ(293, 66, 40, fill: rgb("#e4e4e4"), stroke: rgb("#4a4a4a") + 1.0pt)
  for k in range(0, 4) {
    let ang = 90deg * k
    let cx = 293 + 19 * calc.cos(ang)
    let cy = 66 + 19 * calc.sin(ang)
    ell(cx, cy, 15, 9, fill: rgb("#6a6a6a"), stroke: none)
    circ(cx, cy, 4, fill: rgb("#3a3a3a"), stroke: none)
  }
  txt(293, 30, [30°], size: 5.0pt)
  // 右侧白条与楔形
  rect(336, 10, 360, 246, fill: white, stroke: none)
  wedge(346, 132, "0.2", tilt: 8deg)
  rect(12, 12, 42, 38, fill: white, stroke: none)
  txt(27, 25, [(a)], size: 8.5pt, fill: black)

  // =================== (b) ===================
  rect(12, 260, 336, 430, fill: rgb("#9a9a9a"), stroke: black + 1.0pt)
  // 暗晶粒与亮基体
  ln(((12, 260), (240, 260), (300, 300), (270, 360), (180, 430), (12, 430)),
     close: true, fill: rgb("#4c4c4c"), stroke: none)
  ln(((240, 260), (336, 260), (336, 430), (180, 430), (270, 360), (300, 300)),
     close: true, fill: rgb("#bcbcbc"), stroke: none)
  // 曲折晶界亮线
  ln(((22, 330), (80, 310), (140, 320), (190, 345), (230, 370), (270, 400)),
     stroke: rgb("#e8e8e8") + 2.0pt)
  // 白色虚线椭圆与虚线框
  ell(105, 305, 70, 22, fill: none, stroke: (paint: white, thickness: 1.8pt, dash: (4pt, 2.2pt)))
  ell(255, 362, 62, 22, fill: none, stroke: (paint: white, thickness: 1.5pt, dash: (4pt, 2.2pt)))
  draw.rect(P(232, 340), P(332, 400), fill: none, stroke: white + 1.4pt)
  // 文字框与白色箭头
  rect(126, 406, 330, 428, fill: white, stroke: rgb("#999999") + 0.6pt)
  txt(228, 417, [几何必需晶界], size: 5.2pt)
  arrow((160, 406), (120, 335), stroke: white + 2.0pt, fill: white, head: 11, wing: 4.5)
  arrow((265, 406), (262, 390), stroke: white + 2.0pt, fill: white, head: 11, wing: 4.5)
  rect(336, 260, 360, 430, fill: white, stroke: none)
  wedge(346, 352, "0.7", tilt: 14deg)
  txt(27, 277, [(b)], size: 8.5pt, fill: black)

  // =================== (c) 晶格像插图 ===================
  rect(185, 246, 348, 356, fill: rgb("#3c3c3c"), stroke: black + 0.8pt)
  atom-grid(190, 252, 344, 300, step: 5.6, col: rgb("#d0d0d0"))
  atom-grid(190, 300, 344, 352, step: 5.6, col: rgb("#b0b0b0"))
  // 晶界与虚线
  draw.line(P(212, 250), P(198, 354), stroke: white + 1.4pt)
  draw.line(P(196, 302), P(344, 300), stroke: white + 1.0pt)
  // 夹角 θ 标注
  draw.line(P(274, 250), P(312, 310), stroke: white + 1.0pt)
  draw.line(P(274, 250), P(274, 310), stroke: white + 1.0pt)
  txt(282, 292, [$theta$], size: 5.0pt, fill: white)
  rect(190, 252, 228, 272, fill: rgb("#3c3c3c"), stroke: none)
  txt(207, 262, [(c)], size: 8.5pt, fill: white)

  // =================== (d) ===================
  rect(480, 10, 880, 246, fill: white, stroke: black + 1.0pt)
  // 左右暗弧形晶界
  ln(((480, 10), (520, 10), (505, 120), (520, 246), (480, 246)), close: true, fill: rgb("#1a1a1a"), stroke: none)
  ln(((870, 10), (880, 10), (880, 246), (850, 246), (838, 130), (852, 10)), close: true, fill: rgb("#1a1a1a"), stroke: none)
  // 弧形点线（晶格平面）
  for k in range(0, 13) {
    let x = 545 + k * 24
    let pts = ()
    for t in range(0, 11) {
      let yy = 12 + t * 23.2
      let xx = x + 22 * calc.sin((yy - 10) / 236 * 3.1416)
      pts.push((xx, yy))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: black + 0.8pt)
  }
  // 灰色位错阵列带
  ln(((510, 78), (620, 62), (700, 86), (690, 112), (590, 96), (510, 104)), close: true, fill: rgb("#bdbdbd"), stroke: none)
  // T 位错符号
  for (x, y) in ((535, 88), (558, 84), (580, 80), (602, 78), (528, 132), (548, 128),
                 (628, 108), (655, 118), (684, 122)) {
    perp(x, y, s: 2.8)
  }
  txt(512, 44, [有限位错阵列], size: 5.8pt, anchor: "west")
  txt(688, 62, [▷], size: 7.2pt)
  // 右侧白条与楔形
  rect(880, 10, 900, 246, fill: white, stroke: none)
  wedge(884, 118, "0.2", tilt: 8deg)
  txt(490, 24, [(d)], size: 8.5pt)

  // =================== (e) ===================
  rect(480, 260, 880, 430, fill: white, stroke: black + 1.0pt)
  ln(((480, 260), (530, 260), (515, 345), (530, 430), (480, 430)), close: true, fill: rgb("#1a1a1a"), stroke: none)
  ln(((870, 260), (880, 260), (880, 430), (846, 430), (834, 345), (848, 260)), close: true, fill: rgb("#1a1a1a"), stroke: none)
  for k in range(0, 13) {
    let x = 548 + k * 23
    let pts = ()
    for t in range(0, 9) {
      let yy = 262 + t * 21
      let xx = x + 24 * calc.sin((yy - 260) / 170 * 3.1416)
      pts.push((xx, yy))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: black + 0.8pt)
  }
  // 灰带与位错阵列
  ln(((492, 355), (600, 322), (700, 330), (760, 350), (750, 372), (640, 354), (500, 382)),
     close: true, fill: rgb("#bdbdbd"), stroke: none)
  for (x, y) in ((520, 352), (538, 346), (556, 340), (574, 334), (592, 330), (612, 332),
                 (632, 338), (654, 344), (676, 350), (698, 356),
                 (530, 382), (552, 376), (574, 370), (596, 366), (618, 368), (640, 372),
                 (662, 378), (684, 384), (706, 390)) {
    perp(x, y, s: 2.6)
  }
  // 左下晶格缺陷线
  for k in range(0, 5) {
    draw.line(P(532 + k * 6, 392 - k * 3), P(600 + k * 10, 425), stroke: black + 1.0pt)
  }
  txt(512, 296, [有限位错阵列], size: 5.8pt, anchor: "west")
  txt(688, 314, [▷], size: 7.2pt)
  // 部分向错（partial disclination）与弯箭头
  txt(662, 352, [部分向错], size: 5.5pt)
  draw.line(..((690, 376), (705, 386), (725, 388), (745, 380)).map(p => P(p.at(0), p.at(1))), stroke: black + 2.2pt)
  ln(((690, 376), (700, 371), (700, 381)), fill: black, stroke: none)
  rect(880, 260, 900, 430, fill: white, stroke: none)
  wedge(884, 352, "0.7", tilt: 14deg)
  txt(490, 272, [(e)], size: 8.5pt)

  // =================== (f) 原子像插图 ===================
  rect(752, 270, 900, 372, fill: rgb("#c8c8c8"), stroke: black + 0.8pt)
  atom-grid(756, 274, 898, 370, step: 5.2, col: rgb("#9a9a9a"))
  // 两个缺陷区（深色方块 + 亮点）
  draw.rect(P(770, 316), P(808, 344), fill: rgb("#555555"), stroke: black + 1.0pt)
  for i in range(0, 3) {
    circ(780 + i * 10, 330, 3.2, fill: rgb("#222222"), stroke: none)
  }
  draw.rect(P(830, 290), P(878, 326), fill: rgb("#555555"), stroke: black + 1.0pt)
  for i in range(0, 3) {
    circ(842 + i * 12, 308, 3.5, fill: rgb("#222222"), stroke: none)
  }
  rect(756, 274, 790, 292, fill: rgb("#c8c8c8"), stroke: none)
  txt(772, 283, [(f)], size: 8.5pt, fill: black)
})
