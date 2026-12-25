// =====================================================================
// 图 12.9  左：沿 30 m 衰变通道的 π 介子束动量密度（三维曲面）；
//            右：前者的 s 截面（dp_π/p_π 坐标，m=0, 4, 10, 40 曲线）
// 原图：fig_12_8.png（327×116 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(327, 116, wcm: 11)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4pt, lang: "en")

#context canvas({
  rect(0, 0, 327, 116, fill: white, stroke: none)
  // ---- 左：3D 曲面（s 0..30, p 100..500）----
  let x0 = 20
  let x1 = 142
  let ytop = 10
  let ybot = 96
  // 底面轴
  ln((x0, ybot), (x1, ybot), stroke: 0.5pt)
  ln((x0, ybot), (x0 + 24, ytop + 12), stroke: 0.5pt)
  ln((x0, ybot), (x0 - 6, ybot - 22), stroke: 0.5pt)
  // 网格曲面（s 方向 30..0，p 100..500）：前低后高/左高右低
  for i in range(0, 9) {
    let t = i / 8
    curve(((x0 + 24 * t, ybot - 22 - 62 * (1 - 0.4 * t)), (x0 + 60 + 24 * t, ybot - 16 - 52 * (1 - 0.45 * t)),
           (x1 - 6 + 10 * t, ybot - 8 - 28 * (1 - 0.5 * t))),
          stroke: st(rgb("#2a4a9a"), 0.45pt))
  }
  for j in range(0, 8) {
    let t = j / 7
    curve(((x0 + 24 * t, ybot - 22 - 62 * (1 - 0.4 * t)),
           (x0 + 10, ybot - 20 - 30 * (1 - 0.3 * t)),
           (x1 - 20, ybot - 16 - 16 * (1 - 0.3 * t))),
          stroke: st(rgb("#2a4a9a"), 0.45pt))
  }
  // 前方粉色立面（p 低处）
  pl(((x0, ybot), (x0 + 10, ybot - 30), (x0 + 60, ybot - 24), (x1 - 20, ybot - 12), (x1, ybot)),
     fill: rgb("#e8c0e8"), stroke: st(rgb("#8a3a8a"), 0.5pt), close: true)
  txt(8, 8, [g(p)], size: 4.5pt)
  txt(x0 - 8, ybot - 16, [密度], size: 3.5pt, angle: -90deg)
  txt((x0 + x1) / 2, 106, [s (m)], size: 4.5pt)
  for (s, l) in ((0, [0]), (10, [10]), (20, [20]), (30, [30])) {
    txt(x0 + s / 30 * (x1 - x0), ybot + 8, l, size: 3.8pt)
  }
  txt(x1 - 2, ybot + 2, [30], size: 3.8pt)
  txt(x0 + 30, ytop + 8, [500], size: 3.8pt)
  txt(x0 + 12, ytop + 22, [300], size: 3.8pt)
  txt(x0 + 2, ytop + 38, [100], size: 3.8pt)
  txt(x0 + 46, ybot - 2, [p (MeV/c)], size: 3.8pt)

  // ---- 右：s 截面 ----
  let rx0 = 185
  let rx1 = 324
  let ry0 = 12
  let ry1 = 102
  rect(rx0, ry0, rx1, ry1, fill: none, stroke: 0.5pt)
  txt(rx0 + 4, ry0 + 4, [π 介子 计数], size: 4.5pt, anchor: "left")
  txt(rx0 + 4, ry0 + 12, [(相对)], size: 4pt, anchor: "left")
  // 曲线：m=0..40 随着 dp/p=0 处高度递减
  for (j, m) in ((0, 0), (1, 4), (2, 10), (3, 40)) {
    let base = 78 - j * 20
    curve(((rx0 + 8, ry1 - base + 26), (rx0 + 40, ry1 - base + 12), (rx0 + 70, ry1 - base),
           (rx0 + 100, ry1 - base - 2), (rx0 + 128, ry1 - base - 4)),
          stroke: st(ink, 0.5pt))
    txt(rx0 + 62, ry1 - base - 14, str(m), size: 4.2pt)
  }
  txt(rx0 + 4, ry1 - 6, [0], size: 4.2pt)
  txt(rx1 - 12, ry1 + 8, [1], size: 4.2pt)
  txt(rx0 + 4, ry1 + 8, [-1], size: 4.2pt)
  txt((rx0 + rx1) / 2, 112, [dp_π/p_π], size: 4.5pt)
  txt(rx0 - 16, (ry0 + ry1) / 2, [π 介子 计数 (相对)], size: 4pt, angle: -90deg)
})
