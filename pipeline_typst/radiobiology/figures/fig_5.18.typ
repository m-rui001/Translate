// =====================================================================
// 图 5.18 —— 血管周围氧梯度与放疗/化疗耐受（有氧→乏氧→无氧坏死）
// 原图：fig_5.18.png（933×428 px）
// 纯 CeTZ 手绘：左侧血管、右侧由浅蓝→粉红→棕色过渡的细胞柱、
// 顶部 150 μm 双箭头与说明文字、底部耐受性渐增大箭头。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 933
#let H = 428
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 细胞团块：圆形带浅色核
#let cell(cx, cy, r, body, core) = {
  draw.circle(P(cx, cy), radius: r * u, fill: body, stroke: rgb("#9fb6c8"))
  draw.circle(P(cx + r * 0.15, cy - r * 0.1), radius: r * 0.55 * u, fill: core, stroke: none)
}

// 由横向位置决定细胞颜色（0=有氧浅蓝，1=乏氧粉，2=无氧棕）
#let cell-colors(col) = {
  let blue = (rgb("#cfe3ef"), rgb("#b6d3e4"))
  let pink = (rgb("#f6b8c0"), rgb("#ef98a4"))
  let brown = (rgb("#a1765f"), rgb("#7d5441"))
  let core-brown = (rgb("#6b4534"), rgb("#5a3828"))
  if col <= 3 { blue } else if col <= 5 { pink } else { brown }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 左侧血管 ----------
  let ves = (
    P(78, 70), P(112, 80), P(122, 120), P(114, 170), P(118, 220), P(104, 280), P(74, 300),
    P(66, 260), P(78, 210), P(70, 160), P(78, 110),
  )
  draw.line(..ves, close: true, fill: rgb("#8e2f2f"), stroke: (paint: rgb("#f0a8b0"), thickness: 5pt))
  T(80, 56, [血管], size: 9pt, anchor: "center")
  // 血管内浅色条纹
  draw.line(P(88, 100), P(92, 160), P(84, 210), P(90, 270), stroke: (paint: rgb("#c56565"), thickness: 2pt))

  // ---------- 细胞列（9 列 × 5 行） ----------
  let r = 30
  for col in range(9) {
    let cx = 180 + col * 85
    let (body, core) = cell-colors(col)
    let basey = 225 + (if calc.rem(col, 2) == 0 { 0 } else { -12 })
    for row in range(5) {
      let cy = basey - 108 + row * 54
      let jx = 9 * calc.sin(col * 1.7 + row * 2.3)
      let jy = 6 * calc.cos(col * 2.1 + row * 1.3)
      // 无氧区更深的核色
      let c2 = if col >= 7 { rgb("#5a3828") } else { core }
      cell(cx + jx * (if row == 0 or row == 4 { 0.2 } else { 1 }), cy + jy * 0.3, r, body, c2)
    }
  }

  // ---------- 顶部标注 ----------
  T(170, 48, [有氧细胞], size: 9pt)
  T(575, 30, [乏氧存活细胞], size: 9pt)
  T(790, 58, [无氧坏死细胞], size: 9pt)
  // 黑色小箭头
  draw.line(P(232, 46), P(278, 72), stroke: 1.6pt)
  draw.line(P(278, 72), P(264, 68), stroke: 1.6pt)
  draw.line(P(278, 72), P(270, 58), stroke: 1.6pt)
  draw.line(P(648, 44), P(682, 70), stroke: 1.6pt)
  draw.line(P(682, 70), P(672, 58), stroke: 1.6pt)
  draw.line(P(682, 70), P(668, 68), stroke: 1.6pt)
  draw.line(P(790, 76), P(814, 112), stroke: 1.6pt)
  draw.line(P(814, 112), P(804, 100), stroke: 1.6pt)
  draw.line(P(814, 112), P(800, 108), stroke: 1.6pt)

  // 红色 150 μm 双箭头
  draw.line(P(170, 78), P(720, 78), stroke: (paint: rgb("#d02a2a"), thickness: 2pt))
  draw.line(P(170, 78), P(184, 70), stroke: rgb("#d02a2a"))
  draw.line(P(170, 78), P(184, 86), stroke: rgb("#d02a2a"))
  draw.line(P(720, 78), P(706, 70), stroke: rgb("#d02a2a"))
  draw.line(P(720, 78), P(706, 86), stroke: rgb("#d02a2a"))
  T(445, 66, [150 μm], size: 9.5pt, fill: rgb("#d02a2a"))

  // ---------- 底部耐受性箭头 ----------
  let arrow = (
    P(190, 370), P(650, 370), P(650, 356), P(684, 384), P(650, 412), P(650, 398), P(190, 398),
  )
  draw.line(..arrow, close: true, fill: rgb("#eaf3fb"), stroke: (paint: rgb("#8faed0"), thickness: 2pt))
  T(420, 384, [化疗与放疗抵抗性增强], size: 9pt)
})
