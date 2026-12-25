// 图 6.19 理论与试验传递长度对比（含试件传递长度实测/理论值表）
#set page(width: 10.5cm, height: 9.16cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.2pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(10.5, 9.16)
  let m = mapper(1.2, 1.05, 8.85, 7.05, (550, 950), (550, 950))
  axes(1.2, 1.05, 8.85, 7.05, xr: (550, 950), yr: (550, 950), xt: (550, 650, 750, 850, 950), yt: (550, 650, 750, 850, 950),
       xl: [试验传递长度（mm）], yl: [理论传递长度（mm）], fs: 6.8pt, yl-pos: (0.48, 4.6))
  // 1:1 参考线
  line(m(550, 550), m(950, 950), stroke: 0.8pt + ink, dash: "dashed")
  // 数据点：S0、A1~A3、B1~B3、C1~C3（不同符号）
  let data = (("S0", 700, 680), ("A1", 768, 782), ("A2", 845, 885), ("A3", 870, 905), ("B1", 781, 825), ("B2", 768, 840), ("B3", 824, 860), ("C1", 719, 805), ("C2", 774, 818), ("C3", 801, 800))
  let cols = (ink, red, blue, green, orange, purple, teal, lblue, red, green)
  for (i, d) in data.enumerate() {
    let (nm, x, y) = d
    let (px, py) = m(x, y)
    if i == 0 { sq(px, py, s: 0.12, fill: white, stroke: 0.8pt + ink) }
    else if calc.rem(i, 3) == 1 { circle((px, py), radius: 0.07, fill: white, stroke: 0.8pt + cols.at(i)) }
    else if calc.rem(i, 3) == 2 { tri(px, py, s: 0.085, fill: white, stroke: 0.8pt + cols.at(i)) }
    else { diam(px, py, s: 0.085, fill: white, stroke: 0.8pt + cols.at(i)) }
    content((px + 0.12, py + 0.15), anchor: "west", text(size: 6.2pt, fill: cols.at(i), nm))
  }
  // 表格
  let tx = 2.45
  let ty = 2.65
  let row1 = ("编号", "S0", "A1", "A2", "A3", "B1")
  let row2 = ([$l_t$（mm）], "700", "768", "845", "870", "745")
  let row3 = ("编号", "B2", "B3", "C1", "C2", "C3")
  let row4 = ([$l_t$（mm）], "781", "824", "719", "774", "801")
  let drawrow = (y, row) => {
    let x = tx
    for (c, cell) in row.enumerate() {
      let cw = if c == 0 { 0.85 } else { 0.62 }
      content((x + cw / 2, y), anchor: "center", text(size: 5.4pt, cell))
      x += cw
    }
    line((tx, y - 0.16), (tx + 3.95, y - 0.16), stroke: 0.4pt + ink)
  }
  rect((tx - 0.02, ty - 1.25), (tx + 3.98, ty + 0.2), fill: white, stroke: none)
  drawrow(ty, row1)
  drawrow(ty - 0.3, row2)
  drawrow(ty - 0.72, row3)
  drawrow(ty - 1.02, row4)
  rect((tx - 0.02, ty - 1.25), (tx + 3.98, ty + 0.2), stroke: 0.45pt + ink, fill: none)
})
