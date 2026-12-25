// =====================================================================
// 图 7.21 —— 含给定命题数句子的平均阅读时间与回忆命题数
// 原图：figures/7.21.png（761×755 px）
// 横轴：句子中的命题数（2–9）；纵轴：阅读时间（秒，8–21）。
// 红色：受试者回忆；青色：呈现给受试者。十字为数据点，线为拟合回归。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 761
#set page(width: W*1cm, height: 755 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let R = rgb("#FF0000")
#let C = rgb("#00FFFF")
#let d-red = ((160,637),(238,559),(317,590),(450,392),(552,369),(630,54),(709,154))
#let d-cyan = ((525,463),(630,363),(474,469),(552,505),(395,532),(316,611))

#let plus(pts, col) = for (x, y) in pts {
  draw.line(P(x - 8, y), P(x + 8, y), stroke: 1pt + col)
  draw.line(P(x, y - 8), P(x, y + 8), stroke: 1pt + col)
}

#context canvas({
  draw.rect(P(0, 0), P(761, 755), fill: white, stroke: none)
  draw.line(P(137, 30), P(137, 661), stroke: 1.1pt + K)
  draw.line(P(137, 660), P(732, 660), stroke: 1.1pt + K)
  for (i, t) in ("2", "3", "4", "5", "6", "7", "8", "9").enumerate() {
    let x = 159.5 + i * 78.5
    draw.line(P(x, 660), P(x, 667), stroke: 1pt + K)
    draw.content(P(x, 692), [#t], anchor: "center")
  }
  for (y, t) in ((68.5, "20"), (176.5, "18"), (284.5, "16"), (392.5, "14"), (500.5, "12"), (608.5, "10")) {
    draw.line(P(130, y), P(137, y), stroke: 1pt + K)
    draw.content(P(124, y), [#t], anchor: "east")
  }
  draw.content(P(435, 725), [句子中的命题], anchor: "center")
  draw.content(P(44, 350), text(rotate(-90deg, reflow: true)[阅读时间（秒）]), anchor: "center")
  // 拟合线
  draw.line(P(186, 655), P(700, 165), stroke: 1.2pt + R)
  draw.line(P(292, 642), P(709, 388), stroke: 1.2pt + C)
  plus(d-cyan, C)
  plus(d-red, R)
  // 图例
  draw.rect(P(158, 50), P(178, 70), fill: R, stroke: 0.9pt + K)
  draw.content(P(195, 60), [受试者回忆], anchor: "west")
  draw.rect(P(158, 87), P(178, 107), fill: C, stroke: 0.9pt + K)
  draw.content(P(195, 97), [呈现给受试者], anchor: "west")
})
