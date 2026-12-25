// 图 3.37 —— 软件/补丁价格完整或更新价格随日期变化
// 原图：figures/3.37.png（752×736）
#import "hug13_kit.typ": *

#fig(752, 736, wcm: 10.5, (u, P) => {
  let X(yr) = 140 + (yr - 1988) * 52
  let Y(v) = 650 - (v - 100) * 0.66
  // 散点（橙棕色“+”）
  for i in range(55) {
    let yr = 1988 + calc.fract(i * 0.187) * 11
    let base = 150 + 220 * calc.abs(calc.sin(i * 1.7)) + 200 * calc.pow(calc.abs(calc.sin(i * 0.37 + 0.2)), 2)
    let yy = base + 40 * calc.cos(i * 2.1)
    if yy > 110 and yy < 340 {
      mark(u, "plus", X(yr), Y(yy), s: 6.5, color: rgb("#c06030"), w: 1.8pt)
    }
  }
  // 彩色折线
  let cyanp = ((1988,110),(1989,148))
  line(u, cyanp.map(p => (X(p.at(0)), Y(p.at(1)))), color: cyan, w: 2.0pt)
  let redp = ((1988,108),(1991,108),(1991,160),(1992,160),(1992,140),(1994,140),(1994,165),(1995,165),(1995,118),(1996,118))
  line(u, redp.map(p => (X(p.at(0)), Y(p.at(1)))), color: rgb("#e00000"), w: 2.0pt)
  let grnp = ((1991,150),(1992,180),(1993,600),(1994,500),(1995,360),(1996,360),(1997,390),(1998,540))
  line(u, grnp.map(p => (X(p.at(0)), Y(p.at(1)))), color: rgb("#40e000"), w: 2.0pt)
  let yelp = ((1988,465),(1989,320),(1990,490),(1991,490),(1992,490))
  line(u, yelp.map(p => (X(p.at(0)), Y(p.at(1)))), color: rgb("#e0c000"), w: 2.0pt)
  let purp = ((1991,490),(1992,490),(1994,490))
  line(u, purp.map(p => (X(p.at(0)), Y(p.at(1)))), color: rgb("#8000c0"), w: 2.0pt)
  let magp = ((1991.5,800),(1992,870))
  line(u, magp.map(p => (X(p.at(0)), Y(p.at(1)))), color: magenta, w: 2.0pt)
  let blup = ((1991,160),(1992,180),(1993,150),(1994,138))
  line(u, blup.map(p => (X(p.at(0)), Y(p.at(1)))), color: blue, w: 2.0pt)
  line(u, ((130, 30), (130, 650)), color: ink, w: 1.8pt)
  line(u, ((130, 650), (730, 650)), color: ink, w: 1.8pt)
  for yr in (1988, 1990, 1992, 1994, 1996, 1998) {
    line(u, ((X(yr), 650), (X(yr), 660)), color: ink, w: 1.3pt)
    txt(u, X(yr), 688, str(yr), size: 8.5pt)
  }
  for v in (200, 400, 600, 800) {
    line(u, ((130, Y(v)), (142, Y(v))), color: ink, w: 1.3pt)
    txt(u, 116, Y(v), str(v), size: 8.5pt, anchor: "east")
  }
  txt(u, 430, 722, [日期], size: 11pt)
  txt(u, 48, 340, [完整或更新价格（美元）], size: 8.5pt, rot: -90deg)
})
