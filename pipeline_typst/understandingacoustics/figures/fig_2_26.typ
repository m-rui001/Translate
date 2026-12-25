// =====================================================================
// 图 2.26 —— 双自由度弹簧-质量链（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_2_26.png（717×150 px）
//
// 固定墙面（左右阴影）之间：k1 — m1 — k3 — m2 — k2 串联，质量块置于地面。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 717
#let H = 150
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.3pt)

// 水平弹簧：从 (x0, y) 到 (x1, y)
#let spring-h(x0, x1, y, n, r: 13) = {
  let lead = 10
  let xa = x0 + lead
  let xb = x1 - lead
  let pts = ((x0, y),)
  let steps = n * 40
  for i in range(steps + 1) {
    let t = i / steps
    let th = 2 * calc.pi * n * t
    let x = xa + (xb - xa) * t - r * 0.65 * calc.sin(th)
    let yy = y - r * calc.cos(th)
    pts.push((x, yy))
  }
  pts.push((x1, y))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)
}

// 地面/墙面斜线阴影：沿矩形绘制 45° 斜线
#let hatch(x0, y0, x1, y1, step: 22) = {
  draw.rect(P(x0, y0), P(x1, y1), stroke: st, fill: white)
  let hh = y1 - y0
  let cmin = x0 - hh
  let cmax = x1
  let c = cmin
  while c < cmax {
    let xa = calc.max(x0, c)
    let xb = calc.min(x1, c + hh)
    if xb > xa + 0.1 {
      draw.line(P(xa, y1 - (xa - c)), P(xb, y1 - (xb - c)), stroke: stroke(paint: ink, thickness: 0.9pt))
    }
    c += step
  }
}

// 质量块 + 粗体正体标签
#let mass(x0, x1, y0, y1, lab) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: st)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2 + 2), text(size: 9pt, fill: ink, weight: "bold", font: ("Arial",), lab), anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 地面（底部阴影条） ----------
  hatch(0, 95, W, H, step: 22)

  // ---------- 左墙 ----------
  hatch(0, 0, 60, 95, step: 22)
  // ---------- 右墙 ----------
  hatch(655, 0, W, 95, step: 22)

  // ---------- 弹簧 ----------
  spring-h(60, 215, 60, 10, r: 11)  // k1（墙 → m1）
  spring-h(300, 404, 60, 6, r: 11)  // k3（m1 → m2）
  spring-h(484, 655, 60, 9, r: 11)  // k2（m2 → 右墙）

  // ---------- 质量块 ----------
  mass(215, 300, 38, 95, [m#sub[1]])
  mass(404, 484, 38, 95, [m#sub[2]])

  // ---------- 标签 ----------
  draw.content(P(116, 16), text(size: 9pt, fill: ink, weight: "bold", font: ("Arial",))[k#sub[1]], anchor: "center")
  draw.content(P(350, 16), text(size: 9pt, fill: ink, weight: "bold", font: ("Arial",))[k#sub[3]], anchor: "center")
  draw.content(P(572, 16), text(size: 9pt, fill: ink, weight: "bold", font: ("Arial",))[k#sub[2]], anchor: "center")
})
