// =====================================================================
// 图 11.17  调谐 νy、νz 与飞行时间 TOF 随粒子动能 E 的变化
// 原图：fig_11_18.png（256×174 px）
// 左轴：νy, νz (0.1–0.4)；右轴：TOF (μs, 0.001317–0.001321)；横轴 Kin. E (MeV)。
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(256, 174, wcm: 8.5)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "en")

#let sq(cx, cy, r, col) = { rect(cx - r, cy - r, cx + r, cy + r, fill: col, stroke: none) }
#let dot(cx, cy, r, col) = { circle(cx, cy, r, fill: col, stroke: none) }

#context canvas({
  rect(0, 0, 256, 174, fill: white, stroke: none)
  let x0 = 20
  let x1 = 232
  let y0 = 32
  let y1 = 154
  let X(e) = x0 + (e - 8) / 12 * (x1 - x0)
  let Y(n) = y1 - (n - 0.1) / 0.3 * (y1 - y0)
  let YT(t) = y1 - (t - 0.001317) / 0.000004 * (y1 - y0)

  // 红色 νz：单调下降
  let red = rgb("#c02020")
  let blue = rgb("#1f4fa8")
  let black = rgb("#111111")
  let nu_z = ((10, 0.355), (11, 0.32), (12, 0.295), (13.5, 0.255), (15, 0.23), (16.5, 0.215), (18, 0.20), (19.5, 0.185), (20, 0.175))
  let nu_y = ((10, 0.315), (11, 0.27), (12, 0.245), (13.5, 0.215), (15, 0.175), (16.5, 0.15), (18, 0.14), (19.5, 0.125), (20, 0.12))
  let tof = ((10, 0.0013194), (11, 0.0013186), (12, 0.0013180), (13.5, 0.00131765), (15, 0.00131750),
             (16.5, 0.00131755), (18, 0.00131785), (19.5, 0.0013188), (20, 0.0013197))
  curve(nu_z.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(red, 0.8pt))
  for p in nu_z { sq(X(p.at(0)), Y(p.at(1)), 1.6, red) }
  curve(nu_y.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(blue, 0.8pt))
  for p in nu_y { dot(X(p.at(0)), Y(p.at(1)), 1.5, blue) }
  curve(tof.map(p => (X(p.at(0)), YT(p.at(1)))), stroke: st(black, 0.8pt))
  for p in tof { sq(X(p.at(0)), YT(p.at(1)), 1.5, black) }

  // 轴框与刻度
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  for e in (8, 10, 12, 14, 16, 18, 20) {
    ln((X(e), y1), (X(e), y1 - 4), stroke: 0.5pt)
    txt(X(e), y1 + 8, str(e), size: 5pt)
  }
  for i in range(0, 4) {
    let n = 0.1 + 0.1 * i
    ln((x0, Y(n)), (x0 + 4, Y(n)), stroke: 0.5pt)
    txt(x0 - 2, Y(n), calc.round(n, digits: 1), size: 5pt, anchor: "right")
  }
  for i in range(0, 5) {
    let t = 0.001317 + i * 0.000001
    ln((x1, YT(t)), (x1 - 4, YT(t)), stroke: 0.5pt)
    txt(x1 + 2, YT(t), str(t), size: 4.5pt, anchor: "left")
  }
  txt((x0 + x1) / 2, 168, [动能 (MeV)], size: 5.5pt)
  txt(8, (y0 + y1) / 2, [νy  νz], size: 5pt, angle: -90deg)
  txt(247, (y0 + y1) / 2, [飞行时间 (μs)], size: 5pt, angle: -90deg)
  // 顶部标题与图例
  txt(6, 5, [工作点与飞行时间随能量的变化， 来自 optiMAD1MAD.外], size: 4.2pt, anchor: "left")
  txt(6, 18, [νz], size: 4.5pt, fill: red, anchor: "left")
  txt(22, 18, [νy], size: 4.5pt, fill: blue, anchor: "left")
  txt(38, 18, [飞行时间], size: 4.5pt, fill: black, anchor: "left")
})
