// =====================================================================
// 图 31.1 —— 照护转换期间的用药过程与沟通
// 原图：fig31.1.png（615×389 px）
// 外圈表示入院 → 住院照护 → 出院 → 门诊照护的循环；
// 内圈按 1–4 顺时针展示开方、调配、给药、监测的闭环。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let PW = 615
#let PH = 389
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 8.5pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-orange = rgb("#f39200")
#let c-green = rgb("#009a4e")
#let c-grey = rgb("#9c9c9c")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 外圈大圆（灰色）：被顶部/底部色条及左右三角遮挡一部分
  draw.circle(P(307, 188), radius: 168 * u, stroke: (paint: c-grey, thickness: 1.5pt))
  // 内圈小圆（灰色）：串联 1–4 步，被白色标签框遮挡
  draw.circle(P(307, 188), radius: 102 * u, stroke: (paint: c-grey, thickness: 1.5pt))

  // 顶部：初级或门诊照护（橙色横条）
  draw.rect(P(102, 10), P(509, 48), fill: c-orange, stroke: none)
  draw.content(P(305, 29), text(fill: white, weight: "bold", size: 11.5pt)[Primary or outpatient care], anchor: "center")
  // 底部：住院医院照护（绿色横条）
  draw.rect(P(100, 328), P(508, 366), fill: c-green, stroke: none)
  draw.content(P(304, 347), text(fill: white, weight: "bold", size: 11.5pt)[Inpatient hospital care], anchor: "center")

  // 左侧入院：橙色倒三角 + 上方文字
  draw.content(P(48, 158), text(size: 10.5pt)[Admission], anchor: "center")
  draw.line(P(7, 168), P(58, 168), P(32, 196), fill: c-orange, stroke: none, close: true)
  // 右侧出院：绿色正三角 + 下方文字
  draw.line(P(567, 213), P(615, 213), P(591, 185), fill: c-green, stroke: none, close: true)
  draw.content(P(578, 240), text(size: 10.5pt)[Discharge], anchor: "center")

  // 内圈四个白底灰框标签（1 上、2 左、3 下、4 右）
  let step(x1, y1, x2, y2, label) = {
    draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: (paint: c-grey, thickness: 0.8pt))
    draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: 10.5pt)[#label], anchor: "center")
  }
  step(240, 78, 404, 114, [1. Prescribing])
  step(112, 169, 278, 205, [2. Dispensing])
  step(227, 253, 420, 290, [3. Administering])
  step(344, 169, 511, 205, [4. Monitoring])
})
