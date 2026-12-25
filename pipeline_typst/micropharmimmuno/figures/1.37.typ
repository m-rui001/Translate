// =====================================================================
// 图 1.37 —— 超抗原（superantigen）机制：正常特异性识别 vs 非特异性桥接
// 原图：1.37.jpg（866×382）
// 布局：(a) 左：TCR 特异性识别 MHC II-抗原表位；中：表位不被 TCR 识别；
//       (b) 右：超抗原直接桥接 MHC II 与 TCR，导致大量细胞因子释放。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 866
#let H = 382
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, lang: "zh")

#let mac = rgb("#d8c8e8")
#let mac-d = rgb("#9a84b4")
#let nuc = rgb("#8a6ab0")
#let nuc-d = rgb("#5a4080")
#let lg = rgb("#cfe0a0")
#let lg-d = rgb("#8aa850")
#let mhc = rgb("#f0d070")
#let mhc-d = rgb("#b8903a")
#let red = rgb("#e86060")
#let red-d = rgb("#a03a3a")
#let blue = rgb("#6a8ac0")
#let blue-d = rgb("#3e5a88")
#let yellow = rgb("#f8e878")
#let yellow-d = rgb("#b8a030")
#let gray = rgb("#8a8a8a")

// 巨噬细胞：星状淡紫胞体 + 紫核
#let macrophage(cx, cy, r: 52) = {
  let pts = ()
  let n = 16
  for i in range(n * 2) {
    let t = i / (n * 2) * 2 * calc.pi
    let sp = if calc.rem(i, 2) == 1 { 1.30 } else { 0.82 }
    let rr = r * (1 + 0.10 * calc.sin(3 * t))
    pts.push((cx + rr * sp * calc.cos(t), cy + rr * sp * calc.sin(t)))
  }
  curve(pts, fill: mac, stroke: st(mac-d, 1.8pt), close: true)
  circle(cx, cy, r * 0.38, fill: nuc, stroke: st(nuc-d, 1.2pt))
  for i in range(4) {
    let a = i * 1.4
    curve(((cx + r * 0.16 * calc.cos(a), cy + r * 0.16 * calc.sin(a)),
           (cx + r * 0.26 * calc.cos(a + 0.5), cy + r * 0.26 * calc.sin(a + 0.5))),
          stroke: st(rgb("#b49ad0"), 1pt))
  }
}
// T 细胞：绿色圆 + 紫核
#let tcell(cx, cy, r: 44) = {
  circle(cx, cy, r, fill: lg, stroke: st(lg-d, 1.8pt))
  let pts = range(20).map(i => {
    let t = i / 20 * 2 * calc.pi
    let rr = 1 + 0.10 * calc.sin(3 * t + 0.5)
    (cx + r * 0.52 * rr * calc.cos(t), cy + r * 0.5 * rr * calc.sin(t))
  })
  curve(pts, fill: nuc, stroke: st(nuc-d, 1.2pt), close: true)
  for i in range(4) {
    let a = i * 1.4
    curve(((cx + r * 0.2 * calc.cos(a), cy + r * 0.2 * calc.sin(a)),
           (cx + r * 0.34 * calc.cos(a + 0.5), cy + r * 0.34 * calc.sin(a + 0.5))),
          stroke: st(rgb("#b49ad0"), 1.1pt))
  }
}
// 小棒（受体/链）
#let rod(a, b, col, w) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)),
  stroke: (paint: col, thickness: w, cap: "round"))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 左：特异性识别 =================
  macrophage(130, 76, r: 54)
  // MHC II 柄（自巨噬细胞右下延伸）与表位
  rod((160, 112), (330, 172), rgb("#b49ad0"), 10pt)
  rod((160, 112), (330, 172), rgb("#d8c8e8"), 6pt)
  // MHC II 顶部夹口（黄色）
  pl(((318, 150), (352, 154), (360, 186), (336, 192), (322, 178)), fill: mhc, stroke: st(mhc-d, 1.4pt), close: true)
  // 表位（红色圆）
  circle(340, 190, 11, fill: red, stroke: st(red-d, 1.4pt))
  // T 细胞
  tcell(196, 292, r: 46)
  // TCR（黄色叉）与 CD4（蓝色棒），自 T 细胞伸向左上
  rod((206, 250), (320, 204), rgb("#d0b060"), 7pt)
  rod((206, 250), (320, 204), rgb("#f8e878"), 4pt)
  pl(((306, 196), (326, 188), (332, 206), (318, 216)), fill: yellow, stroke: st(yellow-d, 1.2pt), close: true)
  rod((228, 238), (350, 176), blue, 8pt)
  rod((228, 238), (350, 176), rgb("#a8c0e8"), 5pt)
  // 标注
  txt(176, 20, [巨噬细胞], size: 8.8pt)
  draw.line(P(198, 28), P(178, 46), stroke: st(ink, 1.1pt))
  txt(12, 148, [MHC II], size: 8.6pt)
  draw.line(P(70, 152), P(320, 162), stroke: st(ink, 1.1pt))
  txt(26, 188, [表位], size: 8.6pt)
  draw.line(P(88, 186), P(326, 190), stroke: st(ink, 1.1pt))
  txt(396, 168, [CD4], size: 8.6pt)
  draw.line(P(390, 182), P(352, 184), stroke: st(ink, 1.1pt))
  txt(20, 236, [T 细胞受体], size: 8.6pt)
  draw.line(P(140, 242), P(258, 236), stroke: st(ink, 1.1pt))
  txt(192, 356, [T 细胞], size: 8.8pt)
  draw.line(P(214, 342), P(242, 306), stroke: st(ink, 1.1pt))

  // ---- 中：表位不被 TCR 识别 ----
  macrophage(500, 68, r: 54)
  rod((500, 122), (498, 190), rgb("#b49ad0"), 10pt)
  rod((500, 122), (498, 190), rgb("#d8c8e8"), 6pt)
  pl(((486, 184), (512, 180), (516, 204), (496, 210)), fill: mhc, stroke: st(mhc-d, 1.4pt), close: true)
  circle(492, 200, 11, fill: red, stroke: st(red-d, 1.4pt))
  tcell(502, 300, r: 46)
  rod((504, 258), (498, 210), rgb("#d0b060"), 7pt)
  rod((504, 258), (498, 210), rgb("#f8e878"), 4pt)
  pl(((488, 210), (508, 204), (512, 222), (494, 226)), fill: yellow, stroke: st(yellow-d, 1.2pt), close: true)
  // CD4 蓝棒（未结合 MHC）
  rod((524, 258), (530, 214), blue, 8pt)
  txt(320, 236, [表位], size: 8.6pt)
  txt(320, 254, [不], size: 8.6pt)
  txt(320, 272, [识别], size: 8.6pt)
  txt(320, 290, [被 TCR], size: 8.6pt)
  draw.line(P(380, 246), P(478, 204), stroke: st(ink, 1.1pt))

  // ---- 灰色箭头（a 内部示意变化）----
  draw.line(P(360, 236), P(410, 236), stroke: st(gray, 5pt),
    mark: (end: "triangle", fill: gray, scale: 1.8))

  // ================= (b) 右：超抗原桥接 =================
  macrophage(766, 64, r: 54)
  rod((766, 116), (762, 188), rgb("#b49ad0"), 10pt)
  rod((766, 116), (762, 188), rgb("#d8c8e8"), 6pt)
  pl(((750, 184), (776, 182), (780, 206), (760, 212)), fill: mhc, stroke: st(mhc-d, 1.4pt), close: true)
  // 超抗原（黄色大团块，桥接 MHC II 与 TCR）
  let sa = ((722, 216), (738, 206), (760, 210), (780, 204), (792, 218), (786, 240), (764, 248), (738, 244), (720, 232))
  curve(sa, fill: yellow, stroke: st(yellow-d, 1.6pt), close: true)
  circle(750, 222, 8, fill: rgb("#f8f4b8"), stroke: none)
  circle(774, 230, 6, fill: rgb("#f8f4b8"), stroke: none)
  tcell(806, 302, r: 46)
  rod((806, 258), (786, 238), rgb("#d0b060"), 7pt)
  rod((806, 258), (786, 238), rgb("#f8e878"), 4pt)
  // CD4 蓝棒
  rod((830, 262), (824, 232), blue, 8pt)
  // 细胞因子（橙色小圆点，弥散释放）
  for (x, y, r) in ((648, 292, 4), (672, 304, 3.6), (700, 310, 4), (728, 302, 3.6), (752, 318, 4),
                    (778, 330, 3.6), (804, 340, 4), (838, 336, 3.6), (856, 312, 4), (660, 330, 3.6),
                    (686, 342, 4), (712, 352, 3.6), (744, 350, 4), (790, 358, 3.6), (826, 358, 4),
                    (684, 282, 3.4), (858, 286, 3.4), (732, 326, 3.4), (858, 336, 3.4)) {
    circle(x, y, r, fill: rgb("#e89060"), stroke: st(rgb("#b06030"), 0.9pt))
  }
  // 标注
  txt(562, 240, [超抗原], size: 8.8pt)
  draw.line(P(648, 244), P(720, 230), stroke: st(ink, 1.1pt))
  txt(572, 300, [细胞因子], size: 8.8pt)
  draw.line(P(630, 308), P(660, 300), stroke: st(ink, 1.1pt))
  draw.line(P(630, 308), P(680, 316), stroke: st(ink, 1.1pt))

  txt(266, 366, [(a)], size: 9.2pt)
  txt(700, 366, [(b)], size: 9.2pt)
})
