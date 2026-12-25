// =====================================================================
// 图 3.6 —— 不确定性识别、传播、稳健优化、敏感性分析与模型自适应流程
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-06.png（1000×891 px）
// 画面：(i) 不确定性识别 → (ii) 不确定性传播（无条件概率分布）→
//   (iii) 不确定性下的稳健优化和/或多目标优化 → (iv) 不确定模型参数的
//   敏感性分析（条件概率）→ (v) 模型自适应（反馈箭头）。
// 含 p(θ_i)、p(m)、p(r) 分布图、min_x [F={F1,-F2,-F3}] 公式、
//   KS(m_i)、P(l≤L|m=m_i) 条件分布图与“敏感性 速度”图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 1000
#set page(width: 14cm, height: 891 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let gray = rgb("#e4e4e4")

// 箭头线
#let arr(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: 1.0pt + ink)
  let dx = x1 - x0
  let dy = y1 - y0
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x1, y1), P(x1 - 10 * ux + 4.5 * uy, y1 - 10 * uy - 4.5 * ux),
            P(x1 - 10 * ux - 4.5 * uy, y1 - 10 * uy + 4.5 * ux),
            close: true, fill: ink, stroke: none)
}

// 小高斯曲线
#let bell(cx, yb, w, h) = {
  let pts = ()
  for i in range(0, 25) {
    let t = i / 24
    let xx = cx - w / 2 + w * t
    let yy = yb - h * calc.exp(-((t - 0.5) * 4.2) * ((t - 0.5) * 4.2))
    pts.push(P(xx, yy))
  }
  pts
}

