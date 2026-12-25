// ============================================================
// 图 24-6：蓝噪声掩码/DFT 与白噪声掩码/DFT（849×261 像素）
// 四格：蓝噪声掩码、蓝噪声 DFT（中心暗晕）、白噪声掩码、白噪声 DFT。
// ============================================================
#set page(width: 849pt, height: 261pt, margin: 0pt)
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
#let S = 150

// 细粒度噪声掩码（0/1 黑白小方块，尺寸 3px）
#let mask(x0, y0, kind) = {
  draw.rect(P(x0, y0), P(x0 + S, y0 + 124), fill: rgb(150, 150, 150), stroke: none)
  let s = 1664525; let c = 1013904223; let st = 1357
  let m = 50
  let cs = S / m
  for iy in range(41) {
    for ix in range(m) {
      st = calc.rem(st * s + c, 2147483647)
      let r = st / 2147483647
      let thr = if kind == "blue" { if calc.rem(ix + iy, 2) == 0 { 0.35 } else { 0.65 } } else { 0.5 }
      let v = if r < thr { 60 } else { 200 }
      draw.rect(P(x0 + ix * cs, y0 + iy * cs), P(x0 + (ix + 1) * cs, y0 + (iy + 1) * cs), fill: rgb(int(v), int(v), int(v)), stroke: none)
    }
  }
}
#let dft(x0, y0, kind) = {
  draw.rect(P(x0, y0), P(x0 + S, y0 + 124), fill: rgb(140, 140, 140), stroke: none)
  if kind == "blue" {
    for k in range(12) {
      let g = 135 - k * 9
      ellipse(P(x0 + S / 2, y0 + 62), radius: (S * (0.42 - k * 0.03), 52 - k * 3), fill: rgb(g, g, g), stroke: none)
    }
    ellipse(P(x0 + S / 2, y0 + 62), radius: (12, 9), fill: rgb(35, 35, 35), stroke: none)
  } else {
    let s = 1664525; let c = 1013904223; let st = 246
    for ix in range(40) {
      for iy in range(34) {
        st = calc.rem(st * s + c, 2147483647)
        let v = 115 + 55 * (st / 2147483647)
        draw.rect(P(x0 + ix * S / 40, y0 + iy * 124 / 34), P(x0 + (ix + 1) * S / 40, y0 + (iy + 1) * 124 / 34), fill: rgb(int(v), int(v), int(v)), stroke: none)
      }
    }
  }
}
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 261), fill: white, stroke: none)
  let y = 22
  mask(8, y, "blue")
  dft(177, y, "blue")
  mask(346, y, "white")
  dft(515, y, "white")
  for x in (170, 339, 508, 676) {
    draw.line(P(x, y - 4), P(x, y + 128), stroke: 0.8pt + rgb(190, 190, 190))
  }
  draw.line(P(14, 246), P(836, 246), stroke: 4pt + rgb(0, 71, 49))
})
