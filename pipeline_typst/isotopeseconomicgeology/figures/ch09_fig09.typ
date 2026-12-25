// 图 9.9 VHMS 闪锌矿与硫酸盐 δ34S、Δ34S 直方图
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 989 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 989
#let u = 15cm / W

#let panel(x, y, w, h, lab, xl, yl) = {
  frame(u, x, y, w, h, sw: 1pt)
  txt(u, x + w - 40, y + 35, lab, size: 15pt, weight: "bold")
  txt(u, x + w/2, y + h + 65, xl, size: 12pt)
  txt(u, x - 50, y + h/2, yl, size: 12pt, weight: "bold")
}
#let bars(x0, y0, w, h, start, step, vals, maxv, stacked: false) = {
  for (i, v) in vals.enumerate() {
    let xx = x0 + i * step
    let hh = v / maxv * h
    rc(u, xx, y0 + h - hh, step * 0.86, hh, fill: rgb("#808080"), stroke: black, sw: 0.6pt)
  }
}
#let stackbar(x, y0, w, segs, maxv, h) = {
  let yy = y0 + h
  for (val, col) in segs {
    let hh = val / maxv * h
    rc(u, x, yy - hh, w, hh, fill: col, stroke: black, sw: 0.5pt)
    yy -= hh
  }
}

#context canvas({
  bg(u, W, H)
  // (a)
  panel(80, 25, 650, 390, [(a)], [$δ^(34)"S"$ 闪锌矿 (‰)], [频数])
  for (i, v) in (0, 10, 20, 30, 40).enumerate() { txt(u, 65, 415 - i * 97, str(v), size: 10pt, anchor: "east") }
  for (i, v) in (-14, -6, 2, 10, 18, 26).enumerate() { let xx = 80 + (v + 14) / 40 * 650 }
  for (i, v) in (-14, -6, 2, 10, 18, 26).enumerate() { let xx = 80 + (v + 14) / 40 * 650; ln(u, xx, 415, xx, 405, w: 0.7pt); txt(u, xx, 440, str(v), size: 10pt) }
  let a_data = ((0, 2, 0), (2, 8, 0), (5, 10, 0), (7, 2, 3), (9, 1, 1), (12, 1, 0), (14, 1, 36), (17, 3, 20), (20, 5, 17), (23, 21, 1), (27, 10, 2), (31, 4, 4), (35, 4, 4), (38, 4, 3), (42, 4, 4), (47, 8, 0), (52, 4, 0), (57, 6, 0), (61, 0, 0), (65, 0, 0), (70, 1, 0))
  for (i, (aa, pp, mm)) in a_data.enumerate() {
    stackbar(86 + i * 30, 25, 26, ((mm, black), (pp, rgb("#888888")), (aa, rgb("#c0c0c0"))), 40, 390)
  }
  // 图例
  rc(u, 350, 45, 300, 110, fill: white, stroke: black, sw: 0.8pt)
  for (i, (name, col)) in (("Archean", rgb("#c0c0c0")), ("Paleoproterozoic", rgb("#888888")), ("Mesoproterozoic to Phanerozoic", black)).enumerate() {
    rc(u, 365, 58 + i * 30, 28, 20, fill: col, stroke: black, sw: 0.7pt)
    txt(u, 405, 68 + i * 30, name, size: 12pt, anchor: "west")
  }
  // (b)
  panel(800, 25, 650, 390, [(b)], [$δ^(34)"S"$ 硫酸盐 (‰)], [频数])
  for (i, v) in (0, 2, 4, 6, 8).enumerate() { txt(u, 785, 415 - i * 97, str(v), size: 10pt, anchor: "east") }
  for (i, v) in (2, 10, 18, 26, 34, 42).enumerate() { let xx = 800 + (v - 2) / 44 * 650; ln(u, xx, 415, xx, 405, w: 0.7pt); txt(u, xx, 440, str(v), size: 10pt) }
  let b_data = ((3, 2, 0), (4, 2, 0), (6, 1, 0), (8, 1, 0), (10, 2, 0), (12, 2, 0), (14, 2, 0), (16, 2, 0), (18, 5, 0), (20, 3, 0), (22, 6, 0), (24, 2, 0), (26, 2, 0), (28, 1, 0), (30, 0, 0), (32, 0, 0), (34, 0, 0), (36, 1, 0), (38, 1, 0), (40, 2, 0), (42, 3, 0))
  for (i, (aa, pp, mm)) in b_data.enumerate() {
    stackbar(806 + i * 30, 25, 26, ((mm, black), (pp, rgb("#888888")), (aa, rgb("#c0c0c0"))), 8, 390)
  }
  // (c)
  panel(80, 525, 650, 400, [(c)], [$Δ^(34)"S"$ seawater sulfate - 闪锌矿 (‰)], [频数])
  for (i, v) in (0, 5, 10, 15, 20, 25, 30, 35).enumerate() { txt(u, 65, 915 - i * 55, str(v), size: 10pt, anchor: "east") }
  for (i, v) in (4, 12, 20, 28, 36).enumerate() { let xx = 80 + (v - 4) / 32 * 650; ln(u, xx, 925, xx, 915, w: 0.7pt); txt(u, xx, 950, str(v), size: 10pt) }
  let c_data = ((4, 1, 0), (5, 4, 0), (6, 16, 2), (8, 15, 10), (10, 8, 6), (12, 14, 12), (14, 29, 24), (17, 13, 10), (19, 10, 12), (22, 11, 12), (26, 9, 8), (30, 8, 7))
  for (i, (aa, pp, mm)) in c_data.enumerate() {
    stackbar(86 + i * 42, 525, 36, ((mm, black), (pp, rgb("#888888")), (aa, rgb("#c0c0c0"))), 35, 400)
  }
  // (d)
  panel(800, 525, 650, 400, [(d)], [$Δ^(34)"S"$ sulfate - 闪锌矿 (‰)], [频数])
  for (i, v) in (0, 2, 4, 6, 8).enumerate() { txt(u, 785, 915 - i * 97, str(v), size: 10pt, anchor: "east") }
  for (i, v) in (4, 12, 20, 28, 36).enumerate() { let xx = 800 + (v - 4) / 32 * 650; ln(u, xx, 925, xx, 915, w: 0.7pt); txt(u, xx, 950, str(v), size: 10pt) }
  let d_data = ((4, 1, 0), (6, 2, 0), (8, 1, 0), (10, 2, 0), (12, 4, 0), (14, 3, 0), (16, 7, 0), (18, 6, 0), (20, 3, 0), (22, 4, 0), (24, 2, 0), (26, 3, 0), (28, 2, 0), (30, 1, 0), (32, 1, 0), (34, 1, 0), (36, 1, 0))
  for (i, (aa, pp, mm)) in d_data.enumerate() {
    stackbar(806 + i * 34, 525, 30, ((mm, black), (pp, rgb("#888888")), (aa, rgb("#c0c0c0"))), 8, 400)
  }
})