#canvas({
  draw.rect(P(0, 0), P(1000, 891), fill: white, stroke: none)

  // ============ (i) 不确定性识别 ============
  draw.content(P(100, 28), text(size: 10pt)[(i) 不确定性识别], anchor: "center")
  draw.rect(P(30, 50), P(210, 150), stroke: 1.0pt + ink)
  draw.content(P(120, 100), text(size: 9pt)[过程], anchor: "center")
  // 输入/输出分布
  draw.line(P(230, 130), P(330, 130), stroke: 1.0pt + ink)
  draw.line(..bell(280, 130, 90, 45), stroke: 1.0pt + ink)
  draw.content(P(280, 155), text(size: 8pt)[$p(theta_i)$], anchor: "center")
  draw.circle(P(280, 100), radius: 4 * u, fill: ink, stroke: none)

  // ============ (ii) 不确定性传播 ============
  draw.content(P(450, 28), text(size: 10pt)[(ii) 不确定性传播], anchor: "center")
  draw.content(P(450, 52), text(size: 8pt)[（无条件概率）], anchor: "center")
  draw.rect(P(340, 70), P(520, 170), stroke: 1.0pt + ink)
  draw.content(P(430, 105), text(size: 9pt)[过程与过程模型 $m$], anchor: "center")
  draw.content(P(430, 135), text(size: 8pt)[$x$], anchor: "center")
  // 输入箭头与 p(m) 分布
  arr(240, 110, 340, 110)
  draw.line(..bell(430, 210, 110, 45), stroke: 1.0pt + ink)
  draw.content(P(430, 232), text(size: 8pt)[$p(m)$], anchor: "center")
  draw.content(P(300, 190), text(size: 8pt)[模型参数], anchor: "center")
  // 输出 r 与 p(r)
  arr(520, 110, 610, 110)
  draw.line(..bell(690, 170, 120, 50), stroke: 1.0pt + ink)
  draw.content(P(690, 195), text(size: 8pt)[$p(r)$], anchor: "center")
  draw.content(P(690, 225), text(size: 8pt)[$r = {theta_o, g, F}$], anchor: "center")
  draw.content(P(820, 120), text(size: 8pt)[功能 $g$], anchor: "center")
  draw.content(P(820, 150), text(size: 8pt)[$F_1$ 努力], anchor: "center")
  draw.content(P(820, 180), text(size: 8pt)[$F_2$ 可用性], anchor: "center")
  draw.content(P(820, 210), text(size: 8pt)[$F_3$ 可接受性], anchor: "center")

  // ============ (iii) 稳健/多目标优化 ============
  draw.content(P(340, 300), text(size: 10pt)[(iii) 不确定性下的稳健优化], anchor: "center")
  draw.content(P(340, 325), text(size: 10pt)[和/或多目标优化], anchor: "center")
  draw.rect(P(130, 355), P(540, 440), stroke: 1.0pt + ink)
  draw.content(P(335, 378), text(size: 8.5pt)[$op("min")_x [F = {F_1, -F_2, -F_3}]$], anchor: "center")
  draw.content(P(335, 405), text(size: 8pt)[s.t. 系统的不确定功能得到满足], anchor: "center")
  draw.content(P(335, 428), text(size: 8pt)[${g in U} <= 0$], anchor: "center")
  draw.content(P(100, 390), text(size: 8pt)[设计变量，], anchor: "center")
  draw.content(P(100, 415), text(size: 8pt)[即设计与运行参数], anchor: "center")
  arr(100, 360, 130, 380)
  arr(540, 395, 600, 395)
  arr(335, 170, 335, 300)

  // ============ (iv) 敏感性分析 ============
  draw.content(P(760, 300), text(size: 10pt)[(iv) 不确定模型参数的], anchor: "center")
  draw.content(P(760, 325), text(size: 10pt)[敏感性分析（条件概率）], anchor: "center")
  // 左图 KS(mi)
  draw.line(P(590, 430), P(590, 345), stroke: 0.9pt + ink)
  draw.line(P(590, 430), P(760, 430), stroke: 0.9pt + ink)
  draw.line(P(590, 400), P(750, 360), stroke: 1.1pt + ink)
  draw.content(P(675, 452), text(size: 8pt)[$op("KS")(m_i)$], anchor: "center")
  draw.content(P(675, 472), text(size: 8pt)[敏感性 速度], anchor: "center")
  // 右图条件 CDF
  draw.line(P(800, 430), P(800, 345), stroke: 0.9pt + ink)
  draw.line(P(800, 430), P(960, 430), stroke: 0.9pt + ink)
  draw.line(P(800, 420), P(960, 360), stroke: 1.1pt + ink)
  draw.line(P(800, 400), P(960, 380), stroke: (paint: ink, thickness: 0.9pt, dash: "dashed"))
  draw.content(P(880, 452), text(size: 8pt)[$P(l <= L)$], anchor: "center")
  draw.content(P(880, 472), text(size: 8pt)[$P(l <= L | m = m_i)$], anchor: "center")
  // 说明
  draw.content(P(760, 510), text(size: 8pt)[速度 $u$], anchor: "center")

  // ============ (v) 模型自适应 ============
  draw.content(P(350, 560), text(size: 10pt)[(v) 模型自适应], anchor: "center")
  draw.rect(P(250, 585), P(470, 640), stroke: 1.0pt + ink)
  draw.content(P(360, 612), text(size: 9pt)[模型自适应更新], anchor: "center")
  // 反馈箭头
  arr(360, 640, 360, 700)
  draw.line(P(360, 700), P(830, 700), stroke: 1.0pt + ink)
  draw.line(P(830, 700), P(830, 560), stroke: 1.0pt + ink)
  draw.line(P(830, 560), P(470, 560), stroke: 1.0pt + ink)
  draw.line(P(470, 560), P(480, 554), P(480, 566), close: true, fill: ink, stroke: none)

  // 底部模型参数小示意
  draw.rect(P(30, 700), P(210, 860), stroke: 0.9pt + ink)
  draw.content(P(120, 735), text(size: 8pt)[参数集合], anchor: "center")
  draw.line(P(60, 800), P(180, 800), stroke: 0.8pt + ink)
  for i in range(5) {
    draw.line(P(70 + i * 24, 760), P(70 + i * 24, 840), stroke: 0.7pt + ink)
  }
})
