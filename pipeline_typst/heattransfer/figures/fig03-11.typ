// =====================================================================
// 图 3.11 —— 锅炉/蒸发器沿流程的温度分布（大 U 区、干涸、小 U 区）
// 原图：figures/fig03-11.png（1267×1108 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let Hpx = 1108
#let u = W / 1267
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1267, 1108), fill: white, stroke: none)

  // 坐标轴
  let x0 = 260
  let x1 = 1040
  let y0 = 170
  let y1 = 880
  draw.line(P(x0, y1), P(x0, y0), stroke: 2.2pt)
  draw.line(P(x0, y1), P(x1, y1), stroke: 2.2pt)
  draw.line(P(x0, y0), P(x0 - 10, y0 + 25), stroke: 2.2pt)
  draw.line(P(x0, y0), P(x0 + 10, y0 + 25), stroke: 2.2pt)
  draw.line(P(x1, y0), P(x1, y1), stroke: 2.2pt)
  // 纵轴标题
  draw.content(P(90, 500), rotate(-90deg, reflow: true, text(size: fs(24))[温度 T]), anchor: "center")
  draw.content(P(580, 930), text(size: fs(24))[长度或面积], anchor: "center")

  // 干涸位置竖虚线
  draw.line(P(610, 360), P(610, 940), stroke: (paint: black, thickness: 1.4pt, dash: "dashed"))
  draw.content(P(610, 975), text(size: fs(24))[干涸], anchor: "center")

  // 燃烧气体温度曲线：左上向右下逐渐趋平
  draw.line(..(P(x0, 250), P(340, 360), P(460, 470), P(620, 560), P(800, 600), P(x1, 615)), curve: "catmull-rom", stroke: 2.6pt)
  // Combustion gases 双箭头
  draw.line(P(410, 215), P(650, 225), stroke: 1.6pt)
  draw.line(P(410, 215), P(430, 205), stroke: 1.6pt)
  draw.line(P(410, 215), P(430, 225), stroke: 1.6pt)
  draw.line(P(650, 225), P(630, 215), stroke: 1.6pt)
  draw.line(P(650, 225), P(630, 235), stroke: 1.6pt)
  draw.content(P(530, 185), text(size: fs(22))[燃烧], anchor: "center")
  draw.content(P(530, 215), text(size: fs(22))[气体], anchor: "center")
  draw.line(P(410, 215), P(375, 345), stroke: 1.4pt)
  draw.line(P(375, 345), P(390, 320), stroke: 1.4pt)
  draw.line(P(375, 345), P(360, 325), stroke: 1.4pt)
  draw.line(P(650, 225), P(725, 455), stroke: 1.4pt)
  draw.line(P(725, 455), P(730, 435), stroke: 1.4pt)
  draw.line(P(725, 455), P(705, 455), stroke: 1.4pt)

  // 区域标注
  draw.content(P(380, 480), text(size: fs(24))[（大 U 区）], anchor: "center")
  draw.content(P(830, 280), text(size: fs(24))[（小 U], anchor: "center")
  draw.content(P(830, 320), text(size: fs(24))[区）], anchor: "center")

  // 工质温度：底部平台（流动沸腾）→ 干涸后超热蒸汽上升
  draw.line(P(x0, 760), P(470, 760), P(610, 750), stroke: 2.6pt)
  draw.line(..(P(610, 750), P(760, 660), P(x1, 535)), curve: "catmull-rom", stroke: 2.6pt)
  draw.content(P(320, 725), text(size: fs(22))[流动沸腾], anchor: "center")
  draw.content(P(890, 600), rotate(-28deg, text(size: fs(22))[过热]), anchor: "center")
  draw.content(P(910, 640), rotate(-28deg, text(size: fs(22))[蒸气]), anchor: "center")
})
