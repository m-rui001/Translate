// =====================================================================
// 图 8.3 —— (a) 指向性图样 (b) 声压级随距离的衰减
// 原图：figures/fig_8.3.png（998×605 px）
//   (a) 三个角度子图，横轴 ANGLE–DEG，纵轴 NORMALIZED PRESSURE LEVEL–DB（0–40，向下为正）
//       实线 THEORY，空心圆 EXPERIMENT
//   (b) 右图：横轴 RANGE–YD（对数，0.2–200），纵轴 SOUND PRESSURE LEVEL–DB RE 1 μBAR（0–120）
//       三条曲线：418+482 kHz 载波（方框）、64 kHz 差频（圆）、900 kHz 和频（三角）
//       实线 THEORY，虚线 SPHERICAL SPREADING；底部标注 3α²/4λc、2α²/λc、4α²/λc
// 坐标沿用原图像素（左上原点，y 向下）；曲线按解析近似采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 998
#let H = 605
#let u = 15 / W
#set page(width: 15cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)

// (a) 三子图框：x 范围与 y 范围
#let A = ((65, 185), (270, 390), (475, 595))
#let AY(n) = 330 - (330 - 35) * n / 40 // 归一化 dB，0 在顶部
#let AX(i, deg) = A.at(i).at(0) + (A.at(i).at(1) - A.at(i).at(0)) * deg / 6

// (b) 框：log range∈[0.2,200] → px 655..995；SPL∈[0,120] → px 555..35
#let BX(r) = 655 + (995 - 655) * (calc.log(r, base: 10) - calc.log(0.2, base: 10)) / 3
#let BY(v) = 555 - (555 - 35) * v / 120

