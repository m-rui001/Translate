// 抽样分布演示：不同总体分布与样本量 n=10/30/100 的样本均值分布。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, (960 - y) * u)
#let gauss(x, mu, s) = calc.exp(-0.5 * calc.pow((x - mu) / s, 2))

#let colx = (175, 480, 785)
#let hw = 135

#let density(cx, mu, sd, xmin, xmax, col: black) = {
  let pts = range(121).map(i => {
    let x = xmin + (xmax - xmin) * i / 120
    let ym = 0.55 * gauss(x, mu, sd) + 0.45 * gauss(x, mu + sd * 1.9, sd * 0.9)
    (cx - hw + (x - xmin) / (xmax - xmin) * 2 * hw, ym)
  })
  let mx = pts.map(p => p.at(1)).fold(0, calc.max)
  let top = 95
  let bot = 245
  draw.line(..pts.map(p => P(p.at(0), bot - p.at(1) / mx * (bot - top) * 0.86)), stroke: 1.6pt + col)
  draw.line(P(cx, bot - 4), P(cx, bot - 40), stroke: 2pt + rgb("#d03030"), mark: (end: "stealth", size: 2.2pt))
}

// 顶部总体分布：三幅直方图
#let bars(cx, vals, col: black) = {
  let ya = 88
  let yb = 232
  let n = vals.len()
  let slot = 2 * hw / n
  let mx = vals.fold(0, calc.max)
  for (i, v) in vals.enumerate() {
    let h = v / mx * (yb - ya) * 0.9
    draw.rect(P(cx - hw + i * slot, yb - h), P(cx - hw + (i + 1) * slot, yb), fill: col, stroke: 0.6pt + black)
  }
  draw.line(P(cx - hw, yb), P(cx + hw, yb), P(cx + hw, yb - 4), stroke: 1.2pt + black)
  draw.line(P(cx - hw - 10, yb), P(cx - hw - 10, ya - 8), stroke: 1.2pt + black)
}
#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  // 标题
  draw.content(P(480, 26), text(size: 13pt, weight: "bold")[不同总体的分布], anchor: "center")
  bars(colx.at(0), (0.10, 0.35, 0.55, 0.70, 0.50, 0.85, 1.0, 0.75, 0.45, 0.22, 0.08), col: rgb("#222222"))
  bars(colx.at(1), (1.0, 0.65, 0.42, 0.26, 0.15, 0.08, 0.04), col: rgb("#222222"))
  bars(colx.at(2), (0.85, 0.90, 0.88, 0.92, 0.86, 0.90, 0.84, 0.92, 0.88, 0.90, 0.86, 0.91), col: rgb("#222222"))
  // 每个总体下的 μ 标注（与原图一致的列标题）
  draw.content(P(colx.at(0), 60), text(size: 8pt)[双峰], anchor: "center")
  draw.content(P(colx.at(1), 60), text(size: 8pt)[指数], anchor: "center")
  draw.content(P(colx.at(2), 60), text(size: 8pt)[均匀], anchor: "center")
  // 中部分布标题
  draw.content(P(480, 284), text(size: 12pt, weight: "bold")[样本均值的抽样分布], anchor: "center")

  // 三行：n=10, n=30, n=100
  let rows = ((n: 10, y: 358, sd: 1.0, lab: "n = 10"), (n: 30, y: 520, sd: 0.58, lab: "n = 30"), (n: 100, y: 682, sd: 0.32, lab: "n = 100"))
  for (ri, row) in rows.enumerate() {
    let ya = row.y - 55
    let yb = row.y + 55
    draw.content(P(28, row.y), text(size: 8pt, rot(-90deg, reflow: true)[#row.lab]), anchor: "center")
    for (ci, cx) in colx.enumerate() {
      draw.line(P(cx - hw, ya), P(cx + hw, ya), P(cx + hw, yb), P(cx - hw, yb), P(cx - hw, ya), stroke: 1.0pt + black)
      let mu = if ci == 0 { 24.8 } else if ci == 1 { 1.0 } else { 0.5 }
      let xmin = if ci == 0 { 15 } else if ci == 1 { 0 } else { 0 }
      let xmax = if ci == 0 { 35 } else if ci == 1 { 2 } else { 1 }
      let sd = (if ci == 0 { 5.5 } else if ci == 1 { 0.42 } else { 0.18 }) * row.sd
      let pts = range(121).map(i => {
        let x = xmin + (xmax - xmin) * i / 120
        let ym = calc.exp(-0.5 * calc.pow((x - mu) / sd, 2))
        (cx - hw + (x - xmin) / (xmax - xmin) * 2 * hw, yb - ym * (yb - ya) * 0.88)
      })
      draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.4pt + rgb("#333333"))
      let ax = cx - hw + (mu - xmin) / (xmax - xmin) * 2 * hw
      draw.line(P(ax, ya + 5), P(ax, ya + 34), stroke: 1.5pt + rgb("#d03030"), mark: (end: "stealth", size: 2pt))
      if ri == 2 {
        let ticks = if ci == 0 { ((20,"20"),(25,"25"),(30,"30")) } else if ci == 1 { ((0,"0"),(1,"1"),(2,"2")) } else { ((0,"0"),(0.5,"0.5"),(1,"1")) }
        for (v, lab) in ticks {
          let tx = cx - hw + (v - xmin) / (xmax - xmin) * 2 * hw
          draw.line(P(tx, yb), P(tx, yb + 7), stroke: 1pt + black)
          draw.content(P(tx, yb + 20), text(size: 7pt)[#lab], anchor: "center")
        }
      }
    }
  }
  draw.content(P(480, 912), text(size: 11pt)[样本均值], anchor: "center")
  draw.content(P(4, 520), text(size: 10pt, rot(-90deg, reflow: true)[密度]), anchor: "center")
})
