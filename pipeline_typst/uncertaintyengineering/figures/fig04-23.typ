// =====================================================================
// 图 4.23 —— 力—位移实验曲线与三个模型（M1、M2、M3）输出的对比
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-23.png（961×906 px）
// (a) 关节 Fx 位移（μm）对力 qp（N），含加载/卸载两支（* 实测点）；
// (b) 与模型 M1 比较：模型输出 M1（μm）与实测的一致性；
// (c) 与模型 M2 比较：输出 M2（μm），带状区域与中心虚线；
// (d) 与模型 M3 比较：输出 M3（μm），回滞环状曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 961
#set page(width: 14cm, height: 906 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-gray = rgb("#b0b0b0")

// 坐标映射：左列 x 0..1500 → 130..440；右列 → 634..942；上排 y 0..1500 → 305..25；下排 → 767..480
#let xl(v) = 130 + v / 1500 * 310
#let xr(v) = 634 + v / 1500 * 308
#let yt(v) = 305 - v / 1500 * 280
#let yb(v) = 767 - v / 1500 * 287

// 坐标框
#let frame(x-axis, y-axis, x0, x1, y0, y1, ylab-x: 40, xlab-y: 365) = {
  draw.line(P(x-axis, y1), P(x-axis, y0), stroke: 1.0pt + c-ink)
  draw.line(P(x-axis, y0), P(x1, y0), stroke: 1.0pt + c-ink)
  // x 刻度 0,500,1000,1500
  for (v, lab) in ((0, "0"), (500, "500"), (1000, "1000"), (1500, "1500")) {
    let xx = x-axis + v / 1500 * (x1 - x-axis)
    draw.line(P(xx, y0), P(xx, y0 + 7), stroke: 0.9pt + c-ink)
    draw.content(P(xx, y0 + 22), text(size: 9.5pt)[#lab], anchor: "center")
  }
  // y 刻度 0,500,1000,1500
  for (v, lab) in ((0, "0"), (500, "500"), (1000, "1000"), (1500, "1500")) {
    let yy = y1 - v / 1500 * (y1 - y0)
    draw.line(P(x-axis - 7, yy), P(x-axis, yy), stroke: 0.9pt + c-ink)
    draw.content(P(x-axis - 12, yy), text(size: 9.5pt)[#lab], anchor: "east")
  }
}

// 星号标记（实测点）
#let star(x, y, r: 6) = {
  for k in range(3) {
    let a = k * 60deg + 30deg
    draw.line(
      P(x - r * calc.cos(a), y - r * calc.sin(a)),
      P(x + r * calc.cos(a), y + r * calc.sin(a)),
      stroke: 0.9pt + c-ink,
    )
  }
}

#canvas({
  draw.rect(P(0, 0), P(961, 906), fill: white, stroke: none)

  // ======================= (a) 实测力—位移曲线 =======================
  frame(132, 139, 0, 1500, 25, 305)
  // 加载支（上支）与卸载支（下支），带星号实测点
  let up = ((0, 0), (100, 130), (200, 270), (300, 410), (400, 545), (500, 675), (600, 800), (700, 930), (800, 1055), (900, 1170), (1000, 1275), (1100, 1350), (1200, 1410), (1300, 1450), (1400, 1470))
  let lo = ((0, 0), (100, 60), (200, 160), (300, 265), (400, 380), (500, 495), (600, 620), (700, 745), (800, 865), (900, 985), (1000, 1090), (1100, 1190), (1200, 1290), (1300, 1370), (1400, 1440))
  draw.line(..up.map(p => P(xl(p.at(0)), yt(p.at(1)))), stroke: 1.0pt + c-ink)
  draw.line(..lo.map(p => P(xl(p.at(0)), yt(p.at(1)))), stroke: 1.0pt + c-ink)
  for p in up { star(xl(p.at(0)), yt(p.at(1)), r: 6.5) }
  for p in lo { star(xl(p.at(0)), yt(p.at(1)), r: 6.5) }
  draw.content(P(300, 365), text(size: 10.5pt)[力 $q_p$（N）], anchor: "center")
  draw.content(P(40, 165), text(size: 10.5pt, rotate(-90deg, reflow: true)[关节 $F_x$ 位移（μm）]), anchor: "center")
  draw.content(P(280, 415), text(size: 11pt)[(a)], anchor: "center")

  // ======================= (b) 与模型 M1 比较 =======================
  frame(634, 634, 0, 1500, 25, 305)
  // 实线：M1 输出；虚线：实测/参考线
  draw.line(P(xr(0), yt(0)), P(xr(1400), yt(1470)), stroke: 1.1pt + c-ink)
  draw.line(
    P(xr(0), yt(0)), P(xr(1400), yt(1410)),
    stroke: (paint: c-ink, thickness: 1.0pt, dash: (7pt, 4pt)),
  )
  draw.line(
    P(xr(60), yt(0)), P(xr(1400), yt(1370)),
    stroke: (paint: c-ink, thickness: 0.9pt, dash: (3pt, 4pt)),
  )
  draw.content(P(810, 365), text(size: 10.5pt)[力 $q_p$（N）], anchor: "center")
  draw.content(P(562, 165), text(size: 9.5pt, rotate(-90deg, reflow: true)[与模型 $M_1$ 比较]), anchor: "center")
  draw.content(P(597, 165), text(size: 9.5pt, rotate(-90deg, reflow: true)[输出 $M_1$（μm）]), anchor: "center")
  draw.content(P(785, 415), text(size: 11pt)[(b)], anchor: "center")

  // ======================= (c) 与模型 M2 比较 =======================
  frame(139, 139, 0, 1500, 480, 767)
  // 带状包络
  let band-pts = ((0, 80), (1300, 1420), (1420, 1400), (180, 0))
  draw.line(..band-pts.map(p => P(xl(p.at(0)), yb(p.at(1)))), close: true, fill: rgb("#e2e2e2"), stroke: 1.0pt + c-ink)
  // 内部中心虚线
  draw.line(
    P(xl(60), yb(30)), P(xl(1400), yb(1380)),
    stroke: (paint: c-ink, thickness: 0.9pt, dash: (7pt, 4pt)),
  )
  draw.line(
    P(xl(100), yb(120)), P(xl(1300), yb(1320)),
    stroke: (paint: c-gray, thickness: 0.8pt, dash: (3pt, 4pt)),
  )
  draw.content(P(300, 825), text(size: 10.5pt)[力 $q_p$（N）], anchor: "center")
  draw.content(P(64, 625), text(size: 9.5pt, rotate(-90deg, reflow: true)[与模型 $M_2$ 比较]), anchor: "center")
  draw.content(P(99, 625), text(size: 9.5pt, rotate(-90deg, reflow: true)[输出 $M_2$（μm）]), anchor: "center")
  draw.content(P(290, 880), text(size: 11pt)[(c)], anchor: "center")

  // ======================= (d) 与模型 M3 比较 =======================
  frame(634, 634, 0, 1500, 480, 767)
  // 回滞环状曲线（上支与下支）
  let curve-d-up = ((0, 0), (150, 230), (350, 520), (600, 800), (850, 1050), (1100, 1250), (1300, 1360), (1420, 1410))
  let curve-d-lo = ((0, 0), (150, 170), (350, 410), (600, 690), (850, 930), (1100, 1140), (1300, 1300), (1420, 1410))
  draw.line(..curve-d-up.map(p => P(xr(p.at(0)), yb(p.at(1)))), stroke: 1.1pt + c-ink)
  draw.line(..curve-d-lo.map(p => P(xr(p.at(0)), yb(p.at(1)))), stroke: 1.1pt + c-ink)
  draw.content(P(810, 825), text(size: 10.5pt)[力 $q_p$（N）], anchor: "center")
  draw.content(P(562, 625), text(size: 9.5pt, rotate(-90deg, reflow: true)[与模型 $M_3$ 比较]), anchor: "center")
  draw.content(P(597, 625), text(size: 9.5pt, rotate(-90deg, reflow: true)[输出 $M_3$（μm）]), anchor: "center")
  draw.content(P(785, 880), text(size: 11pt)[(d)], anchor: "center")
})
