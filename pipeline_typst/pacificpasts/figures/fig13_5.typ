// 图 13.5　男子树皮缠腰布的登记标签（大英博物馆 Oc.1901,0723.35，原图 948×376 px）
// 语义：藏品登记卡：左栏购入信息，中栏产地与采集者，右栏编号与树皮布纹样手绘图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 9.48cm, height: 3.76cm, margin: 0pt)
#set text(font: ("Segoe Script", "Times New Roman"), size: 6.0pt, lang: "zh", region: "cn")

#let W = 948
#let H = 376
#let u = 0.01cm
#let P(x, y) = (x * u, -y * u)

#let paper = rgb(247, 245, 233)
#let brown = rgb(86, 52, 28)
#let sepia = rgb(150, 96, 42)
#let fox = rgb(200, 150, 78)

#let hand(x, y, s, sz: 6.6pt, col: brown, anchor: "west") = {
  draw.content(P(x, y), text(font: "Segoe Script", size: sz, fill: col, s), anchor: anchor)
}

#let specks = {
  for i in range(55) {
    let h = calc.sin(i * 12.9898) * 43758.5453
    let f = h - calc.floor(h)
    let g = calc.sin(i * 7.233 + 1.7) * 43758.5453
    let f2 = g - calc.floor(g)
    let x = 290 + f * 650
    let y = 15 + f2 * 340
    let r = 0.8 + f * 2.2
    draw.circle(P(x, y), radius: r * u, fill: fox.transparentize(60%), stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: paper, stroke: none)
  specks

  // 分栏竖线
  draw.line(P(290, 0), P(290, 376), stroke: (paint: rgb(150, 140, 120), thickness: 0.5pt))
  draw.line(P(850, 0), P(850, 376), stroke: (paint: rgb(150, 140, 120), thickness: 0.5pt))

  // 左栏
  hand(205, 140, "购得", sz: 7.6pt, anchor: "center")
  hand(205, 198, "1901", sz: 7.4pt, anchor: "center")
  hand(202, 242, "Rev. W. H. Abbott", sz: 7.2pt, anchor: "center")

  // 中栏
  hand(355, 26, "英属新几内亚", sz: 7.2pt)
  hand(360, 82, "一条树皮布", sz: 8.0pt)
  hand(872, 26, "1901", sz: 7.0pt, anchor: "center")
  hand(872, 62, "7-23", sz: 7.0pt, anchor: "center")
  hand(872, 98, "35", sz: 7.4pt, anchor: "center")
  hand(345, 318, "W. G. Lawes", sz: 6.6pt)
  hand(385, 350, "科林伍德湾", sz: 7.2pt)

  // 右栏手绘纹样：矩形框内两组回钩纹与竖条纹边
  draw.line(P(596, 116), P(822, 114), stroke: (paint: brown, thickness: 0.9pt))
  draw.line(P(822, 114), P(822, 350), stroke: (paint: brown, thickness: 0.9pt))
  draw.line(P(822, 350), P(596, 350), stroke: (paint: brown, thickness: 0.9pt))
  draw.line(P(596, 350), P(596, 116), stroke: (paint: brown, thickness: 0.9pt))
  // 左侧竖条
  draw.line(P(612, 120), P(612, 346), stroke: (paint: brown, thickness: 5pt))
  draw.line(P(622, 120), P(622, 346), stroke: (paint: brown, thickness: 1.6pt))
  // 右侧锯齿边
  draw.line(P(808, 120), P(808, 346), stroke: (paint: brown, thickness: 2.4pt))
  for k in range(0, 22) {
    draw.line(P(798, 124 + k * 10), P(808, 130 + k * 10), P(798, 136 + k * 10), stroke: (paint: brown, thickness: 1.2pt))
  }

  // 上排两组：方框 + 顶部卷钩 + 内部横条纹
  for (x0, x1, y0, y1, hook) in ((642, 716, 160, 212, -1), (742, 794, 152, 200, 1)) {
    draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), close: true, stroke: (paint: brown, thickness: 2.4pt))
    for k in range(0, 5) {
      draw.line(P(x0 + 6, y0 + 9 + k * 9), P(x1 - 6, y0 + 9 + k * 9), stroke: (paint: brown, thickness: 1.2pt))
    }
    // 顶部卷钩
    draw.line(P((x0 + x1) / 2, y0), P((x0 + x1) / 2, y0 - 16), P((x0 + x1) / 2 + hook * 14, y0 - 20), P((x0 + x1) / 2 + hook * 18, y0 - 10),
      stroke: (paint: brown, thickness: 2.6pt))
  }
  // 下排两组
  for (x0, x1, y0, y1, hook) in ((632, 696, 252, 318, 1), (728, 800, 242, 300, -1)) {
    draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), close: true, stroke: (paint: brown, thickness: 2.4pt))
    for k in range(0, 5) {
      draw.line(P(x0 + 6, y0 + 10 + k * 10), P(x1 - 6, y0 + 10 + k * 10), stroke: (paint: brown, thickness: 1.2pt))
    }
  }
  // 中央竖向点纹带
  draw.line(P(723, 130), P(723, 342), stroke: (paint: sepia, thickness: 2pt))
  // 底部卷钩脚
  draw.line(P(640, 342), P(628, 352), P(648, 356), P(658, 346), stroke: (paint: brown, thickness: 2.2pt))
  draw.line(P(790, 336), P(804, 350), P(786, 356), P(778, 344), stroke: (paint: brown, thickness: 2.2pt))
  draw.line(P(700, 340), P(712, 352), P(722, 342), stroke: (paint: brown, thickness: 2.2pt))

  // 尺寸标注
  hand(612, 364, "6'10\" × 1'3\"", sz: 5.6pt, col: rgb(30, 30, 30))
})
