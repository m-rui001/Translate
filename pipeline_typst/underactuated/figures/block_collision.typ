// =====================================================================
// 图 block_collision —— 两个刚体方块碰撞示意（手绘图近似）
// 原图：figures/block_collision.png（2354×886）
// 两个方块沿水平面运动，标注速度 v1、v2 与法向接触。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 2354
#let H = 886
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans",), size: 12pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 地面
  ln((120, 760), (2230, 760), stroke: st(ink, 5pt))
  // 左方块与右方块
  rect(430, 360, 850, 760, fill: rgb("#d9e6f5"), stroke: st(ink, 4pt))
  rect(1300, 360, 1720, 760, fill: rgb("#f5e2d9"), stroke: st(ink, 4pt))
  txt(640, 560, [$m_1$], size: 16pt)
  txt(1510, 560, [$m_2$], size: 16pt)
  // 速度箭头
  arr((500, 260), (760, 260), t: 4pt, scale: 0.6)
  txt(640, 210, [$v_1$], size: 15pt)
  arr((1780, 260), (1600, 260), t: 4pt, scale: 0.6)
  txt(1700, 210, [$v_2$], size: 15pt)
  // 接触法向示意
  ln((1080, 560), (1080, 560), stroke: st(rgb("#d62728"), 3pt))
  arr((1070, 560), (1180, 560), col: rgb("#d62728"), t: 3pt, scale: 0.5)
  txt(1120, 610, [$n$], size: 14pt, fill: rgb("#d62728"))
})
