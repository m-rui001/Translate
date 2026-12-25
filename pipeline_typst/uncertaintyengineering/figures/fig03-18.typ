// =====================================================================
// 图 3.18 —— 功能分离与功能集成对 CAE 模型的影响
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-18.png（1006×895 px）
// 画面：(a) 功能分离：底面 内燃机/电机/燃料电池，左面“排除、微扰/不变性”
//   与“5 个 设计参数”，顶面“5 个 功能参数”，公式 (i)(ii) 与“局限性”；
//   (b) 功能集成：柱状图比较内燃机、电机、燃料电池在 力、重量、体积
//   三类指标上的取值，图例 force-gray、Weight-gray、Volume-white，
//   右侧公式 ΔF_i = ΔF_i(Δx_i, Δx_j) 与“模型 %”。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 1006
#set page(width: 14cm, height: 895 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

// 三维面
#let face(pts, fill: white) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: 1.1pt + ink)
}

#canvas({
  draw.rect(P(0, 0), P(1006, 895), fill: white, stroke: none)

  // ================= (a) 功能分离 =================
  face(((140, 480), (420, 480), (330, 390), (50, 390)), fill: rgb("#f0f0f0"))
  face(((50, 180), (330, 180), (420, 270), (140, 270)), fill: rgb("#e4e4e4"))
  face(((50, 180), (140, 270), (140, 480), (50, 390)), fill: rgb("#fafafa"))
  draw.content(P(235, 435), text(size: 9pt)[内燃机], anchor: "center")
  draw.content(P(150, 510), text(size: 9pt)[电机], anchor: "center")
  draw.content(P(350, 510), text(size: 9pt)[燃料电池], anchor: "center")
  draw.content(P(190, 220), text(size: 9pt)[5 个 功能参数], anchor: "center")
  draw.content(P(92, 320), text(size: 9pt, rotate(-90deg, reflow: true)[5 个 设计参数]), anchor: "center")
  draw.content(P(70, 140), text(size: 9pt)[排除、微扰], anchor: "center")
  draw.content(P(70, 168), text(size: 9pt)[/不变性], anchor: "center")

  draw.content(P(200, 50), text(size: 9pt)[$F = F_i(x)$], anchor: "center")
  draw.content(P(200, 85), text(size: 9pt)[$x = x_i$,  $x_j = 0$], anchor: "center")
  draw.content(P(720, 50), text(size: 9pt)[(i) $F = F_i(x_i)$], anchor: "center")
  draw.content(P(720, 85), text(size: 9pt)[(ii) $Delta F_i = Delta F_i(Delta x_i)$], anchor: "center")
  draw.content(P(760, 140), text(size: 9pt)[局部性], anchor: "center")
  draw.content(P(760, 175), text(size: 9pt)[$Delta F = sum_i (partial F_i \/ partial x_i) Delta x_i$], anchor: "center")
  draw.content(P(760, 215), text(size: 9pt)[+ 二阶项], anchor: "center")
  draw.content(P(760, 275), text(size: 9pt)[局限性], anchor: "center")
  draw.line(P(720, 295), P(820, 295), stroke: 0.9pt + ink)
  draw.content(P(770, 330), text(size: 8.5pt)[$Delta x_i = 0$ 时], anchor: "center")
  draw.content(P(770, 360), text(size: 8.5pt)[$Delta F != 0$ 的可能性], anchor: "center")
  draw.content(P(230, 575), text(size: 11pt)[(a)], anchor: "center")

  // ================= (b) 功能集成 =================
  draw.content(P(200, 610), text(size: 9pt)[(b) 功能集成], anchor: "center")
  // 图例
  draw.rect(P(70, 640), P(100, 655), fill: white, stroke: 0.8pt + ink)
  draw.content(P(150, 647), text(size: 7pt)[力（灰）], anchor: "center")
  draw.rect(P(260, 640), P(290, 655), fill: rgb("#888888"), stroke: 0.8pt + ink)
  draw.content(P(340, 647), text(size: 7pt)[重量（灰）], anchor: "center")
  draw.rect(P(450, 640), P(480, 655), fill: white, stroke: 0.8pt + ink)
  draw.content(P(530, 647), text(size: 7pt)[体积（白）], anchor: "center")

  // 坐标轴
  draw.line(P(80, 850), P(600, 850), stroke: 1.0pt + ink)
  draw.line(P(80, 700), P(80, 850), stroke: 1.0pt + ink)
  // 三组柱
  let groups = (
    (140, "内燃机", 30, 75, 80),
    (320, "电机", 30, 60, 50),
    (500, "燃料电池", 70, 120, 10),
  )
  for (gx, nm, f, w, v) in groups {
    draw.rect(P(gx, 850 - f * 1.0), P(gx + 26, 850), fill: white, stroke: 0.8pt + ink)
    draw.rect(P(gx + 32, 850 - w * 1.0), P(gx + 58, 850), fill: rgb("#888888"), stroke: 0.8pt + ink)
    draw.rect(P(gx + 64, 850 - v * 1.0), P(gx + 90, 850), fill: white, stroke: 0.8pt + ink)
    draw.content(P(gx + 45, 870), text(size: 8pt)[#nm], anchor: "center")
  }
  // 数值标注
  draw.content(P(153, 800), text(size: 8pt)[30], anchor: "center")
  draw.content(P(333, 800), text(size: 8pt)[30], anchor: "center")
  draw.content(P(513, 760), text(size: 8pt)[70], anchor: "center")
  draw.content(P(210, 755), text(size: 8pt)[75], anchor: "center")
  draw.content(P(390, 770), text(size: 8pt)[60], anchor: "center")
  draw.content(P(575, 710), text(size: 8pt)[120], anchor: "center")
  draw.content(P(245, 750), text(size: 8pt)[80], anchor: "center")
  draw.content(P(425, 780), text(size: 8pt)[50], anchor: "center")
  draw.content(P(605, 820), text(size: 8pt)[10], anchor: "center")
  draw.content(P(45, 770), text(size: 8pt, rotate(-90deg, reflow: true)[指标]), anchor: "center")

  // 右侧公式
  draw.content(P(780, 650), text(size: 9pt)[$Delta F_i = Delta F_i(Delta x_i, Delta x_j)$], anchor: "center")
  draw.content(P(780, 700), text(size: 9pt)[$Delta x_i = (partial x_i \/ partial F_j) Delta F_j$], anchor: "center")
  draw.content(P(780, 780), text(size: 8.5pt)[模型], anchor: "center")
  draw.content(P(780, 810), text(size: 8.5pt)[$%$], anchor: "center")
  draw.content(P(640, 865), text(size: 11pt)[(b)], anchor: "center")
})
