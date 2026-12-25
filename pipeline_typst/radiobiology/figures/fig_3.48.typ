// =====================================================================
// 图 3.48 —— CRISPR-Cas9 系统由 sgRNA 引导在 DNA 上产生双链断裂（DSB）
// 原图：pipeline_typst/radiobiology/figures/fig_3.48.png（933×757 px）
// 上部：Cas9 蛋白、sgRNA 与 tracrRNA/crRNA 结合形成复合物；
// 中部：Cas9/sgRNA 复合物结合靶 DNA；下部：切割产生 DSB。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let u = W / 933
#set page(width: W * 1cm, height: 757 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 灰色不规则蛋白团块
#let blob(cx, cy, rx, ry, col: rgb(175, 175, 175)) = {
  draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: col, stroke: none)
}
// 发夹 RNA（粉/紫折线）
#let hairpin(x, y, w, h, col: rgb(150, 70, 160)) = {
  draw.line(P(x, y + h), P(x, y), P(x + w, y), P(x + w, y + h), stroke: 2pt + col)
  for i in range(int(w / 12)) {
    draw.line(P(x + 6 + i * 12, y), P(x + 6 + i * 12, y + h), stroke: 1.2pt + col)
  }
}
// 粗黑箭头
#let arrow(x0, y0, x1, y1, w: 3pt) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: w + rgb(40, 40, 40))
  let ang = calc.atan2(y1 - y0, x1 - x0)
  for da in (150deg, -150deg) {
    let a = ang + da
    draw.line(P(x1, y1), P(x1 + 18 * calc.cos(a), y1 + 18 * calc.sin(a)), stroke: w + rgb(40, 40, 40))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(933, 757), fill: white, stroke: none)

  // ================= 顶部：Cas9 与 sgRNA =================
  // Cas9 团块
  blob(85, 55, 55, 42)
  blob(150, 48, 42, 32)
  blob(60, 80, 38, 28)
  draw.content(P(112, 62), text(size: 12pt)[Cas9], anchor: "center")

  // sgRNA（紫）: 左侧发夹 + 右侧单链
  hairpin(292, 18, 46, 40)
  draw.line(P(292, 58), P(230, 62), P(210, 78), P(215, 100), stroke: 2pt + rgb(170, 60, 150))
  draw.content(P(255, 42), text(size: 11pt)[sgRNA], anchor: "center")
  // tracrRNA / crRNA（黑/紫）: 右侧两个发夹
  hairpin(545, 12, 44, 38)
  hairpin(600, 30, 44, 42, col: rgb(120, 60, 140))
  draw.line(P(600, 72), P(635, 85), P(650, 70), P(640, 50), stroke: 2pt + rgb(170, 60, 150))
  draw.content(P(475, 34), text(size: 11pt)[tracrRNA], anchor: "center")
  draw.content(P(655, 78), text(size: 11pt)[crRNA], anchor: "center")
  // 黑色左箭头：tracrRNA/crRNA → sgRNA
  arrow(360, 58, 505, 58, w: 2pt)

  // 向下箭头（Cas9 与 sgRNA 汇合）
  arrow(150, 108, 195, 200, w: 2pt)
  arrow(300, 105, 295, 195, w: 2pt)

  // ================= 中部：CRISPR-Cas9/sgRNA 复合物 =================
  blob(255, 240, 88, 62)
  blob(330, 225, 58, 55)
  blob(200, 285, 45, 35)
  // 复合物内 RNA 发夹
  hairpin(265, 195, 46, 42)
  draw.line(P(265, 237), P(230, 250), P(250, 275), stroke: 2pt + rgb(170, 60, 150))
  draw.line(P(311, 237), P(340, 255), P(320, 280), stroke: 2pt + rgb(170, 60, 150))
  draw.content(P(252, 308), text(size: 11pt)[CRISPR-Cas9/sgRNA 复合物], anchor: "center")

  // 向下箭头
  arrow(240, 318, 245, 368, w: 2pt)
  arrow(300, 318, 300, 368, w: 2pt)

  // ================= 下部：结合 DNA 并切割 =================
  // DNA 双螺旋（蓝，横向）
  for ph in (0deg, 180deg) {
    let pts = ()
    for i in range(81) {
      let t = i / 80
      pts.push(P(95 + t * 330, 420 + 16 * calc.sin(t * 12 * calc.pi * 1deg + ph)))
    }
    draw.line(..pts, stroke: 2.4pt + rgb(50, 110, 170))
  }
  for i in range(26) {
    let t = (i + 0.5) / 26
    let x = 95 + t * 330
    let dy = 16 * calc.sin(t * 12 * calc.pi * 1deg)
    draw.line(P(x, 420 + dy), P(x, 420 - dy), stroke: 1.2pt + rgb(50, 110, 170))
  }
  // 覆盖其上的 Cas9 灰色团块（半透明感）
  blob(250, 415, 90, 42, col: rgb(175, 175, 175, 72%))
  blob(330, 405, 55, 36, col: rgb(175, 175, 175, 72%))
  draw.content(P(455, 430), text(size: 12pt)[DNA], anchor: "center")
  // 红色小箭头（切割位点）
  draw.line(P(325, 398), P(350, 405), stroke: 3pt + rgb(200, 40, 40))
  draw.line(P(350, 405), P(338, 400), stroke: 3pt + rgb(200, 40, 40))
  draw.line(P(350, 405), P(339, 410), stroke: 3pt + rgb(200, 40, 40))

  // 向下箭头到 DSB
  arrow(260, 460, 260, 540, w: 2pt)
  // DSB：两段断开的梯状 DNA
  for (x0, x1) in ((175, 245), (275, 345)) {
    draw.line(P(x0, 585), P(x1, 585), stroke: 2.5pt + rgb(50, 110, 170))
    draw.line(P(x0, 610), P(x1, 610), stroke: 2.5pt + rgb(50, 110, 170))
    for i in range(5) {
      let x = x0 + (x1 - x0) * (i + 0.5) / 5
      draw.line(P(x, 585), P(x, 610), stroke: 2pt + rgb(50, 110, 170))
    }
  }
  draw.content(P(260, 590), text(size: 13pt)[DSB], anchor: "center")
})
