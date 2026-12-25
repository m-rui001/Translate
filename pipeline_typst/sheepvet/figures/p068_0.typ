// =====================================================================
// p068_0 —— 断点率（mid-break %）与折价关系的三条曲线
// 原图：p068_0.jpg（973×571）
// 内容：横轴断点率（%），纵轴 Discount (c/kg) 0–120；
//       蓝 = 中段断裂率 %（低），深红 = 中段断裂率 %（中），绿 = 中段断裂率 %（高）。
// 说明：曲线由原图彩色像素逐列追踪（像素坐标直接描点），坐标按像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 973
#let H = 571
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")

#let c-blue = rgb("#3c78c8")
#let c-red = rgb("#9e1b2c")
#let c-green = rgb("#7ac043")
#let axis-col = rgb("#9a9a9a")

// 像素换算：x 轴 0 在 x=150，每 1% 为 8px；y 轴 0 在 y=484，每 1 c/kg 为 3.64px
#let X(v) = 150 + v * 8
#let Y(v) = 484 - v * 3.64

// 三条曲线数据（断点率 %, 折价 c/kg）
#let blue = ((6.6, 84.5), (8.8, 82.1), (11.3, 76.9), (13.8, 72.0), (16.3, 65.8), (18.8, 57.4), (21.3, 43.1), (23.8, 26.9), (26.3, 16.8), (28.8, 11.3), (31.3, 7.7), (33.8, 4.7), (36.3, 1.9), (38.8, 0), (41.3, 0))
#let red = ((6.6, 93.0), (8.8, 92.0), (11.3, 88.2), (13.8, 84.3), (16.3, 79.4), (18.8, 70.9), (21.3, 55.2), (23.8, 36.8), (26.3, 25.0), (28.8, 18.7), (31.3, 14.3), (33.8, 10.4), (36.3, 6.5), (38.8, 2.7), (41.3, 0))
#let green = ((6.6, 105.0), (8.8, 104.1), (11.3, 100.7), (13.8, 97.3), (16.3, 92.9), (18.8, 84.1), (21.3, 68.1), (23.8, 48.4), (26.3, 35.7), (28.8, 28.8), (31.3, 24.5), (33.8, 19.8), (36.3, 14.3), (38.8, 7.4), (41.3, 0))

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴与刻度 ----------------
  draw.line(P(148, 484), P(570, 484), stroke: st(axis-col, 0.8pt))
  draw.line(P(150, 484), P(150, 42), stroke: st(axis-col, 0.8pt))
  // x 刻度 0–50
  for i in range(0, 6) {
    let x = X(i * 10)
    draw.line(P(x, 484), P(x, 492), stroke: st(axis-col, 0.8pt))
    txt(x, 510, str(i * 10), size: 9.5pt)
  }
  // y 刻度 0–120 每 20
  for i in range(0, 7) {
    let y = Y(i * 20)
    draw.line(P(142, y), P(150, y), stroke: st(axis-col, 0.8pt))
    txt(132, y, str(i * 20), size: 9.5pt, anchor: "east")
  }
  // y 轴标题
  txt(60, 263, [折扣（美分/千克）], size: 10.5pt, weight: "bold", angle: -90deg)

  // ---------------- 三条曲线 ----------------
  pl(blue.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(c-blue, 2pt))
  pl(red.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(c-red, 2pt))
  pl(green.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(c-green, 2pt))

  // ---------------- 图例（右侧） ----------------
  let ly = 238
  let items = ((c-blue, "中段断裂率 %（低）"), (c-red, "中段断裂率 %（中）"), (c-green, "中段断裂率 %（高）"))
  for it in items {
    draw.line(P(625, ly), P(680, ly), stroke: st(it.at(0), 2.2pt))
    txt(690, ly, it.at(1), size: 10.5pt, anchor: "west")
    ly = ly + 44
  }
})
