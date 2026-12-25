// 图 9.6 试验与预测荷载—位移曲线：(a) 荷载—位移；(b) 归一化极限荷载柱状
#set page(width: 15.0cm, height: 8.4cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.6pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 8.4)

  // ---------- (a) 荷载—位移 ----------
  let m = mapper(1.05, 1.0, 8.2, 5.35, (0, 30), (0, 130))
  axes(1.05, 1.0, 8.2, 5.35, xr: (0, 30), yr: (0, 130), xt: (0, 5, 10, 15, 20, 25, 30), yt: (0, 20, 40, 60, 80, 100, 120),
       xl: [位移（mm）], yl: [荷载（kN）], fs: 6.2pt, yl-pos: (0.35, 3.0))
  let data = (
    ("PD8", 120, 5, 30, 100, red),
    ("PD4", 116, 6, 27, 85, blue),
    ("PD3", 114, 5.5, 28, 80, green),
    ("PD7", 88, 8, 25, 55, orange),
    ("PD6", 86, 9, 26, 52, purple),
    ("PD5", 68, 12, 29, 40, teal),
    ("PD1", 46, 16, 30, 28, lblue),
    ("PD2", 32, 20, 30, 20, gray),
  )
  for (nm, lim, xp, xend, endY, col) in data {
    let pts = ()
    for k in range(31) {
      let x = k * xend / 30
      let y = if x <= xp { lim * (1 - calc.exp(-x / 4.5)) / (1 - calc.exp(-xp / 4.5)) } else { lim - (lim - endY) * (x - xp) / (xend - xp) }
      pts.push((x, calc.max(8, y)))
    }
    curry(m, pts, col: col, th: 0.9pt)
    let (ex, ey) = m(xend, endY)
    content((ex - 0.05, ey + 0.12), anchor: "east", text(size: 5.2pt, fill: col, nm))
  }
  lbl(4.6, 0.45, [(a)], size: 8pt)

  // ---------- (b) 柱状：试验/预测比值 ----------
  let mb = mapper(9.6, 1.35, 5.0, 5.35, (0, 8), (0, 1.4))
  axes(9.6, 1.35, 5.0, 5.35, xr: (0, 8), yr: (0, 1.4), xt: (0.5, 1.5, 2.5, 3.5, 4.5, 5.5, 6.5, 7.5), yt: (0, 0.2, 0.4, 0.6, 0.8, 1.0, 1.2, 1.4),
       xf: v => "", yf: v => str(calc.round(v, digits: 1)), fs: 5.8pt, yl-pos: (9.1, 3.35))
  let names = ("PD8", "PD3", "PD4", "PD7", "PD6", "PD5", "PD1", "PD2")
  let vals = (1.0, 0.93, 0.88, 0.68, 0.64, 0.54, 0.42, 0.34)
  for (i, v) in vals.enumerate() {
    let (x, y) = mb(i + 1, 0)
    let ytop = mb(i + 1, v).at(1)
    let w = 0.55
    rect((x - w / 2, y), (x + w / 2, ytop), fill: (orange, blue, green, red, purple, teal, lblue, gray).at(i), stroke: 0.4pt + ink)
    content((x, y - 0.15), anchor: "north", text(size: 5.2pt, names.at(i)))
  }
  lbl(11.95, 0.6, [(b)], size: 8pt)
})
