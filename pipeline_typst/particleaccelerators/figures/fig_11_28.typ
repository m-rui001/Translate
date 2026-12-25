// =====================================================================
// 图 11.25  左：能量扩散导致的自旋旋转扩散（Theory vs 归一化数值）；
//            右：初始垂直抖动 δZ=0.1 mm 时第 6、8、11 遍的转角直方图
// 原图：fig_11_28.png（1358×483 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1358, 483, wcm: 17)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Serif", "Times New Roman"), size: 7.5pt, lang: "en")

#let cross(cx, cy, r, col) = {
  ln((cx - r, cy), (cx + r, cy), stroke: st(col, 0.8pt))
  ln((cx, cy - r), (cx, cy + r), stroke: st(col, 0.8pt))
}

#context canvas({
  rect(0, 0, 1358, 483, fill: white, stroke: none)
  // ================= 左面板 =================
  let lx0 = 88
  let lx1 = 660
  let ly0 = 63
  let ly1 = 406
  let la = 17.0
  let lb = 48.2
  let LX(a) = lx0 + (a - la) / (lb - la) * (lx1 - lx0)
  let LY(v) = ly1 - v / 12.6 * (ly1 - ly0)

  for v in (0, 2, 4, 6, 8, 10, 12) {
    ln((lx0, LY(v)), (lx0 + 10, LY(v)), stroke: 0.8pt)
    ln((lx1, LY(v)), (lx1 - 10, LY(v)), stroke: 0.8pt)
    txt(lx0 - 12, LY(v), str(v), size: 10pt, anchor: "right")
    txt(lx1 + 12, LY(v), str(v), size: 10pt, anchor: "left")
  }
  for i in range(0, 6) {
    let a = 20 + i * 5
    ln((LX(a), ly1), (LX(a), ly1 + 8), stroke: 0.8pt)
    txt(LX(a), ly1 + 23, str(a), size: 9pt)
  }
  for i in range(0, 7) {
    let e = 8 + i * 2
    let a = e / 0.4405
    ln((LX(a), ly0), (LX(a), ly0 - 8), stroke: 0.8pt)
    txt(LX(a), ly0 - 22, str(e), size: 9pt)
  }
  let data = ((18.0, 0.3), (21.0, 0.6), (24.0, 1.08), (27.0, 1.9), (30.0, 2.8), (33.0, 3.8), (36.0, 4.9), (39.0, 6.4), (42.0, 7.75), (45.0, 9.45), (48.0, 11.5))
  let pts = data.map(p => (LX(p.at(0)), LY(p.at(1))))
  curve(pts, stroke: st(rgb("#2e9a44"), 1.0pt, dash: "dashed"))
  for p in pts { cross(p.at(0), p.at(1), 5.5, rgb("#2e9a44")) }
  curve(pts, stroke: st(rgb("#2a3fd0"), 1.0pt, dash: "dashed"))
  for p in pts { circle(p.at(0), p.at(1), 5.5, fill: white, stroke: st(rgb("#2a3fd0"), 0.9pt)) }
  // 图例
  txt(335, 78, [束流能量], size: 11pt)
  txt(292, 102, [理论], size: 11pt)
  ln((338, 102), (396, 102), stroke: st(rgb("#2e9a44"), 0.9pt, dash: "dashed"))
  cross(366, 102, 5.5, rgb("#2e9a44"))
  txt(300, 128, [$sigma_phi (epsilon_x=0)$, 归一化], size: 11pt)
  ln((338, 128), (396, 128), stroke: st(rgb("#2a3fd0"), 0.9pt, dash: "dashed"))
  circle(366, 128, 5.5, fill: white, stroke: st(rgb("#2a3fd0"), 0.9pt))
  rect(lx0, ly0, lx1, ly1, fill: none, stroke: 1pt)
  txt((lx0 + lx1) / 2, 24, [能量 [GeV]], size: 13pt)
  txt((lx0 + lx1) / 2, 460, [aγ], size: 15pt)
  txt(30, (ly0 + ly1) / 2, [σ_φ [deg.]], size: 13pt, angle: -90deg)

  // ================= 右面板 =================
  let rx0 = 700
  let rx1 = 1320
  let ry0 = 58
  let ry1 = 406
  let RX(p) = rx0 + (p + 0.05) / 0.10 * (rx1 - rx0)
  let RY(n) = ry1 - n / 420 * (ry1 - ry0)
  // 红色 pass #6 窄峰
  let red = rgb("#d02020")
  let blue = rgb("#1f4fa8")
  let green = rgb("#2c8a3a")
  let hist = (vals, col, t) => {
    let pts = ()
    for i in range(0, vals.len() - 1) {
      let p0 = vals.at(i)
      let p1 = vals.at(i + 1)
      pts.push((RX(p0.at(0)), RY(p0.at(1))))
      pts.push((RX(p1.at(0)), RY(p0.at(1))))
    }
    pts.push((RX(vals.last().at(0)), RY(vals.last().at(1))))
    curve(pts, stroke: st(col, t))
  }
  // 绿色：宽峰（pass #11）
  hist(((-0.045, 2), (-0.03, 8), (-0.02, 5), (-0.012, 12), (-0.006, 15), (-0.002, 40), (0.002, 35), (0.006, 50), (0.010, 62), (0.014, 74), (0.018, 68), (0.022, 55), (0.026, 30), (0.030, 18), (0.035, 8), (0.040, 5), (0.045, 2)), green, 0.9pt)
  // 蓝色：pass #8 峰（-0.004）
  hist(((-0.045, 2), (-0.030, 3), (-0.018, 8), (-0.012, 20), (-0.008, 60), (-0.006, 150), (-0.0045, 255), (-0.0035, 260), (-0.002, 210), (-0.001, 140), (0.0, 70), (0.001, 20), (0.003, 5), (0.006, 2), (0.045, 0)), blue, 0.9pt)
  // 红色：pass #6 窄峰（+0.002）
  hist(((0.0, 4), (0.0005, 100), (0.001, 360), (0.0015, 400), (0.0025, 380), (0.003, 230), (0.004, 130), (0.006, 30), (0.009, 5), (0.014, 0), (0.045, 0)), red, 0.9pt)
  // 虚线标出 0 相位
  ln((RX(0), ry0), (RX(0), ry1), stroke: st(rgb("#222222"), 0.8pt, dash: "dashed"))
  ln((RX(0.009), ry0), (RX(0.009), ry1), stroke: st(rgb("#222222"), 0.6pt, dash: "dashed"))

  rect(rx0, ry0, rx1, ry1, fill: none, stroke: 1pt)
  for i in range(0, 9) {
    let p = -0.04 + i * 0.01
    ln((RX(p), ry1), (RX(p), ry1 - 9), stroke: 0.8pt)
    if calc.even(i) { txt(RX(p), ry1 + 22, calc.round(p, digits: 2), size: 11pt) }
  }
  for i in range(0, 9) {
    let n = i * 50
    ln((rx0, RY(n)), (rx0 + 9, RY(n)), stroke: 0.8pt)
    txt(rx0 - 10, RY(n), str(n), size: 10pt, anchor: "right")
  }
  txt(700, 14, [Zgoubi | zpop   dN / dφ 随 φ 变化], size: 10pt, anchor: "left")
  txt(700, 32, [19/03/2014], size: 7pt, anchor: "left")
  txt((rx0 + rx1) / 2, 462, [φ], size: 14pt)
  // 标签
  txt(RX(-0.036), RY(190), [pass #8], size: 12pt, fill: blue)
  txt(RX(0.012), RY(360), [圈次], size: 11pt, fill: red, anchor: "left")
  txt(RX(0.012), RY(325), [#6], size: 11pt, fill: red, anchor: "left")
  txt(RX(0.028), RY(95), [#11], size: 11pt, fill: green)
  txt(RX(0.023), RY(395), [注入], size: 10pt, weight: "bold", anchor: "left")
  txt(RX(0.023), RY(365), [偏移], size: 10pt, weight: "bold", anchor: "left")
  txt(RX(0.023), RY(335), [dz_0=0.1mm], size: 9pt, anchor: "left")
})
