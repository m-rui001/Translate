// =====================================================================
// rrtstar_step —— RRT* 单步扩展示意（q_start → q1 → q_near → q_new ← q_sample）
// 原图：pipeline_typst/manipulation/figures/rrtstar_step.png（310×207 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11
#let u = W / 310
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: 207 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "en")

#let dot(x, y) = draw.circle(P(x, y), radius: 4.4 * u * 1cm, fill: black, stroke: none)

#context canvas({
  draw.rect(P(0, 0), P(310, 207), fill: white, stroke: none)

  // 背景网格
  for px in (8, 70, 131, 193, 255) {
    draw.line(P(px, 0), P(px, 207), stroke: (paint: rgb("#c4c4c4"), thickness: 0.9pt))
  }
  for py in (2, 34, 97, 160) {
    draw.line(P(0, py), P(310, py), stroke: (paint: rgb("#c4c4c4"), thickness: 0.9pt))
  }

  // 树边
  let st = (228, 40)
  let q1 = (177, 80)
  let q2 = (273, 82)
  let qn = (177, 164)
  let qnew = (135, 164)
  let qsamp = (88, 164)
  draw.line(P(st.at(0), st.at(1)), P(q1.at(0), q1.at(1)), stroke: 1.6pt)
  draw.line(P(st.at(0), st.at(1)), P(q2.at(0), q2.at(1)), stroke: 1.6pt)
  draw.line(P(q1.at(0), q1.at(1)), P(qn.at(0), qn.at(1)), stroke: 1.6pt)
  // q_near → q_new：点划线
  draw.line(P(qn.at(0), qn.at(1)), P(qnew.at(0), qnew.at(1)), stroke: (paint: black, thickness: 1.2pt, dash: "dash-dotted"))
  // q_new ← q_sample：灰色点划线
  draw.line(P(qnew.at(0), qnew.at(1)), P(qsamp.at(0), qsamp.at(1)), stroke: (paint: rgb("#666666"), thickness: 1.2pt, dash: "dash-dotted"))

  // 节点
  for pt in (st, q1, q2, qn, qnew, qsamp) { dot(pt.at(0), pt.at(1)) }

  // 标注
  draw.content(P(228, 15), $q_"start"$, anchor: "center")
  draw.content(P(159, 66), $q_1$, anchor: "center")
  draw.content(P(287, 62), $q_2$, anchor: "center")
  draw.content(P(40, 185), $q_"sample"$, anchor: "center")
  draw.content(P(128, 185), $q_"new"$, anchor: "center")
  draw.content(P(202, 185), $q_"near"$, anchor: "center")
})
