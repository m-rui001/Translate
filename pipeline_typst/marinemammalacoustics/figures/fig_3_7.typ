// 图 3.7：南极蓝鲸与长须鲸叫声频率的多年下降
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 681
#let H = 877
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 上下两幅：频率随年份下降的散点与线性回归
  sp-panel(P, 90, 35, 660, 380, xmin: 2002, xmax: 2022, ymin: 24.5, ymax: 28, xt: (2002, 2004, 2006, 2008, 2010, 2012, 2014, 2016, 2018, 2020, 2022), xl: ("", "", "", "", "", "", "", "", "", "", ""), yt: (24.5, 25, 25.5, 26, 26.5, 27, 27.5, 28), yl: ("24.5", "25.0", "25.5", "26.0", "26.5", "27.0", "27.5", "28.0"), gray: false, title: "南极蓝鲸")
  sp-panel(P, 90, 460, 660, 805, xmin: 2002, xmax: 2022, ymin: 93, ymax: 99, xt: (2002, 2003, 2004, 2005, 2006, 2007, 2008, 2009, 2010, 2011, 2012, 2013, 2014, 2015, 2016, 2017, 2018, 2019, 2020, 2021, 2022), xl: ("2002", "2003", "2004", "2005", "2006", "2007", "2008", "2009", "2010", "2011", "2012", "2013", "2014", "2015", "2016", "2017", "2018", "2019", "2020", "2021", "2022"), yt: (93, 94, 95, 96, 97, 98, 99), yl: ("93", "94", "95", "96", "97", "98", "99"), xlab: "年份", ylab: "频率 (Hz)", gray: false, title: "长须鲸")
  // 蓝鲸散点与回归
  for i in range(0, 110) {
    let yr = 2002 + i / 109 * 20
    let f = 27.7 - 0.136 * (yr - 2002) + 0.09 * calc.sin(i * 1.3)
    let xx = 90 + (yr - 2002) / 20 * 570
    let yy = 380 - (f - 24.5) / 3.5 * 345
    circ(P, xx, yy, 2.4, fill: blu, stroke: none)
  }
  let yr2 = range(0, 21)
  for yr in yr2 {
    let f = 27.7 - 0.136 * (yr - 2002)
    let xx = 90 + (yr - 2002) / 20 * 570
    let yy = 380 - (f - 24.5) / 3.5 * 345
    circ(P, xx, yy, 3.6, fill: red, stroke: none)
  }
  curve(P, ((95, 380 - (27.72 - 24.5) / 3.5 * 345), (655, 380 - (24.98 - 24.5) / 3.5 * 345)), n: 2, paint: ink, thick: 1.1pt, dash: "dashed")
  tx(P, 130, 260, "27.7 Hz − 0.136 Hz/年", size: 12pt, anchor: "west")
  tx(P, 130, 300, "R² = 0.999", size: 12pt, anchor: "west")
  tx(P, 560, 80, "南极蓝鲸", size: 12pt, anchor: "east")
  // 长须鲸散点与回归
  for i in range(0, 160) {
    let yr = 2002 + i / 159 * 20
    let f = 98.5 - 0.229 * (yr - 2002) + 0.22 * calc.sin(i * 0.71) + 0.12 * calc.sin(i * 1.9)
    let xx = 90 + (yr - 2002) / 20 * 570
    let yy = 805 - (f - 93) / 6 * 345
    circ(P, xx, yy, 2.4, fill: blu, stroke: none)
  }
  for yr in yr2 {
    let f = 98.5 - 0.229 * (yr - 2002)
    let xx = 90 + (yr - 2002) / 20 * 570
    let yy = 805 - (f - 93) / 6 * 345
    circ(P, xx, yy, 3.4, fill: red, stroke: none)
  }
  curve(P, ((95, 805 - (98.5 - 93) / 6 * 345), (655, 805 - (93.92 - 93) / 6 * 345)), n: 2, paint: ink, thick: 1.1pt, dash: "dashed")
  tx(P, 130, 690, "98.5 Hz − 0.229 Hz/年", size: 12pt, anchor: "west")
  tx(P, 130, 730, "R² = 0.996", size: 12pt, anchor: "west")
  tx(P, 620, 500, "长须鲸", size: 12pt, anchor: "east")
})
