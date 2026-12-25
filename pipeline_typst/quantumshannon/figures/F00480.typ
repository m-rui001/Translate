// F00480：非定域关联/通信模型的三种情形 (i)(ii)(iii)：Alice、Bob 与 λ 共享源
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 10cm, height: 10cm * 1146 / 824, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 824
#let H = 1146
#let u = 10 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let gray = rgb("#9a9a9a")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 26, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 7, y0 + 7), P(x1 + 7, y1 + 7), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(4)))
}
// 水平箭头：杆 + V 形箭翼（原图为开放式箭翼）
#let HArr(x0, x1, y, w: 5, head: 26) = {
  let dir = if x1 > x0 { 1 } else { -1 }
  draw.line(P(x0, y), P(x1, y), stroke: (paint: ink, thickness: L(w)))
  draw.line(
    P(x1, y), P(x1 - dir * head, y - head * 0.55), stroke: (paint: ink, thickness: L(w)),
  )
  draw.line(
    P(x1, y), P(x1 - dir * head, y + head * 0.55), stroke: (paint: ink, thickness: L(w)),
  )
}
// 竖排省略号
#let Dots(x, y, gap: 16) = {
  for k in (-1, 0, 1) { draw.circle(P(x, y + k * gap), radius: L(3.4), fill: ink, stroke: none) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ======================= (i) =======================
  // 分界虚线
  draw.line(P(0, 137), P(824, 137), stroke: (paint: gray, thickness: L(3.6), dash: "dashed"))
  let y1 = 45
  let y2 = 228
  HArr(67, 400, y1)
  HArr(67, 400, y2)
  // 输入标签
  T(32, y1 + 4, [$x$], sz: 30)
  T(32, y2 + 4, [$y$], sz: 30)
  T(180, 95, "Alice", sz: 24, fnt: "Arial")
  T(180, 186, "Bob", sz: 24, fnt: "Arial")
  // 分支点到 A 框
  draw.circle(P(182, y1), radius: L(10), fill: ink, stroke: none)
  draw.circle(P(182, y2), radius: L(10), fill: ink, stroke: none)
  draw.line(P(182, y1), P(239, 111), stroke: (paint: ink, thickness: L(5)))
  draw.line(P(239, 111), P(328, 111), stroke: (paint: ink, thickness: L(5)))
  draw.line(P(182, y2), P(239, 162), stroke: (paint: ink, thickness: L(5)))
  draw.line(P(239, 162), P(328, 162), stroke: (paint: ink, thickness: L(5)))
  // A 框与 λ 输出
  Box(328, 85, 443, 186)
  draw.line(P(443, 138), P(567, 138), stroke: (paint: ink, thickness: L(5)))
  T(472, 118, [$lambda$], sz: 28)
  // 主线路进入 B 框
  draw.line(P(443, y1), P(567, y1), stroke: (paint: ink, thickness: L(5)))
  draw.line(P(443, y2), P(567, y2), stroke: (paint: ink, thickness: L(5)))
  // B 框与输出
  Box(567, 10, 684, 253)
  HArr(684, 785, y1)
  HArr(684, 785, y2)
  T(802, y1 + 4, [$a$], sz: 30)
  T(802, y2 + 4, [$b$], sz: 30)
  T(414, 296, [(i)], sz: 30, fnt: "Arial")

  // ======================= (ii) =======================
  draw.line(P(0, 547), P(824, 547), stroke: (paint: gray, thickness: L(3.6), dash: "dashed"))
  let z1 = 452
  let z2 = 636
  HArr(141, 400, z1)
  HArr(141, 400, z2)
  T(110, z1 + 4, [$x$], sz: 30)
  T(110, z2 + 4, [$y$], sz: 30)
  T(180, 494, "Alice", sz: 24, fnt: "Arial")
  T(180, 586, "Bob", sz: 24, fnt: "Arial")
  // λ 源框
  Box(328, 493, 443, 595)
  draw.line(P(443, 547), P(567, 547), stroke: (paint: ink, thickness: L(5)))
  T(472, 522, [$lambda$], sz: 28)
  // 直通 B 框
  draw.line(P(443, z1), P(567, z1), stroke: (paint: ink, thickness: L(5)))
  draw.line(P(443, z2), P(567, z2), stroke: (paint: ink, thickness: L(5)))
  Box(567, 418, 684, 660)
  HArr(684, 785, z1)
  HArr(684, 785, z2)
  T(802, z1 + 4, [$a$], sz: 30)
  T(802, z2 + 4, [$b$], sz: 30)
  T(414, 698, [(ii)], sz: 30, fnt: "Arial")

  // ======================= (iii) =======================
  draw.line(P(0, 980), P(824, 980), stroke: (paint: gray, thickness: L(3.6), dash: "dashed"))
  let w1 = 865
  let w2 = 1048
  HArr(141, 400, w1)
  HArr(141, 400, w2)
  T(110, w1 + 4, [$x$], sz: 30)
  T(110, w2 + 4, [$y$], sz: 30)
  T(180, 932, "Alice", sz: 24, fnt: "Arial")
  T(180, 1018, "Bob", sz: 24, fnt: "Arial")
  // 中央 λ 分叉：从 (394,980) 分向上下两路
  T(358, 938, [$lambda$], sz: 28)
  draw.line(P(394, 980), P(412, 921), P(567, 921), stroke: (paint: ink, thickness: L(5)), join: "round")
  draw.line(P(394, 980), P(412, 996), P(567, 996), stroke: (paint: ink, thickness: L(5)), join: "round")
  // 直通上下两个框
  draw.line(P(443, w1), P(567, w1), stroke: (paint: ink, thickness: L(5)))
  draw.line(P(443, w2), P(567, w2), stroke: (paint: ink, thickness: L(5)))
  Box(567, 844, 684, 936)
  Box(567, 980, 684, 1074)
  HArr(684, 785, w1)
  HArr(684, 785, w2)
  T(802, w1 + 4, [$a$], sz: 30)
  T(802, w2 + 4, [$b$], sz: 30)
  T(414, 1102, [(iii)], sz: 30, fnt: "Arial")
})
