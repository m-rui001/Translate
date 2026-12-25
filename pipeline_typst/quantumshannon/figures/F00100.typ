// F00100：二元对称信道（交叉概率 p，正确传输概率 1-p）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 9cm, height: 9cm * 383 / 556, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 556
#let H = 383
#let u = 9 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#000000")

#let T(x, y, body, sz: 40) = draw.content(
  P(x, y), anchor: "center", text(font: "Times New Roman", size: L(sz * 1.55), fill: ink, body)
)

// 粗箭头：从 (ax,ay) 指向 (bx,by)，实心三角形箭头
#let ThickArrow(ax, ay, bx, by, w: 7, head: 40) = {
  let dx = bx - ax
  let dy = by - ay
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let sx = bx - ux * head * 0.72
  let sy = by - uy * head * 0.72
  draw.line(P(ax, ay), P(sx, sy), stroke: (paint: ink, thickness: L(w)))
  let px = -uy
  let py = ux
  let hw = head * 0.40
  let bx0 = bx - ux * head
  let by0 = by - uy * head
  let mx = bx - ux * head * 0.72
  let my = by - uy * head * 0.72
  draw.line(
    P(bx, by), P(mx + px * hw, my + py * hw), P(bx0, by0),
    P(mx - px * hw, my - py * hw), close: true, fill: ink, stroke: none,
  )
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 左/右输入输出符号
  T(22, 78, [0], sz: 40)
  T(20, 315, [1], sz: 40)
  T(530, 78, [0], sz: 40)
  T(532, 315, [1], sz: 40)

  // 四条转移路径
  ThickArrow(48, 78, 505, 78)            // 0 → 0，概率 1-p
  ThickArrow(48, 315, 505, 315)          // 1 → 1，概率 1-p
  ThickArrow(48, 78, 490, 300, w: 6)     // 0 → 1，概率 p
  ThickArrow(48, 315, 488, 88, w: 6)     // 1 → 0，概率 p

  // 概率标签
  T(235, 42, [$1-p$], sz: 40)
  T(232, 158, [$p$], sz: 40)
  T(248, 248, [$p$], sz: 40)
  T(242, 350, [$1-p$], sz: 40)
})
