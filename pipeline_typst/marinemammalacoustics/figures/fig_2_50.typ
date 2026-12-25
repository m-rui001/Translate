// 图 2.50：Applied Acoustics AA251 boomer 与 S-Boom 装置示意（手绘矢量）
// 坐标按原照片量取，双面板 (a)(b)；无位图嵌入。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1140
#let H = 620
#let u = 11.0 / W
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // (a) AA251 boomer：立式框架 + 两个不锈钢圆筒 + 中央圆形发射板
  tx(P, 28, 32, "(a)", size: 15pt, weight: "bold", anchor: "west")
  // 外框
  ln(P, ((62, 60), (62, 560), (360, 590), (505, 70), (505, 610)), paint: luma(85), thick: 5pt)
  ln(P, ((75, 65), (75, 520), (350, 548), (350, 90)), paint: luma(150), thick: 2pt)
  // 两个立式圆筒（左小右大）
  for (cx, cy, rx, ry, col) in ((125, 280, 42, 200, luma(175)), (405, 300, 48, 220, luma(205))) {
    // 圆筒阴影渐变（用多层椭圆叠出金属感）
    for j in range(0, 8) {
      let t = j / 7
      let xx = cx - rx + 2 * rx * t
      let ww = 6
      let shade = 150 + 60 * calc.sin(t * calc.pi)
      ell(P, xx, cy, ww, ry, fill: luma(shade), stroke: none)
    }
    ell(P, cx, cy - ry + 12, rx * 0.92, 16, fill: luma(230), stroke: luma(120), sw: 0.8pt)
    ell(P, cx, cy + ry - 10, rx * 0.92, 14, fill: luma(130), stroke: luma(90), sw: 0.8pt)
    // 圆筒箍带
    for yb in (cy - 120, cy, cy + 130) {
      ln(P, ((cx - rx, yb), (cx + rx, yb)), paint: luma(105), thick: 3pt)
    }
  }
  // 中央圆形发射板（黑色圆盘 + 螺孔）
  circ(P, 185, 310, 86, fill: luma(85), stroke: luma(55), sw: 1pt)
  circ(P, 185, 310, 78, fill: luma(62), stroke: luma(140), sw: 2pt)
  circ(P, 185, 310, 14, fill: luma(120), stroke: luma(170), sw: 1pt)
  for j in range(0, 22) {
    let a = j / 22 * 2 * calc.pi
    circ(P, 185 + 73 * calc.cos(a), 310 + 73 * calc.sin(a), 3.2, fill: luma(170), stroke: none)
  }
  // 固定螺栓与横梁
  ln(P, ((90, 300), (280, 300)), paint: luma(70), thick: 4pt)
  ln(P, ((90, 340), (280, 340)), paint: luma(70), thick: 4pt)
  for (xx, yy) in ((88, 250), (88, 365), (280, 250), (280, 365)) {
    circ(P, xx, yy, 7, fill: luma(60), stroke: luma(35), sw: 0.7pt)
  }
  // 品牌标识
  tx(P, 405, 235, "APPLIED", size: 7.5pt, weight: "bold", fill: rgb("#2e8b8b"), rot: 90deg)
  tx(P, 405, 340, "ACOUSTICS", size: 7.5pt, weight: "bold", fill: rgb("#2e8b8b"), rot: 90deg)
  circ(P, 405, 180, 14, fill: rgb("#2e8b8b"), stroke: none)
  tx(P, 405, 180, "A", size: 9pt, fill: white, weight: "bold")
  // (b) S-Boom：倾斜框架 + 白色主筒 + 蓝色端盖 + 三片绿色发射盘
  tx(P, 590, 32, "(b)", size: 15pt, weight: "bold", anchor: "west")
  // 倾斜外框
  ln(P, ((650, 90), (1000, 80), (1080, 440), (700, 470), (650, 90)), paint: luma(110), thick: 5pt)
  ln(P, ((670, 110), (985, 100), (1055, 430), (720, 455)), paint: luma(190), thick: 2pt)
  // 框架横梁
  for j in range(0, 4) {
    ln(P, ((700 + j * 6, 170 + j * 75), (995 + j * 2, 150 + j * 75)), paint: luma(150), thick: 2pt)
  }
  // 左侧白色圆筒（斜置）
  for j in range(0, 8) {
    let t = j / 7
    let shade = 210 + 35 * calc.sin(t * calc.pi)
    poly(P, ((680 + t * 50, 80), (700 + t * 50, 100), (665 + t * 50, 300), (645 + t * 50, 280)), fill: luma(shade), stroke: none)
  }
  poly(P, ((670, 80), (720, 95), (690, 310), (640, 295)), fill: luma(238), stroke: luma(140), sw: 0.8pt)
  // 右侧白色圆筒（斜置）
  poly(P, ((960, 300), (1080, 330), (1040, 500), (920, 470)), fill: luma(242), stroke: luma(150), sw: 0.8pt)
  ell(P, 970, 315, 24, 16, fill: rgb("#243d8f"), stroke: rgb("#1b2f70"), sw: 0.8pt)
  // 蓝色端盖（左侧大筒顶）
  ell(P, 675, 95, 28, 18, fill: rgb("#243d8f"), stroke: rgb("#1b2f70"), sw: 0.8pt)
  // 三片绿色圆形发射盘（叠放）
  for (cx, cy, rx, ry) in ((860, 330, 70, 34), (855, 395, 78, 38), (850, 462, 83, 40)) {
    ell(P, cx, cy, rx, ry, fill: rgb("#3f7a4a"), stroke: luma(60), sw: 1pt)
    ell(P, cx, cy, rx * 0.62, ry * 0.62, fill: rgb("#6c9c74"), stroke: luma(80), sw: 0.8pt)
    ell(P, cx, cy, rx * 0.22, ry * 0.22, fill: rgb("#d0c8a0"), stroke: luma(90), sw: 0.6pt)
  }
  // 顶部绿色接头与金属连接板
  poly(P, ((870, 55), (925, 50), (940, 90), (885, 95)), fill: rgb("#2e9c8f"), stroke: luma(70), sw: 0.7pt)
  box(P, 855, 165, 900, 245, fill: luma(180), stroke: luma(90), sw: 0.7pt)
  for r in range(0, 4) {
    for c in range(0, 3) {
      circ(P, 865 + c * 12, 178 + r * 18, 2.5, fill: luma(100), stroke: none)
    }
  }
  // 警示标签
  box(P, 830, 220, 875, 260, fill: rgb("#2e9c8f"), stroke: luma(60), sw: 0.6pt)
  tx(P, 852, 240, "!", size: 9pt, fill: white, weight: "bold")
})
