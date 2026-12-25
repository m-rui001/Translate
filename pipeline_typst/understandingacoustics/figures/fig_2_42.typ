// =====================================================================
// 图 2.42 —— 九自由度弹簧-质量链（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_2_42.png（1120×111 px）
//
// 两端固定墙面之间串联 9 个灰色质量球与 10 段弹簧；每个质量球下方有竖向
// 短刻度线（表示节点位置）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1120
#let H = 111
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.4pt)

// 水平弹簧（紧密小线圈）
#let spring-h(x0, x1, y, n: 5, r: 10) = {
  let lead = 4
  let xa = x0 + lead
  let xb = x1 - lead
  let pts = ((x0, y),)
  let steps = n * 34
  for i in range(steps + 1) {
    let t = i / steps
    let th = 2 * calc.pi * n * t
    let x = xa + (xb - xa) * t - r * 0.75 * calc.sin(th)
    let yy = y - r * calc.cos(th)
    pts.push((x, yy))
  }
  pts.push((x1, y))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)
}

// 斜线阴影墙
#let wall(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x0, y1), stroke: st)
  for i in range(9) {
    let yy = y0 + i * 12
    draw.line(P(x0, yy + 6), P(x0 - 13, yy - 5), stroke: st)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 左右固定墙 ----------
  wall(14, 0, 14, 111)
  wall(1106, 0, 1106, 111)

  // ---------- 9 个质量球中心 ----------
  let xs = (145, 245, 345, 445, 545, 645, 745, 845, 945)
  let r = 29

  // 10 段弹簧：墙→1、1→2、…、9→墙
  spring-h(14, xs.at(0) - r, 55, 5, r: 9)
  for i in range(0, 8) {
    spring-h(xs.at(i) + r, xs.at(i + 1) - r, 55, 5, r: 9)
  }
  spring-h(xs.at(8) + r, 1106, 55, 5, r: 9)

  // 质量球与下方刻度线
  for x in xs {
    draw.circle(P(x, 55), radius: r * u, fill: rgb("#b8b8b8"), stroke: stroke(paint: ink, thickness: 1.4pt))
    draw.line(P(x, 88), P(x, 108), stroke: stroke(paint: ink, thickness: 1.2pt))
  }
})
