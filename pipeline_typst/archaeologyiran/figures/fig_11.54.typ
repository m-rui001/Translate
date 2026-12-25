// =====================================================================
// 图 11.54 —— 铁器时代动物遗存组成（%NISP 与 %重量）
// 原图：figures/fig_11.54.jpg（726×382）
// 说明：分组柱状图，灰色为 %NISP（n=127），黑色为 %Weight（n=436）；
//       纵轴 0–70（%，原图用逗号小数），横轴 7 类动物。
//       坐标按原图像素量取，y 轴翻转。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 726
#let H = 382
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let gray = rgb("#999999")
#let black = rgb("#000000")
#let grid = rgb("#7f7f7f")

// 绘图区几何：y=0 位于 314.5，y=70 位于 13.5
#let x0 = 66
#let x1 = 700
#let ybase = 314.5
#let ytop = 13.5
#let yv(v) = ybase - v * (ybase - ytop) / 70

// 类别及其 %NISP / %Weight 数值
#let cats = (
  (name: ("牛属",), nisp: 10.3, wt: 23.6),
  (name: ("绵羊属",), nisp: 2.2, wt: 5.7),
  (name: ("山羊属",), nisp: 1.5, wt: 2.4),
  (name: ("山羊类",), nisp: 66.2, wt: 58.5),
  (name: ("Sus",), nisp: 8.5, wt: 6.4),
  (name: ("大", "哺乳动物"), nisp: 2.2, wt: 3.4),
  (name: ("中", "哺乳动物"), nisp: 8.5, wt: 8.5),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 网格线与纵轴 ----------------
  for k in range(0, 71, step: 10) {
    let yy = yv(k)
    draw.line(P(x0, yy), P(x1, yy), stroke: (paint: grid, thickness: 0.5pt))
    // 原图小数用逗号
    let lab = if k == 0 { "0,0" } else { str(k) + ",0" }
    draw.content(P(x0 - 6, yy), text(size: 8.6pt)[#lab], anchor: "east")
  }
  // 左侧纵轴线
  draw.line(P(x0, ytop), P(x0, ybase), stroke: (paint: grid, thickness: 0.5pt))
  // 横轴线与刻度
  draw.line(P(x0, ybase), P(x1, ybase), stroke: (paint: grid, thickness: 0.5pt))

  // ---------------- 柱与类别标签 ----------------
  // 原图柱对中心（像素）
  let centers = (110.5, 198, 286, 374, 462.5, 550, 638)
  for (i, c) in cats.enumerate() {
    let cx = centers.at(i)
    // 灰柱（%NISP）
    draw.rect(P(cx - 24.5, yv(c.nisp)), P(cx - 0.5, ybase), fill: gray, stroke: none)
    // 黑柱（%Weight）
    draw.rect(P(cx + 0.5, yv(c.wt)), P(cx + 24.5, ybase), fill: black, stroke: none)
    // 标签
    for (li, line) in c.name.enumerate() {
      draw.content(P(cx, ybase + 23 + li * 22), text(size: 9.2pt)[#line], anchor: "center")
    }
  }

  // ---------------- 图例 ----------------
  draw.rect(P(549, 42), P(559, 52), fill: gray, stroke: none)
  draw.content(P(566, 47), text(size: 9.2pt)[% 可鉴定标本数 (n=127)], anchor: "west")
  draw.rect(P(549, 72), P(559, 82), fill: black, stroke: none)
  draw.content(P(566, 77), text(size: 9.2pt)[%重量 (n=436)], anchor: "west")
})
