// =====================================================================
// 图 11.2 —— 辐射防护剂 / 缓解剂 / 调节剂 / 增敏剂的作用时机与定义
// 原图：fig_11.2.png（1248×896 px）
// 纯 CeTZ 重排：顶部四段说明、左右梯形色块、中央六边形、
// 底部放射增敏剂与说明，留出足够行距避免文字重叠。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 896
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let blue = rgb("#1f4e9c")
#let purple = rgb("#6a3d8c")
#let dkpurple = rgb("#4a1a6a")

// 实心四边形
#let poly(pts, fill) = {
  let ps = pts.map(p => P(p.at(0), p.at(1)))
  draw.line(..ps, close: true, fill: fill, stroke: none)
}
// 标签条
#let pill(x0, y0, x1, y1, color, label, fs: 13pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: color, stroke: none, radius: 6 * u)
  T((x0 + x1) / 2, (y0 + y1) / 2 - 1, label, size: fs, fill: white, weight: "bold")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部四段文字 =================
  // 左上 1
  T(25, 52, [保护细胞免受原发辐射], size: 10.5pt, anchor: "west")
  T(25, 86, [诱导的自由基损伤], size: 10.5pt, anchor: "west")
  draw.line(P(575, 25), P(575, 108), stroke: (paint: blue, thickness: 3pt))
  // 左上 2
  T(25, 136, [放疗中显著保护正常细胞], size: 10.5pt, anchor: "west")
  T(25, 168, [免受辐射，且不改变], size: 10.5pt, anchor: "west")
  T(25, 200, [肿瘤细胞的放射敏感性], size: 10.5pt, anchor: "west")
  draw.line(P(575, 116), P(575, 212), stroke: (paint: blue, thickness: 3pt))
  // 右上 1
  T(670, 52, [即使在辐射暴露后仍], size: 10.5pt, anchor: "west")
  T(670, 86, [可降低毒性], size: 10.5pt, anchor: "west")
  draw.line(P(650, 25), P(650, 108), stroke: (paint: purple, thickness: 3pt))
  // 右上 2
  T(670, 136, [通过激活不同通路], size: 10.5pt, anchor: "west")
  T(670, 168, [增强 DNA 修复能力], size: 10.5pt, anchor: "west")
  draw.line(P(650, 116), P(650, 212), stroke: (paint: purple, thickness: 3pt))

  // ================= 左右梯形 =================
  poly(((15, 235), (555, 235), (495, 355), (75, 355)), rgb("#cfe0f0"))
  T(285, 262, [在照射期间于物理化学], size: 10.5pt)
  T(285, 294, [与生化水平作用于细胞，], size: 10.5pt)
  T(285, 326, [部分中和放射增敏效应], size: 10.5pt)
  poly(((690, 235), (1230, 235), (1170, 355), (750, 355)), rgb("#e8d8ec"))
  T(960, 262, [在系统水平发挥作用，], size: 10.5pt)
  T(960, 294, [促进放射敏感组织], size: 10.5pt)
  T(960, 326, [照射后的恢复], size: 10.5pt)

  // 药丸标签
  pill(110, 372, 420, 424, blue, [放射防护剂], fs: 13pt)
  pill(830, 372, 1140, 424, purple, [放射缓解剂], fs: 13pt)

  // ================= 中央六边形 =================
  let hex = ((432, 372), (800, 372), (772, 515), (460, 515))
  for i in range(4) {
    let a = hex.at(i)
    let b = hex.at(calc.rem(i + 1, 4))
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: rgb("#555555"), thickness: 1.2pt))
  }
  T(616, 410, [通过适应性调节], size: 10.5pt)
  T(616, 446, [抗氧化保护效能，], size: 10.5pt)
  T(616, 482, [增强机体对辐射的抵抗], size: 10.5pt)

  // 虚线连接（药丸 → 六边形）
  let dash = (array: (5pt, 4pt), phase: 0pt)
  draw.line(P(265, 424), P(265, 452), stroke: (paint: rgb("#888888"), thickness: 1.2pt, dash: dash))
  draw.line(P(265, 452), P(460, 452), stroke: (paint: rgb("#888888"), thickness: 1.2pt, dash: dash))
  draw.line(P(985, 424), P(985, 452), stroke: (paint: rgb("#888888"), thickness: 1.2pt, dash: dash))
  draw.line(P(985, 452), P(772, 452), stroke: (paint: rgb("#888888"), thickness: 1.2pt, dash: dash))

  // 调节剂总称
  T(616, 545, [放射调节剂], size: 14pt, weight: "bold")
  // 水平长线
  draw.line(P(200, 572), P(1000, 572), stroke: (paint: black, thickness: 1.4pt))

  // ================= 底部：放射增敏剂 =================
  pill(450, 586, 770, 640, dkpurple, [放射增敏剂], fs: 15pt)
  poly(((495, 652), (725, 652), (800, 800), (420, 800)), rgb("#e0d0e8"))
  T(610, 682, [加速 DNA 损伤], size: 10.5pt)
  T(610, 714, [并间接生成自由基], size: 10.5pt)
  T(610, 746, [增强对肿瘤细胞的], size: 10.5pt)
  T(610, 778, [杀伤作用], size: 10.5pt)

  // 底部右侧两段说明
  draw.line(P(850, 660), P(850, 712), stroke: (paint: purple, thickness: 3pt))
  T(868, 674, [减轻肿瘤周围健康组织的], size: 10pt, anchor: "west")
  T(868, 702, [短期与长期不良反应], size: 10pt, anchor: "west")
  draw.line(P(850, 742), P(850, 794), stroke: (paint: purple, thickness: 3pt))
  T(868, 756, [通过使肿瘤细胞对辐射增敏，], size: 10pt, anchor: "west")
  T(868, 784, [提高放射治疗的疗效], size: 10pt, anchor: "west")
})
