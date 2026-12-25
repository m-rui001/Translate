// =====================================================================
// 图 2.23 —— 对数期生长的两种坐标图：(a) 算术坐标；(b) 半对数坐标
// 原图：2.23.jpg（936×406）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 936
#let H = 406
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.2pt, lang: "zh")

#let brown = rgb("#b06a4a")
#let gridc = rgb("#d8d8d8")
#let dotc = rgb("#5a78a8")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 算术坐标 =================
  txt(250, 12, [对数期生长（算术刻度）], size: 9.4pt, weight: "bold")
  // 网格线
  for y in (270, 65) {
    draw.line(P(76, y), P(450, y), stroke: st(gridc, 0.9pt))
  }
  // 坐标轴
  draw.line(P(76, 360), P(458, 360), stroke: st(ink, 1.4pt), mark: (end: "triangle", fill: ink, scale: 1.6))
  draw.line(P(76, 360), P(76, 18), stroke: st(ink, 1.4pt), mark: (end: "triangle", fill: ink, scale: 1.6))
  // y 轴刻度标注
  txt(70, 360, [0], size: 8pt, anchor: "east")
  txt(70, 270, [100], size: 8pt, anchor: "east")
  txt(70, 65, [1000], size: 8pt, anchor: "east")
  // x 轴刻度 0..11
  for i in range(12) {
    let x = 82 + i * 30.5
    draw.line(P(x, 360), P(x, 366), stroke: st(ink, 1pt))
    txt(x, 378, str(i), size: 8pt)
  }
  txt(270, 400, [时间（小时）], size: 9pt, weight: "bold")
  txt(22, 195, [细胞数], size: 9pt, weight: "bold", angle: -90deg)
  // 曲线（指数增长）
  let pts = ((88, 356), (120, 354), (160, 350), (210, 340), (260, 322), (300, 292), (330, 250),
             (352, 200), (370, 140), (382, 88), (390, 44), (396, 30))
  curve(pts, stroke: st(brown, 4pt))
  // 数据点
  for (x, y) in ((108, 352), (226, 334), (394, 60)) {
    circle(x, y, 5, fill: dotc, stroke: st(rgb("#38507a"), 1pt))
  }
  txt(100, 334, [(1, 2)], size: 8pt)
  txt(240, 312, [(5, 32)], size: 8pt)
  txt(332, 42, [(10, 1024)], size: 8pt)
  txt(286, 190, [N = 2#super[n]], size: 9pt)
  txt(250, 400, [], size: 8pt)
  txt(196, 396, [(a)], size: 8.6pt)

  // ================= (b) 半对数坐标 =================
  txt(742, 12, [对数期生长（半对数刻度）], size: 9.4pt, weight: "bold")
  // 主/次网格（10^0..10^3）
  for (i, item) in ((0, 342), (1, 258), (2, 174), (3, 90)).enumerate() {
    let y = item.at(1)
    draw.line(P(540, y), P(926, y), stroke: st(rgb("#b8b8b8"), 1.1pt))
  }
  // 次级网格
  for e in range(4) {
    let y0 = 342 - e * 84
    for m in (2, 3, 4, 5, 6, 7, 8, 9) {
      let yy = y0 - 84 * (calc.log(m, base: 10) / 1)
      draw.line(P(540, yy), P(926, yy), stroke: st(gridc, 0.6pt))
    }
  }
  // 坐标轴
  draw.line(P(540, 352), P(930, 352), stroke: st(ink, 1.4pt), mark: (end: "triangle", fill: ink, scale: 1.6))
  draw.line(P(540, 352), P(540, 22), stroke: st(ink, 1.4pt), mark: (end: "triangle", fill: ink, scale: 1.6))
  // y 轴刻度
  txt(534, 342, [$10^0$], size: 8pt, anchor: "east")
  txt(534, 258, [$10^1$], size: 8pt, anchor: "east")
  txt(534, 174, [$10^2$], size: 8pt, anchor: "east")
  txt(534, 90, [$10^3$], size: 8pt, anchor: "east")
  // x 轴刻度 0..11
  for i in range(12) {
    let x = 546 + i * 34
    draw.line(P(x, 352), P(x, 358), stroke: st(ink, 1pt))
    txt(x, 370, str(i), size: 8pt)
  }
  txt(730, 400, [时间（小时）], size: 9pt, weight: "bold")
  txt(486, 195, [$"Log"_10$ 细胞数], size: 9pt, weight: "bold", angle: -90deg)
  // 直线（半对数下为线性）
  curve(((548, 344), (610, 280), (680, 214), (750, 146), (820, 80), (880, 30)), stroke: st(brown, 4pt))
  for (x, y) in ((562, 342), (680, 214), (824, 78)) {
    circle(x, y, 5, fill: dotc, stroke: st(rgb("#38507a"), 1pt))
  }
  txt(560, 356, [(1, 2)], size: 8pt)
  txt(686, 204, [(5, 32)], size: 8pt)
  txt(786, 58, [(10, 1024)], size: 8pt)
  txt(686, 148, [N = 2#super[n]], size: 9pt)
  txt(698, 396, [(b)], size: 8.6pt)
})
