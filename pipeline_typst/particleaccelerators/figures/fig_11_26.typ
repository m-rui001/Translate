// =====================================================================
// 图 11.24  FFAG2 回路 12 个再循环能量下的平均能量损失（左轴，实心方块）
//            与辐射光子均方根能量（右轴，空心圆）随 E 的变化
// 原图：fig_11_26.png（1063×751 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1063, 751, wcm: 15)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.6pt, lang: "en")

#let red = rgb("#d0342c")
#let blue = rgb("#2a4da8")

#context canvas({
  rect(0, 0, 1063, 751, fill: white, stroke: none)
  let x0 = 80
  let x1 = 961
  let y0 = 9
  let y1 = 686
  let X(e) = x0 + (e - 6) / 16 * (x1 - x0)
  let YL(v) = y1 - (v - 10) / 25 * (y1 - y0)
  let YR(v) = y1 - (v - 5) / 25 * (y1 - y0)

  let loss = ((6.62, 11.2), (7.94, 12.9), (9.26, 14.9), (10.6, 16.9), (11.9, 18.2), (13.2, 19.1),
              (14.6, 19.3), (15.9, 19.4), (17.2, 19.7), (18.5, 21.1), (19.9, 25.0), (21.164, 32.3))
  let rms = ((6.62, 6.2), (7.94, 7.5), (9.26, 9.7), (10.6, 11.0), (11.9, 12.6), (13.2, 14.0),
             (14.6, 15.0), (15.9, 15.5), (17.2, 16.0), (18.5, 17.8), (19.9, 21.7), (21.164, 29.5))
  curve(loss.map(p => (X(p.at(0)), YL(p.at(1)))), stroke: st(red, 1.2pt))
  for p in loss { rect(X(p.at(0)) - 6, YL(p.at(1)) - 6, X(p.at(0)) + 6, YL(p.at(1)) + 6, fill: red, stroke: none) }
  curve(rms.map(p => (X(p.at(0)), YR(p.at(1)))), stroke: st(blue, 1.2pt))
  for p in rms { circle(X(p.at(0)), YR(p.at(1)), 7, fill: white, stroke: st(blue, 1.1pt)) }

  // 图例（顶部两行公式）
  ln((X(11.6), YL(34.8)), (X(13.1), YL(34.8)), stroke: st(red, 1.2pt))
  rect(X(12.35) - 6, YL(34.8) - 6, X(12.35) + 6, YL(34.8) + 6, fill: red, stroke: none)
  txt(X(10.9), YL(34.8), "'gnuplot_temp' u ($0>0 ? E1+dE*($0 -1) :1/0):($9 *keV2MeV)", size: 9.6pt, anchor: "left")
  ln((X(11.6), YL(33.5)), (X(13.1), YL(33.5)), stroke: st(blue, 1.2pt))
  circle(X(12.35), YL(33.5), 7, fill: white, stroke: st(blue, 1.1pt))
  txt(X(10.9), YL(33.5), "'gnuplot_temp2' u ($0>0 ? E1+dE*($0 -1) :1/0):($7)", size: 9.6pt, anchor: "left")

  // 轴框与刻度
  rect(x0, y0, x1, y1, fill: none, stroke: 1.1pt)
  for (e, l) in ((6, [6]), (8, [8]), (10, [10]), (12, [12]), (14, [14]), (16, [16]), (18, [18]), (20, [20]), (22, [22])) {
    ln((X(e), y1), (X(e), y1 - 10), stroke: 1pt)
    txt(X(e), y1 + 25, l, size: 12pt)
    ln((X(e), y0), (X(e), y0 + 10), stroke: 1pt)
  }
  for v in (10, 15, 20, 25, 30, 35) {
    ln((x0, YL(v)), (x0 + 10, YL(v)), stroke: 1pt)
    txt(x0 - 12, YL(v), str(v), size: 12pt, anchor: "right")
  }
  for v in (5, 10, 15, 20, 25, 30) {
    ln((x1, YR(v)), (x1 - 10, YR(v)), stroke: 1pt)
    txt(x1 + 12, YR(v), str(v), size: 12pt, anchor: "left")
  }
  txt((x0 + x1) / 2, 735, [E [GeV]], size: 12pt)
  txt(34, (y0 + y1) / 2, [每圈同步辐射损失 [MeV]], size: 12pt, angle: -90deg)
  txt(1038, (y0 + y1) / 2, [辐射光子的均方根能量 [keV]], size: 12pt, angle: -90deg)
})
