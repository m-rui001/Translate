// 图 1.10 —— 1990—2012 年英国资产与相关投入（十亿英镑）
// 原图：figures/1.10.png（749×758）
// 说明：无形资产、有形资产、经济能力、创新属性、软件五条折线；
// 左上为图例，曲线右端标注无形资产和有形资产。
#import "hug13_kit.typ": *

#fig(749, 758, wcm: 12.0, (u, P) => {
  let X = lin(1990, 2012.5, 137, 722)
  let Y = lin(0, 140, 664, 37)
  let years = (1990.0, 1995.0, 2000.0, 2005.0, 2010.0, 2012.0)
  let intangible = (48.0, 63.0, 93.0, 118.0, 127.0, 126.0)
  let tangible = (67.0, 66.0, 94.0, 100.0, 95.0, 88.0)
  let economic = (23.0, 33.0, 47.0, 62.0, 68.0, 65.0)
  let innovation = (18.0, 20.0, 27.0, 33.0, 36.0, 38.0)
  let software = (8.0, 10.0, 16.0, 22.0, 23.0, 24.0)
  let draw-series(col) = {
    let data = ()
    for i in range(years.len()) {
      data.push((years.at(i), col.at(i)))
    }
    line(u, data.map(p => (X(p.at(0)), Y(p.at(1)))), color: col, w: 1.5pt)
  }
  // 逐系列绘制（数据为 5 年节点分段折线）
  let mk(vals) = {
    let d = ()
    for i in range(years.len()) { d.push((years.at(i), vals.at(i))) }
    d
  }
  line(u, mk(intangible).map(p => (X(p.at(0)), Y(p.at(1)))), color: red, w: 1.6pt)
  line(u, mk(tangible).map(p => (X(p.at(0)), Y(p.at(1)))), color: yellow, w: 1.6pt)
  line(u, mk(economic).map(p => (X(p.at(0)), Y(p.at(1)))), color: rgb("#00e64d"), w: 1.6pt)
  line(u, mk(innovation).map(p => (X(p.at(0)), Y(p.at(1)))), color: blue, w: 1.6pt)
  line(u, mk(software).map(p => (X(p.at(0)), Y(p.at(1)))), color: magenta, w: 1.6pt)

  xaxis(u, 137, 722, 664, X, ticks: (1990, 1995, 2000, 2005, 2010), fs: 8.5pt, tick: 8)
  yaxis(u, 137, 37, 664, Y, ticks: (0, 20, 40, 60, 80, 100, 120, 140), fs: 14pt, tick: 8)
  txt(u, 405, 722, [年份], size: 11pt)
  txt(u, 50, 350, [十亿英镑], size: 11pt, rot: -90deg)

  // 左上图例
  let lg = (
    (58, "经济能力", rgb("#00e64d")),
    (94, "创新属性", rgb("#0022ff")),
    (130, "软件", magenta),
  )
  for item in lg {
    let (yy, label, col) = item
    swatch(u, 162, yy, 19, fill: col, color: ink, w: 1.5pt)
    txt(u, 268, yy + 10, label, size: 9.75pt, anchor: "west")
  }
  // 曲线右侧文字标注
  txt(u, 560, 148, [无形资产], size: 11pt, anchor: "west")
  txt(u, 560, 208, [有形资产], size: 11pt, anchor: "west")
})
