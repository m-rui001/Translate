// 图 2.15 历史状态 H 的两种位置（两板）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 490 / 539, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(539, 490, wcm: 14)
  bg()

  let panel(y0, withH: false) = {
    rect(12, y0, 525, y0 + 100, fill: white, stroke: ink, lw: 0.8, radius: 0.25cm)
    rect(32, y0 - 14, 72, y0 + 12, fill: white, stroke: ink, lw: 0.8)
    txt(52, y0 - 1, [S], px: 16, style: "italic")
    let ax = if withH { 145 } else { 108 }
    let xs = (ax, ax + 58, ax + 122, ax + 186, ax + 330)
    let names = ("A", "B", "C", "D", "E")
    for i in range(5) {
      circ(xs.at(i), y0 + 65, 23, fill: white, lw: 0.8)
      txt(xs.at(i), y0 + 65, names.at(i), px: 16, style: "italic")
    }
    if withH {
      circ(105, y0 + 35, 5, fill: black, stroke: none)
      arr(108, y0 + 38, ax - 14, y0 + 52, lw: 0.7, scale: 0.3)
      circ(70, y0 + 80, 20, fill: white, lw: 0.8)
      txt(70, y0 + 80, [H], px: 16)
      arr(88, y0 + 76, ax - 22, y0 + 68, lw: 0.7, scale: 0.28)
    } else {
      circ(40, y0 + 28, 5, fill: black, stroke: none)
      arr(44, y0 + 31, ax - 16, y0 + 51, lw: 0.7, scale: 0.3)
    }
    let labs = ("g", "h", "i", "j")
    for k in range(4) {
      let x1 = xs.at(k) + 23
      let x2 = xs.at(k + 1) - 23
      arr(x1, y0 + 65, x2, y0 + 65, lw: 0.7, scale: 0.28)
      txt((x1 + x2) / 2, y0 + 49, labs.at(k), px: 15, style: "italic")
    }
    pl(((xs.at(0), y0 + 42), (xs.at(0) + 4, y0 + 14), (xs.at(4) - 6, y0 + 14), (xs.at(4), y0 + 42)), lw: 0.7)
    arr(xs.at(0) + 2, y0 + 38, xs.at(0) + 8, y0 + 46, lw: 0.7, scale: 0.28)
    txt(xs.at(0) + 52, y0 + 20, [f], px: 15, style: "italic")
    let zx = xs.at(2) + 6
    circ(zx, y0 + 150, 24, fill: white, lw: 0.8)
    txt(zx, y0 + 150, [Z], px: 16, style: "italic")
    arr(xs.at(4) - 10, y0 + 96, zx + 8, y0 + 128, lw: 0.7, scale: 0.3)
    txt(xs.at(4) - 30, y0 + 120, [k], px: 15, style: "italic")
    pl(((zx - 8, y0 + 130), (xs.at(0) - 10, y0 + 100), (xs.at(0) - 14, y0 + 92)), lw: 0.7)
    arr(xs.at(0) - 8, y0 + 96, xs.at(0) - 16, y0 + 88, lw: 0.7, scale: 0.3)
    txt(zx - 48, y0 + 118, [m], px: 15, style: "italic")
  }

  panel(38, withH: false)
  panel(305, withH: true)
})
