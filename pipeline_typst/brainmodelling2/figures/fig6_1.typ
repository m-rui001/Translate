// 图 6.1  用于从无示踪剂基线图像预测 SIR 的示例训练对：（a）基线；（b）24 小时后的示踪剂
// 原图为 MRI 矢状切片，此处用灰阶矢量示意近似
#set page(width: 12cm, height: 3.75cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let PXW = 749
#let PXH = 234
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

#let brain = ((-0.92, 0.10), (-0.84, -0.28), (-0.60, -0.55), (-0.22, -0.68), (0.18, -0.66),
  (0.55, -0.50), (0.84, -0.28), (0.95, 0.02), (0.84, 0.32), (0.55, 0.50),
  (0.28, 0.46), (0.12, 0.60), (-0.10, 0.46), (-0.42, 0.52), (-0.74, 0.38))
#let map-pts(cx, cy, w, h, pts) = { pts.map(p => P(cx + p.at(0) * w, cy + p.at(1) * h)) }

// 灰阶切片：base 为脑实质灰度，fold 为脑沟/脑室亮度
#let slice(cx, cy, base, fold, fold2) = {
  // 黑色背景
  draw.rect(P(cx - 170, cy - 110), P(cx + 170, cy + 110), fill: rgb(12, 12, 12), stroke: none)
  // 脑轮廓
  draw.line(..map-pts(cx, cy, 140, 92, brain), close: true, fill: rgb(base, base, base), stroke: none)
  // 脑干
  draw.line(P(cx - 10, cy + 55), P(cx + 5, cy + 108), P(cx + 42, cy + 110), P(cx + 40, cy + 58), close: true,
    fill: rgb(base - 12, base - 12, base - 12), stroke: none)
  // 皮层脑沟（较亮）
  for k in range(7) {
    let y = cy - 62 + k * 17
    let pk = calc.rem(k, 2)
    let pk3 = calc.rem(k, 3)
    draw.line(P(cx - 110 + pk * 16, y), P(cx - 45, y - 12 + pk3 * 6),
      P(cx + 25, y + 5), P(cx + 95 - pk * 12, y - 2),
      stroke: (paint: rgb(fold, fold, fold), thickness: (2.2 - k * 0.15) * u * 28.3465 * 1pt))
  }
  // 脑室与深部结构
  draw.circle(P(cx + 5, cy - 4), radius: (26 * u, 16 * u), fill: rgb(fold2, fold2, fold2), stroke: none)
  draw.circle(P(cx - 35, cy + 8), radius: (18 * u, 12 * u), fill: rgb(fold2, fold2, fold2), stroke: none)
}

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)
  // 左：基线（T1 加权，较暗）
  slice(185, 115, 72, 125, 95)
  // 右：24 小时后示踪剂（脑沟与脑室明显变亮）
  slice(560, 115, 58, 205, 225)
})
