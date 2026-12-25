// =====================================================================
// 图 12.2 —— 局部小波（wavelets）在非均匀波形上的传播速度差异示意
// 原图：figures/fig_12.2.png（784×222 px）
//   纵轴 p，横轴 t or τ；波形上标注 P、P'、Q'、Q 及右侧说明文字
// 坐标沿用原图像素（左上原点，y 向下）；波形由关键点平滑插值。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 784
#let H = 222
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)

// 关键点余弦插值
#let keys = ((55, 88), (80, 62), (105, 52), (130, 58), (155, 68), (180, 72), (205, 64), (230, 58), (245, 68), (252, 82), (258, 100), (270, 122), (290, 142), (312, 148), (332, 140), (342, 128), (352, 108), (365, 82), (385, 50), (405, 32), (425, 30), (450, 48), (475, 78))
#let interp(keys, x) = {
  let k = 0
  while k < keys.len() - 2 and x > keys.at(k + 1).at(0) { k += 1 }
  let a = keys.at(k)
  let b = keys.at(k + 1)
  let t = (x - a.at(0)) / (b.at(0) - a.at(0))
  let tt = (1 - calc.cos(calc.pi * t)) / 2
  a.at(1) + (b.at(1) - a.at(1)) * tt
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(42, 18), P(42, 138), stroke: 1.2pt)
  draw.content(P(28, 18), text(size: 12pt, style: "italic")[p], anchor: "center")
  draw.line(P(42, 130), P(510, 130), stroke: 1.2pt)
  draw.line(P(510, 130), P(495, 124), stroke: 1.1pt)
  draw.line(P(510, 130), P(495, 136), stroke: 1.1pt)
  draw.content(P(525, 140), text(size: 12pt)[t 或 τ], anchor: "west")

  // 波形曲线
  let w = ()
  for i in range(0, 361) {
    let x = 55 + 420 * i / 360
    w.push((x, interp(keys, x)))
  }
  draw.line(..w.map(p => P(p.at(0), p.at(1))), stroke: 1.8pt)

  // 四个标记点（黑点）
  draw.circle(P(245, 68), radius: 3.4 * u, fill: black, stroke: none)
  draw.circle(P(258, 100), radius: 3.4 * u, fill: black, stroke: none)
  draw.circle(P(342, 128), radius: 3.4 * u, fill: black, stroke: none)
  draw.circle(P(338, 146), radius: 3.4 * u, fill: black, stroke: none)
  // 标注
  draw.content(P(232, 55), text(size: 11pt)[P], anchor: "west")
  draw.content(P(268, 106), text(size: 11pt)[P'], anchor: "west")
  draw.content(P(358, 132), text(size: 11pt)[Q'], anchor: "west")
  draw.content(P(320, 166), text(size: 11pt)[Q], anchor: "center")

  // 右侧说明文字
  draw.content(P(528, 46), text(size: 11pt)[子波 P、P' 与 Q、Q'], anchor: "west")
  draw.content(P(528, 78), text(size: 11pt)[以不同速度传播], anchor: "west")
  draw.content(P(528, 110), text(size: 11pt)[相对于周围流体], anchor: "west")
})
