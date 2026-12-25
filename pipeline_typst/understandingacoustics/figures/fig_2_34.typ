// =====================================================================
// 图 2.34 —— 搁在两滚轮上的刚性杆（受力平衡）（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_2_34.png（717×269 px）
//
// 一根长 l 的刚性杆 B—A 水平搁在两滚轮上；滚轮中心间距 2a，各自可转动
// （弧形箭头表示滚动方向相反），支点下方为三角形支座与阴影地面。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 717
#let H = 269
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.4pt)

// 交叉网纹填充矩形（模拟原图杆的阴影纹理）
#let cross-hatch(x0, y0, x1, y1, step: 5) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: st)
  // 斜线 y = x + c
  let b = y0 - x1
  while b < y1 - x0 {
    let xa = calc.max(x0, y0 - b)
    let xb = calc.min(x1, y1 - b)
    if xb > xa + 0.1 {
      draw.line(P(xa, xa + b), P(xb, xb + b), stroke: stroke(paint: rgb("#777777"), thickness: 0.4pt))
    }
    b += step
  }
  // 反向斜线 y = -x + c
  let c = y0 + x0
  while c < y1 + x1 {
    let xa = calc.max(x0, c - y1)
    let xb = calc.min(x1, c - y0)
    if xb > xa + 0.1 {
      draw.line(P(xa, c - xa), P(xb, c - xb), stroke: stroke(paint: rgb("#777777"), thickness: 0.4pt))
    }
    c += step
  }
}

// 滚轮与支座：中心 (cx, cy)，半径 r
#let roller(cx, cy, r, clockwise: true) = {
  // 滚轮外圆
  draw.circle(P(cx, cy), radius: r * u, stroke: st, fill: white)
  // 支座三角形
  let apex-y = cy - 2
  let base-y = 185
  draw.line(P(cx - 26, base-y), P(cx, apex-y), P(cx + 26, base-y), close: true, stroke: st, fill: white)
  // 中心小轴（圆）
  draw.circle(P(cx, cy - 12), radius: 7 * u, stroke: st, fill: white)
  // 地面阴影线
  draw.line(P(cx - 42, base-y), P(cx + 42, base-y), stroke: st)
  for i in range(8) {
    let dx = -38 + i * 11
    draw.line(P(cx + dx, base-y), P(cx + dx - 7, base-y + 9), stroke: stroke(paint: ink, thickness: 0.9pt))
  }
  // 弧形转动箭头（位于滚轮上半部，顺时针/逆时针相反）
  let rarc = 58
  let a0 = if clockwise { 150 } else { 30 }
  let a1 = if clockwise { 45 } else { 135 }
  let pts = ()
  for i in range(0, 25) {
    let a = (a0 + (a1 - a0) * i / 24) * 1deg
    pts.push(P(cx + rarc * calc.cos(a), cy - rarc * calc.sin(a)))
  }
  draw.line(..pts, stroke: stroke(paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.75))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 顶部长度标注 l ----------
  draw.line(P(8, 8), P(8, 44), stroke: st)
  draw.line(P(700, 8), P(700, 44), stroke: st)
  draw.line(P(10, 24), P(342, 24), stroke: st, mark: (start: "stealth", scale: 0.8))
  draw.line(P(374, 24), P(698, 24), stroke: st, mark: (end: "stealth", scale: 0.8))
  draw.content(P(358, 24), text(size: 12pt, fill: ink, style: "italic", font: "Times New Roman")[l], anchor: "center")

  // ---------- 杆 B—A ----------
  cross-hatch(8, 88, 700, 110, step: 6)
  // 两端字母
  draw.content(P(10, 142), text(size: 12pt, fill: ink, font: "Times New Roman")[B], anchor: "center")
  draw.content(P(700, 142), text(size: 12pt, fill: ink, font: "Times New Roman")[A], anchor: "center")

  // ---------- 两滚轮 ----------
  roller(225, 160, 58, clockwise: true)
  roller(435, 160, 58, clockwise: false)

  // ---------- 中心间距 2a ----------
  draw.line(P(225, 218), P(225, 258), stroke: st)
  draw.line(P(435, 218), P(435, 258), stroke: st)
  draw.line(P(227, 244), P(310, 244), stroke: st, mark: (start: "stealth", scale: 0.8))
  draw.line(P(350, 244), P(433, 244), stroke: st, mark: (end: "stealth", scale: 0.8))
  draw.content(P(330, 244), text(size: 12pt, fill: ink, font: "Times New Roman", style: "italic")[2a], anchor: "center")
})
