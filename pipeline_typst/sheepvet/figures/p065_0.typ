// =====================================================================
// p065_0 —— 羊毛价格随纤维直径变化的折线图
// 原图：p065_0.jpg（979×554）
// 内容：横轴 Fibre diameter (µm) 16–32，纵轴 Price (c/kg clean) 0–1600；
//       单条蓝色折线，直径越大价格越低（24–26 µm 区间下降最陡）。
// 说明：曲线顶点由原图蓝色像素追踪（约每 1 µm 取点），坐标按像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 979
#let H = 554
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")

#let line-col = rgb("#3f7fc0")
#let axis-col = rgb("#8a8a8a")

// 曲线追踪得到的像素坐标点
#let pts = (
  (177, 98), (252, 114), (294, 131), (328, 138), (426, 146),
  (511, 157), (535, 168), (591, 208), (633, 227), (680, 243),
  (720, 252), (806, 261), (895, 280),
)

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴与刻度 ----------------
  draw.line(P(150, 446), P(900, 446), stroke: st(axis-col, 0.8pt))
  draw.line(P(156, 446), P(156, 36), stroke: st(axis-col, 0.8pt))
  // x 轴刻度：16–32 每 2 一格
  for i in range(0, 9) {
    let n = 16 + i * 2
    let x = 156 + i * 90
    draw.line(P(x, 446), P(x, 456), stroke: st(axis-col, 0.8pt))
    txt(x, 478, str(n), size: 9.5pt)
  }
  // y 轴刻度：0–1600 每 400 一格
  for i in range(0, 5) {
    let v = i * 400
    let y = 446 - v * 408 / 1600
    draw.line(P(146, y), P(156, y), stroke: st(axis-col, 0.8pt))
    txt(138, y, str(v), size: 9.5pt, anchor: "east")
  }
  // 轴标题
  txt(560, 512, [纤维直径（µm）], size: 10.5pt)
  txt(80, 250, [价格（美分/千克净毛）], size: 10.5pt, angle: -90deg)

  // ---------------- 价格曲线 ----------------
  curve(pts, stroke: st(line-col, 2pt))
})
