// 图 4.18：同形状不同材料组成的目标物体
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 399
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 三个相同形状的圆柱目标：PVC、充水、钢（示意）
  let tags = (("PVC", rgb("#d9d9d9")), ("充水", rgb("#8fb9d6")), ("钢", rgb("#8c8c8c")))
  for (k, (lab, col)) in tags.enumerate() {
    let cx = 220 + k * 350
    let cy = 190
    // 圆柱体
    box(P, cx - 90, cy - 60, cx + 90, cy + 70, fill: col, stroke: ink, sw: 1pt)
    ell(P, cx, cy - 60, 90, 24, fill: col.lighten(20%), stroke: ink, sw: 1pt)
    ell(P, cx, cy + 70, 90, 24, fill: col.darken(15%), stroke: ink, sw: 1pt)
    tx(P, cx, cy + 130, lab, size: 11pt)
    tx(P, cx, 55, "(a)", size: 9pt)
  }
  tx(P, 568, 365, "形状相同、材料组成不同", size: 9pt)
})
