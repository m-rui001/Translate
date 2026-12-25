// =====================================================================
// 图 5.5 —— 和频 (a) 与差频 (b) 声压级 SPL 随传播距离 x 的分布
// 原图：figures/fig_5.5.png（736×917 px）
//   纵轴 SPL（dB re 20 μPa），范围 60–95；横轴 x（m），范围 0–5.5
//   实线：理论/拟合曲线；虚线：无衰减对照；空心圆：实验数据点
//   两组频率参数以文字块给出（f₁、f₂、f₊ / f₋）
// 坐标沿用原图像素（左上原点，y 向下）；曲线按 sinc 包络采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 736
#let H = 917
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let pline(pts, stroke: 1.5pt, dash: ()) = {
  if dash.len() > 0 {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1.3pt, dash: dash))
  } else {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)
  }
}

// 两个面板的几何：x∈[0,5.5] → px 72..712；SPL∈[60,95] → 每面板顶部/底部
// 面板 (a): y∈[60,90] → px 315..40（每 10 dB = 78.6 px）
#let axesA = (72, 712, 40, 315)
#let axesB = (72, 712, 505, 885)
#let XA(x) = 72 + (712 - 72) * x / 5.5
#let XB(x) = 72 + (712 - 72) * x / 5.5
#let YA(v) = 315 - (315 - 40) * (v - 60) / 35
#let YBv(v) = 885 - (885 - 505) * (v - 60) / 35

// 面板 (a) 数据模型：60 + 25 sin²(πx/2.55) e^{-0.06x}
#let sa(x) = 60 + 25 * calc.pow(calc.sin(calc.pi * x / 2.55), 2) * calc.exp(-0.06 * x)
#let sad(x) = 60 + 28.5 * calc.pow(calc.sin(calc.pi * x / 2.55), 2) * calc.exp(-0.06 * x)
// 面板 (b)：60 + 23 sin²(πx/2.1) e^{-0.05x}
#let sb(x) = 60 + 23 * calc.pow(calc.sin(calc.pi * x / 2.1), 2) * calc.exp(-0.05 * x)
#let sbd(x) = 60 + 26.5 * calc.pow(calc.sin(calc.pi * x / 2.1), 2) * calc.exp(-0.05 * x)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 面板 (a) 和频 =================
  draw.rect(P(72, 40), P(712, 315), stroke: 1.2pt)
  // 坐标刻度
  for i in range(0, 7) {
    let xv = i * 1.0
    let xp = XA(xv)
    draw.line(P(xp, 315), P(xp, 324), stroke: 1pt)
    draw.content(P(xp, 340), text(size: 10pt)[#i], anchor: "center")
  }
  draw.content(P(390, 368), text(size: 11.5pt, weight: "bold")[x – m], anchor: "center")
  for v in (60, 70, 80, 90) {
    let yp = YA(v)
    draw.line(P(72, yp), P(63, yp), stroke: 1pt)
    draw.content(P(56, yp), text(size: 10pt)[#v], anchor: "east")
  }
  draw.content(P(30, 185), rotate(-90deg, reflow: true, text(size: 11pt, weight: "bold")[声压级 SPL（dB re 20 μPa）]), anchor: "center")
  // 顶部小刻度
  for i in range(1, 6) {
    draw.line(P(XA(i), 40), P(XA(i), 47), stroke: 0.8pt)
  }
  // 曲线
  let ca = ()
  let cad = ()
  for i in range(0, 441) {
    let x = 5.5 * i / 440
    ca.push((XA(x), YA(sa(x))))
    cad.push((XA(x), YA(sad(x))))
  }
  pline(cad, stroke: 1.4pt, dash: (8pt, 5pt))
  pline(ca, stroke: 1.7pt)
  // 实验数据圆点（沿实线加确定性的小偏差）
  for i in range(0, 26) {
    let x = 0.12 + i * 0.205
    if x > 5.35 { break }
    let v = sa(x) + 1.6 * calc.sin(i * 2.1) * calc.sin(calc.pi * x / 2.55)
    draw.circle(P(XA(x), YA(v)), radius: 4.8 * u, fill: white, stroke: 1.2pt)
  }
  // 文字
  draw.content(P(615, 62), text(size: 11pt)[（a）和频], anchor: "center")
  draw.content(P(110, 222), text(size: 9.5pt)[f#sub[1] = 2900 Hz  (1,0)], anchor: "west")
  draw.content(P(110, 244), text(size: 9.5pt)[f#sub[2] = 165 Hz  (0,0)], anchor: "west")
  draw.content(P(110, 266), text(size: 9.5pt)[f#sub[+] = 3065 Hz  (1,0)], anchor: "west")

  // ================= 面板 (b) 差频 =================
  draw.rect(P(72, 505), P(712, 885), stroke: 1.2pt)
  for i in range(0, 7) {
    let xp = XB(i * 1.0)
    draw.line(P(xp, 885), P(xp, 894), stroke: 1pt)
    draw.content(P(xp, 912), text(size: 10pt)[#i], anchor: "center")
  }
  draw.content(P(390, 938), text(size: 11.5pt, weight: "bold")[x – m], anchor: "center")
  for v in (60, 70, 80, 90) {
    let yp = YBv(v)
    draw.line(P(72, yp), P(63, yp), stroke: 1pt)
    draw.content(P(56, yp), text(size: 10pt)[#v], anchor: "east")
  }
  draw.content(P(30, 695), rotate(-90deg, reflow: true, text(size: 11pt, weight: "bold")[声压级 SPL（dB re 20 μPa）]), anchor: "center")
  for i in range(1, 6) {
    draw.line(P(XB(i), 505), P(XB(i), 512), stroke: 0.8pt)
  }
  let cb = ()
  let cbd = ()
  for i in range(0, 441) {
    let x = 5.5 * i / 440
    cb.push((XB(x), YBv(sb(x))))
    cbd.push((XB(x), YBv(sbd(x))))
  }
  pline(cbd, stroke: 1.4pt, dash: (8pt, 5pt))
  pline(cb, stroke: 1.7pt)
  for i in range(0, 26) {
    let x = 0.12 + i * 0.205
    if x > 5.35 { break }
    let v = sb(x) + 1.6 * calc.sin(i * 1.7) * calc.sin(calc.pi * x / 2.1)
    draw.circle(P(XB(x), YBv(v)), radius: 4.8 * u, fill: white, stroke: 1.2pt)
  }
  draw.content(P(590, 530), text(size: 11pt)[（b）差频], anchor: "center")
  draw.content(P(110, 752), text(size: 9.5pt)[f#sub[1] = 2900 Hz  (1,0)], anchor: "west")
  draw.content(P(110, 774), text(size: 9.5pt)[f#sub[2] = 165 Hz  (0,0)], anchor: "west")
  draw.content(P(110, 796), text(size: 9.5pt)[f#sub[-] = 2735 Hz  (1,0)], anchor: "west")
})
