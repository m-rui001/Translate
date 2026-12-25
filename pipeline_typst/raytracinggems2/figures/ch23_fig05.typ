// ============================================================
// 图 23-5：updateReservoir 与 mergeReservoirs 伪代码
//（884×602 像素）。顶部保留原图裁切处的一行英文残句。
// ============================================================
#set page(width: 884pt, height: 602pt, margin: 0pt)
#set text(font: ("Consolas", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let code(y, s) = draw.content(P(16, y), anchor: "west", text(font: "Consolas", size: 12.5pt, raw(s)))

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(884, 602), fill: white, stroke: none)
  // 顶部残句
  draw.content(P(30, 18), anchor: "west", text(font: ("Times New Roman", "Noto Sans SC"), size: 17pt)[number of independent reservoirs in each voxel.])
  let y0 = 64; let dy = 25
  for x in (150, 175, 200, 225, 250, 275) {
    draw.line(P(x, 50), P(x, 580), stroke: 0.8pt + rgb(215, 215, 215))
  }
  code(y0 + 0 * dy, "void updateReservoir(Reservoir& r, float w, Color c, vec3 P, vec3 n, Material m) {")
  code(y0 + 1 * dy, "  r.wSum += w;")
  code(y0 + 2 * dy, "  if (rand() < w / r.wSum) {")
  code(y0 + 3 * dy, "    r.sample.position = P;")
  code(y0 + 4 * dy, "    r.sample.normal = n;")
  code(y0 + 5 * dy, "    r.sample.emission = c;")
  code(y0 + 6 * dy, "    r.sample.pdf = lightPdf(P, n, m);")
  code(y0 + 7 * dy, "    r.w = w;")
  code(y0 + 8 * dy, "  }")
  code(y0 + 9 * dy, "  r.M++;")
  code(y0 + 10 * dy, "}")
  code(y0 + 11 * dy, "void mergeReservoirs(Reservoir& r, const Reservoir& other) {")
  code(y0 + 12 * dy, "  r.wSum += other.wSum;")
  code(y0 + 13 * dy, "  if (rand() < other.w / r.wSum) {")
  code(y0 + 14 * dy, "    r = other;")
  code(y0 + 15 * dy, "  } else {")
  code(y0 + 16 * dy, "    r.w = r.w / r.wSum * other.wSum;")
  code(y0 + 17 * dy, "  }")
  code(y0 + 18 * dy, "  r.M += other.M;")
  code(y0 + 19 * dy, "}")
  draw.line(P(14, 586), P(870, 586), stroke: 4pt + rgb(0, 71, 49))
})
