// ============================================================
// 图 24-7：白噪声（上行）与蓝噪声（下行）的样本/掩码及 DFT
// 849×465 像素。四列分别为点样本、DFT、噪声掩码、掩码 DFT。
// ============================================================
#set page(width: 849pt, height: 465pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let ellipse(pos, radius: (1, 1), fill: none, stroke: none) = {
  let (cx, cy) = pos
  let (rx, ry) = radius
  let pts = ()
  for i in range(40) {
    let a = i * 9deg
    pts.push((cx + calc.cos(a) * rx, cy + calc.sin(a) * ry))
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}
#let W = 186
#let H = 156

#let samples(x0, y0, kind) = {
  draw.rect(P(x0, y0), P(x0 + W, y0 + H), fill: white, stroke: none)
  let s = 1664525; let c = 1013904223; let st = 321
  for i in range(1024) {
    let gx = calc.rem(i, 32); let gy = calc.quo(i, 32)
    st = calc.rem(st * s + c, 2147483647); let a = st / 2147483647
    st = calc.rem(st * s + c, 2147483647); let b = st / 2147483647
    let u = if kind == "blue" { (gx + a) / 32 } else { a }
    let v = if kind == "blue" { (gy + b) / 32 } else { b }
    draw.circle(P(x0 + u * W, y0 + v * H), radius: 1.25, fill: black, stroke: none)
  }
}
#let mask(x0, y0, kind) = {
  draw.rect(P(x0, y0), P(x0 + W, y0 + H), fill: rgb(150, 150, 150), stroke: none)
  let s = 1664525; let c = 1013904223; let st = 654
  let cs = 2.5
  for iy in range(int(H / cs)) {
    for ix in range(int(W / cs)) {
      st = calc.rem(st * s + c, 2147483647)
      let r = st / 2147483647
      let thr = if kind == "blue" { if calc.rem(ix + iy, 2) == 0 { 0.35 } else { 0.65 } } else { 0.5 }
      let v = if r < thr { 55 } else { 205 }
      draw.rect(P(x0 + ix * cs, y0 + iy * cs), P(x0 + (ix + 1) * cs, y0 + (iy + 1) * cs), fill: rgb(int(v), int(v), int(v)), stroke: none)
    }
  }
}
#let dft(x0, y0, kind) = {
  draw.rect(P(x0, y0), P(x0 + W, y0 + H), fill: rgb(115, 115, 115), stroke: none)
  if kind == "blue" {
    for k in range(14) {
      let g = 112 - k * 6
      ellipse(P(x0 + W / 2, y0 + H / 2), radius: (W * (0.42 - k * 0.028), H * (0.42 - k * 0.028)), fill: rgb(g, g, g), stroke: none)
    }
    ellipse(P(x0 + W / 2, y0 + H / 2), radius: (14, 11), fill: rgb(30, 30, 30), stroke: none)
  } else {
    let s = 1664525; let c = 1013904223; let st = 111
    for ix in range(50) {
      for iy in range(42) {
        st = calc.rem(st * s + c, 2147483647)
        let v = 88 + 62 * (st / 2147483647)
        draw.rect(P(x0 + ix * W / 50, y0 + iy * H / 42), P(x0 + (ix + 1) * W / 50, y0 + (iy + 1) * H / 42), fill: rgb(int(v), int(v), int(v)), stroke: none)
      }
    }
  }
}
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 465), fill: white, stroke: none)
  let x = (24, 230, 436, 642)
  let y = (34, 250)
  for (r, y0) in ((0, y.at(0)), (1, y.at(1))) {
    let kind = if r == 0 { "white" } else { "blue" }
    samples(x.at(0), y0, kind)
    dft(x.at(1), y0, kind)
    mask(x.at(2), y0, kind)
    dft(x.at(3), y0, kind)
  }
  draw.line(P(14, 440), P(836, 440), stroke: 4pt + rgb(0, 71, 49))
})
