// =====================================================================
// 图 8.8 —— 强声场中的谐波生成：(a) 轴向压力 (b) 横向压力 (c) 时域脉冲串 (d) 频谱
// 原图：figures/fig_8.8.png（1039×700 px）
//   (a) 纵轴 pressure [kPa] 对数（0.1–1000），横轴 axial range [mm]（0–500）
//   (b) 纵轴 pressure [kPa] 对数（0.1–1000），横轴 transverse range [mm]（-10–10）
//   (c) 纵轴 pressure [MPa]（-2–4），横轴 time [μs]（0–5.12）
//   (d) 纵轴 spectrum [dB re max]（-40–0），横轴 frequency [MHz]（0–25）
// 坐标沿用原图像素（左上原点，y 向下）；曲线按解析近似采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1039
#let H = 700
#let u = 16 / W
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)
#let pl(pts, stroke: 1.4pt) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)

// (a) 框：x 0..500 → px 70..500；log kPa -1..3 → px 330..25
#let AX(r) = 70 + (500 - 70) * r / 500
#let AY(lp) = 330 - (330 - 25) * (lp + 1) / 4
// (b) 框：x -10..10 → px 605..1010；log kPa -1..3 → px 330..25
#let BX(d) = 605 + (1010 - 605) * (d + 10) / 20
#let BY(lp) = 330 - (330 - 25) * (lp + 1) / 4
// (c) 框：x 0..5.12 → px 70..955；y -2..4 → px 655..470
#let CX(t) = 70 + (955 - 70) * t / 5.12
#let CY(v) = 655 - (655 - 470) * (v + 2) / 6
// (d) 框：x 0..25 → px 610..1010；y 0..-40 → px 470..655
#let DX(f) = 610 + (1010 - 610) * f / 25
#let DY(db) = 470 - (470 - 655) * db / 40

// (a)/(c) 谐波轴向幅值
#let axamp(k, r) = {
  // 4 条曲线：k=0 基波最高；均在 r≈140 mm 到峰、约 400 mm 出现局部凹陷
  let peak = 2.98 - 0.14 * k
  let x0 = 130 + 8 * k
  let rise = -1 + 6.0 * calc.pow(calc.max(r - 35, 0) / (x0 - 35), 1.4)
  let lp = calc.min(rise, peak) - 0.30 * calc.max(r - x0, 0) / 300
  // 400 mm 处的凹口
  lp = lp - (0.55 - 0.05 * k) * calc.exp(-calc.pow((r - 405) / 28, 2))
  // 近场小振荡
  if r < 110 { lp = lp + 0.25 * calc.sin(0.35 * r + k) }
  calc.max(lp, -0.95)
}

// (b) 横向波束：各阶谐波在 d=0 取峰，带旁瓣
#let beam(k, d) = {
  let peak = 2.98 - 0.25 * k
  let width = 3.6 - 0.7 * k
  let main = peak - calc.pow(d / width, 2) * 1.15
  let side = 0.9 * calc.cos(calc.pi * d / 3.0 + 0.3 * k) * calc.max(calc.abs(d) - 3, 0) / 8
  let v = main + side
  // 旁瓣零陷
  v - 0.8 * calc.exp(-calc.pow((calc.abs(d) - 5.5) / 0.7, 2))
}

// (c) 时域脉冲串：尖端向上的非对称周期脉冲
#let pulse(t) = {
  let per = 0.512
  let ph = calc.rem(t, per) / per
  // 快速上升、慢速下降的尖脉冲 + 负向回升
  let a = 2.7 * calc.exp(-calc.pow((ph - 0.15) / 0.10, 2)) - 0.95 * calc.exp(-calc.pow((ph - 0.42) / 0.18, 2))
  // 整体包络（两端衰减）
  a * calc.exp(-calc.pow((t - 2.56) / 2.6, 8))
}
#let pulse2(t) = {
  // 六个尖脉冲（原图约 1.2–4.5 μs 之间）
  let sum = 0.0
  for j in range(0, 7) {
    let t0 = 0.85 + j * 0.512
    sum = sum + 2.65 * calc.exp(-calc.pow((t - t0) / 0.055, 2)) - 0.95 * calc.exp(-calc.pow((t - t0 - 0.12) / 0.11, 2))
  }
  sum
}

