// =====================================================================
// 图 7.3 —— 归一化模式振幅 f_i 随整理参数 n 的变化（f₁、f₂、f₃）
// 原图：figures/fig_7.3.png（684×639 px）
//   横轴 n（0–8）；纵轴 f_i（-2.0–1.4）
//   虚线为 f_i = 1.0、0.0、-1.0 的参考水平线
// 坐标沿用原图像素（左上原点，y 向下）；三条曲线按解析近似采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 684
#let H = 639
#let u = 13 / W
#set page(width: 13cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)

// 框：n∈[0,8] → px 108..655；f∈[-2,1.4] → px 560..28
#let X(n) = 108 + (655 - 108) * n / 8
#let Y(f) = 560 - (560 - 28) * (f + 2) / 3.4

#let f1(n) = 1.75 * n * calc.exp(-1.43 * n)
#let f2(n) = if n < 1 { -0.12 * n * calc.exp(-2.5 * n) } else { 0.95 * (n - 1) * calc.exp(-1.45 * (n - 1)) }
#let f3(n) = 1 - 3.2 * calc.exp(-1.05 * n) + 1.0 * calc.exp(-0.9 * calc.pow(n - 1.5, 2))

#let pl(pts, stroke: 1.8pt, dash: ()) = {
  if dash.len() > 0 {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1.4pt, dash: dash))
  } else {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 外框
  draw.rect(P(108, 28), P(655, 560), stroke: 1.4pt)

  // 参考虚线 f=1, 0, -1
  for fv in (1.0, 0.0, -1.0) {
    draw.line(P(108, Y(fv)), P(655, Y(fv)), stroke: (paint: black, thickness: 1.3pt, dash: (12pt, 7pt)))
  }

  // 三条曲线
  for f in (f1, f2, f3) {
    let pts = ()
    for i in range(0, 321) {
      let n = 8 * i / 320
      pts.push((X(n), Y(f(n))))
    }
    pl(pts, stroke: 1.9pt)
  }

  // 曲线标注
  draw.content(P(270, 75), text(size: 11.5pt, style: "italic")[f#sub[3]], anchor: "center")
  draw.content(P(150, 155), text(size: 11.5pt, style: "italic")[f#sub[1]], anchor: "center")
  draw.content(P(285, 198), text(size: 11.5pt, style: "italic")[f#sub[2]], anchor: "center")

  // 横轴刻度 0,2,4,6,8
  for i in range(0, 5) {
    let n = i * 2
    draw.line(P(X(n), 560), P(X(n), 572), stroke: 1.2pt)
    draw.content(P(X(n), 594), text(size: 11.5pt)[#n], anchor: "center")
  }
  draw.content(P(380, 622), text(size: 12pt, weight: "bold")[n], anchor: "center")
  // 纵轴刻度 1.0, 0.0, -1.0, -2.0
  for (lab, fv) in (("1.0", 1.0), ("0.0", 0.0), ("-1.0", -1.0), ("-2.0", -2.0)) {
    draw.line(P(108, Y(fv)), P(96, Y(fv)), stroke: 1.2pt)
    draw.content(P(88, Y(fv)), text(size: 11.5pt, weight: "bold")[#lab], anchor: "east")
  }
  draw.content(P(38, 294), rotate(-90deg, reflow: true, text(size: 12pt, weight: "bold")[f#sub[i]]), anchor: "center")
})
