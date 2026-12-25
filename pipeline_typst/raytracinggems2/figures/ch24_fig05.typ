// ============================================================
// 图 24-5：最佳候选与 dart throwing 的样本及 DFT 对比（849×261 像素）
// 四格：最佳候选样本、其 DFT（中心暗环）、dart throwing 样本、其 DFT。
// ============================================================
#set page(width: 849pt, height: 261pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let N = 1024

#let points(x0, y0, sz) = {
  draw.rect(P(x0, y0), P(x0 + sz, y0 + sz), fill: white, stroke: none)
  let s = 1664525; let c = 1013904223; let st = 2468
  for i in range(N) {
    let gx = calc.rem(i, 32); let gy = calc.quo(i, 32)
    st = calc.rem(st * s + c, 2147483647); let a = st / 2147483647
    st = calc.rem(st * s + c, 2147483647); let b = st / 2147483647
    draw.circle(P(x0 + (gx + a) / 32 * sz, y0 + (gy + b) / 32 * sz), radius: 1.2, fill: black, stroke: none)
  }
}
#let dft(x0, y0, sz, kind) = {
  draw.rect(P(x0, y0), P(x0 + sz, y0 + sz), fill: rgb(122, 122, 122), stroke: none)
  if kind == "blue" {
    for k in range(16) {
      let g = 118 - k * 5
      draw.circle(P(x0 + sz / 2, y0 + sz / 2), radius: sz * (0.42 - k * 0.026), fill: rgb(g, g, g), stroke: none)
    }
    draw.circle(P(x0 + sz / 2, y0 + sz / 2), radius: sz * 0.05, fill: rgb(40, 40, 40), stroke: none)
  } else {
    let s = 1664525; let c = 1013904223; let st = 999
    for ix in range(28) {
      for iy in range(28) {
        st = calc.rem(st * s + c, 2147483647)
        let v = 92 + 62 * (st / 2147483647)
        draw.rect(P(x0 + ix * sz / 28, y0 + iy * sz / 28), P(x0 + (ix + 1) * sz / 28, y0 + (iy + 1) * sz / 28), fill: rgb(int(v), int(v), int(v)), stroke: none)
      }
    }
  }
}
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 261), fill: white, stroke: none)
  let y = 22; let sz = 156
  points(4, y, sz)
  dft(172, y, sz, "blue")
  points(342, y, sz)
  dft(510, y, sz, "white")
  for x in (166, 334, 504, 672) {
    draw.line(P(x, y - 4), P(x, y + sz + 4), stroke: 0.8pt + rgb(190, 190, 190))
  }
  draw.line(P(14, 246), P(836, 246), stroke: 4pt + rgb(0, 71, 49))
})
