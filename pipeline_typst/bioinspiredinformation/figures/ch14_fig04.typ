// =====================================================================
//  图 ch14_fig04 —— 视觉运动适应/空间分辨率示意：数字 "60" 的三种呈现
//  (a) 清晰红色圆环标志；(b) 灰阶模糊（运动/离焦）；(c) 黑像素块圆环+像素化数字
//  原图：figures/ch14_fig04.png（685×232）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray

#let kit = kit(685, 232, wcm: 14.0)
#let (P, rect, circle, txt, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.u)
#set page(width: 14.0cm, height: 232 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(685, 232), fill: white, stroke: none)

  // ---------- (a) 清晰红环 + 黑色 "60" ----------
  txt(14, 24, [(a)], size: 13pt)
  circle(144, 132, 96, fill: rgb("#e02020"), stroke: none)
  circle(144, 132, 72, fill: white, stroke: none)
  txt(144, 134, [60], size: 62pt, weight: "bold")

  // ---------- (b) 灰阶模糊 ----------
  txt(248, 24, [(b)], size: 13pt)
  circle(392, 132, 96, fill: rgb("#a8a8a8"), stroke: none)
  circle(392, 132, 88, fill: rgb("#d0d0d0"), stroke: none)
  circle(392, 132, 78, fill: rgb("#b8b8b8"), stroke: none)
  circle(392, 132, 68, fill: rgb("#e8e8e8"), stroke: none)
  for (dx, dy) in ((-3, 0), (0, -2), (3, 0), (0, 2)) {
    txt(392 + dx, 134 + dy, [60], size: 58pt, weight: "bold", fill: rgb("#555555"))
  }
  txt(392, 134, [60], size: 58pt, weight: "bold", fill: rgb("#333333"))

  // ---------- (c) 像素化 ----------
  txt(490, 24, [(c)], size: 13pt)
  let cx = 618
  let cy = 132
  // 用粗方块拼出像素圆环
  for gy in range(-12, 13) {
    for gx in range(-12, 13) {
      let dx = gx * 8
      let dy = gy * 8
      let d = calc.sqrt(dx * dx + dy * dy)
      if d < 88 and d > 68 and calc.rem(gx + gy, 2) == 0 {
        rect(cx + dx - 4, cy + dy - 4, cx + dx + 4, cy + dy + 4, fill: rgb("#151515"), stroke: none)
      }
    }
  }
  // 像素化数字：用大方块文字 + 白色细网格线模拟像素边缘
  txt(cx, cy + 2, [60], size: 56pt, weight: "bold", fill: rgb("#151515"))
  for k in range(-5, 6) {
    draw.line(P(cx + k * 10, cy - 36), P(cx + k * 10, cy + 36), stroke: st(white, 1.0pt))
    draw.line(P(cx - 44, cy + k * 10), P(cx + 44, cy + k * 10), stroke: st(white, 1.0pt))
  }
})