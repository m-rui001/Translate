// ============================================================
//  图：光在视网膜中的传播（FoN_OER_22-3_Light-in-the-Retina，1281x656）
//  左：光线穿过眼球到达视网膜；右上放大框：光的方向（向后）与
//  神经信号传导方向（向前）相反，经过感光细胞→双极细胞→神经节细胞。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 656 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 656), fill: white, stroke: none)

  // ---------- 左：眼球轮廓（简化） ----------
  draw.circle(P(300, 320), radius: (150 * u, 145 * u), fill: white, stroke: 2.4pt + black)
  draw.circle(P(300, 320), radius: (132 * u, 128 * u), fill: none, stroke: 1.3pt + black)
  // 角膜（左侧凸出）
  draw.bezier(P(170, 210), P(115, 320), P(135, 250), P(122, 285), stroke: 2.4pt + black)
  draw.bezier(P(115, 320), P(170, 430), P(122, 355), P(135, 400), stroke: 2.4pt + black)
  // 晶状体
  draw.bezier(P(215, 250), P(245, 320), P(235, 280), P(240, 300), stroke: 2pt + black)
  draw.bezier(P(245, 320), P(215, 390), P(240, 340), P(235, 365), stroke: 2pt + black)
  // 视网膜红弧（后壁）
  let pts = range(18).map(i => {
    let a = -60deg + i * 120deg / 17
    P(300 + calc.cos(a) * 138, 320 + calc.sin(a) * 134)
  })
  draw.line(..pts, stroke: 5pt + rgb("#d63a3a"))
  // 视神经
  draw.line(..(P(410, 400), P(470, 385), P(475, 425), P(412, 440)), close: true, fill: rgb("#d8b078"), stroke: 1.8pt + black)
  // 黄色光线箭头
  draw.line(P(20, 330), P(415, 300), stroke: 8pt + rgb("#f2e04a"))
  draw.line(..(P(400, 285), P(440, 295), P(405, 318)), close: true, fill: rgb("#f2e04a"), stroke: none)
  T(P(45, 380), [光], size: 10.5pt)

  // 放大引线
  draw.line(P(430, 260), P(570, 80), stroke: 1.4pt + black)
  draw.line(P(450, 355), P(570, 520), stroke: 1.4pt + black)

  // ---------- 右上放大框：视网膜细胞层 ----------
  draw.rect(P(570, 70), P(1210, 550), fill: white, stroke: 2.2pt + black)
  // 列标题
  T(P(710, 100), [神经节细胞], size: 10.5pt)
  T(P(890, 100), [双极细胞], size: 10.5pt)
  T(P(1080, 100), [光感受器], size: 10.5pt)
  // 三行：感光细胞（右，紫/蓝/紫）
  let pcols = (rgb("#8a5aa8"), rgb("#3f7fc0"), rgb("#8a5aa8"))
  for i in range(3) {
    let y = 150 + i * 115
    photorec(u, 1070, y, y + 100, col: pcols.at(i))
  }
  // 双极细胞（中，绿）
  for i in range(3) {
    let y = 160 + i * 115
    bipolar(u, 890, y, y + 100)
  }
  // 神经节细胞（左，橙）
  for i in range(3) {
    let y = 160 + i * 115
    ganglion(u, 710, y, y + 100)
  }
  // 横向连接（水平细胞/无长突示意）
  for i in range(3) {
    let y = 200 + i * 115
    draw.bezier(P(830, y), P(860, y - 8), P(840, y - 6), P(850, y - 2), stroke: 1.2pt + black)
    draw.bezier(P(980, y + 12), P(1020, y), P(995, y + 8), P(1010, y + 2), stroke: 1.2pt + black)
  }

  // 框内底部方向箭头
  draw.line(P(640, 430), P(1140, 430), stroke: 8pt + rgb("#f2e04a"))
  draw.line(..(P(1125, 415), P(1165, 430), P(1125, 445)), close: true, fill: rgb("#f2e04a"), stroke: none)
  T(P(880, 405), [光线方向], size: 10.5pt)
  draw.line(P(1140, 490), P(640, 490), stroke: 5pt + black)
  draw.line(..(P(655, 478), P(625, 490), P(655, 502)), close: true, fill: black, stroke: none)
  T(P(880, 465), [神经元传递方向], size: 10.5pt)
})
