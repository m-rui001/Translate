// 图 8.6 D 组荷载—裂缝宽度曲线（D1~D5）与开裂荷载/最大裂缝宽度表
#set page(width: 15.0cm, height: 9.4cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.0pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 9.4)
  let m = mapper(1.1, 0.95, 9.6, 5.4, (0, 2.0), (50, 140))
  axes(1.1, 0.95, 9.6, 5.4, xr: (0, 2.0), yr: (50, 140), xt: (0, 0.25, 0.5, 0.75, 1.0, 1.25, 1.5, 1.75, 2.0),
       yt: (50, 60, 70, 80, 90, 100, 110, 120, 130, 140),
       xf: v => str(v), xl: [裂缝宽度（mm）], yl: [荷载（kN）], fs: 6.8pt, yl-pos: (0.35, 3.2))
  // D1~D5 曲线（开裂荷载不同，裂缝宽度增长速率不同）
  let data = (
    ("D1", 50, 0.85, ink),
    ("D3", 50, 1.0, red),
    ("D2", 60, 0.4, blue),
    ("D5", 60, 0.62, green),
    ("D4", 58, 0.55, orange),
  )
  for (nm, lc, xmax, col) in data {
    let pts = ()
    for k in range(21) {
      let x = k * xmax / 20
      let y = lc + 78 * (x / xmax) - 22 * calc.pow(x / xmax, 2)
      pts.push((x, y))
    }
    curry(m, pts, col: col, th: 1.0pt)
    let (ex, ey) = m(xmax, lc + 78 - 22)
    content((ex, ey + 0.1), anchor: "south", text(size: 6.2pt, fill: col, nm))
  }
  // 表：开裂荷载与最大裂缝宽度
  let tx = 6.5
  let ty = 7.85
  let rows = (
    ("试件编号", "D1", "D2", "D3", "D4", "D5"),
    ("开裂荷载（kN）", "50", "60", "50", "58", "60"),
    ("120 kN 最大裂缝宽度（mm）", "0.73", "1.98", "0.91", "1.51", "1.56"),
  )
  let yy = ty
  for (r, row) in rows.enumerate() {
    let x = tx
    let y = ty - r * 0.34
    for (c, cell) in row.enumerate() {
      let cw = if c == 0 { 2.95 } else { 0.62 }
      line((x, y), (x + cw, y), stroke: 0.4pt + ink)
      content((x + cw / 2, y + 0.16), anchor: "center", text(size: 5.6pt, cell))
      x += cw
    }
  }
  line((tx, ty - 1.02), (tx + 2.45 + 0.62 * 5, ty - 1.02), stroke: 0.4pt + ink)
})
