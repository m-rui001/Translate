// ============================================================
// 图 14-13：支持虚拟光源的改进路径追踪循环（伪代码）
// 坐标沿用原图 849×604 像素，框内 18 行等宽伪代码。
// ============================================================
#set page(width: 849pt, height: 604pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let lines = (
  (0, "Initialization...", true),
  (0, "for bounce ∈ {1...MAX_BOUNCES} do", false),
  (28, "Trace(ray);", false),
  (28, "if hit then", false),
  (56, "lightIntensity, lightPdf = SampleLight();", false),
  (56, "radiance += ray.throughput * EvalBrdf() * lightIntensity *", false),
  (84, "CastShadowRay() / lightPdf;", false),
  (56, "if bounce == MAX_BOUNCES then", false),
  (84, "break;", false),
  (56, "brdf, brdfPdf, ray = SampleBrdf();", false),
  (56, "throughput *= brdf / brdfPdf;", false),
  (28, "else", false),
  (56, "radiance += throughput * skyColor;", false),
  (56, "break;", false),
  (28, "Russian roulette ray termination...", true),
  (0, "return radiance;", false),
)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 604), fill: white, stroke: none)
  draw.rect(P(22, 12), P(722, 570), fill: white, stroke: 1.2pt + black)
  let y = 44
  for (ind, txt, green) in lines {
    let iskw = txt.starts-with("for ") or txt.starts-with("if ") or txt.starts-with("else") or txt.starts-with("return")
    draw.content(P(40 + ind, y), anchor: "west",
      text(font: "Consolas", size: 18.5pt, fill: if green { rgb(20, 120, 60) } else { black },
        weight: if iskw { "bold" } else { "regular" })[#raw(txt)])
    y += 33
  }
  draw.line(P(14, 586), P(836, 586), stroke: 4pt + rgb(0, 71, 49))
})
