// =====================================================================
// p27_f3 —— 萨尔茨堡各景点签到量（柱）与关联支持度 Support（折线）
// 原图：pipeline_typst/tourismict/figures/p27_f3.png（1079×656 px）
// 29 个景点/设施的柱状图（左轴 Check-ins 0–200）叠加两条 Support
// 折线（右轴 0.0–0.6：红色实线、黑色虚线）；数据点按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1079×656，宽 16 cm
#let u = 16 / 1079
#set page(width: 16cm, height: 656 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 29 个类别标签（德语原文）
#let labels = (
  "Eintritt Bibelwelt", "Eintritt Domgrabungsmuseum", "Eintritt Domquartier",
  "Eintritt Festspielhäuser", "Eintritt Festung Hohensalzburg",
  "Eintritt Georg-Trakl-Gedenkhaus", "Eintritt Geburtshaus",
  "Eintritt Haus der Natur", "Eintritt MdM - Rupertinum",
  "Eintritt MdM - am Mönchsberg", "Eintritt Neue Residenz",
  "Eintritt Panorama Museum", "Eintritt Schloss & Wasserspiele Hellbrunn",
  "Eintritt Spielzeug Museum", "Eintritt St. Peter Katakomben",
  "Eintritt Stiegl Brauwelt", "Eintritt Volkskunde Museum",
  "Eintritt Wohnhaus", "Eintritt Zoo Salzburg",
  "Fahrt Salzburg Stadt Schifffahrt", "Festungsbahn Bergfahrt 1",
  "Festungsbahn Talfahrt XML", "Mönchsbergaufzug Bergfahrt XML",
  "Mönchsbergaufzug Talfahrt XML", "Salzburger Freilichtmuseum",
  "Sound of Music World", "Untersberg Bergfahrt 1",
  "Untersberg Talfahrt 1", "Weihnachtsmuseum",
)
// 左侧 Check-ins 柱高（像素量取）
#let checkins = (
  3, 0, 127, 7, 15, 216, 3, 34, 5, 44, 45, 27, 0, 4, 8, 21, 0, 115,
  35, 0, 228, 217, 68, 72, 0, 34, 37, 37, 0,
)
// 右轴 Support（红色实线 / 黑色虚线），像素量取后换算
#let support-red = (
  0.00, 0.00, 0.211, 0.00, 0.053, 0.438, 0.00, 0.110, 0.00, 0.059,
  0.050, 0.045, 0.288, 0.013, 0.096, 0.046, 0.00, 0.256, 0.090, 0.214,
  0.597, 0.542, 0.234, 0.174, 0.00, 0.00, 0.243, 0.226, 0.026,
)
#let support-black = (
  0.02, 0.02, 0.225, 0.03, 0.055, 0.494, 0.01, 0.146, 0.02, 0.085,
  0.085, 0.075, 0.334, 0.04, 0.114, 0.07, 0.015, 0.306, 0.123, 0.22,
  0.61, 0.565, 0.255, 0.19, 0.01, 0.01, 0.26, 0.245, 0.02,
)

// 坐标映射（像素）
#let xleft = 99.0
#let xright = 995.0
#let ytop = 54.0
#let ybase = 316.0
#let ci-scale = (ybase - 97.0) / 200.0   // 左轴：0 在基线，200 在 y=97
#let sup-y0 = 303.5                      // 右轴 0.0 所在 y
#let sup-scale = 312.5                   // 每 1.0 Support 对应像素
#let tick0 = 116.0
#let tick-pitch = (978.0 - 116.0) / 28.0

#context canvas({
  draw.rect(P(0, 0), P(1079, 656), fill: white, stroke: none)

  // 绘图区边框
  draw.rect(P(xleft, ytop), P(xright, ybase), stroke: 0.9pt + rgb("#333333"), fill: none)

  // 左轴刻度：0, 50, 100, 150, 200
  for v in (0, 50, 100, 150, 200) {
    let yy = ybase - v * ci-scale
    draw.line(P(xleft, yy), P(xleft - 6, yy), stroke: 0.9pt + rgb("#333333"))
    draw.content(P(xleft - 9, yy), anchor: "east", text(size: 6.4pt, fill: rgb("#404040"), str(v)))
  }
  // 左轴标题（旋转 -90°）
  draw.content(P(30, 190), anchor: "center",
    text(size: 7.2pt, fill: rgb("#404040"), rotate(-90deg, reflow: true)[Check-ins]))

  // 右轴刻度：0.0, 0.2, 0.4, 0.6
  for (v, yy) in ((0.0, 303.5), (0.2, 241.0), (0.4, 178.5), (0.6, 116.0)) {
    draw.line(P(xright, yy), P(xright + 7, yy), stroke: 0.9pt + rgb("#333333"))
    draw.content(P(xright + 11, yy), anchor: "west", text(size: 6.4pt, fill: rgb("#404040"), str(v)))
  }
  draw.content(P(1052, 190), anchor: "center",
    text(size: 7.2pt, fill: rgb("#404040"), rotate(-90deg, reflow: true)[Support]))

  // 柱与底部旋转标签
  let bar-col = rgb("#2576b5")
  for i in range(29) {
    let cx = tick0 + i * tick-pitch
    let h = checkins.at(i) * ci-scale
    draw.rect(P(cx - 7.5, ybase - h), P(cx + 7.5, ybase), fill: bar-col, stroke: none)
    draw.line(P(cx, ybase), P(cx, ybase + 5), stroke: 0.7pt + rgb("#333333"))
    draw.content(P(cx + 5, ybase + 10), anchor: "north-east",
      text(size: 5.4pt, fill: rgb("#202020"), rotate(-55deg, reflow: true)[#labels.at(i)]))
  }

  // 红色实线 Support
  let pts-red = ()
  let pts-black = ()
  for i in range(29) {
    let cx = tick0 + i * tick-pitch
    let yr = sup-y0 - support-red.at(i) * sup-scale
    let yb = sup-y0 - support-black.at(i) * sup-scale
    pts-red.push(P(cx, yr))
    pts-black.push(P(cx, yb))
  }
  draw.line(..pts-black, stroke: (paint: rgb("#111111"), thickness: 1.4pt, dash: (4pt, 3pt)))
  draw.line(..pts-red, stroke: 1.8pt + rgb("#e2231a"))
})
