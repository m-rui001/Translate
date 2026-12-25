// =====================================================================
// 图 2.24 —— 多层圆筒管壁截面（钢管/环氧/Inconel/水/保温层）
// 原图：figures/fig02-24.png（895×734 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let Hpx = 734
#let u = W / 895
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 12.02cm, height: 9.86cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

// 绘制圆环带斜线（用角度与半径定义）
#let ring-hatch(cx, cy, r1, r2, angle-off: 0deg, n: 72) = {
  for i in range(n) {
    let a = i / n * 2 * calc.pi
    let r_mid = (r1 + r2) / 2
    let dr = (r2 - r1) / 2
    let px = cx + (r_mid - dr * calc.cos(45deg)) * calc.cos(a)
    let py = cy + (r_mid - dr * calc.cos(45deg)) * calc.sin(a)
    // 简化：径向短线
    draw.line(
      P(cx + (r1 + 4) * calc.cos(a), cy + (r1 + 4) * calc.sin(a)),
      P(cx + (r2 - 4) * calc.cos(a), cy + (r2 - 4) * calc.sin(a)),
      stroke: 0.9pt,
    )
  }
}

#context canvas({
  draw.rect(P(0, 0), P(895, 734), fill: white, stroke: none)

  let cx = 330
  let cy = 400
  // 最外保温层（大圆）
  let r_ins = 285
  draw.circle(P(cx, cy), radius: r_ins * u * 1cm, fill: white, stroke: 1.6pt)
  // 保温层斜线（径向短划）
  for i in range(120) {
    let a = i / 120 * 2 * calc.pi
    let r1 = 240
    let r2 = 280
    draw.line(
      P(cx + r1 * calc.cos(a), cy + r1 * calc.sin(a)),
      P(cx + r2 * calc.cos(a + 0.12), cy + r2 * calc.sin(a + 0.12)),
      stroke: 0.8pt,
    )
  }
  // 钢外层
  draw.circle(P(cx, cy), radius: 240 * u * 1cm, fill: white, stroke: 2pt)
  draw.circle(P(cx, cy), radius: 225 * u * 1cm, fill: white, stroke: 1.4pt)
  for i in range(90) {
    let a = i / 90 * 2 * calc.pi
    draw.line(P(cx + 225 * calc.cos(a), cy + 225 * calc.sin(a)), P(cx + 240 * calc.cos(a), cy + 240 * calc.sin(a)), stroke: 1.2pt)
  }
  // 环氧层
  draw.circle(P(cx, cy), radius: 200 * u * 1cm, fill: white, stroke: 2pt)
  // Inconel 层（薄环）
  draw.circle(P(cx, cy), radius: 180 * u * 1cm, fill: white, stroke: 2pt)
  draw.circle(P(cx, cy), radius: 160 * u * 1cm, fill: white, stroke: 2pt)
  for i in range(80) {
    let a = i / 80 * 2 * calc.pi
    draw.line(P(cx + 160 * calc.cos(a), cy + 160 * calc.sin(a)), P(cx + 180 * calc.cos(a), cy + 180 * calc.sin(a)), stroke: 1.0pt)
  }
  // 内环氧层与内钢层（薄环）
  draw.circle(P(cx, cy), radius: 135 * u * 1cm, fill: white, stroke: 2pt)
  draw.circle(P(cx, cy), radius: 115 * u * 1cm, fill: white, stroke: 2pt)
  draw.circle(P(cx, cy), radius: 108 * u * 1cm, fill: white, stroke: 2pt)
  for i in range(70) {
    let a = i / 70 * 2 * calc.pi
    draw.line(P(cx + 108 * calc.cos(a), cy + 108 * calc.sin(a)), P(cx + 115 * calc.cos(a), cy + 115 * calc.sin(a)), stroke: 1.0pt)
  }
  // 水中心
  draw.circle(P(cx, cy), radius: 105 * u * 1cm, fill: white, stroke: 2pt)
  // 中心十字
  draw.line(P(cx - 12, cy - 8), P(cx + 12, cy + 8), stroke: 1.6pt)
  draw.line(P(cx + 12, cy - 8), P(cx - 12, cy + 8), stroke: 1.6pt)
  draw.content(P(cx, cy + 75), text(size: fs(30))[水], anchor: "center")

  // 右侧图例：层引线与黑色圆点
  let labels = (
    ("钢", 390, 105),
    ("环氧树脂", 436, 250),
    ("Inconel 合金", 482, 300),
    ("环氧树脂", 528, 350),
    ("水", 574, 400),
    ("钢", 620, 450),
  )
  for lab in labels {
    let ty = lab.at(1)
    let ry = lab.at(2)
    draw.line(P(740, ty), P(600, ty), stroke: 1.4pt)
    // 引线折向对应圆环
    draw.line(P(600, ty), P(cx + 235, ry), stroke: 1.4pt)
    draw.circle(P(cx + 228, ry + 8), radius: 4.5 * u * 1cm, fill: black, stroke: none)
    draw.content(P(755, ty), text(size: fs(24))[#lab.at(0)], anchor: "west")
  }
  // 保温层标注
  draw.line(P(700, 668), P(560, 668), stroke: 1.4pt)
  draw.line(P(560, 668), P(cx + 190, cy + 205), stroke: 1.4pt)
  draw.content(P(720, 668), text(size: fs(26))[保温层], anchor: "west")
})
