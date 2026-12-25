// =====================================================================
// 图 10.2 —— 太阳辐射光谱、大气吸收与黑体辐射；典型灰体的 ε_λ
// 原图：figures/fig10-02-zh.png（1819×1283）
// 说明：主图：单色辐射力随波长 λ 的分布（紫外/可见光/红外分区、
//       5766 K 黑体虚线、地球大气层中看到的太阳实线）；
//       右上插图为黑体与 ε=0.6 灰体的单色辐射力对比。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1819
#let H = 1283
#let wcm = 15.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: 32.31cm, height: 12.57cm, margin: (left: 0.01cm, top: 0.07cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.0pt, lang: "zh", region: "cn")

#let X0 = 130.0
#let X1 = 1720.0
#let Y0 = 120.0
#let Y1 = 1100.0
#let px(lam) = X0 + lam * 530
#let py(v) = Y1 - v * 4000

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 主坐标轴 =================
  draw.line(P(X0, Y0), P(X0, Y1), stroke: st(ink, 1.6pt))
  draw.line(P(X0, Y1), P(X1, Y1), stroke: st(ink, 1.6pt))
  for (v, lab) in ((0.05, [0.05]), (0.10, [0.10]), (0.15, [0.15]), (0.20, [0.20])) {
    let y = py(v)
    pl(((X0 - 16, y), (X0, y)), stroke: st(ink, 1.1pt))
    txt(X0 - 22, y, lab, size: 7.4pt, anchor: "east")
  }
  for (lam, lab) in ((0.0, [0]), (1.0, [1]), (2.0, [2]), (3.0, [3])) {
    let x = px(lam)
    pl(((x, Y1), (x, Y1 + 14)), stroke: st(ink, 1.1pt))
    txt(x, Y1 + 34, lab, size: 7.4pt)
  }
  // 次刻度
  for i in range(1, 30) {
    let lam = i * 0.1
    if lam <= 3.0 {
      let tl = if calc.rem(i, 5) == 0 { 12 } else { 7 }
      pl(((px(lam), Y1), (px(lam), Y1 + tl)), stroke: st(ink, 0.8pt))
    }
  }
  txt(45, 590, rotate(-90deg, reflow: true)[单色辐射力], size: 8pt)
  txt(960, 1200, [波长 $lambda$ ($mu$m)], size: 8.4pt)

  // ================= 顶部分区箭头（紫外/可见光/红外） =================
  let band(y, xa, xb, lab) = {
    pl(((xa, y), (xb, y)), stroke: st(ink, 1.2pt))
    arr((xa, y), (xa - 10, y), t: 1.1pt, scale: 0.5)
    arr((xb, y), (xb + 10, y), t: 1.1pt, scale: 0.5)
    txt((xa + xb) / 2, y - 22, lab, size: 8pt)
  }
  band(75, 210, 420, [紫外])
  band(75, 420, 590, [可见光])
  band(75, 590, 1010, [红外])
  // 分界线
  pl(((420, 50), (420, Y1)), stroke: st(ink, 0.7pt))
  pl(((590, 50), (590, Y1)), stroke: st(ink, 0.7pt))

  // ================= 5766 K 黑体曲线（虚线） =================
  let bb = ()
  for i in range(0, 70) {
    let lam = 0.15 + i * 0.042
    // 归一化普朗克峰值在 λ≈0.5 μm
    let v = 0.2 * calc.pow(0.5 / lam, 5) * (calc.exp(3.0) - 1) / (calc.exp(calc.min(3.0 * 0.5 / lam, 40)) - 1)
    bb.push((px(lam), py(v)))
  }
  curve(bb, stroke: st(ink, 1.3pt, dash: (9pt, 5pt)))
  // 黑体标注
  txt(1170, 870, [黑体], size: 8pt, anchor: "west")
  txt(1170, 915, [5766 K], size: 8pt, anchor: "west")
  pl(((1160, 900), (1090, 990)), stroke: st(ink, 0.9pt))
  arr((1080, 1000), (960, 1050), t: 1.0pt, scale: 0.55)

  // ================= 地球大气层中看到的太阳（实线，带吸收带） =================
  // 用折线近似，在特征吸收波长处下凹
  let sun = ((0.18, 0), (0.25, 0.012), (0.30, 0.035), (0.35, 0.07), (0.38, 0.085), (0.40, 0.11),
    (0.42, 0.15), (0.45, 0.155), (0.48, 0.145), (0.52, 0.14), (0.56, 0.16), (0.60, 0.15),
    (0.64, 0.165), (0.68, 0.155), (0.72, 0.125), (0.76, 0.12), (0.78, 0.10), (0.80, 0.12),
    (0.83, 0.13), (0.86, 0.115), (0.89, 0.07), (0.91, 0.08), (0.93, 0.135), (0.95, 0.14),
    (0.97, 0.10), (0.99, 0.06), (1.02, 0.035), (1.06, 0.05), (1.10, 0.108), (1.13, 0.105),
    (1.16, 0.07), (1.19, 0.05), (1.22, 0.075), (1.26, 0.085), (1.30, 0.098), (1.35, 0.098),
    (1.40, 0.06), (1.45, 0.062), (1.50, 0.07), (1.55, 0.065), (1.60, 0.058), (1.65, 0.062),
    (1.70, 0.055), (1.76, 0.06), (1.82, 0.045), (1.88, 0.042), (1.92, 0.058), (1.97, 0.055),
    (2.02, 0.05), (2.08, 0.045), (2.15, 0.04), (2.22, 0.032), (2.30, 0.03), (2.38, 0.028),
    (2.45, 0.02), (2.52, 0.026), (2.58, 0.02), (2.65, 0.018), (2.72, 0.016), (2.80, 0.012),
    (2.90, 0.008), (3.0, 0.005))
  let sunpts = sun.map(p => (px(p.at(0)), py(p.at(1))))
  pl(sunpts, stroke: st(ink, 1.2pt))

  // 吸收带标签
  txt(130, 1100, [O#sub[3]], size: 7pt)
  txt(330, 900, [O#sub[3]], size: 7pt)
  txt(495, 700, [O#sub[3]], size: 7pt)
  txt(520, 1085, [H#sub[2]O], size: 7pt)
  txt(545, 1060, [H#sub[2]O], size: 7pt)
  txt(560, 1115, [H#sub[2]O], size: 7pt)
  txt(610, 1125, [H#sub[2]O], size: 7pt)
  txt(650, 1100, [H#sub[2]O], size: 7pt)
  txt(930, 1030, [H#sub[2]O], size: 7pt)
  txt(990, 1030, [CO#sub[2]], size: 7pt)
  txt(1230, 1090, [H#sub[2]O], size: 7pt)
  txt(1410, 1110, [H#sub[2]O, CO#sub[2]], size: 7pt)
  // 标注主曲线：地球大气层中看到的太阳
  pl(((760, 780), (680, 810)), stroke: st(ink, 0.9pt))
  txt(770, 770, [地球大气层中看到的太阳], size: 8pt, anchor: "west")

  // ================= 右上插图：典型灰体 =================
  txt(1260, 40, [典型灰体], size: 8pt)
  // 插图坐标轴
  arr((1030, 560), (1030, 140), t: 1.4pt, scale: 0.55)
  arr((1030, 560), (1700, 560), t: 1.4pt, scale: 0.55)
  txt(1050, 190, [$e_lambda$], size: 8pt)
  txt(1680, 610, [$lambda$], size: 8pt)
  // 黑体实线
  let in1 = ()
  for i in range(0, 40) {
    let lam = 0.08 + i * 0.03
    let v = 0.37 * calc.pow(0.14 / lam, 5) * (calc.exp(3.0) - 1) / (calc.exp(calc.min(3.0 * 0.14 / lam, 40)) - 1)
    in1.push((1040 + lam * 2300, 550 - v * 900))
  }
  curve(in1, stroke: st(ink, 1.4pt))
  // 灰体虚线（0.6 倍）
  let in2 = ()
  for i in range(0, 40) {
    let lam = 0.08 + i * 0.03
    let v = 0.6 * 0.37 * calc.pow(0.14 / lam, 5) * (calc.exp(3.0) - 1) / (calc.exp(calc.min(3.0 * 0.14 / lam, 40)) - 1)
    in2.push((1040 + lam * 2300, 550 - v * 900))
  }
  curve(in2, stroke: st(ink, 1.3pt, dash: (9pt, 5pt)))
  // 标注
  txt(1310, 235, [黑体], size: 8pt, anchor: "west")
  pl(((1300, 250), (1260, 300), (1220, 320)), stroke: st(ink, 0.9pt))
  txt(1370, 320, [$epsilon = 0.6$ 的灰体], size: 8pt, anchor: "west")
  pl(((1350, 345), (1290, 360), (1230, 370)), stroke: st(ink, 0.9pt))
  // ε_λb 与 ε_λ = 0.6 ε_λb 水平标记
  pl(((1235, 455), (1400, 455)), stroke: st(ink, 0.9pt))
  txt(1405, 445, [$e_(lambda b)$], size: 8pt, anchor: "west")
  pl(((1235, 500), (1480, 500)), stroke: st(ink, 0.9pt))
  txt(1490, 500, [$e_lambda = 0.6 e_(lambda b)$], size: 8pt, anchor: "west")
})
