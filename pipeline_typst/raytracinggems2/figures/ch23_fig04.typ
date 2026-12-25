// ============================================================
// 图 23-4：LightSample 与 Reservoir 结构体及 sampleLightRIS 函数
//（849×765 像素）。逐行转录伪代码，带浅灰缩进导轨。
// ============================================================
#set page(width: 849pt, height: 765pt, margin: 0pt)
#set text(font: ("Consolas", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let code(y, s) = draw.content(P(16, y), anchor: "west", text(font: "Consolas", size: 12.5pt, raw(s)))

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 765), fill: white, stroke: none)
  let y0 = 30; let dy = 25
  for x in (140, 165, 190, 215, 240, 265) {
    draw.line(P(x, 18), P(x, 742), stroke: 0.8pt + rgb(215, 215, 215))
  }
  code(y0 + 0 * dy, "struct LightSample {")
  code(y0 + 1 * dy, "  vec3  position;")
  code(y0 + 2 * dy, "  vec3  normal;")
  code(y0 + 3 * dy, "  float pdf;")
  code(y0 + 4 * dy, "  Color emission;")
  code(y0 + 5 * dy, "};")
  code(y0 + 6 * dy, "struct Reservoir {")
  code(y0 + 7 * dy, "  LightSample sample;")
  code(y0 + 8 * dy, "  float wSum;")
  code(y0 + 9 * dy, "  float w;")
  code(y0 + 10 * dy, "  int   M;")
  code(y0 + 11 * dy, "  float radius;")
  code(y0 + 12 * dy, "};")
  code(y0 + 13 * dy, "float sampleLightRIS(vec3 P, vec3 n, Material m) {")
  code(y0 + 14 * dy, "  Reservoir r;")
  code(y0 + 15 * dy, "  for (int i = 0; i < K; i++) {")
  code(y0 + 16 * dy, "    LightSample ls;")
  code(y0 + 17 * dy, "    if (!sampleLight(P, n, m, ls)) {")
  code(y0 + 18 * dy, "      continue;")
  code(y0 + 19 * dy, "    }")
  code(y0 + 20 * dy, "    float w = lightWeight(ls, P, n, m);")
  code(y0 + 21 * dy, "    r.update(w, ls, w, r.M);")
  code(y0 + 22 * dy, "  }")
  code(y0 + 23 * dy, "  return r.w / r.M * r.sample.emission / r.sample.pdf;")
  code(y0 + 24 * dy, "}")
  draw.line(P(14, 750), P(836, 750), stroke: 4pt + rgb(0, 71, 49))
})
