// =====================================================================
// 图 3.31 —— 细胞周期时相、周期蛋白-激酶复合物与检验点调控
// 原图：pipeline_typst/radiobiology/figures/fig_3.31.png（1246×1001 px）
// 中央环：G1（紫）、S（深紫）、G2（蓝）、M（浅蓝）；外圈标注各时相的
// CDK/Cyclin 复合物与抑制因子 p16/p21/p27、四个检验点及底部说明框。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1246
#set page(width: W * 1cm, height: 1001 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 环形扇区（内外半径之间）
#let ring-sector(cx, cy, r0, r1, a0, a1, fill) = {
  let pts = ()
  let n = calc.max(4, int((a1 - a0) / 3))
  for i in range(n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    pts.push(P(cx + r1 * calc.sin(a), cy - r1 * calc.cos(a)))
  }
  for i in range(n + 1) {
    let a = (a1 - (a1 - a0) * i / n) * 1deg
    pts.push(P(cx + r0 * calc.sin(a), cy - r0 * calc.cos(a)))
  }
  draw.line(..pts, fill: fill, stroke: none, close: true)
}
// 圆角复合物框（CDK 上框 / Cyclin 下框）
#let cdkbox(x0, y0, x1, y1, txt, border: rgb(90, 50, 120)) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.4pt + border, radius: 14pt)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: 10pt)[#txt], anchor: "center")
}
#let cycbox(x0, y0, x1, y1, txt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.2pt + rgb(120, 180, 220), radius: 14pt)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: 10pt)[#txt], anchor: "center")
}
// 抑制因子胶囊
#let pill(x0, y0, x1, y1, txt, col) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: col, stroke: none, radius: 14pt)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: 10pt, fill: white, weight: "bold")[#txt], anchor: "center")
}
// 抑制线（—|）
#let inhibit(x0, x1, y, dir: 1) = {
  draw.line(P(x0, y), P(x1, y), stroke: 1.6pt + black)
  let xe = if dir > 0 { x0 } else { x1 }
  draw.line(P(xe, y - 10), P(xe, y + 10), stroke: 1.6pt + black)
}

