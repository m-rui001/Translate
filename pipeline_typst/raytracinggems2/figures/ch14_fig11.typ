// ============================================================
// 图 14-11：带俄罗斯轮盘赌终止的路径追踪循环（伪代码）
// 坐标沿用原图 849×370 像素，框内 10 行等宽伪代码。
// ============================================================
#set page(width: 849pt, height: 370pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let lines = (
  (0, "Initialization..."),
  (0, "for bounce ∈ {1...MAX_BOUNCES} do"),
  (28, "Trace ray and evaluate direct lighting..."),
  (28, "russianRoulette = luminance(throughput);"),
  (28, "if russianRoulette < rand() then"),
  (56, "break;"),
  (28, "else"),
  (56, "throughput /= russianRoulette;"),
  (0, "return radiance;"),
)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 370), fill: white, stroke: none)
  draw.rect(P(22, 12), P(722, 340), fill: white, stroke: 1.2pt + black)
  let y = 48
  for (ind, txt) in lines {
    let iskw = txt.starts-with("for ") or txt.starts-with("if ") or txt.starts-with("else") or txt.starts-with("return")
    let isc = txt.ends-with("...")
    draw.content(P(40 + ind, y), anchor: "west",
      text(font: "Consolas", size: 20pt, fill: if isc { rgb(20, 120, 60) } else { black },
        weight: if iskw { "bold" } else { "regular" })[#raw(txt)])
    y += 31
  }
  draw.line(P(14, 354), P(836, 354), stroke: 4pt + rgb(0, 71, 49))
})
