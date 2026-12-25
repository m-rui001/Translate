// ============================================================
//  图：全视野（FoN_OER_23-1_Full-Visual-Field，1281x~601）
//  上方：双眼共同覆盖的全视野（两个重叠椭圆）；下方：左右眼，
//  视网膜位于眼球后部（粗黑弧）；连线示视野与视网膜的对应投影。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 601 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 单个视野椭圆
#let field(cx, cy) = {
  draw.circle(P(cx, cy), radius: (300 * u, 110 * u), fill: white, stroke: 2.4pt + black)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 601), fill: white, stroke: none)

  // 全视野：两个重叠椭圆（左眼/右眼各一，合并边界加粗）
  draw.circle(P(500, 170), radius: (300 * u, 110 * u), fill: white, stroke: 1.4pt + black)
  draw.circle(P(720, 170), radius: (300 * u, 110 * u), fill: white, stroke: 1.4pt + black)
  // 外包络粗线（大椭圆）
  draw.circle(P(610, 170), radius: (420 * u, 112 * u), fill: none, stroke: 2.6pt + black)
  T(P(610, 40), [全视野], size: 12pt)

  // 眼睛（左右各一，圆形）
  let eyes = ((430, 460), (760, 460))
  for (ex, ey) in eyes {
    draw.circle(P(ex, ey), radius: 68 * u, fill: white, stroke: 1.8pt + black)
    // 视网膜：眼球后半（下方）粗黑弧
    draw.arc(P(ex, ey), start: 190deg, stop: 350deg, radius: 68 * u, stroke: 13pt + black)
  }
  T(P(300, 445), [左眼], size: 12pt, anchor: "end")
  T(P(890, 445), [右眼], size: 12pt, anchor: "start")
  T(P(610, 560), [视网膜], size: 12pt)

  // 投影连线（视野 → 视网膜）
  draw.line(P(380, 215), P(410, 430), stroke: 1.4pt + black)
  draw.line(P(840, 215), P(780, 430), stroke: 1.4pt + black)
  draw.line(P(520, 215), P(735, 420), stroke: 1.4pt + black)
  draw.line(P(700, 215), P(455, 420), stroke: 1.4pt + black)
})