#context canvas({
  draw.rect(P(0, 0), P(1246, 1001), fill: white, stroke: none)

  // ---------- 中央细胞周期环 ----------
  let cx = 570
  let cy = 385
  let r1 = 195
  let r0 = 135
  ring-sector(cx, cy, r0, r1, 300, 385, rgb(160, 70, 160))   // G1（紫）
  ring-sector(cx, cy, r0, r1, 25, 130, rgb(105, 50, 130))    // S（深紫）
  ring-sector(cx, cy, r0, r1, 130, 200, rgb(35, 95, 160))    // G2（蓝）
  ring-sector(cx, cy, r0, r1, 200, 300, rgb(150, 205, 235))  // M（浅蓝）
  // 环上的时相名称
  draw.content(P(605, 225), text(size: 12pt, fill: white, weight: "bold")[G₁], anchor: "center")
  draw.content(P(728, 545), text(size: 12pt, fill: white, weight: "bold")[S], anchor: "center")
  draw.content(P(548, 600), text(size: 12pt, fill: white, weight: "bold")[G₂], anchor: "center")
  draw.content(P(390, 430), text(size: 12pt, fill: white, weight: "bold")[M], anchor: "center")
  // 环中心文字
  draw.content(P(cx, cy), text(size: 13pt)[细胞周期], anchor: "center")

  // 环外放射状小尾巴（各复合物指向环的浅色引线）
  draw.line(P(680, 95), P(650, 180), stroke: 3pt + rgb(190, 150, 200))
  draw.line(P(780, 235), P(730, 285), stroke: 3pt + rgb(190, 150, 200))
  draw.line(P(775, 520), P(745, 500), stroke: 3pt + rgb(190, 150, 200))
  draw.line(P(535, 585), P(548, 570), stroke: 3pt + rgb(120, 170, 210))
  draw.line(P(360, 420), P(400, 405), stroke: 3pt + rgb(140, 195, 230))
  draw.line(P(585, 585), P(575, 555), stroke: 3pt + rgb(60, 110, 170))
  // G0 弧线箭头
  draw.line(P(415, 200), P(455, 145), P(500, 160), stroke: 2pt + rgb(110, 70, 150))
  draw.line(P(500, 160), P(488, 155), stroke: 2pt + rgb(110, 70, 150))
  draw.line(P(500, 160), P(492, 170), stroke: 2pt + rgb(110, 70, 150))
  draw.content(P(360, 140), text(size: 10pt)[G₀ 期], anchor: "center")
  draw.content(P(360, 162), text(size: 10pt)[（静息）], anchor: "center")
  draw.line(P(370, 200), P(392, 240), P(430, 268), stroke: (paint: rgb(110, 70, 150), thickness: 1.4pt, dash: "dashed"))
  draw.line(P(430, 268), P(418, 265), stroke: 1.4pt + rgb(110, 70, 150))
  draw.line(P(430, 268), P(423, 256), stroke: 1.4pt + rgb(110, 70, 150))

  // ---------- 右上各组 CDK/Cyclin ----------
  // G1：CDK4/6 + Cyclin D ←| p16
  cdkbox(660, 18, 752, 48, [CDK4/6])
  cycbox(658, 60, 760, 90, [Cyclin D])
  pill(910, 28, 985, 62, [p16], rgb(190, 90, 100))
  inhibit(790, 900, 45, dir: -1)
  // G1/S：CDK2 + Cyclin E ←| p21
  cdkbox(910, 168, 1000, 198, [CDK2])
  cycbox(905, 212, 1010, 242, [Cyclin E])
  pill(1150, 188, 1215, 225, [p21], rgb(235, 175, 50))
  inhibit(1030, 1140, 200, dir: -1)
  // S：CDK2 + Cyclin A ←| p27
  cdkbox(910, 505, 1000, 535, [CDK2])
  cycbox(905, 550, 1010, 580, [Cyclin A])
  pill(1150, 532, 1215, 568, [p27], rgb(180, 130, 110))
  inhibit(1030, 1140, 544, dir: -1)
  // G2/M：CDK1 + Cyclin A ←| p27
  cdkbox(490, 718, 580, 748, [CDK1])
  cycbox(485, 762, 590, 792, [Cyclin A])
  pill(305, 742, 370, 778, [p27], rgb(180, 130, 110))
  inhibit(490, 385, 756, dir: 1)
  // M：CDK1 + Cyclin B ←| p21
  cdkbox(210, 435, 300, 465, [CDK1])
  cycbox(205, 478, 310, 508, [Cyclin B])
  pill(20, 455, 85, 492, [p21], rgb(235, 175, 50))
  inhibit(210, 100, 470, dir: 1)

  // ---------- 四个检验点（灰色渐变条 + 虚线指向环） ----------
  // M/G1
  draw.rect(P(145, 322), P(350, 358), fill: rgb(225, 225, 225), stroke: none, radius: 4pt)
  draw.content(P(155, 340), text(size: 10pt)[M/G₁ 检查点], anchor: "mid-west")
  draw.line(P(355, 340), P(470, 315), stroke: (paint: rgb(80, 80, 80), thickness: 1.2pt, dash: "dashed"))
  // G1/S
  draw.rect(P(900, 388), P(1125, 424), fill: rgb(225, 225, 225), stroke: none, radius: 4pt)
  draw.content(P(910, 406), text(size: 10pt)[G₁/S 检查点], anchor: "mid-west")
  draw.line(P(895, 406), P(700, 425), stroke: (paint: rgb(80, 80, 80), thickness: 1.2pt, dash: "dashed"))
  // G2/M
  draw.rect(P(205, 610), P(400, 646), fill: rgb(225, 225, 225), stroke: none, radius: 4pt)
  draw.content(P(215, 628), text(size: 10pt)[G₂/M 检查点], anchor: "mid-west")
  draw.line(P(405, 615), P(485, 545), stroke: (paint: rgb(80, 80, 80), thickness: 1.2pt, dash: "dashed"))

  // ---------- 底部说明框 ----------
  draw.rect(P(100, 835), P(1165, 995), fill: white, stroke: 1pt + rgb(100, 100, 100))
  let lines = (
    ([G₁], rgb(160, 70, 160), [：细胞体积增大，细胞内容物复制]),
    ([S], rgb(105, 50, 130), [：DNA 复制]),
    ([G₂], rgb(35, 95, 160), [：细胞进一步生长，细胞器与蛋白质合成，为细胞分裂做准备]),
    ([M], rgb(80, 150, 200), [：有丝分裂后胞质分裂（细胞分离），形成两个相同的子细胞]),
  )
  for (i, (sym, col, txt)) in lines.enumerate() {
    let y = 852 + i * 34
    draw.content(P(112, y), text(size: 9pt, fill: col, weight: "bold")[#sym], anchor: "mid-west")
    draw.content(P(132, y), text(size: 9pt)[#txt], anchor: "mid-west")
  }
})
