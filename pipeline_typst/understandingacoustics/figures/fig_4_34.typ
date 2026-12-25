// =====================================================================
// 图 4.34 —— 弹性矩阵最末两行的两种写法（原图为截取的矩阵底部条带）
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_34.png（796×56 px）
// 左：(0 0 0 0 0 s44)；右：(0 0 0 0 0 s66)。顶部残留上一行末尾的上标 "-44"。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 796
#let Hp = 56
#let Wc = 13
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12.5pt, lang: "en")

#let ink = luma(15)

// 大圆括号（由若干控制点平滑成弧）
#let paren(cx, dir) = {
  let pts = ((cx, 5), (cx - dir * 7, 12), (cx - dir * 9, 28), (cx - dir * 7, 44), (cx, 52))
  draw.line(..pts.map(((x, y)) => P(x, y)), stroke: 1.3pt + ink, smooth: true)
}
#let zero(x) = draw.content(P(x, 34), anchor: "center", text(size: 12.5pt)[0])

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // ---------- 左侧矩阵行：(0 0 0 0 0 s44) ----------
  paren(10, 1)
  paren(462, -1)
  for x in (31, 87, 142, 198, 253) {
    zero(x)
    // 上一行残留的短横（顶部被裁切的负号/上划线）
    draw.line(P(x - 5, 2), P(x + 3, 2), stroke: 1.0pt + ink)
  }
  draw.content(P(300, 14), anchor: "center", text(size: 8.5pt)[-44])
  draw.content(P(332, 36), anchor: "center", text(size: 12.5pt, style: "italic")[s])
  draw.content(P(354, 45), anchor: "center", text(size: 8.5pt)[44])

  // ---------- 右侧矩阵行：(0 0 0 0 0 s66) ----------
  paren(457, 1)
  paren(786, -1)
  for x in (485, 540, 596, 652, 707) {
    zero(x)
    draw.line(P(x - 5, 2), P(x + 3, 2), stroke: 1.0pt + ink)
  }
  draw.content(P(735, 14), anchor: "center", text(size: 8.5pt)[-44])
  draw.content(P(754, 36), anchor: "center", text(size: 12.5pt, style: "italic")[s])
  draw.content(P(773, 45), anchor: "center", text(size: 8.5pt)[66])
})
