// =====================================================================
// 图 7.47 —— 未熔合检测（BATCH 1 – Ti6Al4V）
// 原图：figures/fig7.47.jpg（643×418）
// 结构：左：半透明圆柱试样 + 体积色标 + 热图；右：CT 横截面圆盘，
//       右侧内壁处缺陷以红圈标出；右下角小圆柱定位示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 643
#let H = 418
#let kit = kit(W, H, wcm: 12.5)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 12.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(340, 400, [BATCH 1 – Ti6Al4V], size: 22pt, fill: black)

  // ---- 左侧：圆柱试样 ----
  // 圆柱体
  draw.rect(P(148, 70), P(212, 330), fill: rgb("#e8e8e8"), stroke: 0.5pt + rgb("#b0b0b0"))
  ell(180, 70, 32, 12, fill: rgb("#f4f4f4"), stroke: 0.5pt + rgb("#b0b0b0"))
  ell(180, 330, 32, 12, fill: rgb("#dedede"), stroke: 0.5pt + rgb("#b0b0b0"))
  // 内部缺陷热点（小彩色点）
  ell(180, 198, 8, 4, fill: rgb("#7a9a2a"), stroke: none)
  ell(185, 198, 3, 2, fill: rgb("#c8c832"), stroke: none)
  ell(172, 196, 3, 2, fill: rgb("#3a8ac8"), stroke: none)

  // 左：色标条
  let ctop = 40
  let cbot = 300
  for k in range(0, 40) {
    let t = k / 39
    let col = if t < 0.5 { rgb("#5a9a3a") } else if t < 0.75 { rgb("#3a8ac8") } else { rgb("#b03a3a") }
    let col2 = if t < 0.25 { rgb("#2a5ac8") } else if t < 0.5 { rgb("#3aa06a") } else if t < 0.75 { rgb("#e0c020") } else { rgb("#c83a2a") }
    draw.rect(P(32, ctop + t * (cbot - ctop)), P(48, ctop + (t + 0.03) * (cbot - ctop)), fill: col2, stroke: none)
  }
  txt(10, 24, [体积 1 mm³], size: 8.5pt, anchor: "west")
  // 色标刻度数字（逐项）
  for (k, lab) in ((0, [0.00]), (0.2, [0.20]), (0.4, [0.40]), (0.6, [0.60]), (0.8, [0.80]), (1.0, [1.00])) {
    txt(52, cbot - k * (cbot - ctop), lab, size: 7pt, anchor: "west")
  }
  // 左下角坐标轴小图标
  draw.line(P(88, 352), P(98, 352), stroke: st(rgb("#c83a2a"), 1.4pt))
  draw.line(P(88, 352), P(88, 342), stroke: st(rgb("#3a9a3a"), 1.4pt))
  draw.line(P(88, 352), P(80, 358), stroke: st(rgb("#3a5ac8"), 1.4pt))

  // ---- 右侧：CT 横截面 ----
  rect(218, 30, 610, 330, fill: black, stroke: none)
  // 圆盘截面（浅灰）
  circle(414, 180, 148, fill: rgb("#b8b8b8"), stroke: none)
  // 截面内部颗粒质感
  for i in range(200) {
    let a = (i * 137.5) * 1deg
    let rr = 142 * calc.sqrt(calc.rem(i * 0.6180339887, 1))
    circle(414 + rr * calc.cos(a), 180 + rr * calc.sin(a), 1.5, fill: rgb("#a8a8a8"), stroke: none)
  }
  // 右侧边缘未熔合缺陷（深色细长缝隙）
  ell(510, 160, 30, 7, ang: 40deg, fill: rgb("#2a2a2a"), stroke: none)
  ell(545, 195, 14, 10, ang: 20deg, fill: rgb("#2a2a2a"), stroke: none)
  // 红圈标出
  circle(500, 168, 56, fill: none, stroke: 3.6pt + rgb("#e02a1a"))
  // 左上角微小标签（原图软件叠加文字，缩小示意）
  txt(224, 38, [体积 1], size: 4.4pt, fill: white, anchor: "west")
  txt(224, 44, [色图], size: 4.4pt, fill: white, anchor: "west")

  // 右下角小圆柱定位示意（深蓝斜置）
  draw.rect(P(586, 250), P(604, 322), fill: rgb("#d0d0d0"), stroke: 0.5pt + rgb("#777777"))
  ell(595, 250, 9, 4, fill: rgb("#e4e4e4"), stroke: 0.5pt + rgb("#777777"))
  ell(595, 322, 9, 4, fill: rgb("#c0c0c0"), stroke: 0.5pt + rgb("#777777"))
  ln((576, 282), (614, 282), stroke: st(rgb("#4a4aa8"), 2.0pt))
  ell(595, 282, 18, 6, stroke: st(rgb("#4a4aa8"), 2.0pt))
})
