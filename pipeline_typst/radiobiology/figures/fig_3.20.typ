// =====================================================================
// 图 3.20 —— 细胞周期各时相中 Cyclin 与 MPF 的相对浓度变化
// 原图：pipeline_typst/radiobiology/figures/fig_3.20.png（617×470 px）
// 黄色折线：Cyclin 浓度（G1 期低，S/G2 期线性上升，M 期峰值后骤降）；
// 紫色钟形曲线：MPF 活性（峰值位于 M 期，成分为 p34cdc2/cyclin B）。
// 虚线框标出 S 期阈值与 M 期阈值。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let u = W / 617
#set page(width: W * 1cm, height: 470 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-blue = rgb(31, 100, 165)
#let c-purple = rgb(130, 95, 150)
#let c-fill = rgb(238, 228, 242)
#let c-yellow = rgb(200, 180, 50)

// 紫色虚线圆角框
#let dashbox(x0, y0, x1, y1, txt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: c-purple, thickness: 1.2pt, dash: "dashed"), radius: 6pt)
  draw.content(P((x0 + x1) / 2, y0 + 16), text(size: 8pt)[#txt], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(617, 470), fill: white, stroke: none)

  // ---------- 左侧竖条“Cyclin and MPF expression during cell cycle phase” ----------
  draw.rect(P(10, 8), P(35, 460), fill: c-blue, stroke: none, radius: 3pt)
  draw.content(P(22, 234), rotate(-90deg, reflow: true, text(size: 8pt, fill: white)[细胞周期各时相 Cyclin 与 MPF 的表达]), anchor: "center")
  draw.content(P(38, 240), rotate(-90deg, reflow: true, text(size: 7pt, fill: c-blue)[（相对浓度）]), anchor: "center")

  // ---------- 顶部 MPF 说明 ----------
  draw.content(P(430, 25), text(size: 8pt, fill: c-purple)[成熟/促有丝分裂因子（MPF）活性], anchor: "center")
  draw.circle(P(328, 46), radius: 4 * u, fill: c-purple, stroke: none)
  draw.content(P(340, 46), text(size: 8pt, fill: c-purple)[p34cdc2/cyclin B 复合物], anchor: "mid-west")

  // ---------- MPF 活性钟形曲线（紫边 + 淡紫填充） ----------
  // 左基线从 (385,405) 升至峰顶 (450,60)，再降至右侧 (520,405)
  let curve = ()
  let top = ((385, 405), (400, 380), (408, 310), (415, 215), (425, 130), (438, 78), (450, 60),
    (462, 78), (475, 130), (490, 250), (505, 350), (520, 405))
  for p in top { curve.push(P(p.at(0), p.at(1))) }
  let fillpts = ((385, 405),) + top + ((520, 405),)
  let fillpath = fillpts.map(p => P(p.at(0), p.at(1)))
  draw.line(..fillpath, fill: c-fill, stroke: none, close: true)
  draw.line(..curve, stroke: 1.5pt + c-purple)

  // ---------- Cyclin 浓度折线（黄色） ----------
  draw.line(P(75, 388), P(165, 388), P(425, 205), P(475, 415), stroke: 2pt + c-yellow)
  // 沿线旋转的 “Cyclin concentration”
  draw.content(P(300, 305), rotate(-37deg, reflow: true, text(size: 8pt, fill: c-yellow)[Cyclin 浓度]), anchor: "center")

  // ---------- 阈值虚线框与箭头 ----------
  dashbox(55, 320, 170, 382, [S 期])
  draw.content(P(112, 366), text(size: 8pt)[阈值], anchor: "center")
  draw.line(P(175, 352), P(212, 352), stroke: 1.2pt + c-purple)
  draw.line(P(212, 352), P(200, 346), stroke: 1.2pt + c-purple)
  draw.line(P(212, 352), P(200, 358), stroke: 1.2pt + c-purple)

  dashbox(255, 195, 370, 245, [M 期])
  draw.content(P(312, 229), text(size: 8pt)[阈值], anchor: "center")
  draw.line(P(375, 218), P(422, 218), stroke: 1.2pt + c-purple)
  draw.line(P(422, 218), P(410, 212), stroke: 1.2pt + c-purple)
  draw.line(P(422, 218), P(410, 224), stroke: 1.2pt + c-purple)

  // ---------- 横轴时相标签与底部蓝条 ----------
  draw.content(P(98, 405), text(size: 8pt, fill: c-purple)[G₁], anchor: "center")
  draw.content(P(200, 405), text(size: 8pt, fill: c-purple)[S], anchor: "center")
  draw.content(P(305, 405), text(size: 8pt, fill: c-purple)[G₂], anchor: "center")
  draw.content(P(435, 405), text(size: 8pt, fill: c-purple)[M], anchor: "center")

  draw.rect(P(70, 430), P(555, 458), fill: c-blue, stroke: none, radius: 5pt)
  draw.content(P(310, 444), text(size: 9pt, fill: white)[细胞周期时相], anchor: "center")
})
