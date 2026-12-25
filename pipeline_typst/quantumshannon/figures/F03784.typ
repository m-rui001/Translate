// F03784：E–Q–C 三维参数空间中三个典型信道点 ED、SD、TP 的位置示意
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下），三维为定性投影
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 10cm, height: 10cm * 425 / 654, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 654
#let H = 425
#let u = 10 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let gray = rgb("#5a5a5a")
#let green = rgb("#1f8a4c")
#let red = rgb("#e02020")
#let blue = rgb("#1f6fc5")

#let T(x, y, body, sz: 26, fnt: "Times New Roman", col: ink) = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: col, body)
)
// 三维投影：q∈[0,1]，c∈[0,1]，e∈[-1,1] → 像素坐标
#let pt(q, c, e) = (
  103 + q * 225 + c * 225,
  295 + q * 95 - c * 83 - (e + 1) * 106,
)
#let seg(q0, c0, e0, q1, c1, e1) = {
  let a = pt(q0, c0, e0)
  let b = pt(q1, c1, e1)
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: gray, thickness: L(2.2), dash: "dashed"))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 三维虚线网格：5 个高度层 × 4×4 菱形格
  let es = (-1, -0.5, 0, 0.5, 1)
  let qs = (0, 0.5, 1)
  let cs = (0, 0.5, 1)
  for e in es {
    for q in qs { seg(q, 0, e, q, 1, e) }
    for c in cs { seg(0, c, e, 1, c, e) }
  }
  // 内部竖直线
  seg(0.5, 0, -1, 0.5, 0, 1)
  seg(1, 0, -1, 1, 0, 1)
  seg(1, 0.5, -1, 1, 0.5, 1)
  seg(1, 1, -1, 1, 1, 1)

  // 坐标轴：E（竖直左）、Q（左下斜）、C（右下斜）
  draw.line(P(103, 295), P(103, 83), stroke: (paint: ink, thickness: L(3)))
  draw.line(P(103, 295), P(328, 390), stroke: (paint: ink, thickness: L(3)))
  draw.line(P(328, 390), P(553, 307), stroke: (paint: ink, thickness: L(3)))

  // E 轴刻度与标签
  for (k, yy) in ((1, 83), (0.5, 136), (0, 190), (-0.5, 243), (-1, 295)) {
    draw.line(P(103, yy), P(118, yy), stroke: (paint: ink, thickness: L(2.6)))
    T(76, yy, str(k), sz: 24)
  }
  T(18, 218, [$bold(E)$], sz: 32)
  // Q 轴刻度与标签
  T(90, 332, [$-1$], sz: 24)
  T(180, 356, [$0$], sz: 24)
  T(248, 400, [$1$], sz: 24)
  T(302, 423, [$2$], sz: 24)
  T(122, 398, [$bold(Q)$], sz: 32)
  // C 轴刻度与标签
  T(410, 352, [$0$], sz: 24)
  T(568, 344, [$-2$], sz: 24)
  T(510, 390, [$bold(C)$], sz: 32)

  // 三个典型点
  draw.circle(P(215, 41), radius: L(10), fill: green, stroke: none)
  draw.circle(P(103, 300), radius: L(10), fill: red, stroke: none)
  draw.circle(P(553, 307), radius: L(10), fill: blue, stroke: none)

  // 点名与坐标标注
  T(248, 68, [$bold("ED")$], sz: 30, col: green)
  T(172, 18, [$(0,-1,1)$], sz: 24)
  T(154, 272, [$bold("SD")$], sz: 30, col: red)
  T(178, 310, [$(2,-1,-1)$], sz: 24)
  T(545, 265, [$bold("TP")$], sz: 30, col: blue)
  T(592, 292, [$(2,1,-1)$], sz: 24)
})
