// =====================================================================
// 图 5.6 —— σS-σD 竞争的复杂调控
// 原图：pipeline_typst/bacterialgenomes/figures/fig5.6.png（1280×720）
// (A) Rsd 与 6S RNA 参与 σS–σD 竞争的反应网络示意（灰色底块为调控模块）；
// (B) 去除 Rsd 及无 Rsd 时升高 6S RNA 的计算转录速率；
// (C) 去除 6S RNA 及无 6S RNA 时 Rsd/核心 RNAP 降低、σS 升高所产生的效应。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1280
#set page(width: W * 1cm, height: 720 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 细箭头
#let arr(a, b) = {
  draw.line(P(..a), P(..b), stroke: 0.8pt)
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  let bx = b.at(0) - ux * 7
  let by = b.at(1) - uy * 7
  draw.line(P(bx - uy * 3.2, by + ux * 3.2), P(..b), P(bx + uy * 3.2, by - ux * 3.2), stroke: 0.8pt)
}

#let bar-chart(x0, y0, title, groups, bars-black, bars-gray, cat-labels) = {
  // y 0..2.0 → y0..y0-330
  let yv(v) = y0 - v / 2.0 * 150
  draw.line(P(x0, y0), P(x0, y0 - 150), stroke: 0.8pt)
  draw.line(P(x0, y0), P(x0 + 430, y0), stroke: 0.8pt)
  for v in (0, 0.5, 1.0, 1.5, 2.0) {
    draw.line(P(x0, yv(v)), P(x0 - 6, yv(v)), stroke: 0.7pt)
    draw.content(P(x0 - 10, yv(v)), text(size: 6.1pt)[#v], anchor: "east")
  }
  // 参考虚线 1.0 与 1.12
  draw.line(P(x0, yv(1.0)), P(x0 + 430, yv(1.0)), stroke: (paint: black, thickness: 0.7pt, dash: "dashed"))
  draw.line(P(x0, yv(1.12)), P(x0 + 430, yv(1.12)), stroke: (paint: rgb("#999999"), thickness: 0.7pt, dash: "dashed"))
  draw.content(P(x0 - 40, y0 - 80), text(size: 7.2pt, rotate(-90deg, reflow: true)[转录速率]), anchor: "center")
  // 图例
  draw.rect(P(x0 + 40, y0 - 190), P(x0 + 54, y0 - 179), fill: rgb("#111111"), stroke: none)
  draw.content(P(x0 + 60, y0 - 185), text(size: 7.2pt)[Eσ#super[70]], anchor: "west")
  draw.rect(P(x0 + 40, y0 - 212), P(x0 + 54, y0 - 201), fill: rgb("#a8a8a8"), stroke: none)
  draw.content(P(x0 + 60, y0 - 207), text(size: 7.2pt)[Eσ#super[38]], anchor: "west")
  draw.content(P(x0 + 240, y0 - 207), text(size: 7.9pt)[#title], anchor: "center")
  // 柱
  for i in range(groups.len()) {
    let cx = x0 + 75 + i * 130
    let vb = bars-black.at(i)
    let vg = bars-gray.at(i)
    draw.rect(P(cx - 26, yv(vb)), P(cx - 2, y0), fill: rgb("#111111"), stroke: none)
    draw.rect(P(cx + 2, yv(vg)), P(cx + 26, y0), fill: rgb("#a8a8a8"), stroke: 0.5pt + rgb("#333333"))
    // 两行或三行类别标签
    let lab = cat-labels.at(i)
    let lines = lab.split("\n")
    for j in range(lines.len()) {
      draw.content(P(cx, y0 + 16 + j * 13), text(size: 6.1pt)[#(lines.at(j))], anchor: "center")
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1280, 720), fill: white, stroke: none)
  // ================= (A) 网络示意 =================
  draw.content(P(18, 120), text(size: 8.6pt)[A], anchor: "north-west")
  // 外框
  draw.rect(P(20, 150), P(745, 620), stroke: 0.9pt, fill: none)
  // 三个灰色模块底块
  draw.rect(P(192, 152), P(320, 448), fill: rgb("#d9d9d9"), stroke: none)
  draw.rect(P(445, 152), P(565, 300), fill: rgb("#d9d9d9"), stroke: none)
  draw.rect(P(535, 305), P(678, 478), fill: rgb("#d9d9d9"), stroke: none)

  // 顶部反馈连线（外框内侧）
  draw.line(P(340, 150), P(340, 192), stroke: 0.8pt)
  draw.line(P(340, 192), P(78, 192), P(78, 500), stroke: 0.8pt)
  draw.line(P(480, 150), P(480, 192), stroke: 0.8pt)
  draw.line(P(480, 192), P(706, 192), P(706, 500), stroke: 0.8pt)

  // 节点文字
  draw.content(P(255, 188), text(size: 7.9pt)[Rsd], anchor: "center")
  draw.content(P(385, 212), text(size: 7.9pt)[σ#super[70]], anchor: "center")
  draw.content(P(505, 212), text(size: 7.9pt, weight: "bold")[E], anchor: "center")
  draw.content(P(620, 212), text(size: 7.9pt)[σ#super[38]], anchor: "center")
  draw.content(P(390, 237), text(size: 7.9pt)[+], anchor: "center")
  draw.content(P(600, 237), text(size: 7.9pt)[+], anchor: "center")
  draw.content(P(215, 276), text(size: 7.9pt)[Rsd-σ#super[70]], anchor: "center")
  draw.content(P(340, 300), text(size: 7.9pt)[Eσ#super[70]], anchor: "center")
  draw.content(P(500, 280), text(size: 7.9pt)[E], anchor: "center")
  draw.content(P(500, 302), text(size: 6.1pt)[+], anchor: "center")
  draw.content(P(500, 322), text(size: 7.9pt)[DNA], anchor: "center")
  draw.content(P(500, 356), text(size: 7.9pt)[EDNA], anchor: "center")
  draw.content(P(585, 356), text(size: 7.9pt)[Eσ#super[38]], anchor: "center")
  draw.content(P(300, 380), text(size: 7.9pt)[6SRNA], anchor: "center")
  draw.content(P(390, 380), text(size: 7.9pt)[+], anchor: "center")
  draw.content(P(465, 380), text(size: 7.9pt)[DNA], anchor: "center")
  draw.content(P(585, 380), text(size: 7.9pt)[DNA], anchor: "center")
  draw.content(P(240, 430), text(size: 7.9pt)[6SRNA-Eσ#super[70]], anchor: "center")
  draw.content(P(430, 440), text(size: 7.9pt)[Eσ#super[70]DNA], anchor: "center")
  draw.content(P(592, 456), text(size: 7.9pt)[Eσ#super[38]DNA], anchor: "center")
  draw.content(P(120, 390), text(size: 7.9pt)[P#sub[70]], anchor: "center")
  draw.content(P(680, 390), text(size: 7.9pt)[P#sub[38]], anchor: "center")
  draw.content(P(140, 478), text(size: 7.9pt)[Eσ#super[70]],
    anchor: "center")
  draw.content(P(140, 502), text(size: 7.9pt)[Eσ#super[70]P#sub[70]], anchor: "center")
  draw.content(P(165, 558), text(size: 7.9pt)[E#super[e70]], anchor: "center")
  draw.content(P(165, 592), text(size: 7.9pt)[e], anchor: "center")
  draw.content(P(165, 630), text(size: 7.9pt)[mRNA#sub[70]], anchor: "center")
  draw.content(P(700, 500), text(size: 7.9pt)[Eσ#super[38]P#sub[38]], anchor: "center")
  draw.content(P(700, 558), text(size: 7.9pt)[E#super[e38]], anchor: "center")
  draw.content(P(700, 592), text(size: 7.9pt)[e], anchor: "center")
  draw.content(P(700, 630), text(size: 7.9pt)[mRNA#sub[38]], anchor: "center")

  // 反应箭头（近似原图连接）
  arr((255, 200), (315, 275))       // Rsd → Rsd-σ70
  arr((400, 222), (350, 288))       // σ70 → Eσ70
  arr((515, 222), (570, 345))       // E → Eσ38
  arr((215, 288), (285, 360))       // Rsd-σ70 → 6SRNA-Eσ70
  arr((330, 302), (445, 345))       // Eσ70 → Eσ70DNA
  arr((600, 366), (500, 400))       // Eσ38 → Eσ38DNA
  arr((570, 260), (560, 345))
  arr((305, 390), (300, 420))
  arr((120, 400), (120, 460))
  arr((160, 490), (160, 545))
  arr((165, 570), (165, 578))
  arr((650, 400), (660, 460))
  arr((695, 512), (700, 545))
  arr((700, 570), (700, 578))

  // ================= (B) 柱状图 =================
  draw.content(P(760, 120), text(size: 8.6pt)[B], anchor: "north-west")
  bar-chart(815, 495, "", ("野生型", "Rsd = 0", "Rsd 敲除\n↑6S RNA"),
    (1.0, 1.45, 0.9), (1.15, 0.1, 0.05),
    ("野生型", "Rsd = 0", "Rsd 敲除\n↑6S RNA"))

  // ================= (C) 柱状图 =================
  draw.content(P(760, 595), text(size: 8.6pt)[C], anchor: "north-west")
  bar-chart(815, 685, "", ("野生型", "6S RNA = 0", "6S RNA\nknockout"),
    (1.0, 1.75, 1.38), (1.15, 1.35, 0.22),
    ("野生型", "6S RNA = 0", "6S RNA 敲除\n↓Rsd↓E↑σ38"))
})
