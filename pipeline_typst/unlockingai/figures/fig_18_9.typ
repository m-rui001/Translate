// =====================================================================
// 图 18.9  用于图像块分割的 3D 编码器—解码器网络（ resemble U-Net / V-Net）
// 原图：fig_18_9.png（972×631 px）。青绿色竖条为 3D 特征块（标注通道数
// 与空间尺寸 128³/64³/32³/16³），橙色箭头=3×3×3 卷积+ReLU，绿色=1×1×1 卷积，
// 红色下箭头=2×2×2 最大池化，蓝色上箭头=2×2×2 反卷积，黑色粗箭头=复制裁剪。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.5
#let u = W / 972
#let H = 631
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "zh")
#let teal = rgb("#17a08a")
#let orange = rgb("#f08a24")
#let green = rgb("#8fc78a")
#let red = rgb("#d02020")
#let blue = rgb("#3a5ad0")

// 特征块：竖条 + 顶部通道数 + 左侧旋转空间尺寸
#let feat(x, y, w, h, ch, spatial) = {
  draw.rect(P(x, y - h), P(x + w, y), fill: teal, stroke: none)
  draw.content(P(x + w / 2, y - h - 10), text(size: 9pt)[#ch], anchor: "center")
  if spatial != none {
    draw.content(P(x - 8, y - h / 2), text(size: 8pt)[#rotate(-90deg)[#spatial]], anchor: "center")
  }
}

#canvas({
  draw.rect(P(0, 0), P(972, 631), fill: white, stroke: none)
  // 左侧文字
  draw.content(P(44, 208), text(size: 12pt)[输入], anchor: "center")
  draw.content(P(44, 230), text(size: 12pt)[image], anchor: "center")
  draw.content(P(44, 252), text(size: 12pt)[tile], anchor: "center")
  // 输入层（y 基准 = 318，向上高 110）
  feat(130, 318, 18, 110, [1], [$128^3$])
  feat(156, 318, 18, 110, [32], [$128^3$])
  feat(182, 318, 18, 110, [32], [$128^3$])
  // 橙色卷积箭头
  let conv(x1, x2, y) = draw.line(P(x1, y), P(x2, y), stroke: 4pt + orange, mark: (end: ">", fill: orange, scale: 1.2))
  conv(150, 180, 292); conv(176, 206, 292)
  // 红色池化下箭头
  draw.line(P(204, 318), P(204, 372), P(244, 372), P(244, 390), stroke: 3pt + red, mark: (end: ">", fill: red, scale: 1.2))
  // 第 2 级（空间 64³）
  feat(244, 450, 18, 80, [64], [$64^3$])
  feat(270, 450, 18, 80, [64], [$64^3$])
  feat(296, 450, 18, 80, [64], [$64^3$])
  conv(264, 294, 430); conv(290, 320, 430)
  // 池化 → 第 3 级
  draw.line(P(316, 460), P(316, 500), P(344, 500), P(344, 520), stroke: 3pt + red, mark: (end: ">", fill: red, scale: 1.2))
  feat(344, 560, 16, 56, [128], [$32^3$])
  feat(368, 560, 16, 56, [128], [$32^3$])
  feat(392, 560, 16, 56, [128], [$32^3$])
  conv(362, 390, 542); conv(386, 414, 542)
  // 池化 → 第 4 级（瓶颈）
  draw.line(P(408, 560), P(408, 590), P(470, 590), P(470, 598), stroke: 3pt + red, mark: (end: ">", fill: red, scale: 1.2))
  feat(470, 600, 18, 26, [256], none)
  conv(490, 512, 588)
  // 解码路径（从瓶颈向上右）
  let up(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: 3pt + blue, mark: (end: ">", fill: blue, scale: 1.2))
  // 第 4 级 → 第 3 级
  up(540, 590, 618, 590); draw.line(P(618, 590), P(618, 506), stroke: 3pt + blue)
  // 解码第 3 级
  feat(672, 506, 14, 42, [384], [$32^3$])
  feat(694, 506, 14, 42, [128], [$32^3$])
  feat(716, 506, 14, 42, [128], [$32^3$])
  // 橙色卷积箭头（第 3 级解）
  conv(690, 714, 482)
  // 向上反卷积到第 2 级
  up(740, 506, 740, 440); draw.line(P(740, 440), P(650, 440), stroke: 3pt + blue)
  // 第 2 级解码
  feat(636, 348, 14, 46, [192], [$64^3$])
  feat(658, 348, 14, 46, [64], [$64^3$])
  feat(680, 348, 14, 46, [64], [$64^3$])
  conv(654, 678, 324)
  // 向上反卷积到第 1 级
  up(704, 348, 704, 280); draw.line(P(704, 280), P(656, 280), stroke: 3pt + blue)
  // 第 1 级解码
  feat(642, 200, 14, 56, [96], [$128^3$])
  feat(664, 200, 14, 56, [32], [$128^3$])
  feat(686, 200, 14, 56, [32], [$128^3$])
  feat(714, 200, 14, 56, [2], [$128^3$])
  // 绿色 1x1x1 卷积箭头
  draw.line(P(700, 174), P(712, 174), stroke: 3pt + green, mark: (end: ">", fill: green, scale: 1.0))
  // 输出文字
  draw.content(P(790, 200), text(size: 12pt)[Segmentation], anchor: "center")
  draw.content(P(790, 222), text(size: 12pt)[mask output], anchor: "center")
  // 复制裁剪粗黑箭头（三层）
  let copy(x1, x2, y) = draw.line(P(x1, y), P(x2, y), stroke: 4pt + black, mark: (end: ">", fill: black, scale: 1.4))
  copy(232, 630, 252)
  copy(398, 630, 358)
  copy(510, 594, 494)
  // 图例
  let ly = (452, 478, 504, 530, 556)
  draw.content(P(84, 440), text(size: 11pt, weight: "bold")[图例], anchor: "west")
  draw.line(P(60, ly.at(0)), P(96, ly.at(0)), stroke: 4pt + black, mark: (end: ">", fill: black, scale: 1.0))
  draw.content(P(106, ly.at(0)), text(size: 11pt)[复制并裁剪], anchor: "west")
  draw.line(P(60, ly.at(1)), P(96, ly.at(1)), stroke: 4pt + orange, mark: (end: ">", fill: orange, scale: 1.0))
  draw.content(P(106, ly.at(1)), text(size: 11pt)[3×3×3 卷积 + ReLU], anchor: "west")
  draw.line(P(60, ly.at(2)), P(96, ly.at(2)), stroke: 4pt + green, mark: (end: ">", fill: green, scale: 1.0))
  draw.content(P(106, ly.at(2)), text(size: 11pt)[1×1×1 卷积], anchor: "west")
  draw.line(P(74, ly.at(3) - 10), P(74, ly.at(3) + 6), stroke: 3pt + red, mark: (end: ">", fill: red, scale: 1.0))
  draw.content(P(106, ly.at(3)), text(size: 11pt)[2×2×2 最大池化], anchor: "west")
  draw.line(P(74, ly.at(4) + 10), P(74, ly.at(4) - 6), stroke: 3pt + blue, mark: (end: ">", fill: blue, scale: 1.0))
  draw.content(P(106, ly.at(4)), text(size: 11pt)[2×2×2 上卷积], anchor: "west")
})
