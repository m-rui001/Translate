// =====================================================================
// 图 2.94 —— 脂多糖（LPS）三段式结构：O 抗原（绿）— 核心多糖（蓝）— 脂质 A（粉红）
// 原图：2.94.png（720×130）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 720
#let H = 130
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.8pt, lang: "zh")

#let green = rgb("#8cb84a")
#let green-d = rgb("#3a5a1e")
#let blue = rgb("#5a78b0")
#let blue-d = rgb("#2a3e68")
#let pink = rgb("#f2a09a")
#let pink-d = rgb("#a85048")
#let chain = rgb("#3a3a3a")

// 绿色糖单元（正五边形 / 三角形 / 菱形）
#let gpoly(cx, cy, r, n, rot) = {
  let a0 = rot / 1rad
  let step = 6.283185307 / n
  let pts = range(n).map(i => (cx + r * calc.cos(a0 + i * step), cy + r * calc.sin(a0 + i * step)))
  pl(pts, fill: green, stroke: st(green-d, 1.8pt), close: true)
}
#let gpenta(cx, cy, r, rot) = gpoly(cx, cy, r, 5, rot)
#let gtri(cx, cy, r, rot) = gpoly(cx, cy, r, 3, rot)
#let gdiam(cx, cy, r) = {
  let pts = ((cx, cy - r), (cx + r, cy), (cx, cy + r), (cx - r, cy))
  pl(pts, fill: green, stroke: st(green-d, 1.8pt), close: true)
}
#let bpoly(cx, cy, r, n, rot) = {
  let a0 = rot / 1rad
  let step = 6.283185307 / n
  let pts = range(n).map(i => (cx + r * calc.cos(a0 + i * step), cy + r * calc.sin(a0 + i * step)))
  pl(pts, fill: blue, stroke: st(blue-d, 1.8pt), close: true)
}
#let brect(cx, cy, w, h) = {
  draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), fill: blue, stroke: st(blue-d, 1.8pt))
}
// 黑色波浪脂肪酸链（向右）
#let acyl(x0, y, len: 54) = {
  let pts = range(20).map(i => {
    let t = i / 19
    (x0 + t * len, y + 4.6 * calc.sin(t * 4.4 * calc.pi))
  })
  curve(pts, stroke: st(chain, 3pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= O 抗原链（左侧，绿色重复单元，y≈98）=================
  let x = 14
  let y = 98
  // 交替：菱形 / 五边形 / 三角形 / 五边形 ... 共约 14 组
  for i in range(3) {
    gdiam(x, y, 11)
    draw.line(P(x + 10, y + 2), P(x + 22, y + 6), stroke: st(green-d, 2.4pt))
    gpenta(x + 34, y + 8, 13, 54deg)
    draw.line(P(x + 46, y + 8), P(x + 56, y + 2), stroke: st(green-d, 2.4pt))
    gtri(x + 68, y + 4, 11, -90deg)
    draw.line(P(x + 78, y + 6), P(x + 86, y + 10), stroke: st(green-d, 2.4pt))
    gpenta(x + 96, y + 12, 13, 54deg)
    draw.line(P(x + 108, y + 10), P(x + 116, y + 4), stroke: st(green-d, 2.4pt))
    gtri(x + 126, y + 2, 11, -90deg)
    draw.line(P(x + 136, y + 6), P(x + 146, y + 10), stroke: st(green-d, 2.4pt))
    gdiam(x + 158, y + 10, 11)
    x += 186
  }
  // O 抗原括号（上方）
  draw.line(P(138, 54), P(138, 44), P(290, 44), P(290, 54), stroke: st(ink, 2pt))
  draw.line(P(214, 44), P(214, 28), stroke: st(ink, 2pt))
  txt(214, 16, [O 抗原], size: 9.4pt)

  // ================= 核心多糖（中右，蓝色单元）=================
  // 菱形 → 圆 → 方块 → 五边形 → 圆 → 方块 → 菱形等
  gdiam(524, 100, 11)
  draw.line(P(534, 98), P(542, 92), stroke: st(blue-d, 2.4pt))
  bpoly(548, 84, 11, 3, 180deg)
  draw.line(P(556, 90), P(564, 86), stroke: st(blue-d, 2.4pt))
  circle(578, 88, 12, fill: blue, stroke: st(blue-d, 1.8pt))
  draw.line(P(588, 96), P(598, 100), stroke: st(blue-d, 2.4pt))
  brect(612, 100, 20, 26)
  draw.line(P(612, 86), P(610, 76), stroke: st(blue-d, 2.4pt))
  bpoly(608, 68, 12, 6, 0deg)
  draw.line(P(620, 80), P(632, 86), stroke: st(blue-d, 2.4pt))
  brect(644, 86, 18, 22)
  draw.line(P(644, 98), P(640, 108), stroke: st(blue-d, 2.4pt))
  bpoly(634, 110, 11, 4, 0deg)
  // core 括号
  draw.line(P(502, 54), P(502, 44), P(652, 44), P(652, 54), stroke: st(ink, 2pt))
  draw.line(P(576, 44), P(576, 28), stroke: st(ink, 2pt))
  txt(576, 16, [核心], size: 9.4pt)

  // ================= 脂质 A（右侧：两个粉色葡糖胺 + 4 条脂肪酸链）=================
  circle(676, 42, 12, fill: pink, stroke: st(pink-d, 2pt))
  circle(676, 92, 12, fill: pink, stroke: st(pink-d, 2pt))
  draw.line(P(676, 54), P(676, 80), stroke: st(pink-d, 3pt))
  // 四条脂肪酸链（右向）
  acyl(688, 30, len: 46)
  acyl(688, 50, len: 46)
  acyl(688, 84, len: 46)
  acyl(688, 106, len: 46)
  // lipid A 引线
  txt(696, 16, [脂质 A], size: 9.4pt)
  draw.line(P(690, 24), P(682, 34), stroke: st(ink, 1.8pt))
  draw.line(P(690, 24), P(680, 86), stroke: st(ink, 1.8pt))
})
