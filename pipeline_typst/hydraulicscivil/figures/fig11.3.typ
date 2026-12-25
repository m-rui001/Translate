// =====================================================================
// 图 11.3 —— 近壁流动的微观视图：水力光滑、过渡区、粗糙壁面
// 原图：figures/fig11.3.png（1226×256）
// 红色填充表示壁面粗糙元（随机起伏），蓝色横线为粘性底层界线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1226
#let H = 256
#let k = kit(W, H, wcm: 14.0)
#let (P, ln, arr, pl, txt, u) = (k.P, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let red = rgb("#ee2b23")
#let wblue = rgb("#1a6fc0")

// 粗糙元高度序列（三段，每段 24 个采样点，峰值高低交替）
#let rs = (
  50, 22, 40, 85, 30, 18, 55, 25, 35, 70, 20, 30, 60, 45, 55, 35, 25, 75, 50, 35, 45, 60, 40, 30,
  55, 25, 70, 30, 60, 30, 45, 65, 25, 55, 85, 30, 45, 25, 40, 70, 30, 55, 30, 65, 25, 35, 45, 25,
  65, 30, 40, 80, 35, 25, 65, 45, 35, 70, 30, 55, 25, 60, 40, 55, 25, 75, 45, 30, 60, 40, 25, 35,
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 三条粘性底层蓝色水平界线
  for yy in (108, 160, 190) {
    draw.line(P(10, yy), P(1220, yy), stroke: st(wblue, 1.4pt))
  }

  // 三段红色粗糙壁面
  let x0s = (8, 428, 848)
  for si in range(3) {
    let x0 = x0s.at(si)
    let pts = ()
    let n = 24
    for j in range(n) {
      let xx = x0 + j * (360 / (n - 1))
      let hgt = rs.at(si * 24 + j)
      pts.push(P(xx, 200 - hgt))
    }
    pts.push(P(x0 + 360, 200))
    pts.push(P(x0, 200))
    draw.line(..pts, fill: red, stroke: st(red, 0.6pt), close: true)
  }

  // 来流速度箭头与标注 v
  for (xa, xb, xv) in ((45, 125, 88), (456, 536, 500), (876, 956, 920)) {
    arr((xa, 104), (xb, 104), t: 1.3pt, scale: 0.6)
    txt(xv, 82, [$v$], size: 13pt)
  }

  // 第一段标注
  txt(310, 48, [湍流], size: 12pt)
  txt(310, 76, [区], size: 12pt)
  txt(250, 130, [黏性底层], size: 12pt, fill: wblue)
  // 第二段标注
  txt(700, 116, [湍流], size: 12pt)
  txt(700, 144, [区], size: 12pt)
  txt(650, 184, [黏性底层], size: 12pt, fill: wblue)
  // 第三段标注
  txt(1100, 160, [湍流], size: 12pt)
  txt(1100, 188, [区], size: 12pt)
  txt(1030, 214, [黏性底层], size: 12pt, fill: wblue)
})
