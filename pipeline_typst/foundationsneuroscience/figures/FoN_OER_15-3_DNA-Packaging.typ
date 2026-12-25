// ============================================================
//  图：DNA 的包装层次（FoN_OER_15-3_DNA-Packaging，1281x509）
//  DNA 双螺旋 → 缠绕组蛋白形成核小体串 → 染色质纤维 → 染色体。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 509 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 509), fill: white, stroke: none)

  // 顶部阶段标签
  T(P(95, 45), [DNA], size: 10.5pt)
  T(P(330, 25), [DNA 缠绕在组蛋白上], size: 10.5pt)
  T(P(560, 60), [核小体], size: 10.5pt)
  T(P(715, 45), [染色质], size: 10.5pt)
  T(P(905, 30), [染色体], size: 10.5pt)

  // ---------- ① DNA 双螺旋 ----------
  let n = 30
  let top = range(n + 1).map(i => P(85 + 8 * calc.sin(i / n * 6 * calc.pi), 120 + 210 * i / n))
  let bot = range(n + 1).map(i => P(85 - 8 * calc.sin(i / n * 6 * calc.pi), 120 + 210 * i / n))
  draw.line(..top, stroke: 1.8pt + black)
  draw.line(..bot, stroke: 1.8pt + black)
  for i in range(12) {
    let y = 130 + i * 17
    draw.line(P(80, y), P(90, y), stroke: 0.9pt + black)
  }
  // 放大引线
  draw.line(P(95, 190), P(230, 270), stroke: 0.9pt + DGRAY)
  draw.line(P(100, 230), P(230, 300), stroke: 0.9pt + DGRAY)
  draw.rect(P(105, 195), P(120, 225), fill: white, stroke: 1.2pt + black)

  // ---------- ② DNA 缠绕组蛋白（两个核小体） ----------
  nuc(u, 280, 290, w: 96, h: 42)
  nuc(u, 400, 290, w: 96, h: 42)
  // 缠绕的 DNA 线
  draw.bezier(P(150, 280), P(230, 270), P(180, 270), P(210, 268), stroke: 1.6pt + black)
  draw.bezier(P(215, 290), P(232, 320), P(225, 300), P(230, 312), stroke: 1.6pt + black)
  draw.bezier(P(330, 290), P(350, 310), P(340, 300), P(345, 308), stroke: 1.6pt + black)
  draw.bezier(P(450, 290), P(480, 300), P(460, 292), P(475, 298), stroke: 1.6pt + black)
  // 放大引线
  draw.line(P(455, 290), P(520, 240), stroke: 0.9pt + DGRAY)
  draw.line(P(455, 310), P(520, 360), stroke: 0.9pt + DGRAY)
  draw.rect(P(448, 280), P(462, 310), fill: white, stroke: 1.2pt + black)

  // ---------- ③ 核小体串（一列堆叠的圆柱） ----------
  for i in range(9) {
    nuc(u, 550, 110 + i * 38, w: 66, h: 28)
  }
  // DNA 连接线
  for i in range(8) {
    draw.line(P(520, 128 + i * 38), P(535, 135 + i * 38), stroke: 1.2pt + black)
  }
  draw.rect(P(540, 250), P(562, 280), fill: white, stroke: 1.2pt + black)
  draw.line(P(562, 265), P(650, 180), stroke: 0.9pt + DGRAY)
  draw.line(P(562, 285), P(650, 350), stroke: 0.9pt + DGRAY)

  // ---------- ④ 染色质（松散缠绕的纤维） ----------
  draw.bezier(P(680, 100), P(740, 150), P(700, 130), P(730, 140), stroke: 1.8pt + black)
  draw.bezier(P(740, 150), P(690, 230), P(725, 200), P(705, 220), stroke: 1.8pt + black)
  draw.bezier(P(690, 230), P(745, 310), P(705, 280), P(730, 300), stroke: 1.8pt + black)
  draw.bezier(P(745, 310), P(690, 380), P(730, 350), P(705, 370), stroke: 1.8pt + black)
  draw.bezier(P(690, 380), P(740, 430), P(700, 410), P(725, 425), stroke: 1.8pt + black)
  draw.rect(P(720, 240), P(745, 270), fill: white, stroke: 1.2pt + black)
  draw.line(P(745, 255), P(820, 230), stroke: 0.9pt + DGRAY)
  draw.line(P(745, 270), P(820, 300), stroke: 0.9pt + DGRAY)

  // ---------- ⑤ 染色体（X 形，灰色颗粒状） ----------
  let chr = (
    ((835, 150), (880, 210), (855, 180), (875, 205), (870, 260), (840, 300)),
    ((910, 150), (865, 210), (890, 180), (870, 205), (875, 260), (905, 300)),
  )
  // 两条染色单体：用粗灰线 + 黑边
  for (sx, sy) in ((855, 150), (890, 150)) {
    draw.bezier(P(835 + (sx - 855) * 0.2, 150), P(sx - 25, 220), P(sx - 10, 180), P(sx - 30, 205), stroke: 16pt + rgb("#9a9a9a"))
    draw.bezier(P(sx - 25, 220), P(sx + 5, 300), P(sx - 20, 270), P(sx, 290), stroke: 16pt + rgb("#9a9a9a"))
    draw.bezier(P(835 + (sx - 855) * 0.2, 150), P(sx - 25, 220), P(sx - 10, 180), P(sx - 30, 205), stroke: 1pt + DGRAY)
    draw.bezier(P(sx - 25, 220), P(sx + 5, 300), P(sx - 20, 270), P(sx, 290), stroke: 1pt + DGRAY)
  }
  // 颗粒质感小点
  for i in range(40) {
    let x = 830 + calc.rem(i * 37, 80)
    let y = 145 + calc.rem(i * 53, 160)
    draw.circle(P(x, y), radius: 0.025, fill: rgb("#666666"), stroke: none)
  }
  // 十字着丝粒区
  draw.line(P(855, 240), P(900, 250), stroke: 10pt + rgb("#8a8a8a"))
})
