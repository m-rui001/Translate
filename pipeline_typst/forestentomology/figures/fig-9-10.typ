// 图 9.10 舞毒蛾卵块、鼠密度与种子密度的年际变化（三面板对数坐标多序列折线图）
// 原图 1378×883 px；各序列为按原图走势/分布重绘的近似
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1378
#let PH = 883
#let W = 14cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 5.4pt, lang: "zh", region: "cn")

// 通用多序列面板：x 年份范围，y 对数范围 [lo,hi]；系列为 (dash, marker, vals) 其中 vals 为 year-vals 数组
#let panel(x0, y0, w, h, yr0, yr1, lo, hi, series, yticks, xticks) = {
  let xOf(yr) = x0 + w * (yr - yr0) / (yr1 - yr0)
  let yOf(v) = y0 + h - h * (calc.log(calc.max(v, 1e-9), base: 10) - calc.log(lo, base: 10)) / (calc.log(hi, base: 10) - calc.log(lo, base: 10))
  draw.line(P(x0, y0), P(x0, y0 + h), stroke: 1.4pt + rgb("#333333"))
  draw.line(P(x0, y0 + h), P(x0 + w, y0 + h), stroke: 1.4pt + rgb("#333333"))
  for (v, lab) in yticks {
    let y = yOf(v)
    draw.line(P(x0 - 8, y), P(x0, y), stroke: 1.1pt)
    draw.content(P(x0 - 16, y), anchor: "east", text(size: 12.0pt)[#lab])
  }
  for yr in xticks {
    let x = xOf(yr)
    draw.line(P(x, y0 + h), P(x, y0 + h + 8), stroke: 1.1pt)
    draw.content(P(x, y0 + h + 16), anchor: "north", text(size: 12.0pt)[#yr])
  }
  for (dash, marker, vals) in series {
    let pts = ()
    for (yr, v) in vals {
      pts.push((xOf(yr), yOf(v)))
    }
    let st = if dash == "solid" { 1.4pt + rgb("#222222") } else if dash == "dashed" { (paint: rgb("#222222"), thickness: 1.2pt, dash: "dashed") } else if dash == "dotted" { (paint: rgb("#222222"), thickness: 1.2pt, dash: "dotted") } else { (paint: rgb("#222222"), thickness: 1.2pt, dash: "dash-dotted") }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)
    for p in pts {
      if marker == "open" {
        draw.circle(P(p.at(0), p.at(1)), radius: 5 * u, fill: white, stroke: 1.1pt + rgb("#222222"))
      } else if marker == "filled" {
        draw.circle(P(p.at(0), p.at(1)), radius: 5 * u, fill: rgb("#222222"), stroke: none)
      } else if marker == "triangle" {
        draw.line(P(p.at(0), p.at(1) - 6), P(p.at(0) - 6, p.at(1) + 5), P(p.at(0) + 6, p.at(1) + 5), close: true,
          fill: white, stroke: 1.1pt + rgb("#222222"))
      } else if marker == "cross" {
        draw.line(P(p.at(0) - 5, p.at(1) - 5), P(p.at(0) + 5, p.at(1) + 5), stroke: 1.2pt + rgb("#222222"))
        draw.line(P(p.at(0) - 5, p.at(1) + 5), P(p.at(0) + 5, p.at(1) - 5), stroke: 1.2pt + rgb("#222222"))
      }
    }
  }
}

// 构造一条按年份的序列（供三个面板复用）
#let mk(years, base, f) = {
  let out = ()
  for yr in years {
    out.push((yr, f(yr)))
  }
  out
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  let Y1 = (1986, 1987, 1988, 1989, 1990, 1991, 1992, 1993, 1994, 1995)

  // ============ 面板 a ============
  let ax0 = 278
  let ax1 = 640
  let ay0 = 24
  let ay1 = 338
  let sA = (
    ("solid", "filled", ((1986, 9.5), (1987, 0.9), (1988, 0.85), (1989, 23), (1990, 55), (1991, 0.95), (1992, 3.2), (1993, 0.85), (1994, 12), (1995, 0.9))),
    ("dashed", "open", ((1986, 35), (1987, 0.8), (1988, 6), (1989, 24), (1990, 58), (1991, 4.5), (1992, 9.5), (1993, 0.9), (1994, 38), (1995, 0.9))),
    ("dotted", "open", ((1986, 4), (1987, 4), (1988, 0.9), (1989, 16), (1990, 15), (1991, 34), (1992, 1.0), (1993, 4.0), (1994, 3.5), (1995, 0.9))),
    ("dash-dotted", "filled", ((1986, 30), (1987, 3.8), (1988, 0.85), (1989, 95), (1990, 15), (1991, 0.95), (1992, 1.0), (1993, 45), (1994, 38), (1995, 0.9))),
    ("dashed", "cross", ((1986, 0.9), (1987, 4.0), (1988, 0.85), (1989, 21), (1990, 50), (1991, 0.9), (1992, 9.0), (1993, 0.9), (1994, 38), (1995, 0.9))),
  )
  panel(ax0, ay0, ax1 - ax0, ay1 - ay0, 1986, 1995, 0.8, 110, sA,
    ((1, "1"), (10, "10"), (100, "100")), (1986, 1988, 1990, 1992, 1994))
  draw.content(P(220, 24), anchor: "north", text(size: 15.0pt, weight: "bold")[a])
  // 左侧总标签（竖排大字：舞毒蛾卵块）+ 小字
  draw.content(P(52, 180), anchor: "center",
    text(size: 15.6pt, align(center)[舞 \ 毒 \ 蛾 \ 卵 \ 块]))
  draw.content(P(112, 148), anchor: "center",
    text(size: 4.2pt, align(center)[质量密度（ \ 个/公顷）]))
  draw.line(P(118, 160), P(ax0 - 48, 185), stroke: 0.9pt + rgb("#444444"))

  // ============ 面板 b ============
  let by0 = 390
  let by1 = 690
  let sB = (
    ("solid", "filled", ((1986, 10), (1987, 8), (1988, 6), (1989, 22), (1990, 8), (1991, 30), (1992, 42), (1993, 95), (1994, 12), (1995, 60))),
    ("dashed", "open", ((1986, 70), (1987, 7), (1988, 26), (1989, 16), (1990, 28), (1991, 45), (1992, 60), (1993, 86), (1994, 25), (1995, 80))),
    ("dotted", "open", ((1986, 42), (1987, 5), (1988, 7), (1989, 10), (1990, 3, ), (1991, 30), (1992, 22), (1993, 62), (1994, 6), (1995, 32))),
    ("dash-dotted", "filled", ((1986, 38), (1987, 18), (1988, 24), (1989, 5), (1990, 35), (1991, 38), (1992, 45), (1993, 80), (1994, 12), (1995, 55))),
    ("dashed", "triangle", ((1986, 8), (1987, 4), (1988, 22), (1989, 5), (1990, 20), (1991, 30), (1992, 25), (1993, 10), (1994, 5), (1995, 22))),
    ("dotted", "cross", ((1986, 3.5), (1987, 7), (1988, 3), (1989, 1.6), (1990, 10), (1991, 2), (1992, 45), (1993, 12), (1994, 12), (1995, 40))),
  )
  panel(ax0, by0, ax1 - ax0, by1 - by0, 1986, 1995, 0.8, 120, sB,
    ((1, "1"), (10, "10"), (100, "100")), (1986, 1988, 1990, 1992, 1994))
  draw.content(P(280, 360), anchor: "north", text(size: 15.0pt, weight: "bold")[b])
  draw.content(P(52, 540), anchor: "center",
    text(size: 16.2pt)[#rotate(-90deg, reflow: true)[Mouse Density (no./ha)]])

  // ============ 面板 c ============
  let cy0 = 746
  let cy1 = 838
  // 扩展高度，使 c 面板足够高（底边到 1030？原图高 883）——使用 760..880
  let cy0b = 748
  let cy1b = 880
  // 注意：面板 c 实际位于下图（原图底部），年份 1986-1994，故重设画布高度内布局
  let sC = (
    ("solid", "filled", ((1989, 3.0e4), (1990, 9e4), (1991, 1.0e5), (1992, 1.5e5), (1993, 1.8e4), (1994, 9e4))),
    ("dashed", "open", ((1989, 4.5e4), (1990, 1.1e5), (1991, 1.1e5), (1992, 1.7e5), (1993, 1.2e3), (1994, 8e4))),
    ("dotted", "open", ((1989, 6e4), (1990, 5e4), (1991, 1.0e5), (1992, 1.5e5), (1993, 3.5e3), (1994, 3.0e5))),
    ("dash-dotted", "filled", ((1989, 2.8e4), (1990, 7e4), (1991, 1.2e5), (1992, 1.4e5), (1993, 2.5e3), (1994, 1.4e5))),
    ("dashed", "triangle", ((1989, 8e4), (1990, 3e4), (1991, 3e4), (1992, 1.0e5), (1993, 1.2e3), (1994, 1.6e5))),
    ("solid", "filled", ((1989, 2.5e4), (1990, 8e4), (1991, 1.1e5), (1992, 1.4e5), (1993, 1.1e2), (1994, 1.3e5))),
  )
  // 为容纳 c 面板，画布下移：使用 690..880 作为 c 绘图区（产出比例按原图 883 高）
  panel(ax0, 692, ax1 - ax0, 160, 1986, 1995, 80, 8e5, sC,
    ((100, "10#super[2]"), (1000, "10#super[3]"), (10000, "10#super[4]"), (100000, "10#super[5]")),
    (1986, 1988, 1990, 1992, 1994))
  draw.content(P(280, 662), anchor: "north", text(size: 15.0pt, weight: "bold")[c])
  draw.content(P(78, 790), anchor: "center", text(size: 3.6pt, align(center)[种子密度（ \ 个/公顷）]))
  // 底部共享 x 轴标题
  draw.content(P(560, 838), anchor: "north", text(size: 15.0pt)[年份])
})
