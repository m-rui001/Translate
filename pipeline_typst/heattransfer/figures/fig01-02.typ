// =====================================================================
// 图 1.2 —— 两块恒温热源之间平壁的稳态导热温度分布
// 原图：figures/fig01-02.png（1028×760 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let Hpx = 760
#let u = W / 1028
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1028, 760), fill: white, stroke: none)

  // ---------- 上方坐标图 ----------
  // 纵轴 T、横轴 x
  draw.line(P(320, 520), P(320, 115), stroke: 2pt)
  draw.line(P(320, 520), P(950, 520), stroke: 2pt)
  // 轴箭头
  draw.line(P(320, 115), P(312, 133), stroke: 2pt)
  draw.line(P(320, 115), P(328, 133), stroke: 2pt)
  draw.line(P(950, 520), P(932, 512), stroke: 2pt)
  draw.line(P(950, 520), P(932, 528), stroke: 2pt)
  draw.content(P(294, 90), text(size: fs(28))[$T$], anchor: "center")
  draw.content(P(985, 520), text(size: fs(28))[$x$], anchor: "center")

  // 稳态导热温度斜线：从 (320,T1) 到 (750,T2)
  draw.line(P(320, 190), P(750, 360), stroke: 2pt)
  // T1 水平标注线
  draw.line(P(288, 190), P(308, 190), stroke: 1.6pt)
  draw.content(P(255, 190), text(size: fs(27))[$T_1$], anchor: "center")
  // T2 水平虚线
  draw.line(P(282, 360), P(750, 360), stroke: (paint: black, thickness: 1.4pt, dash: "dashed"))
  draw.content(P(250, 360), text(size: fs(27))[$T_2$], anchor: "center")
  // T2 到壁右侧竖直虚线
  draw.line(P(750, 360), P(750, 570), stroke: (paint: black, thickness: 1.4pt, dash: "dashed"))
  // 温度分布引线标注
  draw.line(P(600, 300), P(665, 235), stroke: 1.6pt)
  draw.content(P(845, 225), text(size: fs(25))[……的温度分布], anchor: "center")
  draw.content(P(845, 262), text(size: fs(25))[稳态导热], anchor: "center")

  // ---------- 下方平壁与两侧热源 ----------
  // 平壁矩形（带斜线剖面线）
  let wx0 = 330
  let wx1 = 745
  let wy0 = 450
  let wy1 = 640
  draw.rect(P(wx0, wy0), P(wx1, wy1), fill: white, stroke: 2pt)
  // 斜向剖面线
  for i in range(12) {
    let x = wx0 + 20 + i * 35
    let x2 = calc.min(x + 120, wx1)
    let y0 = calc.max(wy0, wy0 + (wx1 - x2) * 0)
    // 斜线从左上到右下
    let xa = x
    let ya = wy0
    let xb = calc.max(wx0, x - 170)
    let yb = wy1
    // 简化：以参数裁剪
    let dx = 120
    let dy = wy1 - wy0
    // 从矩形上边界起，到左/下边界止
    if x <= wx1 {
      let x_end = calc.max(wx0, x - dy * dx / dy)
      draw.line(P(x, wy0), P(x - (wy1 - wy0), wy1), stroke: 1.2pt)
    }
  }
  draw.content(P(540, 545), text(size: fs(25))[壁面], anchor: "center")

  // 左侧热源外形（由平壁向左引出的水平边线）
  draw.line(P(330, 450), P(120, 450), stroke: 2pt)
  draw.line(P(330, 640), P(120, 640), stroke: 2pt)
  draw.line(P(120, 450), P(40, 360), stroke: 2pt)
  draw.line(P(120, 640), P(40, 700), stroke: 2pt)
  draw.content(P(185, 470), text(size: fs(24))[热], anchor: "center")
  draw.content(P(185, 505), text(size: fs(24))[储热器 #1], anchor: "center")
  draw.content(P(185, 540), text(size: fs(24))[在恒定], anchor: "center")
  draw.content(P(185, 575), text(size: fs(24))[温度下，], anchor: "center")
  draw.content(P(185, 610), text(size: fs(24))[$T_1$], anchor: "center")

  // 右侧热源外形
  draw.line(P(745, 450), P(960, 450), stroke: 2pt)
  draw.line(P(745, 640), P(960, 640), stroke: 2pt)
  draw.line(P(960, 450), P(1010, 360), stroke: 2pt)
  draw.line(P(960, 640), P(1010, 700), stroke: 2pt)
  draw.content(P(875, 470), text(size: fs(24))[热], anchor: "center")
  draw.content(P(875, 505), text(size: fs(24))[储热器 #2], anchor: "center")
  draw.content(P(875, 540), text(size: fs(24))[在恒定], anchor: "center")
  draw.content(P(875, 575), text(size: fs(24))[温度下，], anchor: "center")
  draw.content(P(875, 610), text(size: fs(24))[$T_2$], anchor: "center")
})
