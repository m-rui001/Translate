// 图 8.16 PD 组极限强度：极限荷载比 η_u 与锈蚀损失关系（试验、拟合曲线与参数表）
#set page(width: 15.0cm, height: 9.9cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.0pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 9.9)
  let m = mapper(1.1, 0.85, 13.6, 5.5, (0, 100), (0, 1.2))
  axes(1.1, 0.85, 13.6, 5.5, xr: (0, 100), yr: (0, 1.2), xt: (0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100), yt: (0, 0.2, 0.4, 0.6, 0.8, 1.0, 1.2),
       xl: [锈蚀水平（%）], yl: [极限荷载比 $η_u$], fs: 6.8pt, yl-pos: (0.55, 3.2))
  // 试验点
  let pts = (("D4", 0, 1.0), ("PD8", 1.28, 1.03), ("PD3", 6.35, 0.95), ("PD4", 9.82, 0.90), ("PD7", 35.89, 0.58), ("PD6", 48.04, 0.56), ("PD5", 55.10, 0.46), ("PD1", 77.90, 0.32), ("PD2", 100, 0.28))
  for (nm, x, y) in pts {
    let (px, py) = m(x, y)
    circle((px, py), radius: 0.07, fill: white, stroke: 0.9pt + red)
    if nm == "D4" {
      content((px + 0.08, py - 0.18), anchor: "north", text(size: 6.2pt, nm))
    } else if nm == "PD8" {
      content((px + 0.14, py + 0.16), anchor: "west", text(size: 6.2pt, nm))
    } else if nm == "PD3" {
      content((px + 0.14, py + 0.1), anchor: "west", text(size: 6.2pt, nm))
    } else if nm == "PD4" {
      content((px + 0.08, py - 0.18), anchor: "north", text(size: 6.2pt, nm))
    } else if nm == "PD1" {
      content((px + 0.05, py - 0.16), anchor: "north", text(size: 6.2pt, nm))
    } else if nm == "PD2" {
      content((px - 0.14, py + 0.14), anchor: "east", text(size: 6.2pt, nm))
    } else {
      content((px + 0.12, py + 0.12), anchor: "west", text(size: 6.2pt, nm))
    }
  }
  // 拟合曲线
  let fit = ()
  for k in range(41) {
    let x = k * 100 / 40
    fit.push((x, 1.0 - 0.0082 * x + 0.00002 * x * x))
  }
  curry(m, fit, col: ink, th: 1.3pt)
  // 注释
  arrow((m(6, 0.75).at(0), m(6, 0.75).at(1)), (m(4, 0.86).at(0), m(4, 0.86).at(1)), th: 0.55pt)
  content((m(6, 0.73).at(0), m(6, 0.73).at(1)), anchor: "north", text(size: 6.4pt, [拟合曲线]))
  arrow((m(80, 0.5).at(0), m(80, 0.5).at(1)), (m(77, 0.34).at(0), m(77, 0.34).at(1)), th: 0.55pt)
  content((m(80, 0.52).at(0), m(80, 0.52).at(1)), anchor: "south", text(size: 6.4pt, [试验值]))
  // 右上参数表
  let tx = 6.4
  let ty = 6.0
  let rows = (
    ("编号", "D4", "PD8", "PD3", "PD4", "PD7"),
    ("ρ (%)", "0", "1.28", "6.35", "9.82", "35.89"),
    ("编号", "PD6", "PD5", "PD1", "PD2", ""),
    ("ρ (%)", "48.04", "55.10", "77.90", "100.0", ""),
    ("θ", "0", "0", "0.105", "0.152", "0.490"),
  )
  for (r, row) in rows.enumerate() {
    let x = tx
    let y = ty - r * 0.32
    for (c, cell) in row.enumerate() {
      let cw = if c == 0 { 0.6 } else { 0.72 }
      content((x + cw / 2, y), anchor: "center", text(size: 5.4pt, cell))
      x += cw
    }
    line((tx, y - 0.16), (tx + 4.2, y - 0.16), stroke: 0.35pt + ink)
  }
  rect((tx - 0.05, ty - 1.42), (tx + 4.2, ty + 0.18), stroke: 0.4pt + ink, fill: none)
})
