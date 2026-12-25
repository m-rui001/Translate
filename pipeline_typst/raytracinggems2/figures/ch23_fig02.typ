// ============================================================
// 图 23-2：directLighting 伪代码清单（849×307 像素）
// 含 Reservoir 引用、光源采样、权重更新与返回估计。
// 代码按原图逐行转录，缩进导轨用浅灰竖线示意。
// ============================================================
#set page(width: 849pt, height: 307pt, margin: 0pt)
#set text(font: ("Consolas", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)

// 逐行绘制（y 为基线中心；行间距 24）
#let code(y, s, bold: ()) = {
  draw.content(P(18, y), anchor: "west", text(font: "Consolas", size: 12pt, raw(s)))
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 307), fill: white, stroke: none)
  let y0 = 30; let dy = 24
  // 缩进导轨（浅灰）
  for x in (158, 186, 214, 242, 270) {
    draw.line(P(x, 18), P(x, 286), stroke: 0.8pt + rgb(210, 210, 210))
  }
  code(y0 + 0 * dy, "vec3 directLighting(Reservoir& r, vec3 P, vec3 n, Material m) {")
  code(y0 + 1 * dy, "  LightSample ls;")
  code(y0 + 2 * dy, "  if (sampleLight(P, n, m, ls)) {")
  code(y0 + 3 * dy, "    float w = lightWeight(ls, P, n, m);")
  code(y0 + 4 * dy, "    if (w > 0) {")
  code(y0 + 5 * dy, "      r.update(w, ls, w, r.weight);")
  code(y0 + 6 * dy, "    }")
  code(y0 + 7 * dy, "  }")
  code(y0 + 8 * dy, "  return r.weight / r.M * r.sample.lightContrib;")
  code(y0 + 9 * dy, "}")
  draw.line(P(18, 294), P(600, 294), stroke: 4pt + rgb(0, 71, 49))
})
