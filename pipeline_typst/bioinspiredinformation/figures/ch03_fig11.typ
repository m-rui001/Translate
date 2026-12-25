// =====================================================================
//  图 ch03_fig11 —— (a) 不同平均氧空位浓度 N_mean 下的半对数 |Current|–Voltage 曲线；
//  (b) -0.1 V 下 R_HRS/R_LRS 随 N_mean 变化
//  原图：figures/ch03_fig11.png（685×350），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 350, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 350 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, 350), fill: white, stroke: none)

  // ================= (a) =================
  txt(8, 16, [(a)], size: 13pt)
  let ax0 = 52
  let ax1 = 330
  let ay0 = 16
  let ay1 = 290
  rect(ax0, ay0, ax1, ay1, stroke: st(ink, 1.0pt))
  let Xa(v) = ax0 + (ax1 - ax0) * (v + 1.0) / 2.5
  // y: log10 从 -7 到 -2
  let Ya(l) = ay1 - (ay1 - ay0) * (l + 7) / 5
  for v in (-1, -0.5, 0, 0.5, 1, 1.5) {
    ln((Xa(v), ay1), (Xa(v), ay1 + 5), stroke: st(ink, 0.9pt))
    txt(Xa(v), ay1 + 22, if v == -1 { "−1" } else { str(v).replace("-", "−") }, size: 11pt)
  }
  for e in (-7, -6, -5, -4, -3, -2) {
    ln((ax0, Ya(e)), (ax0 + 4, Ya(e)), stroke: st(ink, 0.9pt))
    ln((ax1, Ya(e)), (ax1 - 4, Ya(e)), stroke: st(ink, 0.9pt))
    txt(ax0 - 4, Ya(e), text(size: 9pt)[10#super[#(e)]], anchor: "east")
  }
  txt(18, (ay0 + ay1) / 2, [|电流|（A）], size: 12pt, angle: 90deg)
  txt((ax0 + ax1) / 2, ay1 + 50, [电压（V）], size: 12pt)

  // 五条曲线：峰值位置逐渐右移
  let curves = (
    (rgb("#1f4ea8"), 1.32, 0.62, 0.72),   // 5.2e25
    (rgb("#2470c8"), 1.15, 0.55, 0.85),   // 2.5e26
    (rgb("#35b8b0"), 0.95, 0.50, 0.95),   // 5.0e26
    (rgb("#f0942a"), 0.72, 0.46, 1.05),   // 1.0e27
    (rgb("#e02020"), 0.55, 0.40, 1.15),   // 2.5e27
  )
  for (col, pk, rise, decay) in curves {
    // 负偏压与正偏压共用一条 U 形曲线 + 峰值衰减
    let pts = ()
    for k in range(31) {
      let v = -1.0 + k / 30 * 1.0
      let l = -3.05 - 3.9 * calc.exp((v + 0.02) * 9)
      pts.push((Xa(v), Ya(l)))
    }
    for k in range(51) {
      let v = k / 50 * 1.5
      let l = -6.2 + 3.2 * (1 - calc.exp(-v * 6.0)) - 2.6 * calc.max(0, (v - pk) * decay)
      pts.push((Xa(v), Ya(l)))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(col, 1.5pt))
  }
  // 图例
  txt(226, 172, [$N_"mean"$ (m⁻³)], size: 11pt, weight: "bold")
  let labs = ("5.2·$10^25$", "2.5·$10^26$", "5.0·10^26", "1.0·$10^27$", "2.5·$10^27$")
  for (i, (col, _, _, _)) in curves.enumerate() {
    let y = 190 + i * 17
    draw.line(P(226, y - 5), P(256, y - 5), stroke: st(col, 2.0pt))
    txt(262, y - 5, labs.at(i), size: 9.5pt, anchor: "west")
  }

  // ================= (b) =================
  txt(356, 16, [(b)], size: 13pt)
  let bx0 = 384
  let bx1 = 670
  let by0 = 16
  let by1 = 266
  rect(bx0, by0, bx1, by1, stroke: st(ink, 1.0pt))
  // x log 从 4e25 到 5e27
  let Xb(n) = bx0 + (bx1 - bx0) * (calc.log(n / 4e25) / calc.log(125))
  let Yb(v) = by1 - (by1 - by0) * v / 52
  for v in (0, 10, 20, 30, 40, 50) {
    ln((bx0, Yb(v)), (bx0 - 7, Yb(v)), stroke: st(ink, 0.9pt))
    ln((bx1, Yb(v)), (bx1 + 7, Yb(v)), stroke: st(ink, 0.9pt))
    txt(bx0 - 14, Yb(v), str(v), size: 10.5pt, anchor: "east")
  }
  for e in (26, 27) {
    let xx = Xb(calc.pow(10.0, e))
    ln((xx, by1), (xx, by1 + 6), stroke: st(ink, 0.9pt))
    ln((xx, by0), (xx, by0 + 5), stroke: st(ink, 0.9pt))
    txt(xx, by1 + 22, text(size: 10.5pt)[10#super[#e]], size: 10.5pt)
  }
  txt(bx0 - 42, (by0 + by1) / 2, [$R_"HRS"/R_"LRS"$], size: 12pt, angle: 90deg)
  txt((bx0 + bx1) / 2, by1 + 54, [$N_"mean"$ (m⁻³)], size: 12pt)
  // 数据三角点
  let ptsb = ((5e25, 2), (1e26, 6.5), (1.5e26, 17), (2.6e26, 33), (3.6e26, 43), (4.6e26, 26), (6.6e26, 25),
    (9.5e26, 23), (1.6e27, 20), (3.2e27, 20))
  for (n, v) in ptsb {
    let x = Xb(n)
    let y = Yb(v)
    pl(((x, y - 8), (x - 8, y + 6), (x + 8, y + 6)), close: true, fill: ink, stroke: none)
  }
  txt(598, 50, [@ -0.1V], size: 13pt)
  txt(530, 148, [2.5 $10^26$], size: 13pt, fill: rgb("#2470c8"))
})
