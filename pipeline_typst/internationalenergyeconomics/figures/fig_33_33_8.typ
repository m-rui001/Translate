// =====================================================================
// 图 33.8 —— 阿拉伯最不发达国家无电人口分布（2010 与 2017，百万人）
// 原图：fig_33_33_8.png（882×328 px）
// 左：2010 (Total = 40 mn)；右：2017 (Total = 30 mn)；
// 扇区：Sudan、Yemen、Syrian Arab Republic、Morocco、Mauritania、Libya、
//       Rest of Arab region（2017 仅五大项）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 882
#let H0 = 328
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center", weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight)[#s], anchor: anchor)
}

#let c-sudan = rgb("#FFC000")
#let c-syria = rgb("#5B9BD5")
#let c-yemen = rgb("#70AD47")
#let c-rest = rgb("#A6A6A6")
#let c-libya = rgb("#2E5A9A")
#let c-maur = rgb("#F4B183")
#let c-morocco = rgb("#7030A0")

#let wedge(cx, cy, r, a0, a1, fill) = {
  let n = calc.max(2, calc.ceil((a1 - a0) / 2))
  let pts = ((cx, cy),)
  for i in range(n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    pts.push((cx + r * calc.cos(a), cy - r * calc.sin(a)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: (paint: white, thickness: 2pt))
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // ============ 左：2010 ============
  txt(180, 14, "2010年（总计=4000万）", size: 10pt)
  let lcx = 215
  let lcy = 180
  let lr = 145
  let left-pie = (
    ("阿拉伯地区其余国家", 1.36, c-rest),
    ("利比亚", 1.10, c-libya),
    ("毛里塔尼亚", 2.37, c-maur),
    ("摩洛哥", 3.06, c-morocco),
    ("苏丹", 22.09, c-sudan),
    ("阿拉伯叙利亚共和国", 1.53, c-syria),
    ("也门", 8.11, c-yemen),
  )
  let total = 0
  for (_, v, _) in left-pie { total += v }
  let start = 90.0
  for (name, v, col) in left-pie {
    let span = 360 * v / total
    wedge(lcx, lcy, lr, start - span, start, col)
    start -= span
  }
  // 内部标签
  txt(200, 240, "苏丹，", size: 10pt)
  txt(200, 258, "22.09", size: 10pt)
  txt(162, 142, "也门", size: 9pt, fill: white)
  txt(162, 158, "8.11", size: 9pt, fill: white)

  // 外部标签与引线
  txt(30, 34, "其余", size: 8.5pt, anchor: "west")
  txt(30, 50, "阿拉伯", size: 8.5pt, anchor: "west")
  txt(30, 66, "地区，", size: 8.5pt, anchor: "west")
  txt(30, 82, "1.36", size: 8.5pt, anchor: "west")
  draw.line(P(88, 56), P(170, 68), P(202, 92), stroke: (paint: luma(120), thickness: 0.7pt))

  txt(150, 84, "利比亚，", size: 8.5pt)
  txt(150, 100, "1.1", size: 8.5pt)
  draw.line(P(172, 92), P(200, 78), P(220, 84), stroke: (paint: luma(120), thickness: 0.7pt))
  txt(292, 24, "毛里塔尼亚，", size: 8.5pt, anchor: "west")
  txt(292, 40, "2.37", size: 8.5pt, anchor: "west")
  draw.line(P(268, 44), P(248, 56), P(255, 84), stroke: (paint: luma(120), thickness: 0.7pt))
  txt(332, 70, "摩洛哥，", size: 8.5pt, anchor: "west")
  txt(332, 86, "3.06", size: 8.5pt, anchor: "west")
  draw.line(P(324, 82), P(300, 98), P(283, 120), stroke: (paint: luma(120), thickness: 0.7pt))
  txt(12, 200, "叙利亚", size: 8.5pt, anchor: "west")
  txt(12, 216, "阿拉伯", size: 8.5pt, anchor: "west")
  txt(12, 232, "共和国，", size: 8.5pt, anchor: "west")
  txt(12, 248, "1.53", size: 8.5pt, anchor: "west")
  draw.line(P(60, 224), P(90, 224), P(112, 242), stroke: (paint: luma(120), thickness: 0.7pt))

  // ============ 右：2017 ============
  txt(600, 14, "2017年（总计=3000万）", size: 10pt)
  let rcx = 675
  let rcy = 180
  let rr = 145
  let right-pie = (
    ("利比亚", 1.90, c-libya),
    ("毛里塔尼亚", 2.68, c-maur),
    ("苏丹", 17.65, c-sudan),
    ("也门", 5.88, c-yemen),
    ("阿拉伯叙利亚共和国", 1.89, c-syria),
  )
  let total2 = 0
  for (_, v, _) in right-pie { total2 += v }
  let start2 = 90.0
  for (name, v, col) in right-pie {
    let span = 360 * v / total2
    wedge(rcx, rcy, rr, start2 - span, start2, col)
    start2 -= span
  }
  txt(590, 240, "苏丹，", size: 10pt)
  txt(590, 258, "17.65", size: 10pt)

  // 外部标签
  txt(558, 40, "利比亚，", size: 8.5pt)
  txt(558, 56, "1.90", size: 8.5pt)
  txt(760, 58, "毛里塔尼亚", size: 9pt, anchor: "west")
  draw.line(P(750, 64), P(710, 64), P(690, 78), stroke: (paint: luma(120), thickness: 0.7pt))
  txt(420, 42, "叙利亚", size: 8.5pt, anchor: "west")
  txt(420, 58, "阿拉伯", size: 8.5pt, anchor: "west")
  txt(420, 74, "共和国，", size: 8.5pt, anchor: "west")
  txt(420, 90, "1.89", size: 8.5pt, anchor: "west")
  draw.line(P(468, 84), P(500, 92), P(582, 98), stroke: (paint: luma(120), thickness: 0.7pt))
  txt(500, 250, "也门，", size: 8.5pt, anchor: "east")
  txt(500, 266, "5.88", size: 8.5pt, anchor: "east")
  draw.line(P(508, 256), P(530, 256), P(548, 230), stroke: (paint: luma(120), thickness: 0.7pt))
})
