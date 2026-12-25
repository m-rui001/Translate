// ============================================================
// 图 14-7：基本路径追踪循环（伪代码）
// 原文档 849×482 像素：黑色细边框内 15 行伪代码，底部绿色分隔线。
// 用等宽字体逐行重排；关键字加粗。
// ============================================================
#set page(width: 849pt, height: 482pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)

// 伪代码行：(缩进 px, 文本)
#let lines = (
  (0, "ray = generatePrimaryRay();"),
  (0, "throughput = 1.0;"),
  (0, "radiance = 0.0;"),
  (0, "for bounce ∈ {1...MAX_BOUNCES} do"),
  (28, "Trace(ray);"),
  (28, "if hit surface then"),
  (56, "brdf, brdfPdf, ray = SampleBrdf();"),
  (56, "throughput *= brdf / brdfPdf;"),
  (28, "else"),
  (56, "radiance += throughput * skyColor;"),
  (56, "break;"),
  (0, "return radiance;"),
)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 482), fill: white, stroke: none)
  draw.rect(P(28, 14), P(700, 432), fill: white, stroke: 1.2pt + black)
  let y = 58
  for (ind, txt) in lines {
    // 关键字加粗（for/if/else/return）
    let iskw = txt.starts-with("for ") or txt.starts-with("if ") or txt.starts-with("else") or txt.starts-with("return")
    draw.content(P(50 + ind, y), anchor: "west",
      text(font: "Consolas", size: 21pt, weight: if iskw { "bold" } else { "regular" })[#raw(txt)])
    y += 31
  }
  draw.line(P(14, 462), P(836, 462), stroke: 4pt + rgb(0, 71, 49))
})