// (a) 三个子图的角度响应曲线（含零陷与旁瓣）
#let resp(i, deg) = {
  if i == 0 {
    // 主瓣指数衰减 + 在 3.2° 处零陷后回升
    3.0 * deg * deg + 8 * calc.exp(-calc.pow((deg - 3.05) / 0.15, 2))
  } else if i == 1 {
    6.5 * deg + 1.8 * deg * deg
  } else {
    8.5 * deg + 0.6 * deg * deg
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) =================
  draw.circle(P(105, 22), radius: 3.2 * u, fill: white, stroke: 1.2pt)
  draw.circle(P(123, 22), radius: 3.2 * u, fill: white, stroke: 1.2pt)
  draw.circle(P(141, 22), radius: 3.2 * u, fill: white, stroke: 1.2pt)
  draw.circle(P(159, 22), radius: 3.2 * u, fill: white, stroke: 1.2pt)
  draw.circle(P(177, 22), radius: 3.2 * u, fill: white, stroke: 1.2pt)
  draw.content(P(225, 22), text(size: 8.5pt, weight: "bold")[实验], anchor: "west")
  draw.line(P(105, 40), P(170, 40), stroke: 1.6pt)
  draw.content(P(225, 40), text(size: 8.5pt, weight: "bold")[理论], anchor: "west")

  for i in range(0, 3) {
    let x0 = A.at(i).at(0)
    let x1 = A.at(i).at(1)
    draw.line(P(x0, 35), P(x0, 330), stroke: 1.2pt)
    draw.line(P(x0, 330), P(x1, 330), stroke: 1.2pt)
    // 刻度 0,2,4,6
    for d in (0, 2, 4, 6) {
      draw.line(P(AX(i, d), 330), P(AX(i, d), 340), stroke: 1pt)
      draw.content(P(AX(i, d), 352), text(size: 8pt)[#d], anchor: "center")
    }
    // 曲线
    let pts = ()
    for k in range(0, 121) {
      let deg = 6 * k / 120
      pts.push((AX(i, deg), AY(resp(i, deg))))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.6pt)
    // 实验点
    for k in range(0, 25) {
      let deg = 0.1 + k * 0.245
      let v = resp(i, deg) + (if i == 0 and deg > 3.0 { -2.0 * calc.sin((deg - 3.0) * 6) } else { 0.6 * calc.sin(k * 1.7) })
      draw.circle(P(AX(i, deg), AY(v)), radius: 3.4 * u, fill: white, stroke: 1.1pt)
    }
    draw.content(P((x0 + x1) / 2, 390), text(size: 9pt, weight: "bold")[角度 – °], anchor: "center")
    draw.content(P((x0 + x1) / 2, 520), text(size: 9.5pt)[#("(" + ("a","b","c").at(i) + ")")], anchor: "center")
  }
  // (a) 纵轴
  for d in (0, 5, 10, 15, 20, 25, 30, 35, 40) {
    draw.line(P(65, AY(d)), P(56, AY(d)), stroke: 1pt)
    draw.content(P(50, AY(d)), text(size: 8pt)[#d], anchor: "east")
  }
  draw.content(P(30, 450), rotate(-90deg, reflow: true, text(size: 9pt, weight: "bold")[归一化声压级 – dB]), anchor: "center")

  // ================= (b) =================
  draw.rect(P(655, 35), P(995, 555), stroke: 1.2pt)
  // x 轴对数刻度
  for (lab, r) in (("0.2", 0.2), ("0.5", 0.5), ("1", 1), ("3", 3), ("5", 5), ("7", 7), ("10", 10), ("30", 30), ("50", 50), ("100", 100), ("200", 200)) {
    draw.line(P(BX(r), 555), P(BX(r), 544), stroke: 0.8pt)
    draw.content(P(BX(r), 572), text(size: 7.5pt)[#lab], anchor: "center")
  }
  draw.content(P(825, 595), text(size: 9pt, weight: "bold")[距离 – yd], anchor: "center")
  // y 轴刻度 0..120 步长 10
  for v in range(0, 13) {
    let val = v * 10
    draw.line(P(655, BY(val)), P(644, BY(val)), stroke: 0.8pt)
    draw.content(P(640, BY(val)), text(size: 7.5pt)[#val], anchor: "east")
  }
  draw.content(P(628, 295), rotate(-90deg, reflow: true, text(size: 8.5pt, weight: "bold")[声压级 – dB（re 1 μbar）]), anchor: "center")

  // 三条 theory 曲线与 spherical spreading 虚线
  // 载波：高值 ~110，起始凹后 ~90–105 缓降
  let c1 = ()
  let c2 = ()
  let c3 = ()
  for i in range(0, 201) {
    let lr = calc.log(0.2, base: 10) + 3 * i / 200
    let r = calc.pow(10, lr)
    let x = BX(r)
    // 载波曲线：r<0.35 有尖峰 dip，之后平缓下降
    let v1 = 110 - 8 * calc.log(r / 0.35, base: 10) - 20 * calc.exp(-calc.pow((calc.log(r, base: 10) - calc.log(0.22, base: 10)) / 0.05, 2))
    v1 = calc.min(v1, 112)
    c1.push((x, BY(calc.max(v1, 15))))
    // 差频：~50 平台缓降，大距离变陡
    let v2 = 50 - 4 * calc.log(r / 0.5, base: 10) - 22 * calc.pow(calc.max(calc.log(r, base: 10) - calc.log(30, base: 10), 0), 1.5) / 2.2
    c2.push((x, BY(calc.max(v2, 24))))
    // 和频：~84 平台缓降
    let v3 = 84 - 7 * calc.log(r / 0.5, base: 10) - 3 * calc.pow(calc.max(calc.log(r, base: 10) - calc.log(20, base: 10), 0), 2)
    c3.push((x, BY(calc.max(v3, 0))))
  }
  draw.line(..c1.map(p => P(p.at(0), p.at(1))), stroke: 1.6pt)
  draw.line(..c2.map(p => P(p.at(0), p.at(1))), stroke: 1.6pt)
  draw.line(..c3.map(p => P(p.at(0), p.at(1))), stroke: 1.6pt)
  // 球面扩散虚线（三条约 -6 dB/倍程）
  draw.line(P(BX(0.5), BY(115)), P(BX(200), BY(62)), stroke: (paint: black, thickness: 1.3pt, dash: (7pt, 4pt)))
  draw.line(P(BX(0.5), BY(100)), P(BX(100), BY(58)), stroke: (paint: black, thickness: 1.3pt, dash: (7pt, 4pt)))
  draw.line(P(BX(0.5), BY(69)), P(BX(100), BY(28)), stroke: (paint: black, thickness: 1.3pt, dash: (7pt, 4pt)))

  // 实验点
  for (r, v) in ((2.0, 88), (22, 50)) { draw.rect(P(BX(r) - 3, BY(v) - 3), P(BX(r) + 3, BY(v) + 3), fill: white, stroke: 1.2pt) }
  for (r, v) in ((0.4, 49), (0.8, 49.5), (1.5, 48.5), (2.5, 47), (4.2, 45), (6.5, 42), (10, 40), (18, 37), (28, 34), (35, 33)) {
    draw.circle(P(BX(r), BY(v)), radius: 3.2 * u, fill: white, stroke: 1.2pt)
  }
  for (r, v) in ((0.4, 83), (0.8, 84), (1.6, 82), (3.5, 78), (6.5, 73), (12, 68), (25, 56)) {
    draw.line(P(BX(r), BY(v) - 3), P(BX(r) + 3, BY(v) + 3), P(BX(r) - 3, BY(v) + 3), close: true, fill: white, stroke: 1.2pt)
  }

  // 图例（右上）
  draw.rect(P(750, 40), P(757, 47), fill: white, stroke: 1.2pt)
  draw.content(P(762, 45), text(size: 8pt)[418 与], anchor: "west")
  draw.content(P(762, 57), text(size: 8pt)[482 kHz 载波], anchor: "west")
  draw.content(P(762, 69), text(size: 8pt)[频率辐射均值], anchor: "west")
  draw.circle(P(754, 84), radius: 3.2 * u, fill: white, stroke: 1.2pt)
  draw.content(P(762, 84), text(size: 8pt)[64 kHz 差频], anchor: "west")
  draw.content(P(762, 96), text(size: 8pt)[频率辐射], anchor: "west")
  draw.line(P(750, 113), P(756, 108), P(756, 118), close: true, fill: white, stroke: 1.2pt)
  draw.content(P(762, 112), text(size: 8pt)[900 kHz 和频], anchor: "west")
  draw.content(P(762, 124), text(size: 8pt)[辐射], anchor: "west")
  draw.line(P(748, 138), P(760, 138), stroke: 1.5pt)
  draw.content(P(762, 138), text(size: 8pt, weight: "bold")[理论], anchor: "west")
  draw.line(P(748, 152), P(760, 152), stroke: (paint: black, thickness: 1.3pt, dash: (5pt, 3pt)))
  draw.content(P(762, 152), text(size: 8pt, weight: "bold")[球面扩展], anchor: "west")

  // 底部位置标注
  for (lab, r) in (("3α²/4λc", 0.35), ("2α²/λc", 0.9), ("4α²/λc", 2.7)) {
    draw.line(P(BX(r), 555), P(BX(r), 520), stroke: 1pt)
    draw.line(P(BX(r), 520), P(BX(r) - 3, 527), stroke: 1pt)
    draw.line(P(BX(r), 520), P(BX(r) + 3, 527), stroke: 1pt)
    draw.content(P(BX(r), 508), text(size: 7.5pt)[#lab], anchor: "center")
  }
})
