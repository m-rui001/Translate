// ============================================================
// 图 20-5：带 MIS 的路径追踪代码清单（42 行）+ 两幅渲染结果
// 代码按原图逐行转录（保留缩进与行号），注释为原图绿色。
// 底部两幅为渲染场景的矢量示意（球体、发光壁灯、彩色光点）。
// 坐标沿用原图 849×1355 像素。
// ============================================================
#set page(width: 849pt, height: 1355pt, margin: 0pt)
#set text(font: ("Consolas", "Noto Sans SC"), lang: "en", size: 11.5pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let cmt = rgb(60, 150, 40)
#let kw = rgb(40, 80, 200)

// 绘制一行代码（x 起点固定 48；行号在 34）
#let ln(y, s, fill: black) = {
  draw.content(P(34, y), anchor: "east", text(font: "Arial", size: 10.5pt, fill: rgb(90, 90, 90))[#(int((y - 38) / 21) + 1)])
  draw.content(P(52, y), anchor: "west", text(font: "Consolas", size: 11.5pt, fill: fill, raw(s)))
}

// 渲染场景示意（宽 384、高 236，左上角 (x,y)）
#let scene(x, y) = {
  let w = 384; let h = 236
  draw.rect(P(x, y), P(x + w, y + h), fill: rgb(8, 8, 10), stroke: none)
  // 左墙（蓝绿色调，向里收窄）
  draw.line(..(P(x, y), P(x + 88, y + 54), P(x + 88, y + h - 48), P(x, y + h)), close: true, fill: rgb(120, 190, 210), stroke: none)
  // 右墙
  draw.line(..(P(x + w, y), P(x + w - 88, y + 54), P(x + w - 88, y + h - 48), P(x + w, y + h)), close: true, fill: rgb(155, 210, 225), stroke: none)
  // 地面
  draw.line(..(P(x, y + h), P(x + 88, y + h - 48), P(x + w - 88, y + h - 48), P(x + w, y + h)), close: true, fill: rgb(150, 205, 215), stroke: none)
  // 左侧亮窗
  draw.line(..(P(x + 20, y + 138), P(x + 70, y + 128), P(x + 70, y + 168), P(x + 20, y + 172)), close: true, fill: rgb(250, 250, 255), stroke: none)
  // 后壁彩色光点
  let dots = ((rgb(230, 30, 30), x + 110), (rgb(30, 220, 40), x + 142), (rgb(30, 50, 230), x + 175), (rgb(245, 230, 30), x + 212), (rgb(40, 230, 230), x + 250))
  for (c, dx) in dots {
    draw.circle(P(dx, y + 96), radius: 7, fill: c, stroke: none)
  }
  // 一排球体（含阴影色）
  let balls = ((x + 84, rgb(160, 160, 160)), (x + 118, rgb(55, 110, 70)), (x + 152, rgb(130, 80, 150)),
    (x + 186, rgb(50, 110, 60)), (x + 220, rgb(120, 150, 70)), (x + 254, rgb(80, 140, 90)))
  for (bx, c) in balls {
    draw.circle(P(bx, y + 186), radius: 14, fill: c, stroke: none)
    draw.circle(P(bx - 4, y + 181), radius: 6, fill: c.lighten(45%), stroke: none)
  }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 1355), fill: white, stroke: none)

  // ---- 代码行（y 间距 21）----
  ln(38, "vec3 pathtrace_mis(vec3 P, vec3 n, vec3 wo, Material m) {")
  ln(59, "  vec3 result = vec3(0), tp = vec3(1);")
  ln(80, "  while (true) {")
  ln(101, "    vec3 Le, m_wi, l_pos, l_nor;")
  ln(122, "    float l_pdf, m_pdf;")
  ln(143, "    // Light sampling", fill: cmt)
  ln(164, "    if (sample_lights(P, n, &l_pos, &l_nor, &Le, &l_pdf)) {")
  ln(185, "      vec3 l_wi = normalize(l_pos - P);")
  ln(206, "      float G=geom_fact_sa(P, l_pos, l_nor);")
  ln(227, "      float m_pdf=sample_material_pdf(m, n, wo, l_wi);")
  ln(248, "      float mis_weight=balance_heuristic(l_pdf, m_pdf*G);")
  ln(269, "      vec3 brdf=evaluate_material(m, n, wo, l_wi);")
  ln(290, "      result+=tp*brdf*G*clamped_dot(n, l_wi)*mis_weight*Le/l_pdf;")
  ln(311, "    }")
  ln(332, "    // For material sampling and bounce", fill: cmt)
  ln(353, "    if (!sample_material(m, n, wo, &m_wi, &m_pdf)) {")
  ln(374, "      break;")
  ln(395, "    }")
  ln(416, "    Intersect i = intersect(safe(P, n), m_wi);")
  ln(437, "    if (!i.hit) {")
  // 行 21 带绿色注释（单独处理保证着色）
  draw.content(P(34, 458), anchor: "east", text(font: "Arial", size: 10.5pt, fill: rgb(90, 90, 90))[21])
  draw.content(P(52, 458), anchor: "west", text(font: "Consolas", size: 11.5pt, raw("      break; ")))
  draw.content(P(52 + 15.9 * 13, 458), anchor: "west", text(font: "Consolas", size: 11.5pt, fill: cmt, raw("// Missed scene")))
  ln(479, "    }")
  ln(500, "    tp*=evaluate_material(m, n, wo, m_wi)*dot(m_wi, n)/m_pdf;")
  ln(521, "    if (i.mat.is_emissive) {")
  ln(542, "      float G = geom_fact_sa(P, i.pos, i.nor);")
  ln(563, "      float light_pdf=sample_lights_pdf(P, n, i);")
  ln(584, "      float mis_weight=balance_heuristic(m_pdf*G, light_pdf);")
  ln(605, "      vec3 Le = evaluate_emissive(i, m_wi);")
  ln(626, "      result+=tp*mis_weight*Le;")
  // 行 30 带绿色注释
  draw.content(P(34, 647), anchor: "east", text(font: "Arial", size: 10.5pt, fill: rgb(90, 90, 90))[30])
  draw.content(P(52, 647), anchor: "west", text(font: "Consolas", size: 11.5pt, raw("      break; ")))
  draw.content(P(52 + 15.9 * 13, 647), anchor: "west", text(font: "Consolas", size: 11.5pt, fill: cmt, raw("// Our emissive surface doesn't bounce.")))
  ln(668, "    }")
  // 行 32 空行
  draw.content(P(34, 689), anchor: "east", text(font: "Arial", size: 10.5pt, fill: rgb(90, 90, 90))[32])
  ln(710, "    if (russian_roulette(&tp)) break;")
  draw.content(P(34, 731), anchor: "east", text(font: "Arial", size: 10.5pt, fill: rgb(90, 90, 90))[34])
  ln(752, "    // Update state for next bounce; tp captures material and pdf.", fill: cmt)
  ln(773, "    P = i.pos;")
  ln(794, "    n = i.nor;")
  ln(815, "    wo = -m_wi;")
  ln(836, "    m = i.mat;")
  ln(857, "  }")
  ln(878, "  return result;")
  ln(899, "}")

  // ---- 底部两幅渲染示意 ----
  scene(28, 1100)
  scene(428, 1100)
  draw.rect(P(28, 1100), P(412, 1336), stroke: 0.8pt + rgb(60, 60, 60), fill: none)
  draw.rect(P(428, 1100), P(812, 1336), stroke: 0.8pt + rgb(60, 60, 60), fill: none)

  draw.line(P(14, 1348), P(836, 1348), stroke: 4pt + rgb(0, 71, 49))
})
