// =====================================================================
// 图 differential_flatness —— 微分平坦性：四旋翼轨迹与平坦输出示意
// 原图：figures/differential_flatness.png（1188×710）
// 显示一条三维轨迹与若干姿态/推力标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 1188
#let H = 710
#let k = kit(W, H, wcm: 13.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 13.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans",), size: 11pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 三维坐标轴
  arr((130, 600), (520, 600), t: 2pt, scale: 0.5)
  arr((130, 600), (130, 180), t: 2pt, scale: 0.5)
  arr((130, 600), (60, 670), t: 2pt, scale: 0.5)
  txt(530, 610, [$x$], size: 12pt)
  txt(115, 170, [$z$], size: 12pt)
  txt(35, 670, [$y$], size: 12pt)
  // 平滑轨迹
  curve(((220, 520), (360, 460), (460, 360), (560, 300), (660, 330), (780, 260), (900, 170), (1040, 150)),
    stroke: st(rgb("#1f77b4"), 4pt))
  // 若干姿态小四旋翼/机体坐标
  for (x, y) in ((360, 460), (560, 300), (780, 260), (980, 160)) {
    pl(((x - 26, y + 8), (x, y - 12), (x + 26, y + 8), (x, y + 4)), stroke: st(rgb("#d62728"), 3pt), close: true)
    arr((x, y), (x, y - 65), col: rgb("#2ca02c"), t: 2.4pt, scale: 0.5)
  }
  txt(690, 470, [微分平坦性], size: 13pt)
})
