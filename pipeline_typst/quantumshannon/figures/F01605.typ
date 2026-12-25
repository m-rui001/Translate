// F01605：信道流程 X → Y → |ψ_{x,y}⟩ → 输出（虚线框标出协议范围）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 12cm, height: 12cm * 147 / 666, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 666
#let H = 147
#let u = 12 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#1a1a1a")
#let gray = rgb("#9a9a9a")

#let T(x, y, body, sz: 34) = draw.content(
  P(x, y), anchor: "center", text(font: "Times New Roman", size: L(sz * 1.55), fill: ink, body)
)
// 粗实心箭头
#let FatArrow(ax, ay, bx, by, w: 11, head: 50) = {
  let dx = bx - ax
  let dy = by - ay
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  draw.line(P(ax, ay), P(bx - ux * head * 0.65, by - uy * head * 0.65), stroke: (paint: ink, thickness: L(w)))
  let px = -uy
  let py = ux
  let hw = head * 0.44
  let mx = bx - ux * head * 0.70
  let my = by - uy * head * 0.70
  draw.line(
    P(bx, by), P(mx + px * hw, my + py * hw), P(bx - ux * head * 1.35, by - uy * head * 1.35),
    P(mx - px * hw, my - py * hw), close: true, fill: ink, stroke: none,
  )
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 灰色虚线圆角边框
  draw.rect(P(83, 1), P(583, 146), radius: L(18), stroke: (paint: gray, thickness: L(5), dash: "dashed"))

  // 三段粗箭头
  FatArrow(45, 73, 178, 73)
  FatArrow(239, 73, 372, 73)
  FatArrow(535, 73, 665, 73)

  // 标签
  T(18, 74, [$X$], sz: 36)
  T(208, 74, [$Y$], sz: 36)
  T(462, 74, [$|psi_(x,y) angle$], sz: 44)
})
