// ============================================================
//  图：星形胶质细胞（FoN_OER_8-2_Astrocyte，1281x~520）
//  星形胶质细胞（橙色胞体）向四周伸出大量分支突起。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 520 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 520), fill: white, stroke: none)

  let cx = 640
  let cy = 260
  let col = rgb("#e8a030")
  let br = rgb("#8a6a20")
  // 突起（放射状，每个突起末端再分叉）
  for k in range(26) {
    let a = (k * 13.8 + 5) * 1deg
    let dx = calc.cos(a)
    let dy = calc.sin(a)
    let bulk = 0.7 + 0.5 * calc.rem(k * 11, 7) / 7
    let len = 270 * bulk
    // 主突起（弯曲）
    draw.bezier(P(cx + dx * 14, cy + dy * 14), P(cx + dx * len, cy + dy * len * 0.8), P(cx + dx * len * 0.45 + dy * len * 0.22, cy + dy * len * 0.45 - dx * len * 0.22), P(cx + dx * len, cy + dy * len * 0.8), stroke: 2.4pt + br)
    draw.bezier(P(cx + dx * 14, cy + dy * 14), P(cx + dx * len, cy + dy * len * 0.8), P(cx + dx * len * 0.45 - dy * len * 0.15, cy + dy * len * 0.45 + dx * len * 0.15), P(cx + dx * len, cy + dy * len * 0.8), stroke: 2.4pt + br)
    // 分叉
    let ex = cx + dx * len
    let ey = cy + dy * len * 0.8
    for s in (-1, 1) {
      let a2 = a + s * 0.5rad
      draw.bezier(P(ex, ey), P(ex + calc.cos(a2) * 55, ey + calc.sin(a2) * 48), P(ex + calc.cos(a2) * 30 - calc.sin(a2) * 14, ey + calc.sin(a2) * 30 + calc.cos(a2) * 14), P(ex + calc.cos(a2) * 55, ey + calc.sin(a2) * 48), stroke: 1.8pt + br)
      let ex2 = ex + calc.cos(a2) * 55
      let ey2 = ey + calc.sin(a2) * 48
      draw.line(P(ex2, ey2), P(ex2 + calc.cos(a2 + 0.5rad) * 22, ey2 + calc.sin(a2 + 0.5rad) * 20), stroke: 1.4pt + br)
      draw.line(P(ex2, ey2), P(ex2 + calc.cos(a2 - 0.5rad) * 22, ey2 + calc.sin(a2 - 0.5rad) * 20), stroke: 1.4pt + br)
    }
  }
  // 胞体（橙色）
  draw.circle(P(cx, cy), radius: (36 * u, 28 * u), fill: col, stroke: 2pt + black)
  for k in range(8) {
    let a = k * 45deg
    draw.circle(P(cx + calc.cos(a) * 52, cy + calc.sin(a) * 44), radius: (12 * u, 10 * u), fill: col, stroke: 1.8pt + black)
  }
  // 胞核
  draw.circle(P(cx, cy), radius: (14 * u, 11 * u), fill: rgb("#b07020"), stroke: 1.6pt + black)
  T(P(480, 440), [星形胶质细胞], size: 16pt)
})
