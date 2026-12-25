// =====================================================================
// 图 13.3 —— (a) 飞机噪声衰减的线性理论 vs N/L 理论（观测点）
//           (b) Atlas-D 152 mm 炮的倍频程谱（两种测量距离）
// 原图：figures/fig_13.3.png（1040×536 px）
//   (a) 上：R₁→R₂，横轴 0–10 kHz，纵轴 Attenuation (dB) 0–12+
//       下：R₂→R₃；虚线 Linear，实线 N/L，空心圆观测点
//   (b) 左右两幅：纵轴 dB（0–120+），横轴 Hz（37.5–4800），实线/虚线/三角形实验点
// 坐标沿用原图像素（左上原点，y 向下）；曲线按解析近似采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1040
#let H = 536
#let u = 15 / W
#set page(width: 15cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)
#let pl(pts, stroke: 1.5pt, dash: ()) = {
  if dash.len() > 0 {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1.4pt, dash: dash))
  } else {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)
  }
}

// (a) 框：x∈[0,10] kHz → px 70..400；上半 y 0..12 → px 300..60；下半 0..8 → px 500..330
#let AX(k) = 70 + (400 - 70) * k / 10
#let AY1(v) = 300 - (300 - 60) * v / 12
#let AY2(v) = 500 - (500 - 330) * v / 8
// (b) 两幅：x 频率点位：37.5,75,150,300,600,1200,2400,4800（按倍频程等距）
#let BX(i, x0) = x0 + (i) * 62
#let BY(v, ybase) = ybase - 3.0 * v

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) =================
  draw.content(P(45, 28), text(size: 12pt)[(a)], anchor: "center")
  draw.content(P(112, 74), text(size: 9.5pt)[四发飞机数据], anchor: "west")
  draw.content(P(112, 92), text(size: 9.5pt)[262 m / 345 m / 501 m], anchor: "west")
  // 上半框
  draw.rect(P(70, 60), P(400, 300), stroke: 1.2pt)
  draw.line(P(70, 300), P(400, 300), stroke: 0.9pt)
  for i in range(0, 6) {
    let k = i * 2
    draw.line(P(AX(k), 300), P(AX(k), 290), stroke: 0.9pt)
    draw.content(P(AX(k), 318), text(size: 9pt)[#k], anchor: "center")
  }
  for v in (0, 2, 4, 6, 8, 10, 12) {
    draw.line(P(70, AY1(v)), P(80, AY1(v)), stroke: 0.9pt)
    draw.content(P(63, AY1(v)), text(size: 9pt)[#v], anchor: "east")
  }
  draw.content(P(52, 180), rotate(-90deg, reflow: true, text(size: 10.5pt, weight: "bold")[衰减（dB）]), anchor: "center")
  draw.content(P(240, 110), text(size: 10pt)[R#sub[1] → R#sub[2]], anchor: "center")
  draw.content(P(288, 175), text(size: 10pt)[线性], anchor: "center")
  let l1 = ()
  let n1 = ()
  for i in range(0, 101) {
    let k = 10 * i / 100
    // Linear 虚线：近似指数增长，到 10 kHz 约 20 dB（超出框顶）
    l1.push((AX(k), AY1(1.0 + 0.35 * calc.pow(k, 1.55))))
    n1.push((AX(k), AY1(8.4 + 0.12 * k + 0.008 * k * k)))
  }
  pl(l1, stroke: 1.5pt, dash: (6pt, 4pt))
  pl(n1, stroke: 1.6pt)
  draw.content(P(360, 225), text(size: 10pt)[N / L], anchor: "center")
  for (k, v) in ((2.2, 8.6), (2.7, 8.9), (3.4, 8.7), (4.2, 9.1), (5.2, 9.3), (6.3, 10.0), (7.6, 9.5)) {
    draw.circle(P(AX(k), AY1(v)), radius: 2.8 * u, fill: white, stroke: 1.2pt)
  }
  // 上框右轴刻度
  for (lab, v) in (("8", 12), ("6", 10), ("4", 8), ("2", 6), ("0", 4)) {
    if v == 4 { break }
    draw.line(P(400, AY1(v)), P(410, AY1(v)), stroke: 0.9pt)
    draw.content(P(418, AY1(v)), text(size: 9pt)[#lab], anchor: "west")
  }

  // 下半框
  draw.rect(P(70, 330), P(400, 500), stroke: 1.2pt)
  for i in range(0, 6) {
    let k = i * 2
    draw.line(P(AX(k), 500), P(AX(k), 510), stroke: 0.9pt)
    draw.content(P(AX(k), 528), text(size: 9pt)[#k], anchor: "center")
  }
  draw.content(P(230, 520), text(size: 10.5pt)[kHz], anchor: "center")
  for v in (0, 2, 4, 6, 8) {
    draw.line(P(70, AY2(v)), P(80, AY2(v)), stroke: 0.9pt)
    draw.content(P(63, AY2(v)), text(size: 9pt)[#v], anchor: "east")
  }
  draw.content(P(108, 392), text(size: 10pt)[R#sub[2] → R#sub[3]], anchor: "center")
  let l2 = ()
  let n2 = ()
  for i in range(0, 101) {
    let k = 10 * i / 100
    l2.push((AX(k), AY2(1.0 + 0.33 * calc.pow(k, 1.55))))
    n2.push((AX(k), AY2(0.8 + 0.17 * k + 0.004 * k * k)))
  }
  pl(l2, stroke: 1.5pt, dash: (6pt, 4pt))
  pl(n2, stroke: 1.6pt)
  draw.content(P(332, 440), text(size: 10pt)[N / L], anchor: "center")
  for (k, v) in ((2.4, 0.6), (3.2, 1.1), (3.8, 1.0), (4.6, 1.1), (5.4, 1.5), (6.5, 2.0), (7.8, 2.2), (9.2, 2.5), (8.8, 1.8)) {
    draw.circle(P(AX(k), AY2(v)), radius: 2.8 * u, fill: white, stroke: 1.2pt)
  }

  // ================= (b) =================
  draw.content(P(545, 84), text(size: 12pt)[(b)], anchor: "center")
  draw.content(P(575, 84), text(size: 12pt)[Atlas-D 倍频程谱], anchor: "west")
  let panels = ((525, 760, 2148, 7211), (795, 1030, 1250, 5257))
  for (j, (x0, x1, lab1, lab2)) in panels.enumerate() {
    let ymid = 268
    draw.rect(P(x0, 92), P(x1, ymid), stroke: 1.2pt)
    let yb = ymid
    for i in range(0, 8) {
      let xp = x0 + (x1 - x0) * i / 7
      draw.line(P(xp, yb), P(xp, yb + 8), stroke: 0.8pt)
    }
    for (lab, i) in (("37.5", 0), ("300", 3), ("2400", 6)) {
      let xp = x0 + (x1 - x0) * i / 7
      draw.content(P(xp, yb + 24), text(size: 9pt)[#lab], anchor: "center")
    }
    for (lab, i) in (("75", 1), ("600", 4), ("4800", 7)) {
      let xp = x0 + (x1 - x0) * i / 7
      draw.content(P(xp, yb + 50), text(size: 9pt)[#lab], anchor: "center")
    }
    draw.content(P(x1 - 4, yb + 72), text(size: 10pt)[Hz], anchor: "east")
    for (lab, v) in (("0", 0), ("50", 50), ("100", 100)) {
      let yp = yb - 3.0 * v * 0.85
      draw.line(P(x0, yp), P(x0 - 8, yp), stroke: 0.9pt)
      draw.content(P(x0 - 12, yp), text(size: 9pt)[#lab], anchor: "east")
    }
    if j == 0 {
      draw.content(P(552, 150), text(size: 10.5pt)[dB], anchor: "center")
    }
    // 两个距离的曲线：上（实线 + 三角）、下（实线 + 短虚线延伸）
    let up = ()
    let lo = ()
    let upd = ()
    let lod = ()
    for i in range(0, 8) {
      let x = x0 + (x1 - x0) * i / 7
      // 高频轻微下降
      let vup = 108 - 0.55 * i - 0.18 * i * i
      let vlo = 100 - 1.2 * i - 0.38 * i * i
      up.push((x, yb - 0.85 * 3.0 * vup / 1.0 * 0.5))
      lo.push((x, yb - 0.85 * 3.0 * vlo / 1.0 * 0.5))
    }
    // 直接按像素定位（相对面板宽）
    up = ()
    lo = ()
    for i in range(0, 8) {
      let x = x0 + (x1 - x0) * i / 7
      up.push((x, 132 + 1.5 * i + 0.55 * i * i))
      lo.push((x, 160 + 4.0 * i + 2.2 * i * i))
    }
    pl(up, stroke: 1.6pt)
    pl(lo, stroke: 1.6pt)
    // 虚线延伸
    draw.line(P(lo.at(6).at(0), lo.at(6).at(1)), P(x1 - 2, yb - 35), stroke: (paint: black, thickness: 1.4pt, dash: (6pt, 4pt)))
    // 三角实验点
    for i in range(0, 8) {
      let x = x0 + (x1 - x0) * i / 7
      let yu = 130 + 1.5 * i + 0.55 * i * i + 2.0 * calc.sin(i * 1.7 + j)
      draw.line(P(x, yu - 5), P(x + 4, yu + 4), P(x - 4, yu + 4), close: true, fill: black, stroke: none)
    }
    draw.content(P(x0 + 85, 118), text(size: 10.5pt)[#lab1 m], anchor: "center")
    draw.content(P(x0 + 40, 190), text(size: 10.5pt)[#lab2 m], anchor: "center")
  }
})
