// =====================================================================
// 图 4.14 —— 细菌限制-修饰系统的演化
// 原图：pipeline_typst/bacterialgenomes/figures/fig4.14.png（1085×797）
// (A) 完整、退化、孤儿甲基转移酶三类系统的基因结构示意；
// (B) 退化（蓝）与完整（灰）系统的限制酶–甲基转移酶序列一致性；
// (C) 退化系统（蓝）与孤儿甲基转移酶（绿）的保守程度密度曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1085
#set page(width: W * 1cm, height: 797 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let pr(k) = calc.rem(calc.sin(k * 12.9898 + 3.1) * 43758.5453, 1.0)

// 细菌形状与 DNA 线示意 helper
#let cell(x, y, fill: white, stroke: black, dashed: false, crossed: false, methyl: "Me", redslash: "//") = {
  // 圆角杆状菌体
  draw.rect(P(x, y), P(x + 62, y + 28), radius: 14pt, fill: fill,
    stroke: if dashed { (paint: stroke, thickness: 0.8pt, dash: "dashed") } else { (paint: stroke, thickness: 1pt) })
  if crossed {
    draw.circle(P(x + 31, y + 14), radius: 21pt, fill: none, stroke: 1.4pt)
    draw.line(P(x + 16, y - 1), P(x + 46, y + 29), stroke: 1.4pt)
  }
  // 下方 DNA 线
  draw.line(P(x - 10, y + 60), P(x + 18, y + 60), stroke: 1.6pt)
  draw.content(P(x - 2, y + 48), text(size: 5.5pt)[nt], anchor: "center")
  draw.line(P(x + 34, y + 60), P(x + 72, y + 60), stroke: 1.6pt)
  draw.content(P(x + 44, y + 48), text(size: 5.5pt)[nt], anchor: "center")
  // 甲基化箭头与 Me
  draw.line(P(x + 28, y + 34), P(x + 36, y + 44), stroke: 0.8pt)
  draw.line(P(x + 36, y + 44), P(x + 31, y + 42), stroke: 0.8pt)
  draw.line(P(x + 36, y + 44), P(x + 38, y + 39), stroke: 0.8pt)
  draw.content(P(x + 46, y + 42), text(size: 5.5pt, fill: red)[#methyl], anchor: "center")
  // 限制酶剪切标记 //
  draw.content(P(x + 24, y + 70), text(size: 7pt)[#redslash], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(1085, 797), fill: white, stroke: none)
  let red = rgb("#d62728")
  let blue = rgb("#3b62a8")

  // ================= (A) =================
  draw.content(P(10, 10), text(size: 10pt)[A], anchor: "north-west")
  // 顶部祖先细胞与向下扩展的指引线
  cell(392, 12, redslash: "//")
  draw.line(P(360, 30), P(12, 112), stroke: 0.8pt)
  draw.line(P(430, 30), P(760, 112), stroke: 0.8pt)
  // 三个并列方框
  draw.rect(P(10, 112), P(365, 350), stroke: 1.4pt, fill: none)
  draw.rect(P(372, 112), P(722, 350), stroke: 1.4pt, fill: none)
  draw.rect(P(730, 112), P(1080, 350), stroke: 1.4pt, fill: none)
  draw.line(P(365, 112), P(372, 112), stroke: 1.4pt)
  draw.line(P(722, 112), P(730, 112), stroke: 1.4pt)

  // 完整系统
  cell(34, 160, redslash: "//")
  cell(150, 160, fill: black, redslash: "")
  // 退化系统
  cell(396, 160, dashed: true, redslash: "//")
  cell(512, 160, fill: blue, redslash: "")
  // 孤儿甲基转移酶
  cell(752, 160, crossed: true, redslash: "//")
  cell(884, 160, fill: rgb("#1f9d55"), redslash: "")

  // ================= (B) =================
  draw.content(P(8, 374), text(size: 10pt)[B], anchor: "north-west")
  // 坐标：x 0..100 → 108..525；y 0..100 → 762..426
  let bx(v) = 108 + v / 100 * (525 - 108)
  let by(v) = 762 - v / 100 * (762 - 426)
  draw.line(P(108, 426), P(108, 762), stroke: 0.8pt)
  draw.line(P(108, 762), P(525, 762), stroke: 0.8pt)
  for v in range(0, 101, step: 20) {
    draw.line(P(bx(v), 762), P(bx(v), 768), stroke: 0.6pt)
    draw.content(P(bx(v), 778), text(size: 6pt)[#v], anchor: "center")
    draw.line(P(108, by(v)), P(102, by(v)), stroke: 0.6pt)
    draw.content(P(96, by(v)), text(size: 6pt)[#v], anchor: "east")
  }
  draw.content(P(316, 794), text(size: 7.5pt)[MT 序列一致性（%）], anchor: "center")
  draw.content(P(38, 594), text(size: 7.5pt, rotate(-90deg, reflow: true)[RE 序列一致性（%）]), anchor: "center")

  // 灰色背景点（完整系统）
  for k in range(130) {
    let x = 20 + pr(k * 3 + 1) * 75
    let y = 25 + pr(k * 5 + 2) * 72 + (x - 50) * 0.25
    draw.circle(P(bx(calc.max(0, calc.min(100, x))), by(calc.max(0, calc.min(100, y)))), radius: 1.6pt, fill: rgb("#b8b8b8"), stroke: none)
  }
  // 蓝色散点（退化系统）
  for k in range(140) {
    let x = 32 + pr(k * 7 + 4) * 48 + (pr(k * 11) - 0.5) * 22
    let y = 12 + (x - 36) * 0.55 + (pr(k * 13 + 6) - 0.5) * 30
    draw.circle(P(bx(calc.max(0, calc.min(100, x))), by(calc.max(0, calc.min(100, y)))), radius: 1.5pt, fill: rgb("#7fd0e8"), stroke: none)
  }
  // 大黑点（完整）与蓝大点（退化）代表 flanks
  for k in range(11) {
    let x = 38 + k * 5.2
    let y = 46 + (k / 10) * 50
    draw.circle(P(bx(x), by(y)), radius: 3.2pt, fill: black, stroke: none)
  }
  for k in range(12) {
    let x = 36 + k * 3.2
    let y = 34 + (x - 36) * 0.35
    draw.circle(P(bx(x), by(y)), radius: 2.8pt, fill: rgb("#2b4f9e"), stroke: none)
  }
  draw.content(P(285, 452), text(size: 7.5pt)[ρ = 0.88], anchor: "center")
  draw.content(P(170, 540), text(size: 7.5pt, fill: rgb("#2b4f9e"))[ρ = 0.16], anchor: "center")

  // 插图箱线图
  draw.rect(P(126, 436), P(310, 546), fill: white, stroke: 0.8pt)
  let iy(v) = 536 - (v - 0) / 80 * 82
  draw.line(P(150, 446), P(150, 536), stroke: 0.6pt)
  draw.line(P(150, 536), P(296, 536), stroke: 0.6pt)
  for v in (0, 20, 40, 60, 80) {
    draw.line(P(150, iy(v)), P(146, iy(v)), stroke: 0.5pt)
    draw.content(P(143, iy(v)), text(size: 4.6pt)[#v], anchor: "east")
  }
  draw.content(P(216, 444), text(size: 5pt)[一致性（%）], anchor: "center")
  draw.content(P(216, 454), text(size: 5pt)[MT−RE], anchor: "center")
  // 两个箱体
  draw.rect(P(166, iy(46)), P(186, iy(38)), fill: white, stroke: 0.7pt)
  draw.line(P(166, iy(42)), P(186, iy(42)), stroke: 1pt)
  draw.rect(P(232, iy(49)), P(252, iy(44)), fill: rgb("#9ecae1"), stroke: 0.7pt)
  draw.line(P(232, iy(46)), P(252, iy(46)), stroke: 1pt)
  for (x, y) in ((176, 20), (176, 58), (176, 64), (242, 28), (242, 58), (242, 65), (242, 67)) {
    draw.circle(P(x, iy(y)), radius: 1pt, fill: white, stroke: 0.5pt)
  }

  // ================= (C) =================
  draw.content(P(562, 374), text(size: 10pt)[C], anchor: "north-west")
  let cx(v) = 630 + v * (1054 - 630)
  let cy(v) = 762 - v / 3.2 * (762 - 426)
  draw.line(P(630, 426), P(630, 762), stroke: 0.8pt)
  draw.line(P(630, 762), P(1054, 762), stroke: 0.8pt)
  for v in (0.0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    draw.line(P(cx(v), 762), P(cx(v), 768), stroke: 0.6pt)
    draw.content(P(cx(v), 778), text(size: 6pt)[#v], anchor: "center")
  }
  for v in (0.0, 0.5, 1.0, 1.5, 2.0, 2.5, 3.0) {
    draw.line(P(630, cy(v)), P(624, cy(v)), stroke: 0.6pt)
    draw.content(P(618, cy(v)), text(size: 6pt)[#v], anchor: "east")
  }
  draw.content(P(842, 794), text(size: 7.5pt)[保守程度], anchor: "center")
  draw.content(P(588, 594), text(size: 7.5pt, rotate(-90deg, reflow: true)[密度]), anchor: "center")

  // 蓝色密度曲线（退化）：0 附近尖峰 ~3.05，下降至 ~0.35，末尾小回升
  let blue-pts = (
    (0.0, 2.4), (0.03, 2.85), (0.06, 3.05), (0.09, 2.95), (0.12, 2.6), (0.16, 2.05), (0.22, 1.45),
    (0.28, 1.0), (0.34, 0.68), (0.42, 0.52), (0.5, 0.44), (0.58, 0.4), (0.66, 0.36), (0.74, 0.28),
    (0.82, 0.18), (0.88, 0.13), (0.93, 0.15), (0.97, 0.22), (1.0, 0.24),
  )
  for i in range(blue-pts.len() - 1) {
    let a = blue-pts.at(i)
    let b = blue-pts.at(i + 1)
    draw.line(P(cx(a.at(0)), cy(a.at(1))), P(cx(b.at(0)), cy(b.at(1))), stroke: 1.6pt + rgb("#3f3fa8"))
  }
  // 绿色密度曲线（孤儿 MTase）
  let green-pts = (
    (0.0, 0.68), (0.05, 0.82), (0.10, 0.78), (0.16, 0.68), (0.24, 0.55), (0.32, 0.46), (0.42, 0.41),
    (0.52, 0.36), (0.60, 0.34), (0.68, 0.38), (0.74, 0.46), (0.80, 0.60), (0.86, 0.85), (0.90, 1.1),
    (0.94, 1.42), (0.97, 1.6), (1.0, 1.62),
  )
  for i in range(green-pts.len() - 1) {
    let a = green-pts.at(i)
    let b = green-pts.at(i + 1)
    draw.line(P(cx(a.at(0)), cy(a.at(1))), P(cx(b.at(0)), cy(b.at(1))), stroke: 1.6pt + rgb("#2e9e44"))
  }
  // 灰色点线（平均值）
  let gray-pts = (
    (0.0, 0.95), (0.04, 1.02), (0.08, 1.0), (0.14, 0.88), (0.22, 0.62), (0.3, 0.42), (0.4, 0.3),
    (0.5, 0.25), (0.6, 0.22), (0.68, 0.25), (0.74, 0.34), (0.80, 0.45), (0.84, 0.62), (0.88, 0.82),
    (0.92, 1.05), (0.95, 1.3), (0.98, 1.48), (1.0, 1.56),
  )
  for i in range(gray-pts.len() - 1) {
    let a = gray-pts.at(i)
    let b = gray-pts.at(i + 1)
    draw.line(P(cx(a.at(0)), cy(a.at(1))), P(cx(b.at(0)), cy(b.at(1))),
      stroke: (paint: rgb("#aaaaaa"), thickness: 1.4pt, dash: (0.8pt, 2.2pt)))
  }
})
