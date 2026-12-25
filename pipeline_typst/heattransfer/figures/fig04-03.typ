// =====================================================================
// 图 4.3 —— 平板表面正弦温度边界条件（T = A sin(πx/L)）
// 原图：figures/fig04-03.png（848×813 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let Hpx = 813
#let u = W / 848
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(848, 813), fill: white, stroke: none)

  // 左上温度坐标轴
  draw.line(P(145, 340), P(145, 120), stroke: 2pt)
  draw.line(P(145, 340), P(330, 340), stroke: 2pt)
  draw.line(P(145, 120), P(137, 138), stroke: 2pt)
  draw.line(P(145, 120), P(153, 138), stroke: 2pt)
  draw.line(P(330, 340), P(312, 333), stroke: 2pt)
  draw.line(P(330, 340), P(312, 347), stroke: 2pt)
  draw.content(P(90, 120), text(size: fs(26))[$T °"C"$], anchor: "center")
  draw.content(P(355, 340), text(size: fs(24))[$x$], anchor: "center")
  draw.content(P(120, 365), text(size: fs(20))[$x = 0$], anchor: "center")
  draw.content(P(295, 380), text(size: fs(20))[$x = L$], anchor: "center")
  draw.content(P(120, 345), text(size: fs(22))[0], anchor: "east")
  // 正弦半波
  let pts = ()
  for i in range(31) {
    let t = i / 30
    let x = 145 + t * 150
    let y = 340 - 190 * calc.sin(t * calc.pi)
    pts.push(P(x, y))
  }
  draw.line(..pts, curve: "catmull-rom", stroke: 2.2pt)
  // 公式引线
  draw.line(P(235, 185), P(285, 140), stroke: 1.6pt)
  draw.line(P(285, 140), P(315, 140), stroke: 1.6pt)
  draw.content(P(325, 140), text(size: fs(24))[$T = A sin (pi / L thin x)$], anchor: "west")

  // ---------- 斜视平板 ----------
  // 上表面（大斜四边形）
  let a0 = P(120, 340)
  let a1 = P(480, 315)
  let a2 = P(760, 120)
  let a3 = P(360, 150)
  draw.line(a0, a1, a2, a3, close: true, fill: white, stroke: 2pt)
  // 上表面右端网格斜线
  for i in range(5) {
    draw.line(P(660 + i * 14, 210 - i * 16), P(745 + i * 10, 165 - i * 16), stroke: 1.1pt)
  }
  // 右侧断裂边（锯齿）
  draw.line(P(760, 120), P(755, 210), P(745, 260), P(752, 330), P(742, 420), P(748, 495), stroke: 2pt)
  // 左侧竖直边（平板厚度）
  draw.line(P(120, 340), P(120, 380), stroke: 2pt)
  // 前侧面
  draw.line(P(120, 340), P(480, 315), P(480, 360), P(120, 382), close: true, fill: white, stroke: 1.8pt)
  // 中间厚度层（两块槽）
  draw.line(P(120, 382), P(480, 360), stroke: 1.8pt)
  draw.line(P(120, 420), P(480, 400), stroke: 1.8pt)
  draw.line(P(120, 455), P(480, 438), stroke: 1.8pt)
  // 侧面斜线
  for i in range(10) {
    draw.line(P(125 + i * 32, 455), P(145 + i * 32, 438), stroke: 1.0pt)
  }
  // 前角断裂面（左下斜线）
  draw.line(P(120, 455), P(135, 470), stroke: 1.6pt)
  // 右侧面（斜四边形）
  draw.line(P(480, 315), P(760, 120), P(755, 500), P(480, 360), close: true, fill: white, stroke: 1.8pt)
  // 右侧斜线
  for i in range(12) {
    draw.line(P(490 + i * 22, 370 + i * 12), P(510 + i * 22, 385 + i * 12), stroke: 1.0pt)
  }

  // 坐标原点 y=0 与 y 轴
  draw.line(P(95, 365), P(95, 760), stroke: 2pt)
  draw.line(P(95, 760), P(87, 740), stroke: 2pt)
  draw.line(P(95, 760), P(103, 740), stroke: 2pt)
  draw.content(P(70, 345), text(size: fs(22))[$y = 0$], anchor: "east")
  draw.content(P(60, 735), text(size: fs(24))[$y$], anchor: "center")
  // 两侧 T = 0 标注
  draw.content(P(45, 480), text(size: fs(22))[$T = 0$], anchor: "east")
  draw.line(P(80, 480), P(120, 480), stroke: 1.4pt)
  draw.content(P(520, 480), text(size: fs(22))[$T = 0$], anchor: "west")
  draw.line(P(480, 480), P(440, 480), stroke: 1.4pt)
})
