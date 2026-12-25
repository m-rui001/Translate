// =====================================================================
// 图 8.9 —— 中期染色体的端粒与着丝粒（电镜图示意）
// 原图：figures/fig_8.9.jpeg（524×305）
// 原图为模糊 X 形染色体显微照片，本重绘用多层灰阶椭圆叠加示意，
// 保留 telomeres / centromere 标注与引线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 524
#let H = 305
#let k = kit(W, H, wcm: 11.0)
#let (P, ellipse, ln, txt, u) = (k.P, k.ellipse, k.ln, k.txt, k.u)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 2.14pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 灰阶模糊的 X 形染色体：沿两条臂叠加半透明感灰阶椭圆
  // 左臂（左上→右下）
  for i in range(24) {
    let t = i / 23
    let x = 175 + t * 120 + 6 * calc.sin(i * 1.7)
    let y = 90 + t * 120 + 5 * calc.cos(i * 1.3)
    let g = 95 + calc.rem(i * 7, 60)
    ellipse(x, y, 26 - t * 4, 22 - t * 4, fill: rgb(g, g, g))
  }
  // 右臂（右上→左下），与左臂在着丝粒处交叉
  for i in range(24) {
    let t = i / 23
    let x = 345 - t * 120 + 6 * calc.sin(i * 1.9)
    let y = 95 + t * 125 + 5 * calc.cos(i * 1.4)
    let g = 100 + calc.rem(i * 9 + 20, 55)
    ellipse(x, y, 24 - t * 3, 22 - t * 4, fill: rgb(g, g, g))
  }
  // 中心高亮与暗部
  ellipse(265, 150, 30, 26, fill: rgb("#7a7a7a"))
  ellipse(235, 125, 22, 18, fill: rgb("#a8a8a8"))
  ellipse(300, 170, 24, 20, fill: rgb("#b0b0b0"))

  // 标注
  txt(55, 58, [端粒], size: 6.14pt, weight: "bold", anchor: "west")
  ln((100, 75), (172, 105), stroke: st(ink, 2.2pt))
  ln((105, 80), (182, 118), stroke: st(ink, 2.2pt))
  txt(420, 255, [着丝粒], size: 6.14pt, weight: "bold", anchor: "east")
  ln((325, 190), (265, 150), stroke: st(ink, 2.2pt))
})
