// ============================================================
// 图 37-7：图 37-2 的两段斜体图注（1317×321 像素）
// (a) A、B 在两介质中、路径 AB 取最短时间 -> 斯涅尔定律；
// (b) 折射率连续变化时路径 AB 为曲线。
// ============================================================
#set page(width: 1317pt, height: 321pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 24pt, style: "italic")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1317, 321), fill: white, stroke: none)
  draw.content(P(4, 32), anchor: "west",
    [Given points A and B in two media of different but homogeneous refractive indices, point P is])
  draw.content(P(4, 101), anchor: "west",
    [the point that minimizes the time taken by light to travel the path $arrow(A B)$. The law of refraction, or])
  draw.content(P(4, 170), anchor: "west",
    [Snell's law, relates the angles θ and θ to the velocities v and v or, equivalently, to the refractive])
  draw.content(P(4, 239), anchor: "west",
    [indices n and n. (b) The path $arrow(A B)$ follows a curve in a medium for which the refractive index])
})
