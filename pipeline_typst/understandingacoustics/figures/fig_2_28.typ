// =====================================================================
// 图 2.28 —— 倒 V 形张紧弦的几何与受力（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_2_28.png（552×364 px）
//
// 弦两端固定在左右墙脚，跨中顶点位于 (272, 8)，两段张力 T 沿弦向外拉；
// 跨长（弦端距）标为 2a，水平位移 x1，顶点竖向位移 y1，夹角 θ。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 552
#let H = 364
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.4pt)

// 斜线阴影矩形
#let hatch(x0, y0, x1, y1, step: 14) = {
  draw.rect(P(x0, y0), P(x1, y1), stroke: st, fill: white)
  let hh = y1 - y0
  let c = x0 - hh
  while c < x1 {
    let xa = calc.max(x0, c)
    let xb = calc.min(x1, c + hh)
    if xb > xa + 0.1 {
      draw.line(P(xa, y1 - (xa - c)), P(xb, y1 - (xb - c)), stroke: stroke(paint: ink, thickness: 0.9pt))
    }
    c += step
  }
}

// 角度圆弧（屏幕角，y 向下）
#let arc(cx, cy, r, a0, a1) = {
  let pts = ()
  for i in range(0, 21) {
    let a = (a0 + (a1 - a0) * i / 20) * 1deg
    pts.push(P(cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  draw.line(..pts, stroke: stroke(paint: ink, thickness: 1pt), mark: (end: "stealth", scale: 0.55))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 左右墙脚 ----------
  hatch(0, 272, 18, H, step: 15)
  hatch(534, 272, W, H, step: 15)
  // 水平基准线（弦端连线）
  draw.line(P(18, 273), P(534, 273), stroke: st)

  // ---------- 倒 V 形弦 ----------
  draw.line(P(18, 273), P(272, 8), P(534, 273), stroke: stroke(paint: ink, thickness: 2.2pt))
  // 顶点黑点
  draw.circle(P(272, 8), radius: 8 * u, fill: ink, stroke: none)

  // 两段上的张力箭头（沿弦向外）
  // 左段：在 1/3 处画向下的箭头
  let ax = 18 + (272 - 18) * 0.42
  let ay = 273 + (8 - 273) * 0.42
  draw.line(P(ax, ay), P(ax - 36, ay + 66), stroke: st, mark: (end: "stealth", scale: 0.9))
  // 右段：对称
  let bx = 534 + (272 - 534) * 0.42
  let by = 273 + (8 - 273) * 0.42
  draw.line(P(bx, by), P(bx + 36, by + 66), stroke: st, mark: (end: "stealth", scale: 0.9))
  draw.content(P(172, 68), text(size: 9.5pt, fill: ink, $T$), anchor: "center")
  draw.content(P(378, 68), text(size: 9.5pt, fill: ink, $T$), anchor: "center")

  // ---------- 竖向位移 y1 ----------
  draw.line(P(272, 20), P(272, 252), stroke: st, mark: (start: "stealth", end: "stealth", scale: 0.8))
  draw.content(P(290, 155), text(size: 9.5pt, fill: ink, $y_1$), anchor: "center")

  // ---------- 水平位移 x1 与 2a ----------
  draw.content(P(272, 292), text(size: 9.5pt, fill: ink, $x_1$), anchor: "center")
  draw.line(P(14, 312), P(538, 312), stroke: st, mark: (start: "stealth", end: "stealth", scale: 0.8))
  draw.content(P(272, 334), text(size: 9.5pt, fill: ink, $2 a$), anchor: "center")

  // ---------- 左端夹角 θ ----------
  draw.line(P(18, 273), P(80, 273), stroke: (paint: ink, thickness: 1pt, dash: "dashed"))
  arc(18, 273, 52, 0, -46)
  draw.content(P(86, 246), text(size: 9.5pt, fill: ink, $theta$), anchor: "center")
})
