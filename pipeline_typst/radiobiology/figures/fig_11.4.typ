// =====================================================================
// 图 11.4 —— 辐射防护剂作用机制（RADIOPROTECTORS Mechanism of action）
// 中心细胞圆，周围 9 条放射状机制说明 + 图标
// 原图：fig_11.4.png（1248×613 px）
// 纯 CeTZ：中心细胞、9 个紫色圆角标签、箭头与简化图标。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 613
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 6.5pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let purple = rgb("#4a1a6a")
#let cell = rgb("#d8e8f8")

// 圆角标签（用矩形+文字）
#let label(x0, y0, x1, y1, s, fs: 12pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: purple, stroke: none, radius: 0.15)
  T((x0 + x1) / 2, (y0 + y1) / 2, s, size: fs, fill: white)
}
// 箭头
#let arrow(x1, y1, x2, y2, th: 1.6pt) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: purple, thickness: th))
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x2, y2), P(x2 - ux * 12 - uy * 6, y2 - uy * 12 + ux * 6), stroke: (paint: purple, thickness: th))
  draw.line(P(x2, y2), P(x2 - ux * 12 + uy * 6, y2 - uy * 12 - ux * 6), stroke: (paint: purple, thickness: th))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 中心细胞 =================
  let cx = 560
  let cy = 305
  draw.circle(P(cx, cy), radius: 162 * u, fill: rgb("#f2f8fd"), stroke: (paint: rgb("#5a7a9a"), thickness: 2pt))
  // 细胞核
  draw.circle(P(cx - 5, cy - 15), radius: 62 * u, fill: rgb("#e6eef6"), stroke: (paint: rgb("#c0d0e0"), thickness: 1.2pt))
  // 线粒体（小椭圆圆）
  for (dx, dy) in ((-85, 20), (-60, 95), (60, 80), (-90, -55), (70, -70), (15, 110)) {
    draw.circle(P(cx + dx, cy + dy), radius: 18 * u, fill: rgb("#f8e6e6"), stroke: (paint: rgb("#e0b0b0"), thickness: 1pt))
  }
  // 文字
  T(cx, cy - 20, [放射防护剂], size: 11.7pt, fill: purple, weight: "bold")
  T(cx, cy + 6, [作用机制], size: 9.75pt, fill: purple)

  // ================= 9 个标签 =================
  // 上左：Enhancing stem cells
  label(245, 30, 490, 70, [增强干细胞])
  // 上右：清除自由基
  label(605, 30, 885, 70, [清除自由基])
  // 右：诱导细胞放射防护剂
  label(772, 165, 1135, 205, [诱导细胞放射防护剂])
  // 右中：同步化细胞
  label(795, 295, 1060, 335, [同步化细胞])
  // 右下：调节氧化还原敏感基因
  label(720, 418, 1085, 492, [调节氧化还原敏感基因])
  T(900, 466, [生长因子与细胞因子], size: 7.8pt, fill: white)
  // 底部：增强 DNA 修复
  label(420, 520, 690, 560, [增强 DNA 修复])
  // 左下：延缓细胞分裂
  label(130, 432, 350, 472, [延缓细胞分裂])
  // 左：诱导组织缺氧
  label(62, 305, 342, 345, [诱导组织缺氧])
  // 左上：抑制凋亡
  label(85, 185, 300, 225, [抑制凋亡])

  // ================= 箭头（从细胞到标签） =================
  arrow(445, 70, 470, 130)
  arrow(670, 70, 660, 130)
  arrow(970, 205, 710, 235)
  arrow(1060, 315, 715, 310)
  arrow(1085, 430, 700, 410)
  arrow(560, 562, 560, 480)
  arrow(350, 452, 430, 420)
  arrow(342, 325, 395, 320)
  arrow(300, 205, 410, 195)
})
