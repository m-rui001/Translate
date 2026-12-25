// =====================================================================
// 图 3.30 —— 带上下活塞与波纹气囊的液压执行器原理图
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-30.png（829×738 px）
// 画面：顶部固定支承 → 上活塞（带波纹气囊）→ 活塞杆 → 下活塞（带波纹气囊）
// → 底部受力/位移 F,z；右侧液压执行器方框经管路分别连到上、下腔。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 829
#set page(width: 14cm, height: 738 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let g1 = rgb("#b8b8b8")

// 箭头线
#let arr(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: 1.0pt + ink)
  let dx = x1 - x0
  let dy = y1 - y0
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x1, y1), P(x1 - 11 * ux + 5 * uy, y1 - 11 * uy - 5 * ux),
            P(x1 - 11 * ux - 5 * uy, y1 - 11 * uy + 5 * ux),
            close: true, fill: ink, stroke: none)
}

// 波纹气囊（一条波浪线）
#let bellows(x0, x1, y0, y1, amp: 12) = {
  let pts = ()
  let n = 10
  for i in range(0, n * 2 + 1) {
    let yy = y0 + (y1 - y0) * i / (n * 2)
    let xx = if i == 0 or i == n * 2 { x0 } else if calc.rem(i, 2) == 1 { x0 -(x1 - x0) - amp } else { x0 -(x1 - x0) + amp }
    pts.push((xx, yy))
  }
  // 简化：右侧用单侧波浪
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.0pt + rgb("#888888"))
}

#canvas({
  draw.rect(P(0, 0), P(829, 738), fill: white, stroke: none)

  // 顶部固定支承
  draw.line(P(350, 15), P(430, 15), stroke: 1.4pt + ink)
  for i in range(5) {
    draw.line(P(355 + i * 16, 15), P(345 + i * 16, 2), stroke: 0.8pt + ink)
  }
  draw.line(P(380, 15), P(390, 45), P(390, 60), stroke: 1.2pt + ink)
  draw.line(P(415, 55), P(425, 45), P(420, 25), stroke: 1.0pt + ink)

  // 外筒轮廓（上宽下窄的柱壳）
  draw.line(P(250, 100), P(250, 350), P(280, 580), P(280, 610), P(490, 610),
            P(490, 580), P(510, 350), P(510, 100), stroke: 1.3pt + ink)
  // 顶部连接
  draw.line(P(300, 90), P(470, 90), stroke: 1.2pt + ink)
  draw.line(P(300, 90), P(300, 100), stroke: 1.2pt + ink)
  draw.line(P(470, 90), P(470, 100), stroke: 1.2pt + ink)

  // 上活塞
  draw.rect(P(310, 110), P(400, 190), fill: rgb("#f2f2f2"), stroke: 1.2pt + ink)
  draw.rect(P(415, 110), P(460, 190), fill: g1, stroke: 1.1pt + ink)
  draw.line(P(290, 185), P(310, 185), stroke: 1.2pt + ink)
  draw.line(P(460, 185), P(480, 185), stroke: 1.2pt + ink)
  draw.circle(P(335, 130), radius: 5 * u, fill: ink, stroke: none)
  // 上波纹气囊
  for side in (0, 1) {
    let x0 = if side == 0 { 275 } else { 480 }
    let pts = ()
    for i in range(0, 25) {
      let t = i / 24
      let yy = 110 + t * 80
      let xx = x0 + 18 * calc.sin(t * 2 * calc.pi * 2)
      pts.push((xx, yy))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.2pt + rgb("#8a8a8a"))
  }

  // 中央活塞杆
  draw.rect(P(375, 190), P(405, 500), fill: rgb("#f2f2f2"), stroke: 1.1pt + ink)
  // 虚线中心线
  for i in range(0, 22) {
    draw.line(P(390, 30 + i * 28), P(390, 45 + i * 28), stroke: (paint: ink, thickness: 0.6pt, dash: "dashed"))
  }

  // 下活塞
  draw.rect(P(310, 470), P(400, 550), fill: rgb("#f2f2f2"), stroke: 1.2pt + ink)
  draw.rect(P(415, 470), P(460, 550), fill: g1, stroke: 1.1pt + ink)
  draw.line(P(290, 480), P(310, 480), stroke: 1.2pt + ink)
  draw.line(P(460, 480), P(480, 480), stroke: 1.2pt + ink)
  draw.circle(P(335, 500), radius: 5 * u, fill: ink, stroke: none)
  // 下波纹气囊
  for side in (0, 1) {
    let x0 = if side == 0 { 275 } else { 480 }
    let pts = ()
    for i in range(0, 25) {
      let t = i / 24
      let yy = 470 + t * 80
      let xx = x0 + 18 * calc.sin(t * 2 * calc.pi * 2)
      pts.push((xx, yy))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.2pt + rgb("#8a8a8a"))
  }

  // 底部连接与受力
  draw.line(P(300, 600), P(470, 600), stroke: 1.2pt + ink)
  draw.circle(P(390, 640), radius: 14 * u, stroke: 1.2pt + ink)
  draw.line(P(390, 654), P(390, 700), stroke: 1.2pt + ink)
  arr(390, 720, 390, 670)
  draw.content(P(430, 715), text(size: 11pt)[$F, z$], anchor: "center")

  // 左侧文字与引出线
  draw.content(P(95, 220), text(size: 11pt)[上活塞], anchor: "center")
  draw.line(P(140, 215), P(335, 130), stroke: 0.9pt + ink)
  draw.content(P(95, 555), text(size: 11pt)[下活塞], anchor: "center")
  draw.line(P(140, 545), P(335, 500), stroke: 0.9pt + ink)

  // 右侧执行器方框
  draw.rect(P(605, 315), P(760, 435), stroke: 1.2pt + ink)
  draw.rect(P(660, 365), P(820, 400), stroke: 1.1pt + ink, fill: white)
  draw.line(P(640, 380), P(640, 415), stroke: 1.0pt + ink)
  draw.line(P(650, 380), P(650, 415), stroke: 1.0pt + ink)
  draw.content(P(650, 470), text(size: 10.5pt)[执行器], anchor: "center")
  // 管路：上腔到执行器
  draw.line(P(400, 90), P(605, 90), P(605, 315), stroke: 1.1pt + ink)
  draw.line(P(400, 90), P(400, 110), stroke: 1.1pt + ink)
  // 下腔到执行器
  draw.line(P(390, 610), P(750, 610), P(750, 435), stroke: 1.1pt + ink)
  // 端口三角
  draw.line(P(400, 110), P(392, 125), P(408, 125), close: true, fill: ink, stroke: none)
  draw.line(P(750, 435), P(742, 420), P(758, 420), close: true, fill: ink, stroke: none)
})
