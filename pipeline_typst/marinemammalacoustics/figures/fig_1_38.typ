// 图 1.38：三个时刻的压力场快照
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 853
#let H = 984
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 三个时刻压力场（上、中、下）：水层（浅蓝）与海底（浅紫）
  let panels = ((yt: 48, title: "时间 = 0.4 s", cbmax: "400", t: 0.4), (yt: 352, title: "时间 = 0.8 s", cbmax: "200", t: 0.8), (yt: 656, title: "时间 = 1.2 s", cbmax: "200", t: 1.2))
  for pn in panels {
    let yt = pn.yt
    let yb = yt + 240
    box(P, 92, yt, 700, yt + 77, fill: rgb("#eef7fb"), stroke: luma(60), sw: 0.6pt)
    box(P, 92, yt + 77, 700, yb, fill: rgb("#eeeaf7"), stroke: luma(60), sw: 0.6pt)
    tx(P, 396, yt - 18, pn.title, size: 11pt, weight: "bold")
    // 轴
    for (k, v) in enumerate(("−100", "0", "100", "200")) {
      let yy = yt + k / 3 * 233
      tx(P, 84, yy, v, size: 8pt, anchor: "east")
    }
    for (k, v) in enumerate(("0", "200", "400", "600", "800", "1000")) {
      let xx = 92 + k / 5 * 608
      ln(P, ((xx, yb), (xx, yb + 6)), thick: 0.6pt)
      tx(P, xx, yb + 20, v, size: 8pt)
    }
    tx(P, 40, yt + 120, "深度 (m)", size: 9pt, rot: -90deg)
    tx(P, 396, yb + 42, "距离 (m)", size: 9pt)
    // 色标
    box(P, 735, yt, 755, yt + 150, fill: rgb("#1f4fa8"), stroke: none)
    box(P, 735, yt + 75, 755, yt + 150, fill: rgb("#f4d03f"), stroke: none)
    box(P, 735, yt + 150, 755, yb, fill: rgb("#f7f7f7"), stroke: none)
    tx(P, 763, yt, "+" + pn.cbmax, size: 8pt, anchor: "west")
    tx(P, 763, yt + 75, "0", size: 8pt, anchor: "west")
    tx(P, 763, yt + 150, "−" + pn.cbmax, size: 8pt, anchor: "west")
  }
  // 时刻 a：浅层向右传播的脉冲
  curve(P, ((100, 62), (140, 52), (170, 48)), n: 6, paint: rgb("#1f4fa8"), thick: 4pt)
  curve(P, ((100, 66), (142, 57), (174, 53)), n: 6, paint: rgb("#e0b23a"), thick: 3pt)
  // 时刻 b：表面弧 + 下沉气泡脉冲
  curve(P, ((100, 368), (150, 360), (185, 380), (200, 410)), n: 6, paint: rgb("#1f4fa8"), thick: 4pt)
  curve(P, ((100, 372), (150, 364), (181, 386), (197, 416)), n: 6, paint: rgb("#e0b23a"), thick: 3pt)
  curve(P, ((200, 410), (230, 380), (280, 350), (330, 360), (360, 430)), n: 8, paint: rgb("#3aa0c9"), thick: 4pt)
  curve(P, ((220, 430), (250, 400), (290, 370), (325, 385)), n: 8, paint: rgb("#e0b23a"), thick: 3pt)
  circ(P, 195, 420, 7, fill: rgb("#7fd0e0"), stroke: none)
  // 时刻 c：V 形反射脉冲
  curve(P, ((270, 658), (300, 680), (335, 720), (355, 730)), n: 6, paint: ink, thick: 3pt)
  curve(P, ((355, 730), (390, 700), (420, 666)), n: 6, paint: ink, thick: 3pt)
  curve(P, ((300, 662), (335, 690), (360, 735)), n: 6, paint: rgb("#e0b23a"), thick: 3pt)
  curve(P, ((360, 735), (395, 700), (430, 670)), n: 6, paint: rgb("#3aa0c9"), thick: 3pt)
  circ(P, 360, 735, 8, fill: rgb("#7fd0e0"), stroke: none)
})
