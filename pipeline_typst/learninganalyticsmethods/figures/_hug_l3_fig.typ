// 学习分析 ch08–ch10 插图的公共 CeTZ 绘图助手（单位 cm；调用方用 P(x,y) 将原图像素坐标换算为 cm）。
#import "@preview/cetz:0.5.3": canvas, draw

// 全幅白色底板，固定 CeTZ 包围盒，避免自动裁切导致坐标漂移。
#let bg(W, H) = {
  // CeTZ 坐标 y 向上为正，调用方 P(x,y) 生成负 y；底板必须同向，否则内容被移出页面
  draw.rect((0, 0), (W, -H), fill: white, stroke: none)
}

// 文本标签：body 为内容块；rot 为旋转角（度），anchor 为对齐点。
#let T(pt, body, size: 8pt, fill: black, rot: 0deg, anchor: "center", weight: "regular") = {
  let (x, y) = pt
  let t = text(size: size, fill: fill, weight: weight, body)
  if rot != 0deg { t = rotate(rot, reflow: true, t) }
  draw.content((x, y), t, anchor: anchor)
}

// 空心/实心散点与常见标记（像素半径为 r，单位 cm）。
#let circ(pt, r, fill: white, stroke: 0.6pt + black) = {
  let (x, y) = pt
  draw.circle((x, y), radius: r, fill: fill, stroke: stroke)
}
#let plus(pt, r, col, w: 0.8pt) = {
  let (x, y) = pt
  draw.line((x - r, y), (x + r, y), stroke: w + col)
  draw.line((x, y - r), (x, y + r), stroke: w + col)
}
#let cross(pt, r, col, w: 0.8pt) = {
  let (x, y) = pt
  draw.line((x - r, y - r), (x + r, y + r), stroke: w + col)
  draw.line((x - r, y + r), (x + r, y - r), stroke: w + col)
}
#let tri(pt, r, fill: white, stroke: 0.6pt + black) = {
  let (x, y) = pt
  draw.line((x, y - r), (x - r * 0.9, y + r * 0.7), (x + r * 0.9, y + r * 0.7), close: true, fill: fill, stroke: stroke)
}
#let diamond(pt, r, fill: white, stroke: 0.6pt + black) = {
  let (x, y) = pt
  draw.line((x, y - r), (x + r, y), (x, y + r), (x - r, y), close: true, fill: fill, stroke: stroke)
}
#let invtri(pt, r, fill: white, stroke: 0.6pt + black) = {
  let (x, y) = pt
  draw.line((x, y + r), (x - r * 0.9, y - r * 0.7), (x + r * 0.9, y - r * 0.7), close: true, fill: fill, stroke: stroke)
}
