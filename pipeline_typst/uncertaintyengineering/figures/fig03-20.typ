// =====================================================================
// 图 3.20 —— 真实系统、模块在环与模型之间的层级与接口
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-20.png（958×711 px）
// 画面：顶部为“真实 / 模块在环 / 模型”三列；左侧纵向为“模块 / 系统”；
// 内部由 R、I、V、V2、V3、V1、R、R1、R2、R3 等方块组成网络，
// 标有“主动接口”以及纵向箭头 (i)、(ii)。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 958
#set page(width: 14cm, height: 711 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let bg = rgb("#c9c9c9")

// 方块（填充灰 + 居中文字）
#let blk(x, y, w, h, t, fill: white) = {
  draw.rect(P(x, y), P(x + w, y + h), fill: fill, stroke: 1.1pt + ink)
  draw.content(P(x + w / 2, y + h / 2), text(size: 10pt, style: "italic")[#t], anchor: "center")
}

// 箭头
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

#canvas({
  draw.rect(P(0, 0), P(958, 711), fill: white, stroke: none)

  // 顶部列标题
  draw.content(P(235, 45), text(size: 11pt)[真实], anchor: "center")
  draw.content(P(475, 45), text(size: 11pt)[模块在环], anchor: "center")
  draw.content(P(760, 45), text(size: 11pt)[模型], anchor: "center")
  // 左侧行标题
  draw.content(P(40, 230), text(size: 11pt, rotate(-90deg, reflow: true)[模块]), anchor: "center")
  draw.content(P(40, 520), text(size: 11pt, rotate(-90deg, reflow: true)[系统]), anchor: "center")

  // 网络块
  blk(180, 80, 110, 60, "R", fill: bg)
  blk(180, 170, 110, 60, "I", fill: bg)
  blk(180, 260, 110, 60, "V", fill: bg)
  blk(180, 370, 110, 60, "V", fill: bg)
  blk(180, 470, 110, 60, "V", fill: bg)
  blk(180, 580, 110, 60, "R", fill: bg)

  blk(430, 170, 110, 60, "V2", fill: bg)
  blk(430, 300, 110, 60, "V3", fill: bg)
  blk(430, 470, 110, 60, "V1", fill: bg)
  blk(430, 580, 110, 60, "R", fill: bg)

  blk(700, 110, 100, 60, "R1", fill: bg)
  blk(700, 220, 100, 60, "R2", fill: bg)
  blk(700, 340, 100, 60, "R3", fill: bg)
  blk(700, 500, 100, 60, "R1", fill: bg)
  blk(700, 610, 100, 60, "R2", fill: bg)

  // 块间连线
  draw.line(P(290, 110), P(350, 110), P(350, 200), P(430, 200), stroke: 1.0pt + ink)
  draw.line(P(290, 200), P(430, 200), stroke: 1.0pt + ink)
  draw.line(P(290, 290), P(430, 330), stroke: 1.0pt + ink)
  draw.line(P(290, 400), P(430, 500), stroke: 1.0pt + ink)
  draw.line(P(290, 500), P(430, 500), stroke: 1.0pt + ink)
  draw.line(P(290, 610), P(430, 610), stroke: 1.0pt + ink)
  draw.line(P(540, 200), P(620, 140), P(700, 140), stroke: 1.0pt + ink)
  draw.line(P(540, 330), P(620, 250), P(700, 250), stroke: 1.0pt + ink)
  draw.line(P(540, 500), P(620, 370), P(700, 370), stroke: 1.0pt + ink)
  draw.line(P(540, 610), P(620, 530), P(700, 530), stroke: 1.0pt + ink)
  draw.line(P(750, 170), P(750, 220), stroke: 1.0pt + ink)
  draw.line(P(750, 280), P(750, 340), stroke: 1.0pt + ink)
  draw.line(P(750, 560), P(750, 610), stroke: 1.0pt + ink)

  // 主动接口标注
  draw.content(P(560, 90), text(size: 9.5pt)[主动接口], anchor: "center")
  draw.line(P(500, 100), P(560, 120), stroke: 0.8pt + ink)

  // 纵向箭头 (i) (ii)
  arr(360, 90, 360, 620)
  draw.content(P(380, 80), text(size: 9.5pt)[(i)], anchor: "center")
  arr(610, 620, 610, 90)
  draw.content(P(632, 630), text(size: 9.5pt)[(ii)], anchor: "center")
  draw.content(P(850, 400), text(size: 10pt)[方法], anchor: "center")
})
