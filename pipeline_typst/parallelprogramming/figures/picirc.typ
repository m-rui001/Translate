// =====================================================================
// 图 1?  用阶梯函数逼近圆周（pi 计算的几何解释）
// 原图：pipeline_typst/parallelprogramming/figures/picirc.png（957×938 px）
// 四分之一圆弧（1/4 圆）被一系列水平/竖直阶梯逼近，
// 每个阶梯的横向宽度即“Precision”（精度）。
// =====================================================================
#import "../figkit.typ": *

#let W = 10
#let u = W / 957
#let H = 938 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(957, 938), fill: white, stroke: none)

  // 阶梯的水平段 (x0, x1, y)
  let steps = (
    (0, 95, 9), (95, 193, 17), (193, 290, 27), (290, 388, 50),
    (388, 485, 88), (485, 583, 136), (583, 681, 200), (681, 778, 283),
    (778, 876, 406), (876, 951, 572),
  )
  // 竖直段：从每个阶梯的顶部一直落到画布底边
  for (i, (x0, x1, y)) in steps.enumerate() {
    ln(P(x0, y), P(x0, 937), thick: 1.4pt)
    ln(P(x0, y), P(x1, y), thick: 1.4pt)
  }
  ln(P(951, 572), P(951, 937), thick: 1.4pt)

  // 光滑圆弧（四分之一圆）：从左上 (0,0) 到右下
  let arc-pts = ((0, 0), (120, 14), (240, 36), (360, 66), (480, 105), (600, 155), (720, 225), (820, 320), (900, 470), (940, 650), (957, 830))
  blob((arc-pts.map(p => P(p.at(0), p.at(1)))), thick: 1.8pt, closed: false, samples: 12)

  // Precision 标注（当前阶梯的宽度）
  tx(P(638, 72), "精度", size: 10pt)
  ln(P(590, 102), P(690, 102), thick: 2.2pt)
  ln(P(590, 90), P(590, 114), thick: 2.2pt)
  ln(P(690, 90), P(690, 114), thick: 2.2pt)
})
