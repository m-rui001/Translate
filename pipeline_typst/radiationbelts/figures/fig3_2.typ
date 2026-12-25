// =====================================================================
// 图 3.2 —— 垂直于磁场漂移的热各向异性薄饼分布（CeTZ 重绘）
// 原图：pipeline_typst/radiationbelts/figures/fig3_2.png（640×443 px）
// 横轴 v_⊥、纵轴 v_∥；扁平的同心椭圆等值线（v_⊥ 方向展宽、v_∥ 方向压扁），
// 内部颜色越深表示相空间密度越高（用阶梯蓝填充近似径向渐变）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 640
#let H = 443
#let u = 10 / W
#set page(width: 10cm, height: H * u * 1cm, margin: 0pt)

#canvas({
  bg(W, H, u)

  let cx = 320
  let cy = 238
  let rx = 215
  let ry = 142

  // 由外到内的蓝色椭圆层（近似径向渐变）
  let shades = (
    (1.00, rgb("#c9d6e8")), (0.92, rgb("#b6c8e0")), (0.82, rgb("#a0b7d8")),
    (0.70, rgb("#86a3cd")), (0.56, rgb("#6889c0")), (0.42, rgb("#44669f")),
    (0.28, rgb("#27457c")),
  )
  for (k, col) in shades {
    oval(cx, cy, rx * k, ry * k, u, fill: col, color: none, w: 0pt)
  }
  // 三条黑色等值线
  for k in (1.0, 0.66, 0.32) {
    oval(cx, cy, rx * k, ry * k, u, fill: none, color: ink, w: lw(2.0, u))
  }

  // 坐标轴
  arrow((20, cy), (cx + rx + 34, cy), u, color: ink, w: lw(2.6, u), scale: 1.0)
  arrow((cx, cy + ry + 40), (cx, 20), u, color: ink, w: lw(2.6, u), scale: 1.0)
  draw.content(P(cx + rx + 55, cy, u), anchor: "center", text(font: sfont, size: 22pt, style: "italic")[$v_⊥$])
  draw.content(P(cx + 30, 30, u), anchor: "center", text(font: sfont, size: 22pt, style: "italic")[$v_(parallel)$])
})
