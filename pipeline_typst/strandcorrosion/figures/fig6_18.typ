// 图 6.18 试验梁荷载—挠度曲线（多根试件 PS0~PS7 + 开裂/屈服荷载表）
#set page(width: 10.5cm, height: 9.17cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.2pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(10.5, 9.17)
  let m = mapper(1.15, 1.05, 9.0, 6.25, (0, 40), (0, 400))
  axes(1.15, 1.05, 9.0, 6.25, xr: (0, 40), yr: (0, 400), xt: (0, 5, 10, 15, 20, 25, 30, 35, 40), yt: (0, 50, 100, 150, 200, 250, 300, 350, 400),
       xl: [挠度（mm）], yl: [荷载（kN）], fs: 6.6pt, yl-pos: (0.5, 4.1))
  // 各梁荷载—挠度曲线（随锈蚀程度递增，刚度降低）
  let names = ("PS0", "PS1", "PS2", "PS3", "PS4", "PS5", "PS6", "PS7")
  let cols = (ink, red, blue, green, orange, purple, teal, lblue)
  for (i, nm) in names.enumerate() {
    let lim = 340 - i * 12
    let xmax = 12 + i * 3.6
    let pts = ()
    for k in range(25) {
      let xx = k * xmax / 24
      let yy = lim * (1 - calc.exp(-xx / (9 + i * 1.5))) + 0.4 * xx
      pts.push((xx, calc.min(lim, yy)))
    }
    curry(m, pts, col: cols.at(i), th: 0.95pt)
    content((m(xmax * 0.9, calc.min(lim, lim * (1 - calc.exp(-xmax * 0.9 / (9 + i * 1.5)))) + 0.4 * xmax * 0.9).at(0), m(xmax * 0.9, calc.min(lim, lim * (1 - calc.exp(-14 * 0.9 / (9 + i * 1.5)))) + 0.4 * 14 * 0.9).at(1)), anchor: "west", text(size: 5.8pt, fill: cols.at(i), nm))
  }
  // 表：开裂荷载/屈服荷载
  let tx = 1.4
  let ty = 6.9
  let rows = (
    ("编号", "PS0", "PS1", "PS2", "PS3", "PS4", "PS5", "PS6", "PS7"),
    ("开裂（kN）", "61", "56", "41", "30", "25", "—", "—", "—"),
    ("屈服（kN）", "196", "179", "162", "141", "139", "—", "—", "—"),
  )
  let cw = (0.95, 0.55, 0.55, 0.55, 0.55, 0.55, 0.55, 0.55, 0.55)
  rect((tx, ty - 0.96), (tx + 4.8, ty + 0.22), fill: white, stroke: 0.45pt + ink)
  let xx = tx
  for (r, row) in rows.enumerate() {
    let yy = ty - r * 0.32
    let x = tx
    for (c, cell) in row.enumerate() {
      line((x, yy), (x + cw.at(c), yy), stroke: 0.4pt + ink)
      content((x + cw.at(c) / 2, yy + 0.15), anchor: "center", text(size: 5.2pt, cell))
      x += cw.at(c)
    }
  }
  line((tx, ty - 0.96), (tx + 4.8, ty - 0.96), stroke: 0.4pt + ink)
})
