// 图 7.12 断裂钢绞线残余预应力的试验与数值结果（PT0~PT4 分组柱状对比）
#set page(width: 10.5cm, height: 7.2cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.4pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(10.5, 7.2)
  let m = mapper(1.15, 0.95, 9.0, 5.55, (0, 5), (0, 900))
  axes(1.15, 0.95, 9.0, 5.55, xr: (0, 5), yr: (0, 900), xt: (0.5, 1.5, 2.5, 3.5, 4.5), yt: (0, 150, 300, 450, 600, 750, 900),
       xf: v => "", yl: [残留预应力（MPa）], fs: 7.0pt, yl-pos: (0.35, 3.3))
  let names = ("PT0", "PT1", "PT2", "PT3", "PT4")
  let exp = (780, 660, 580, 500, 430)
  let num = (760, 640, 560, 480, 420)
  for (i, nm) in names.enumerate() {
    let c = i + 1
    let (x, y) = m(c, 0)
    let bw = (m(c + 0.36, 0).at(0) - x)
    let h1 = (m(c, exp.at(i)).at(1) - y)
    let h2 = (m(c, num.at(i)).at(1) - y)
    rect((x - 0.95 * bw, y), (x - 0.12 * bw, y + h1), fill: luma(205), stroke: 0.5pt + ink)
    rect((x + 0.12 * bw, y), (x + 0.95 * bw, y + h2), fill: luma(150), stroke: 0.5pt + ink)
    content((x, y - 0.18), anchor: "north", text(size: 6.6pt, nm))
  }
  // 图例
  rect((5.5, 6.15), (5.62, 6.3), fill: luma(205), stroke: 0.5pt + ink)
  content((5.72, 6.22), anchor: "west", text(size: 6.6pt, [试验值]))
  rect((6.85, 6.15), (6.97, 6.3), fill: luma(150), stroke: 0.5pt + ink)
  content((7.07, 6.22), anchor: "west", text(size: 6.6pt, [数值模拟]))
})
