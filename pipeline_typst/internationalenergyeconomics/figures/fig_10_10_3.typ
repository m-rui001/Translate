// ============================================================
// 图 10.3：2010–2018 年海上/陆上风电总安装成本与容量因子区间
// 原图 881×332 px；左右两幅区间图（浅蓝 5–95%，深蓝 25–75%）
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 6.03cm, margin: 0pt)
#set text(font: font, size: 7pt)
#let W = 881
#let H = 332

#canvas(length: 16cm / 881, {
  rect(0, 0, W, H, fill: white)
  let blue-line = rgb("#2e75b6")
  let grey-line = rgb("#7f7f7f")
  let band1 = rgb("#dbe5f1")
  let band2 = rgb("#b4c7e7")
  let dx = 37.5

  // 通用区间图绘制
  let rchart(x0, y0, ytop, vmin, vmax, outer_lo, outer_hi, inner_lo, inner_hi, off_avg, on_avg, fmt) = {
    let ky = (y0 - ytop) / (vmax - vmin)
    let Y(v) = y0 - (v - vmin) * ky
    for i in range(9) {
      let xc = x0 + i * dx
      // 外带（5–95%）
      rect(xc - 16, Y(outer_hi.at(i)), 32, Y(outer_lo.at(i)) - Y(outer_hi.at(i)), fill: band1)
      // 内带（25–75%）
      rect(xc - 16, Y(inner_hi.at(i)), 32, Y(inner_lo.at(i)) - Y(inner_hi.at(i)), fill: band2)
      txt(xc, y0 + 16, str(2010 + i), size: 6.8pt, fill: ink)
    }
    let po = ()
    let pn = ()
    for i in range(9) {
      let xc = x0 + i * dx
      po.push((xc, Y(off_avg.at(i))))
      pn.push((xc, Y(on_avg.at(i))))
    }
    pline(po, col: blue-line, w: 2.2pt)
    pline(pn, col: rgb("#a6a6a6"), w: 2.2pt, dash: "dashed")
  }

  // ---------- 左图：总安装成本 ----------
  let x0 = 84.0
  let y0 = 272.0
  let ytop = 24.0
  // y 轴 0–8000
  for i in range(0, 5) {
    let y = y0 - i * 2000 * (y0 - ytop) / 8000.0
    seg(74, y, 452, y, col: rgb("#e2e2e2"), w: 0.6pt)
    txt(66, y, str(i * 2000), size: 7.2pt, fill: ink, anchor: "east")
  }
  rtxt(22, 145, "总安装成本（美元/千瓦）", size: 7.6pt, fill: ink, weight: "bold")
  rchart(x0, y0, ytop, 0, 8000,
    (2600, 2700, 2500, 2800, 2800, 2400, 2300, 2400, 2300),
    (6600, 7000, 7400, 7600, 7800, 7000, 6000, 7000, 6800),
    (3200, 3500, 2900, 3100, 3200, 3000, 2900, 3000, 2700),
    (6300, 6400, 6600, 7200, 7400, 5800, 4900, 6500, 4900),
    (4600, 5400, 4700, 4650, 5300, 5100, 3800, 4600, 4200),
    (2000, 1950, 1900, 1750, 1700, 1550, 1550, 1520, 1480), "int")
  // 左图下方分位数说明：分别对齐首尾年份（2010 与 2018）
  txt(x0, 303, "第5百分位", size: 6.2pt, fill: ink, anchor: "center")
  txt(x0 + 8 * dx, 303, "第95百分位", size: 6.2pt, fill: ink, anchor: "center")
  seg(16, 322, 44, 322, col: blue-line, w: 2.2pt)
  txt(50, 322, "加权平均海上", size: 6.6pt, fill: ink, anchor: "west")
  seg(232, 322, 260, 322, col: rgb("#a6a6a6"), w: 2.2pt, dash: "dashed")
  txt(266, 322, "加权平均陆上", size: 6.6pt, fill: ink, anchor: "west")

  // ---------- 右图：容量因子 ----------
  let x0b = 526.0
  // y 轴 15%–55%
  for i in range(0, 5) {
    let y = y0 - i * 10 * (y0 - ytop) / 40.0
    seg(514, y, 874, y, col: rgb("#e2e2e2"), w: 0.6pt)
    txt(506, y, str(15 + i * 10) + "%", size: 7.2pt, fill: ink, anchor: "east")
  }
  rtxt(470, 145, "容量系数（%）", size: 7.6pt, fill: ink, weight: "bold")
  rchart(x0b, y0, ytop, 15, 55,
    (29, 28, 28, 29, 27, 22, 23, 25, 26),
    (49, 50, 52, 52, 53, 51, 52, 57, 53),
    (31, 30, 29, 30, 30, 30, 31, 31, 33),
    (48, 46, 49, 51, 52, 51, 51, 55, 53),
    (38, 38.5, 39.5, 45.5, 35, 39, 39, 46, 42),
    (27, 28, 28, 27.5, 29, 29, 30, 32, 34), "pct")
  txt(x0b, 303, "第5百分位", size: 6.2pt, fill: ink, anchor: "center")
  txt(x0b + 8 * dx, 303, "第95百分位", size: 6.2pt, fill: ink, anchor: "center")
  seg(456, 322, 484, 322, col: blue-line, w: 2.2pt)
  txt(490, 322, "加权平均海上", size: 6.6pt, fill: ink, anchor: "west")
  seg(668, 322, 696, 322, col: rgb("#a6a6a6"), w: 2.2pt, dash: "dashed")
  txt(702, 322, "加权平均陆上", size: 6.6pt, fill: ink, anchor: "west")
})
