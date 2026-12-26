// =====================================================================
// 图 5.53 —— 路面激励下被动（passive，灰）与主动（active，黑）悬架响应
//             五组时间历程：z_r、z_b、z̈_b、ΔF_w、z（0~1.4 s）
// 原图：figures/fig05-53.png（869×1188）
// 说明：曲线按原图峰位/峰值与衰减形态用高斯脉冲组合近似重建。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 869
#let H = 1188
#let wcm = 11.5
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.50 * 1cm, height: H * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
// 高斯脉冲
#let g(t, c, s) = calc.exp(-0.5 * ((t - c) / s) * ((t - c) / s))
// 每个子图的坐标：x 0~1.4 s
#let X(t) = 125 + t / 1.4 * 715
// 画一个子图：ytop/ybot 为纵轴上下界，y0 为 0 值像素，ticks 列表
#let panel(y0, scale, ymin, ymax, yticks, ylabel, curves) = {
  // y(值) = y0 - 值*scale
  let Yv(v) = y0 - v * scale
  // 坐标轴
  draw.line(P(125, Yv(ymin)), P(840, Yv(ymin)), stroke: st(0.8pt, black))
  draw.line(P(125, Yv(ymin)), P(125, Yv(ymax)), stroke: st(0.8pt, black))
  for (v, lab) in yticks {
    draw.line(P(125, Yv(v)), P(117, Yv(v)), stroke: st(0.7pt, black))
    txt(100, Yv(v), lab, size: 11pt)
  }
  // y 轴标题（旋转 90°）
  draw.content(P(42, (Yv(ymin) + Yv(ymax)) / 2), text(size: 12pt, rotate(-90deg, reflow: true)[#ylabel]), anchor: "center", padding: 0pt)
  // x 轴上刻度（仅小刻度）
  for t in (0, 0.2, 0.4, 0.6, 0.8, 1.0, 1.2, 1.4) {
    draw.line(P(X(t), Yv(ymin)), P(X(t), Yv(ymin) + 7), stroke: st(0.7pt, black))
  }
  // 曲线
  for (fn, col, t_pt) in curves {
    let pts = ()
    for i in range(0, 700) {
      let t = i / 500.0
      if t > 1.4 { break }
      pts.push(P(X(t), Yv(fn(t))))
    }
    draw.line(..pts, stroke: st(t_pt, col))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let blk = rgb("#222222")
  let gry = rgb("#a8a8a8")

  // 1) z_r (mm)
  panel(180, 2.35, 0, 60, ((0, "0"), (20, "20"), (40, "40"), (60, "60")), [$z_r " in mm"$],
    ((t => 52 * g(t, 0.28, 0.085), blk, 0.9pt),))

  // 2) z_b (mm)（与第 1 幅留白 84 px，高度按原图约 168 px）
  panel(390, 2.1, -20, 60, ((-20, "-20"), (0, "0"), (20, "20"), (40, "40"), (60, "60")), [$z_b " in mm"$],
    (
      (t => 36.5 * g(t, 0.40, 0.13) - 3.2 * g(t, 0.86, 0.16), gry, 0.9pt),
      (t => 9.5 * g(t, 0.33, 0.085) + 2.6 * g(t, 0.52, 0.10) + 1.5 * g(t, 0.85, 0.12), blk, 0.9pt),
    ))
  // 标注 passive / active
  txt(352, 290, [被动], size: 12.5pt, style: "italic")
  draw.line(P(330, 300), P(297, 326), stroke: st(0.8pt, black))
  txt(373, 342, [主动], size: 12.5pt, style: "italic")
  draw.line(P(358, 352), P(308, 374), stroke: st(0.8pt, black))

  // 3) z̈_b (m/s²)
  panel(575, 40, -2, 2, ((-2, "-2"), (0, "0"), (2, "2")), [$dot(dot(z))_b " in m/s"^2$],
    (
      (t => 2.08 * g(t, 0.17, 0.055) - 2.15 * g(t, 0.37, 0.07) + 0.95 * g(t, 0.48, 0.05) - 0.18 * g(t, 0.57, 0.04), gry, 0.9pt),
      (t => 1.05 * g(t, 0.17, 0.055) - 0.95 * g(t, 0.37, 0.07) + 0.72 * g(t, 0.475, 0.05) - 0.15 * g(t, 0.56, 0.04), blk, 0.9pt),
    ))
  // −53% 标注（双箭头位于 t≈0.17 s 峰值处：灰线 2.08 与黑线 1.05 之间）
  draw.line(P(X(0.17), 492), P(X(0.17), 533), stroke: st(0.8pt, black), mark: (start: "stealth", end: "stealth", fill: black, scale: 0.42))
  txt(282, 512, [−53 %], size: 13pt)

  // 4) ΔF_w (kN)（纵向比例 80 px/单位：顶端 710、底端 870）
  panel(790, 80, -1, 1, ((-1, "-1"), (-0.5, "-0.5"), (0, "0"), (0.5, "0.5"), (1, "1")), [$Delta F_w " in kN"$],
    (
      (t => 0.80 * g(t, 0.16, 0.055) - 0.68 * g(t, 0.29, 0.065) + 0.52 * g(t, 0.44, 0.05) - 0.14 * g(t, 0.53, 0.04), gry, 0.9pt),
      (t => 0.62 * g(t, 0.16, 0.055) - 0.52 * g(t, 0.29, 0.065) + 0.50 * g(t, 0.44, 0.05) - 0.12 * g(t, 0.53, 0.04), blk, 0.9pt),
    ))
  // −22% 标注（双箭头位于 t≈0.16 s 峰值处：灰线 0.80 与黑线 0.62 之间）
  draw.line(P(X(0.16), 726), P(X(0.16), 741), stroke: st(0.8pt, black), mark: (start: "stealth", end: "stealth", fill: black, scale: 0.42))
  txt(270, 736, [−22 %], size: 13pt)

  // 5) z (mm)（纵向比例 1.58 px/mm：顶端 930、底端 1088）
  panel(1025, 1.58, -40, 60, ((-40, "-40"), (-20, "-20"), (0, "0"), (20, "20"), (40, "40"), (60, "60")), [$z " in mm"$],
    (
      (t => 39.5 * g(t, 0.31, 0.095) - 12 * g(t, 0.52, 0.09) - 37 * g(t, 0.575, 0.07) + 28 * g(t, 0.60, 0.10) + 5 * g(t, 1.05, 0.2), gry, 0.9pt),
      (t => 48 * g(t, 0.285, 0.095) - 8.5 * g(t, 0.50, 0.06) + 2.0 * g(t, 0.58, 0.05), blk, 0.9pt),
    ))

  // 横轴刻度标签与标题
  for t in (0, 0.2, 0.4, 0.6, 0.8, 1.0, 1.2, 1.4) {
    let label = if calc.fract(t) == 0 { str(int(t)) } else { str(t) }
    txt(X(t), 1120, label, size: 11pt)
  }
  txt(482, 1160, [时间 $t$（s）], size: 13pt, style: "italic")
})
