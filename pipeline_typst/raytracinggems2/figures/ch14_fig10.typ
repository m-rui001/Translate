// ============================================================
// 图 14-10：镜面/漫反射 BRDF 采样概率的伪代码
// 坐标沿用原图 849×309 像素，框内 8 行等宽伪代码。
// ============================================================
#set page(width: 849pt, height: 309pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let lines = (
  (0, "pSpecular = getBrdfProbability();"),
  (0, "if rand(rngState) < pSpecular then"),
  (28, "brdfType = SPECULAR;"),
  (28, "throughput /= pSpecular;"),
  (0, "else"),
  (28, "brdfType = DIFFUSE;"),
  (28, "throughput /= (1 - pSpecular);"),
)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 309), fill: white, stroke: none)
  draw.rect(P(22, 12), P(722, 278), fill: white, stroke: 1.2pt + black)
  let y = 48
  for (ind, txt) in lines {
    let iskw = txt.starts-with("if ") or txt.starts-with("else")
    draw.content(P(40 + ind, y), anchor: "west",
      text(font: "Consolas", size: 20pt, weight: if iskw { "bold" } else { "regular" })[#raw(txt)])
    y += 30
  }
  draw.line(P(14, 292), P(836, 292), stroke: 4pt + rgb(0, 71, 49))
})
