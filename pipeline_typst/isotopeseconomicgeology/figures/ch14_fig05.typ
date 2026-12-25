// 图 14.5 Kupferschiefer 与 Timna 铜硫化物及 Cu(II) 矿物 δ65Cu 直方图
#import "iso_lib.typ": *
#set page(width: 11cm, height: 11cm * 1250 / 1000, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")
#let W = 1000
#let H = 1250
#let u = 11cm / W
#context canvas({
  bg(u, W, H)
  let x0 = 145; let w = 780
  let hist(y0, h, bins) = {
    frame(u, x0, y0, w, h, sw: 1.5pt)
    for v in range(-4, 3) { let xx = x0 + (v + 4) / 7 * w; ln(u, xx, y0 + h, xx, y0 + h - 8, w: 1.2pt); txt(u, xx, y0 + h + 26, str(v), size: 9pt) }
    for pct in (10, 20, 30, 40, 50) { let yy = y0 + h - pct / 50 * h; ln(u, x0, yy, x0 + 10, yy, w: 1.2pt); txt(u, x0 - 10, yy, str(pct) + "%", size: 9pt, anchor: "east") }
    for (a, b, v) in bins {
      let xa = x0 + (a + 4) / 7 * w; let xb = x0 + (b + 4) / 7 * w; let yy = y0 + h - v / 50 * h
      ln(u, xa, y0 + h, xa, yy, w: 2pt); ln(u, xa, yy, xb, yy, w: 2pt)
      if b == bins.at(bins.len() - 1).at(1) { ln(u, xb, y0 + h, xb, yy, w: 2pt) }
    }
    ln(u, x0, y0 + h, x0 + w, y0 + h, w: 2pt)
  }
  let tbox(x, y, rows) = { for (i, r) in rows.enumerate() { txt(u, x, y + i * 26, r, size: 9.5pt) } }
  // a
  hist(15, 300, ((-3.0,-2.5,2),(-2.5,-2.0,10),(-2.0,-1.5,10),(-1.5,-1.0,5),(-1.0,-0.5,23),(-0.5,0.0,41),(0.0,0.5,5),(0.5,1.0,2)))
  tbox(170, 40, ([Kupferschiefer], [铜硫化物], [-0.77 ± 0.77 ‰], [n = 40]))
  txt(u, 895, 45, [a], size: 16pt, weight: "bold")
  // b
  hist(430, 300, ((-3.5,-3.0,3),(-3.0,-2.5,11),(-2.5,-2.0,36),(-2.0,-1.5,39),(-1.5,-1.0,11),(-1.0,-0.5,11)))
  tbox(500, 455, ([Timna], [铜硫化物], [-2.04 ± 0.44 ‰], [n = 28]))
  txt(u, 895, 460, [b], size: 16pt, weight: "bold")
  // c
  hist(845, 300, ((-3.0,-2.5,3),(-2.5,-2.0,11),(-2.0,-1.5,26),(-1.5,-1.0,34),(-1.0,-0.5,21),(-0.5,0.0,21)))
  tbox(145, 900, ([Timna], [Cu(II) 矿物], [-0.85 ± 0.46 ‰], [n = 19]))
  txt(u, 895, 875, [c], size: 16pt, weight: "bold")
  txt(u, 560, 1220, [$δ^(65)"Cu"$ (SRM-976) ‰], size: 11pt)
})
