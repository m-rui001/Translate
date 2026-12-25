// =====================================================================
// 图 2.34 —— 单端鞭毛细菌与吸盘(holdfast)的透射电镜示意：
//   (a) 弧形菌体，一端伸出鞭毛并附着于 holdfast（放大带比例 500 nm）；
//   (b) 细菌横切面：细胞被膜、中央细胞质/膜结构与单根鞭毛（比例 100 nm）
// 原图：2.34.jpg（484×396）；电镜照片为矢量示意
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 484
#let H = 396
#let k = kit(W, H, wcm: 10.4)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 10.4cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.6pt, lang: "zh")

// 鞭毛（细波浪线）
#let flag(pts, amp: 3, t: 1.4pt, col: rgb("#5a5a5a")) = {
  let out = ()
  let seg = 24
  for i in range(pts.len() - 1) {
    let a = pts.at(i)
    let b = pts.at(i + 1)
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let len = calc.sqrt(dx * dx + dy * dy)
    let nx = -dy / len
    let ny = dx / len
    for j in range(seg) {
      let u = j / seg
      let wav = amp * calc.sin(u * 3.4 * calc.pi * 2)
      out.push((a.at(0) + dx * u + nx * wav, a.at(1) + dy * u + ny * wav))
    }
  }
  curve(out, stroke: st(col, t))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 左图 =================
  draw.rect(P(2, 10), P(244, 302), fill: rgb("#dcdcdc"), stroke: st(rgb("#6a6a6a"), 1.4pt))
  // 电镜背景颗粒
  for i in range(70) {
    circle(6 + calc.rem(i * 37, 234), 14 + calc.rem(i * 53, 284), 1.2, fill: rgb("#c4c4c4"), stroke: none)
  }
  // 弧形菌体（肾形/弧状，深灰，内部斑驳）
  let body = ((96, 92), (130, 78), (166, 86), (186, 116), (184, 152), (168, 180), (140, 196),
              (116, 206), (100, 188), (92, 160), (84, 130), (84, 108))
  curve(body, fill: rgb("#8a8a8a"), stroke: st(rgb("#3a3a3a"), 2.4pt), close: true)
  // 菌体内深色质块
  curve(((112, 100), (146, 92), (166, 112), (162, 148), (144, 172), (118, 180), (104, 156), (100, 126)),
        fill: rgb("#6a6a6a"), stroke: none, close: true)
  for (dx, dy) in ((120, 116), (136, 106), (152, 118), (150, 142), (134, 158), (116, 150), (128, 132), (144, 130)) {
    circle(dx, dy, 3.2, fill: rgb("#4a4a4a"), stroke: none)
  }
  // 菌体表面细纹
  for i in range(4) {
    curve(((98 + i * 8, 102 + i * 4), (108 + i * 6, 140 + i * 6), (116 + i * 4, 180 + i * 2)), stroke: st(rgb("#a8a8a8"), 1.4pt))
  }
  // 菌体一端伸出的鞭毛（2 根弯曲细丝，通向 holdfast）
  flag(((166, 182), (198, 220), (222, 240)), amp: 4, t: 1.8pt)
  flag(((160, 190), (196, 236), (230, 250)), amp: 4, t: 1.8pt)
  // holdfast（深色纠结团）
  circle(236, 250, 16, fill: rgb("#3a3a3a"), stroke: none)
  for i in range(18) {
    let a = i * 20deg
    curve(((236 + 12 * calc.cos(a), 250 + 12 * calc.sin(a)),
           (236 + (18 + calc.rem(i, 4) * 3) * calc.cos(a + 0.4rad), 250 + (18 + calc.rem(i, 3) * 3) * calc.sin(a + 0.4rad)),
           (236 + (24 + calc.rem(i, 5) * 2) * calc.cos(a + 0.9rad), 250 + (24 + calc.rem(i, 3) * 2) * calc.sin(a + 0.9rad))),
          stroke: st(rgb("#2a2a2a"), 1.8pt))
  }
  // 放射状细丝（背景中的鞭毛）
  for (ax, ay, bx, by) in ((96, 92, 24, 30), (100, 88, 60, 16), (130, 80, 120, 22),
                           (150, 84, 200, 18), (168, 196, 120, 282), (176, 190, 190, 286),
                           (186, 250, 200, 292), (246, 240, 244, 292)) {
    flag(((ax, ay), (bx, by)), amp: 2.4, t: 1.2pt, col: rgb("#7a7a7a"))
  }
  // 标注 holdfast
  txt(172, 186, [固着器], size: 9pt, anchor: "west")
  draw.line(P(228, 194), P(236, 234), stroke: st(ink, 1.6pt), mark: (end: "triangle", fill: ink, scale: 1.2))
  // 比例尺 500 nm
  draw.line(P(8, 282), P(64, 282), stroke: st(ink, 2pt))
  draw.line(P(8, 274), P(8, 290), stroke: st(ink, 2pt))
  draw.line(P(64, 274), P(64, 290), stroke: st(ink, 2pt))
  txt(36, 296, [500 nm], size: 9pt)
  txt(124, 382, [(a)], size: 9.2pt)

  // ================= (b) 右图 =================
  draw.rect(P(254, 6), P(480, 300), fill: rgb("#c8c8c8"), stroke: st(rgb("#6a6a6a"), 1.4pt))
  for i in range(50) {
    circle(258 + calc.rem(i * 41, 218), 10 + calc.rem(i * 59, 286), 1.2, fill: rgb("#b0b0b0"), stroke: none)
  }
  // 菌体横切/斜切面（卵圆形，被膜双层）
  curve(((384, 12), (428, 30), (446, 92), (440, 160), (410, 204), (378, 212), (344, 196), (318, 150),
         (312, 86), (334, 34)),
        fill: rgb("#dcdcdc"), stroke: st(rgb("#4a4a4a"), 2.6pt), close: true)
  curve(((380, 22), (420, 38), (436, 94), (430, 156), (404, 194), (376, 200), (348, 186), (326, 146),
         (322, 88), (340, 42)),
        fill: rgb("#c4c4c4"), stroke: st(rgb("#8a8a8a"), 1.4pt), close: true)
  // 内部中央纵向深色带（轴丝/膜内陷，橄榄形）
  curve(((378, 46), (394, 60), (398, 100), (396, 150), (388, 168), (376, 154), (372, 110), (370, 70)),
        fill: rgb("#5a5a5a"), stroke: st(rgb("#3a3a3a"), 1.6pt), close: true)
  // 内部散在小点
  for (dx, dy) in ((350, 72), (420, 70), (340, 120), (424, 124), (352, 166), (416, 168), (360, 190), (406, 188)) {
    circle(dx, dy, 2.4, fill: rgb("#9a9a9a"), stroke: none)
  }
  // 末端鞭毛（自底部伸出）
  flag(((396, 212), (408, 262), (436, 296)), amp: 4, t: 2pt, col: rgb("#7a7a7a"))
  // 比例尺 100 nm
  draw.line(P(272, 278), P(306, 278), stroke: st(ink, 2pt))
  draw.line(P(272, 270), P(272, 286), stroke: st(ink, 2pt))
  draw.line(P(306, 270), P(306, 286), stroke: st(ink, 2pt))
  txt(288, 294, [100 nm], size: 9pt)
  txt(354, 382, [(b)], size: 9.2pt)
})
