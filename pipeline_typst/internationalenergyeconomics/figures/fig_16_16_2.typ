// ============================================================
// 图 16.2：1976–2018 年光伏组件价格与累计出货量的经验曲线（双对数）
// 原图 881×598 px；蓝菱形历史 ASP + 黑色拟合直线
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 10.86cm, margin: 0pt)
#set text(font: font, size: 8.5pt)
#let W = 881
#let H = 598

#canvas(length: 16cm / 881, {
  rect(0, 0, W, H, fill: white)
  // 双对数坐标：x 0.1→108px, 1e7→852px；y 0.1→542px, 1000→40px
  let x0 = 108.0
  let x1 = 852.0
  let y0 = 542.0
  let yt = 40.0
  let X(v) = x0 + (calc.log(v, base: 10) + 1) * (x1 - x0) / 8.0
  let Y(v) = y0 - (calc.log(v, base: 10) + 1) * (y0 - yt) / 4.0
  // 主/次网格
  for e in range(-1, 8) {
    for m in (1, 2, 5) {
      let v = m * calc.pow(10.0, e)
      if v >= 0.1 and v <= 1e7 {
        let x = X(v)
        if x >= x0 - 1 and x <= x1 + 1 {
          seg(x, yt, x, y0, col: (if m == 1 { rgb("#bdbdbd") } else { rgb("#ececec") }), w: (if m == 1 { 0.7pt } else { 0.4pt }))
        }
      }
    }
  }
  for e in range(-1, 4) {
    for m in (1, 2, 5) {
      let v = m * calc.pow(10.0, e)
      if v >= 0.09 and v <= 1100 {
        let y = Y(v)
        if y >= yt - 1 and y <= y0 + 1 {
          seg(x0, y, x1, y, col: (if m == 1 { rgb("#bdbdbd") } else { rgb("#ececec") }), w: (if m == 1 { 0.7pt } else { 0.4pt }))
        }
      }
    }
  }
  draw.rect((x0, -yt), (x1, -y0), stroke: (paint: ink, thickness: 0.9pt), fill: none)
  // y 轴刻度 0.1,1,10,100,1000
  let yl = ((0.1, "0.1"), (1, "1"), (10, "10"), (100, "100"), (1000, "1,000"))
  for (v, s) in yl { txt(x0 - 10, Y(v), s, size: 8.8pt, fill: ink, anchor: "east") }
  rtxt(38, 290, "组件平均售价（2018年美元/瓦）", size: 10pt, fill: ink, weight: "bold")
  // x 轴刻度 0,1,10,...10,000,000
  let xl = ((0.1, "0"), (1, "1"), (10, "10"), (100, "100"), (1000, "1,000"), (10000, "10,000"), (100000, "100,000"), (1000000, "1,000,000"), (10000000, "10,000,000"))
  for (v, s) in xl { txt(X(v), y0 + 16, s, size: 8.2pt, fill: ink) }
  txt(480, 588, "全球累计出货量（兆瓦）", size: 10.5pt, fill: ink, weight: "bold")

  // 拟合直线（经验曲线斜率约 -0.25，截距 1976 年 0.45 MW→100 $/W）
  pline(((X(0.45), Y(100)), (X(10000000), Y(0.22))), col: ink, w: 2.4pt)

  // 历史数据点（蓝菱形）：沿经验曲线并含 2008 年前后平台
  let pts = (
    (0.45, 96), (0.9, 74), (1.8, 55), (3.2, 38), (5.5, 30), (9, 24), (14, 20.5),
    (22, 16), (32, 13.5), (45, 12), (58, 10.2), (75, 9.2), (95, 8.5), (120, 8.0),
    (150, 7.4), (180, 7.0), (220, 6.6), (270, 6.2), (330, 6.0), (400, 5.7),
    (500, 5.2), (620, 4.6), (760, 4.2), (900, 3.9), (1100, 3.6), (1350, 3.4),
    (1700, 3.5), (2100, 3.5), (2600, 3.9), (3100, 4.0), (3700, 4.1), (4500, 4.2),
    (5500, 4.2), (6800, 4.15), (8500, 4.1), (11000, 4.0), (14000, 3.9), (18000, 3.85),
    (22000, 3.6), (27000, 2.6), (33000, 2.0), (42000, 1.8), (52000, 1.6),
    (65000, 1.45), (80000, 1.2), (95000, 0.96), (120000, 0.95), (150000, 0.9),
    (180000, 0.58), (230000, 0.52), (300000, 0.47), (420000, 0.4), (520000, 0.38),
  )
  for (x, y) in pts {
    let px = X(x)
    let py = Y(y)
    let s = 5.2
    draw.line((px, -(py - s)), (px + s, -py), (px, -(py + s)), (px - s, -py), close: true, fill: rgb("#2e8bd0"), stroke: (paint: rgb("#123c6b"), thickness: 0.7pt))
  }
  // 年份注记（倾斜）
  let yrs = ((0.55, 120, "1976"), (2.6, 28, "1981"), (120, 24, "1991"), (1300, 2.5, "2001"), (18000, 8, "2008"), (280000, 0.28, "2018"))
  for (x, y, s) in yrs {
    draw.content((X(x), -Y(calc.max(y, 0.1))), text(font: font, size: 8.5pt, fill: ink, rotate(35deg, reflow: true, s)), anchor: "center")
  }
  // 图例
  draw.rect((600, -50), (770, -88), fill: white, stroke: (paint: rgb("#9a9a9a"), thickness: 0.7pt))
  let lx = 618.0
  let ly = 69.0
  draw.line((lx, -(ly - 5)), (lx + 6, -ly), (lx, -(ly + 5)), (lx - 6, -ly), close: true, fill: rgb("#2e8bd0"), stroke: (paint: rgb("#123c6b"), thickness: 0.7pt))
  txt(lx + 16, ly, "历史均价", size: 9pt, fill: ink, anchor: "west")
})