// (d) 谱梳：基频 2.2 MHz 的等间隔峰，幅度递减
#let comb(f) = {
  let pk = 0
  for j in range(1, 12) {
    let f0 = j * 2.15
    let amp = -1.2 * j + 0.6
    pk = calc.max(pk, amp - calc.pow((f - f0) / 0.15, 2) * 6)
  }
  pk
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) =================
  draw.rect(P(70, 25), P(500, 330), stroke: 1.2pt)
  for i in range(0, 6) {
    let r = i * 100
    draw.line(P(AX(r), 330), P(AX(r), 342), stroke: 1pt)
    draw.content(P(AX(r), 358), text(size: 9pt)[#r], anchor: "center")
  }
  draw.content(P(285, 395), text(size: 10pt)[axial range [mm]], anchor: "center")
  for (lab, lp) in (("0.1", -1), ("1", 0), ("10", 1), ("100", 2), ("1000", 3)) {
    draw.line(P(70, AY(lp)), P(58, AY(lp)), stroke: 1pt)
    draw.content(P(52, AY(lp)), text(size: 9pt)[#lab], anchor: "east")
  }
  draw.content(P(24, 180), rotate(-90deg, reflow: true, text(size: 10pt)[pressure [kPa]]), anchor: "center")
  draw.content(P(470, 45), text(size: 11pt)[(a)], anchor: "center")
  for k in range(0, 4) {
    let pts = ()
    for i in range(0, 301) {
      let r = 500 * i / 300
      pts.push((AX(r), AY(axamp(k, r))))
    }
    pl(pts, stroke: 1.5pt)
  }

  // ================= (b) =================
  draw.rect(P(605, 25), P(1010, 330), stroke: 1.2pt)
  for (lab, d) in (("-10", -10), ("-5", -5), ("0", 0), ("5", 5), ("10", 10)) {
    draw.line(P(BX(d), 330), P(BX(d), 342), stroke: 1pt)
    draw.content(P(BX(d), 358), text(size: 9pt)[#lab], anchor: "center")
  }
  draw.content(P(807, 395), text(size: 10pt)[transverse range [mm]], anchor: "center")
  for (lab, lp) in (("0.1", -1), ("1", 0), ("10", 1), ("100", 2), ("1000", 3)) {
    draw.line(P(605, BY(lp)), P(593, BY(lp)), stroke: 1pt)
    draw.content(P(588, BY(lp)), text(size: 9pt)[#lab], anchor: "east")
  }
  draw.content(P(560, 180), rotate(-90deg, reflow: true, text(size: 10pt)[pressure [kPa]]), anchor: "center")
  draw.content(P(980, 45), text(size: 11pt)[(b)], anchor: "center")
  for k in range(0, 4) {
    let pts = ()
    for i in range(0, 401) {
      let d = -10 + 20 * i / 400
      pts.push((BX(d), BY(beam(k, d))))
    }
    pl(pts, stroke: 1.3pt)
  }

  // ================= (c) =================
  draw.rect(P(70, 470), P(955, 655), stroke: 1.2pt)
  for (lab, t) in (("0", 0), ("1.28", 1.28), ("2.56", 2.56), ("3.84", 3.84), ("5.12", 5.12)) {
    draw.line(P(CX(t), 655), P(CX(t), 667), stroke: 1pt)
    draw.content(P(CX(t), 684), text(size: 9pt)[#lab], anchor: "center")
  }
  draw.content(P(512, 715), text(size: 10pt)[time [μs]], anchor: "center")
  for (lab, v) in (("0", 0), ("1", 1), ("2", 2), ("3", 3), ("4", 4), ("-1", -1), ("-2", -2)) {
    draw.line(P(70, CY(v)), P(58, CY(v)), stroke: 1pt)
    draw.content(P(52, CY(v)), text(size: 9pt)[#lab], anchor: "east")
  }
  draw.content(P(24, 562), rotate(-90deg, reflow: true, text(size: 10pt)[pressure [MPa]]), anchor: "center")
  draw.content(P(920, 490), text(size: 11pt)[(c)], anchor: "center")
  let pc = ()
  for i in range(0, 601) {
    let t = 5.12 * i / 600
    pc.push((CX(t), CY(pulse2(t))))
  }
  pl(pc, stroke: 1.2pt)

  // ================= (d) =================
  draw.rect(P(610, 470), P(1010, 655), stroke: 1.2pt)
  for (lab, f) in (("0", 0), ("5", 5), ("10", 10), ("15", 15), ("20", 20), ("25", 25)) {
    draw.line(P(DX(f), 655), P(DX(f), 667), stroke: 1pt)
    draw.content(P(DX(f), 684), text(size: 9pt)[#lab], anchor: "center")
  }
  draw.content(P(810, 715), text(size: 10pt)[frequency [MHz]], anchor: "center")
  for (lab, db) in (("0", 0), ("-10", -10), ("-20", -20), ("-30", -30), ("-40", -40)) {
    draw.line(P(610, DY(db)), P(598, DY(db)), stroke: 1pt)
    draw.content(P(592, DY(db)), text(size: 9pt)[#lab], anchor: "east")
  }
  draw.content(P(562, 562), rotate(-90deg, reflow: true, text(size: 10pt)[spectrum [dB re max]]), anchor: "center")
  draw.content(P(980, 490), text(size: 11pt)[(d)], anchor: "center")
  let sd = ()
  for i in range(0, 801) {
    let f = 25 * i / 800
    sd.push((DX(f), DY(comb(f))))
  }
  pl(sd, stroke: 1.1pt)
})
