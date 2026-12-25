// =====================================================================
// 图 20.1 —— 啤酒厂/水利工程总平面图（Lageplan / Übersichtsplan 示意）
// 原图：figures/fig20.1.png（417×1051）为带等高线与水体的工程总图。
// 本图以矢量色块/线条重绘主要地物：青色水域、红线管线、道路与比例标注；
// 原图大量细小测绘注记（高程、地块号等）因分辨率低未逐一重排。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 417
#let H = 1051
#let k = kit(W, H, wcm: 7.5)
#let (P, txt, u) = (k.P, k.txt, k.u)

#set page(width: 7.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let cyan = rgb("#7fd4d4")
#let red = rgb("#c02020")
#let green = rgb("#3d7a3d")
#let gray = rgb("#9a9a9a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 青色水域（顶部水带、中右水带、左侧水带）
  draw.line(P(0, 0), P(230, 18), P(395, 95), P(395, 130), P(300, 90), P(0, 72), close: true,
    fill: cyan, stroke: st(rgb("#2a6a6a"), 1.0pt))
  draw.line(P(178, 335), P(395, 495), P(395, 760), P(320, 745), P(180, 560), P(178, 460),
    close: true, fill: cyan, stroke: st(rgb("#2a6a6a"), 1.0pt))
  draw.line(P(0, 458), P(95, 470), P(188, 548), P(190, 625), P(0, 625), close: true,
    fill: cyan, stroke: st(rgb("#2a6a6a"), 1.0pt))
  // 细小水渠/格子
  for i in range(10) {
    let y = 345 + i * 12
    draw.line(P(182 + i * 4, y), P(260 + i * 6, y + 55), stroke: st(rgb("#5fa8a8"), 0.7pt))
  }

  // 道路/铁路（黑色细线与双线）
  for (p1, p2) in (
    ((0, 200), (140, 330)), ((0, 250), (110, 350)), ((0, 300), (100, 380)),
    ((105, 0), (160, 140)), ((150, 0), (160, 150)), ((180, 0), (210, 160)),
    ((210, 160), (280, 320)), ((280, 320), (350, 470)),
    ((0, 380), (175, 560)), ((0, 420), (185, 620)),
    ((350, 780), (395, 850)), ((280, 700), (395, 760)),
    ((0, 900), (250, 790)), ((250, 790), (395, 880)),
  ) {
    draw.line(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), stroke: st(ink, 1.2pt))
  }
  // 灰色多边形（建筑/池体）
  draw.line(P(190, 610), P(280, 645), P(310, 720), P(260, 760), P(205, 700), close: true,
    fill: rgb("#b4b4b4"), stroke: st(ink, 1.0pt))
  draw.line(P(220, 680), P(270, 705), P(285, 740), P(250, 750), P(215, 705), close: true,
    fill: rgb("#8e8e8e"), stroke: st(ink, 0.8pt))
  // 红色小建筑块
  draw.rect(P(105, 280), P(135, 302), fill: rgb("#e8d0a0"), stroke: st(red, 1.0pt))
  draw.rect(P(140, 285), P(178, 310), fill: rgb("#e8d0a0"), stroke: st(red, 1.0pt))

  // 红色管线（主路径）
  draw.line(P(75, 15), P(150, 110), P(290, 165), P(300, 230), P(250, 320),
    P(210, 420), P(220, 520), P(265, 570), P(280, 660), P(330, 740),
    P(400, 800), P(455, 880), P(490, 955), P(395, 1010),
    stroke: st(red, 2.2pt))
  // 节点小圆
  for (cx, cy) in ((150, 110), (300, 230), (265, 570), (493, 955)) {
    draw.circle(P(cx, cy), radius: 5 * u, fill: red, stroke: st(red, 1.0pt))
  }

  // 右侧坐标/标尺栏
  draw.line(P(400, 20), P(400, 1010), stroke: st(ink, 1.4pt))
  draw.line(P(548, 20), P(548, 880), stroke: st(ink, 1.4pt))
  draw.line(P(548, 20), P(417, 20), stroke: st(ink, 1.0pt))
  for i in range(26) {
    let y = 40 + i * 33
    draw.line(P(400, y), P(417, y), stroke: st(ink, 0.8pt))
    draw.line(P(548, y), P(530, y), stroke: st(ink, 0.8pt))
  }
  for i in range(18) {
    let y = 760 + i * 14
    draw.line(P(417, y), P(548, y), stroke: st(ink, 0.5pt))
  }

  // 标注
  txt(37, 900, [总平面图 比例 1:1000], size: 7.5pt)
  txt(530, 850, [总览图比例1:1000、1:250], size: 7.5pt, angle: -90deg)
  txt(165, 78, [伊萨尔], size: 7pt, fill: rgb("#1a3a5a"))
  txt(112, 345, [历史建筑], size: 5pt, angle: -90deg, fill: red)
  txt(80, 435, [巴伐利亚-波西米亚边境], size: 5pt, angle: -90deg, fill: green)
  txt(310, 418, [巴伐利亚-波西米亚边境], size: 5pt, angle: -90deg, fill: green)
  txt(425, 555, [工业区], size: 6pt, angle: -55deg, fill: gray)
  txt(48, 988, [N], size: 10pt, weight: "bold")
  draw.line(P(52, 970), P(48, 1010), stroke: st(ink, 2.2pt))
})
