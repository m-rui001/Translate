// =====================================================================
// 图 1.36 —— 细胞毒性 T 淋巴细胞（CTL）的激活与杀伤：CTL 经 TCR/CD8 识别
//             MHC I 呈递的抗原，释放穿孔素和颗粒酶诱导感染细胞凋亡
// 原图：1.36.jpg（788×474）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 788
#let H = 474
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt, rect) = (k.P, k.circle, k.curve, k.pl, k.txt, k.rect)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.2pt, lang: "zh")

#let lg = rgb("#cfe0a0")
#let lg-d = rgb("#8aa850")
#let lg-l = rgb("#e6f0c4")
#let nuc = rgb("#8a6ab0")
#let nuc-d = rgb("#5a4080")
#let apc = rgb("#f2d080")
#let apc-d = rgb("#c09030")
#let gray = rgb("#6e6e6e")
#let red = rgb("#e87070")
#let red-d = rgb("#a83a3a")
#let tan = rgb("#c8a878")
#let tan-d = rgb("#8a6a40")

// 绿色 T 细胞
#let tcell(cx, cy, r: 34, fill: lg) = {
  circle(cx, cy, r, fill: fill, stroke: st(lg-d, 1.8pt))
  let pts = range(20).map(i => {
    let t = i / 20 * 2 * calc.pi
    let rr = 1 + 0.10 * calc.sin(3 * t + 0.5)
    (cx + r * 0.55 * rr * calc.cos(t), cy + r * 0.52 * rr * calc.sin(t))
  })
  curve(pts, fill: nuc, stroke: st(nuc-d, 1.2pt), close: true)
  for i in range(4) {
    let a = i * 1.4
    curve(((cx + r * 0.2 * calc.cos(a), cy + r * 0.2 * calc.sin(a)),
           (cx + r * 0.38 * calc.cos(a + 0.5), cy + r * 0.38 * calc.sin(a + 0.5))),
          stroke: st(rgb("#b49ad0"), 1.1pt))
  }
}
// 受体小棒（蓝/粉）
#let receptor(x, y, rot: 0deg, len: 14, col: rgb("#6a8ac0")) = {
  let a = rot / 1rad
  let rp(px, py) = (x + px * calc.cos(a) - py * calc.sin(a), y + px * calc.sin(a) + py * calc.cos(a))
  let p1 = rp(0, 0)
  let p2 = rp(0, -len)
  draw.line(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), stroke: (paint: col, thickness: 3pt, cap: "round"))
  let q1 = rp(4, 0)
  let q2 = rp(4, -len)
  draw.line(P(q1.at(0), q1.at(1)), P(q2.at(0), q2.at(2 - 1)), stroke: (paint: rgb("#d08ab0"), thickness: 2.2pt, cap: "round"))
}
#let big-arrow(a, b, w: 5.6pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(gray, w),
    mark: (end: "triangle", fill: gray, scale: 2.0))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部：初始 CTL =================
  tcell(362, 56, r: 44)
  receptor(310, 48, rot: 0deg, len: 14)
  receptor(310, 62, rot: 0deg, len: 14, col: rgb("#d08ab0"))
  txt(148, 26, [CD8], size: 8.6pt)
  draw.line(P(176, 34), P(304, 46), stroke: st(ink, 1.2pt))
  txt(176, 94, [TCR], size: 8.6pt)
  draw.line(P(204, 86), P(306, 66), stroke: st(ink, 1.2pt))
  big-arrow((362, 108), (362, 148))

  // ================= 中部放大框 =================
  rect(222, 150, 508, 376, fill: white, stroke: st(gray, 1.4pt))

  // 感染细胞（橙色长条，自左侧伸入）
  curve(((232, 232), (300, 226), (356, 236), (368, 260), (368, 300), (356, 322), (300, 328), (232, 322)),
        fill: apc, stroke: st(apc-d, 1.8pt), close: true)
  txt(300, 288, [MHC I 类], size: 8.4pt)
  // MHC I 夹口 + 呈递的抗原
  draw.line(P(368, 264), P(394, 264), stroke: st(apc-d, 4pt))
  draw.line(P(368, 286), P(394, 286), stroke: st(apc-d, 4pt))
  circle(388, 275, 4, fill: red, stroke: st(red-d, 1pt))

  // 活化的 CTL（右侧绿色）
  tcell(448, 272, r: 44, fill: rgb("#d8e8a8"))
  receptor(406, 262, rot: 90deg, len: 14)
  receptor(406, 278, rot: 90deg, len: 14, col: rgb("#d08ab0"))

  txt(300, 200, [T 细胞受体], size: 8.2pt)
  draw.line(P(334, 208), P(410, 262), stroke: st(ink, 1.1pt))
  txt(278, 232, [CD8], size: 8.2pt)
  draw.line(P(298, 240), P(406, 268), stroke: st(ink, 1.1pt))
  txt(400, 318, [活化的 CTL], size: 8.4pt)
  txt(400, 352, [提取的抗原], size: 8.2pt)
  txt(400, 368, [来自病原体], size: 8.2pt)
  draw.line(P(420, 346), P(400, 288), stroke: st(ink, 1.1pt))

  // ================= 左下：感染细胞被取样 =================
  circle(62, 342, 48, fill: rgb("#f8e6c8"), stroke: st(rgb("#d8b080"), 1.8pt))
  circle(52, 350, 22, fill: nuc, stroke: st(nuc-d, 1pt))
  // 胞内病原体（棕色小点）
  for (x, y) in ((82, 332), (92, 344), (78, 352), (96, 360)) {
    circle(x, y, 4, fill: rgb("#b08a5a"), stroke: st(tan-d, 1pt))
  }
  // 表面 MHC I 夹口（小方框放大）
  rect(104, 290, 142, 324, fill: rgb("#fff8ec"), stroke: st(gray, 1.2pt))
  draw.line(P(112, 322), P(112, 300), stroke: st(apc-d, 4pt))
  draw.line(P(124, 322), P(124, 300), stroke: st(apc-d, 4pt))
  circle(118, 296, 4.5, fill: red, stroke: st(red-d, 1pt))
  // 弯箭头：放大框 → 主框
  curve(((108, 330), (150, 346), (182, 344), (204, 320)), stroke: st(gray, 6pt))
  pl(((218, 306), (204, 318), (222, 328)), fill: gray, stroke: none, close: true)
  txt(64, 462, [胞内], size: 8.2pt)
  txt(46, 478, [病原体], size: 8.2pt)
  draw.line(P(86, 448), P(88, 356), stroke: st(ink, 1.1pt))
  txt(128, 416, [MHC I], size: 8.2pt)
  draw.line(P(134, 406), P(124, 326), stroke: st(ink, 1.1pt))

  // ================= 右侧：CTL 杀伤感染细胞 =================
  big-arrow((536, 260), (566, 260), w: 5.2pt)
  // 正在凋亡的感染细胞（星形碎片胞体）
  let dead = ()
  let n = 26
  for i in range(n * 2) {
    let t = i / (n * 2) * 2 * calc.pi
    let spike = if calc.rem(i, 2) == 1 { 1.36 } else { 1.0 }
    let rr = 48 + 8 * calc.sin(4 * t)
    dead.push((650 + rr * spike * calc.cos(t), 320 + rr * spike * calc.sin(t)))
  }
  curve(dead, fill: rgb("#f8e6c8"), stroke: st(rgb("#d8b080"), 1.6pt), close: true)
  circle(642, 326, 18, fill: nuc, stroke: st(nuc-d, 1pt))
  // 活化 CTL（右侧）
  tcell(736, 300, r: 38, fill: rgb("#d8e8a8"))
  // 受体对接
  draw.line(P(690, 308), P(706, 306), stroke: st(rgb("#6a8ac0"), 3pt))
  draw.line(P(690, 316), P(706, 314), stroke: st(rgb("#d08ab0"), 2.4pt))
  // 穿孔素（蓝色椭圆小体）与颗粒酶（橙/棕小点）
  for (x, y, a) in ((612, 216, 0.6), (628, 196, 1.2), (646, 220, -0.4), (660, 236, 0.2), (684, 228, 1.0),
                    (700, 250, 0.5), (720, 228, -0.2), (610, 250, 0.9), (632, 270, 0.3), (718, 262, 0.7),
                    (690, 398, 0.3), (720, 382, 0.8), (654, 392, -0.5), (742, 366, 0.4), (700, 348, 0.9)) {
    let pp = range(10).map(i => {
      let t = i / 10 * 2 * calc.pi
      let lx = 7 * calc.cos(t)
      let ly = 3.2 * calc.sin(t)
      (x + lx * calc.cos(a) - ly * calc.sin(a), y + lx * calc.sin(a) + ly * calc.cos(a))
    })
    curve(pp, fill: rgb("#8ab8e0"), stroke: st(rgb("#4a78a8"), 0.8pt), close: true)
  }
  for (x, y) in ((620, 234), (640, 210), (670, 204), (680, 240), (706, 236), (724, 244), (606, 232),
                 (646, 250), (668, 224), (696, 214), (712, 274), (736, 264), (600, 214), (626, 246)) {
    circle(x, y, 3.2, fill: rgb("#e0a060"), stroke: st(rgb("#a87030"), 0.8pt))
  }
  // 标注
  txt(606, 168, [穿孔素], size: 8.4pt)
  draw.line(P(642, 178), P(640, 200), stroke: st(ink, 1.1pt))
  txt(686, 140, [颗粒酶], size: 8.4pt)
  draw.line(P(710, 150), P(696, 206), stroke: st(ink, 1.1pt))
  txt(724, 178, [活化的 CTL], size: 8.4pt)
  txt(652, 428, [受控摧毁], size: 8.2pt)
  txt(652, 444, [感染细胞], size: 8.2pt)
  txt(652, 460, [凋亡], size: 8.2pt)
  draw.line(P(636, 420), P(618, 372), stroke: st(ink, 1.1pt))
})
