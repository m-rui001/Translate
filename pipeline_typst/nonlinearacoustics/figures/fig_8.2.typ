// =====================================================================
// 图 8.2 —— 焦点附近归一化复振幅 |q_n|/p₀ 与相位 ∠q_n 随 z/d 的变化
// 原图：figures/fig_8.2.png（784×487 px）
//   左纵轴振幅（0–10），右纵轴相位（0–270°），横轴 z/d（0–2）
//   实线：振幅（n=1 尖峰 10、n=2 小峰 1.5）；虚线：相位（n=1 至 180°、n=2 至 270°）
// 坐标沿用原图像素（左上原点，y 向下）；曲线按解析近似采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 784
#let H = 487
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)

#let X(z) = 100 + (720 - 100) * z / 2
#let Y(a) = 400 - (400 - 60) * a / 11
#let Yd(d) = 400 - (400 - 60) * d / 270

#let A1(z) = 1 + 9.0 * calc.exp(-calc.pow((z - 1.0) / 0.17, 2))
#let A2(z) = 0.20 + 1.30 * calc.exp(-calc.pow((z - 1.05) / 0.17, 2))
#let P1(z) = 180 * (1 - calc.exp(-0.9 * calc.pow(z, 4.5)))
#let P2(z) = 255 * (1 - calc.exp(-0.75 * calc.pow(z, 4.0)))

#let curve(f, mapx, stroke: 1.7pt, dash: ()) = {
  let pts = ()
  for i in range(0, 301) {
    let z = 2 * i / 300
    pts.push((X(z), mapx(f(z))))
  }
  if dash.len() > 0 {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1.6pt, dash: dash))
  } else {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  draw.rect(P(100, 60), P(720, 400), stroke: 1.4pt)

  // 曲线（先虚线相位，再实线幅值）
  curve(P1, Yd, dash: (10pt, 6pt))
  curve(P2, Yd, dash: (10pt, 6pt))
  curve(A1, Y)
  curve(A2, Y)

  // 左轴刻度 0,1,5,10
  for (lab, a) in (("0", 0), ("1", 1), ("5", 5), ("10", 10)) {
    draw.line(P(100, Y(a)), P(83, Y(a)), stroke: 1.3pt)
    draw.content(P(74, Y(a)), text(size: 11pt)[#lab], anchor: "east")
  }
  draw.content(P(26, 230), rotate(-90deg, reflow: true, text(size: 12pt)[Amplitude |q#sub[n]|/p#sub[0]]), anchor: "center")
  // 右轴刻度 0,90,180,270
  for (lab, d) in (("0", 0), ("90", 90), ("180", 180), ("270", 270)) {
    draw.line(P(720, Yd(d)), P(737, Yd(d)), stroke: 1.3pt)
    draw.content(P(744, Yd(d)), text(size: 11pt)[#lab], anchor: "west")
  }
  draw.content(P(776, 230), rotate(90deg, reflow: true, text(size: 12pt)[Phase ∠q#sub[n] [deg]]), anchor: "center")

  // 横轴刻度 0, 1, 2
  for (lab, z) in (("0", 0), ("1", 1), ("2", 2)) {
    draw.line(P(X(z), 400), P(X(z), 416), stroke: 1.3pt)
    draw.content(P(X(z), 438), text(size: 11.5pt)[#lab], anchor: "center")
  }
  draw.content(P(410, 470), text(size: 12pt)[z/d], anchor: "center")

  // 文字标注
  draw.content(P(530, 105), text(size: 11pt)[n=2], anchor: "center")
  draw.line(P(490, 116), P(466, 128), stroke: 1.2pt)
  draw.content(P(500, 200), text(size: 11pt)[n=1], anchor: "center")
  draw.line(P(465, 200), P(430, 220), stroke: 1.2pt)
  draw.line(P(430, 220), P(470, 255), stroke: 1.2pt)
  draw.content(P(510, 325), text(size: 11pt)[n=1], anchor: "center")
  draw.line(P(475, 320), P(450, 295), stroke: 1.2pt)
  draw.content(P(450, 360), text(size: 11pt)[n=2], anchor: "center")
  draw.line(P(430, 360), P(408, 345), stroke: 1.2pt)
})
