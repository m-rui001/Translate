// =====================================================================
//  图 ch02_fig10 —— (a) 四种随机可塑性实现方式下的识别率（含 simulation 虚线与
//  灰色区间）；(b) 固定/自适应激活函数与直接写入感受野随输出神经元数的识别率
//  原图：figures/ch02_fig10.png（685×1012），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal, dblue, green

#let W = 685
#let kit = kit(685, 1012, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 1012 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let red = rgb("#e02020")

#context canvas({
  draw.rect(P(0, 0), P(W, 1012), fill: white, stroke: none)

  // ================= (a) =================
  txt(10, 22, [(a)], size: 13pt)
  // 顶部红色 ΔV_sw 标注
  txt(28, 20, [Δ$V_(s w)$], size: 12pt, fill: red)
  txt(100, 20, [0.39 V], size: 12pt, fill: red)
  txt(190, 20, [0.68 V], size: 12pt, fill: red)
  txt(282, 20, [0.72 V], size: 12pt, fill: red)
  txt(382, 20, [1.33 V], size: 12pt, fill: red)

  let ax0 = 88
  let ax1 = 670
  let ay0 = 45
  let ay1 = 355
  // 绘图区
  rect(ax0, ay0, ax1, ay1, stroke: st(ink, 1.1pt))
  // y 轴映射：100 -> y=82，70 -> y=326（每 10% ≈ 81.3px）
  let Y(v) = ay0 + (100 - v) * 8.13
  // 灰色区间 80.5–90.5
  draw.rect(P(ax0, Y(90.5)), P(ax1, Y(80.5)), fill: rgb("#e2e2e2"), stroke: none)
  // 刻度与标签
  for v in (70, 80, 90, 100) {
    ln((ax0 - 8, Y(v)), (ax0, Y(v)), stroke: st(ink, 1.1pt))
    ln((ax1, Y(v)), (ax1 + 8, Y(v)), stroke: st(ink, 1.1pt))
    txt(ax0 - 30, Y(v), str(v), size: 11pt)
  }
  for v in (65, 75, 85, 95) {
    ln((ax0, Y(v)), (ax0 + 7, Y(v)), stroke: st(ink, 1.1pt))
    ln((ax1, Y(v)), (ax1 - 7, Y(v)), stroke: st(ink, 1.1pt))
  }
  txt(30, (ay0 + ay1) / 2, [识别率（%）], size: 12pt, angle: 90deg)
  // x 轴类别刻度和标签
  let cats = ((202, "非晶态置位"), (336, "非晶态复位"), (468, "多晶置位"), (600, "多晶复位"))
  for (x, lab) in cats {
    ln((x, ay1), (x, ay1 + 10), stroke: st(ink, 1.1pt))
    ln((x, ay0), (x, ay0 + 8), stroke: st(ink, 1.1pt))
    txt(x - 4, ay1 + 44, lab, size: 11pt, angle: 48deg)
  }
  txt(390, 505, [随机可塑性的实现], size: 12pt)

  // simulation 虚线 y=85.5 与图例
  draw.line(P(ax0, Y(85.5)), P(ax1, Y(85.5)), stroke: st(ink, 2.6pt, dash: "dashed"))
  draw.line(P(112, Y(96)), P(150, Y(96)), stroke: st(ink, 2.6pt, dash: "dashed"))
  txt(160, Y(96), [模拟], size: 11pt, anchor: "west")

  // 数据点与误差棒：(x, 值, 误差下, 误差上)
  let data = ((202, 77, 10.5, 10.5), (336, 89.5, 4.8, 4.5), (468, 88, 2.5, 2.8), (600, 82.5, 7.5, 7.2))
  for (x, v, elo, ehi) in data {
    draw.line(P(x, Y(v - elo)), P(x, Y(v + ehi)), stroke: st(ink, 2.4pt))
    ln((x - 8, Y(v - elo)), (x + 8, Y(v - elo)), stroke: st(ink, 2.4pt))
    ln((x - 8, Y(v + ehi)), (x + 8, Y(v + ehi)), stroke: st(ink, 2.4pt))
    circle(x, Y(v), 6.5, fill: ink, stroke: none)
  }

  // ================= (b) =================
  txt(10, 558, [(b)], size: 13pt)
  let bx0 = 86
  let bx1 = 670
  let by0 = 588
  let by1 = 897
  rect(bx0, by0, bx1, by1, stroke: st(ink, 1.1pt))
  // y：50 -> by1，100 -> by0+20；映射 y = by1 - (v-50)*5.6
  let Yb(v) = by1 - (v - 47) * 5.55
  // x：0 -> bx0+12，300 -> bx1-20
  let Xb(v) = bx0 + 12 + v * (bx1 - bx0 - 32) / 300
  for v in (50, 60, 70, 80, 90, 100) {
    ln((bx0 - 8, Yb(v)), (bx0, Yb(v)), stroke: st(ink, 1.1pt))
    ln((bx1, Yb(v)), (bx1 + 8, Yb(v)), stroke: st(ink, 1.1pt))
    txt(bx0 - 30, Yb(v), str(v), size: 11pt)
  }
  for v in (55, 65, 75, 85, 95) {
    ln((bx0, Yb(v)), (bx0 + 7, Yb(v)), stroke: st(ink, 1.1pt))
    ln((bx1, Yb(v)), (bx1 - 7, Yb(v)), stroke: st(ink, 1.1pt))
  }
  for v in (0, 100, 200, 300) {
    ln((Xb(v), by1), (Xb(v), by1 + 9), stroke: st(ink, 1.1pt))
    ln((Xb(v), by0), (Xb(v), by0 + 8), stroke: st(ink, 1.1pt))
    txt(Xb(v), by1 + 26, str(v), size: 11pt)
  }
  for v in (50, 150, 250) {
    ln((Xb(v), by1), (Xb(v), by1 - 6), stroke: st(ink, 1.1pt))
    ln((Xb(v), by0), (Xb(v), by0 + 5), stroke: st(ink, 1.1pt))
  }
  txt(30, (by0 + by1) / 2, [识别率（%）], size: 12pt, angle: 90deg)
  txt((bx0 + bx1) / 2, by1 + 56, [输出神经元数量], size: 12pt)

  // 系列 1：fixed activation function (k=5, Δk=0) 黑色方块
  let s1 = ((10, 53.5), (100, 62), (300, 63))
  let s2 = ((10, 69), (100, 78.5), (300, 78.5))
  let s3 = ((10, 76.3), (100, 76.1), (300, 76.22))
  let eb = ((10, 51, 56), (100, 60, 64))
  for (x, lo, hi) in eb {
    draw.line(P(Xb(x), Yb(lo)), P(Xb(x), Yb(hi)), stroke: st(ink, 2.0pt))
    ln((Xb(x) - 8, Yb(lo)), (Xb(x) + 8, Yb(lo)), stroke: st(ink, 2.0pt))
    ln((Xb(x) - 8, Yb(hi)), (Xb(x) + 8, Yb(hi)), stroke: st(ink, 2.0pt))
  }
  draw.line(..s1.map(p => P(Xb(p.at(0)), Yb(p.at(1)))), stroke: st(ink, 2.0pt))
  for p in s1 { draw.rect(P(Xb(p.at(0)) - 5, Yb(p.at(1)) - 5), P(Xb(p.at(0)) + 5, Yb(p.at(1)) + 5), fill: ink, stroke: none) }
  draw.line(..s2.map(p => P(Xb(p.at(0)), Yb(p.at(1)))), stroke: st(rgb("#28a05a"), 2.2pt))
  for p in s2 { circle(Xb(p.at(0)), Yb(p.at(1)), 6, fill: rgb("#28a05a"), stroke: none) }
  draw.line(..s3.map(p => P(Xb(p.at(0)), Yb(p.at(1)))), stroke: st(rgb("#2f5fc0"), 2.2pt))
  for p in s3 {
    pl(((Xb(p.at(0)), Yb(p.at(1)) - 8), (Xb(p.at(0)) - 8, Yb(p.at(1)) + 6), (Xb(p.at(0)) + 8, Yb(p.at(1)) + 6)), close: true, fill: rgb("#2f5fc0"), stroke: none)
  }

  // 图例
  let lg(y, col, body, mark-kind) = {
    if mark-kind == "sq" {
      draw.line(P(112, y), P(154, y), stroke: st(col, 2.0pt))
      draw.rect(P(128, y - 5), P(138, y + 5), fill: col, stroke: none)
    } else if mark-kind == "ci" {
      draw.line(P(112, y), P(154, y), stroke: st(col, 2.2pt))
      circle(133, y, 6, fill: col, stroke: none)
    } else {
      draw.line(P(112, y), P(154, y), stroke: st(col, 2.2pt))
      pl(((133, y - 8), (125, y + 6), (141, y + 6)), close: true, fill: col, stroke: none)
    }
    txt(162, y, body, size: 10pt, anchor: "west")
  }
  lg(608, ink, [fixed activation function ($k = 5$, $Δ k = 0$)], "sq")
  lg(634, rgb("#28a05a"), [adaptive activation function ($k = 5$, $Δ k = 6.8$)], "ci")
  lg(660, rgb("#2f5fc0"), [directly written receptive fields ($θ_"dig" = 0.26$)], "tri")
})
