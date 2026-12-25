// =====================================================================
// 图 ch16_fig02 —— 基于 SS 候选区与 ROI 池化的海洋生物检测网络
// 原图 924×388：输入图像 → Conv./Pooling → 特征图 → RoI 池化 →
// 全连接层 → (Softmax) 得分 / (边框回归) Bbox；上方 SS→区域建议 支路
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 924
#let H = 388
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let bg = rgb("#dce8f2")
#let gray = rgb("#d4d4d4")
#let green = rgb("#d8e8c0")
#let orange = rgb("#f8d8b8")
#let pink = rgb("#fbe6dc")

#let rbox(x0, y0, x1, y1, fillc, body, size: 9.5pt) = {
  rect(x0, y0, x1, y1, fill: fillc, stroke: rgb("#666666"), radius: 6pt)
  txt((x0 + x1) / 2, (y0 + y1) / 2, body, size: size)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 浅蓝大背景
  rect(8, 6, 916, 382, fill: bg, stroke: rgb("#8a9aa8"), radius: 4pt)

  // ================= 主链 =================
  rbox(28, 186, 108, 264, gray, [输入图像])
  rbox(146, 186, 266, 264, green, [卷积/池化])
  rbox(298, 186, 420, 264, gray, [特征图])
  rbox(446, 182, 538, 278, orange, [RoI 池化层])
  rbox(562, 186, 660, 264, gray, [全连接层])
  // 重写 ROI pooling 三行
  rect(446, 182, 538, 278, fill: orange, stroke: rgb("#666666"), radius: 6pt)
  txt(492, 206, [ROI], size: 9.5pt)
  txt(492, 228, [Pooling], size: 9.5pt)
  txt(492, 250, [layer], size: 9.5pt)

  // 主链箭头
  arr((108, 225), (142, 225), stroke: 1.0pt, scale: 0.5)
  arr((266, 225), (294, 225), stroke: 1.0pt, scale: 0.5)
  arr((420, 225), (442, 225), stroke: 1.0pt, scale: 0.5)
  arr((538, 225), (558, 225), stroke: 1.0pt, scale: 0.5)

  // ================= 上方 SS / 区域建议 =================
  rbox(452, 84, 560, 150, gray, [区域建议])
  rect(452, 84, 560, 150, fill: gray, stroke: rgb("#666666"), radius: 6pt)
  txt(506, 104, [Region], size: 9.5pt)
  txt(506, 128, [Proposal], size: 9.5pt)
  // 输入 → 区域建议（SS，折线）
  ln(((68, 186), (68, 114), (448, 114)), stroke: 1.0pt)
  arr((442, 114), (452, 114), stroke: 1.0pt, scale: 0.5)
  txt(206, 100, [SS], size: 10pt)
  // 区域建议 → RoI 池化
  arr((506, 150), (506, 178), stroke: 1.0pt, scale: 0.5)

  // ================= 右侧：全连接 → 分数 / 框回归 =================
  rbox(668, 84, 784, 148, gray, [全连接层])
  rect(668, 84, 784, 148, fill: gray, stroke: rgb("#666666"), radius: 6pt)
  txt(726, 104, [全连接], size: 9.5pt)
  txt(726, 128, [Layer], size: 9.5pt)
  rbox(820, 84, 902, 140, pink, [得分])
  txt(861, 50, [Softmax], size: 9.5pt)
  arr((784, 112), (816, 112), stroke: 1.0pt, scale: 0.5)

  rbox(668, 252, 784, 316, gray, [全连接层])
  rect(668, 252, 784, 316, fill: gray, stroke: rgb("#666666"), radius: 6pt)
  txt(726, 272, [全连接], size: 9.5pt)
  txt(726, 296, [Layer], size: 9.5pt)
  rbox(820, 252, 902, 316, pink, [边框回归])
  rect(820, 252, 902, 316, fill: pink, stroke: rgb("#666666"), radius: 6pt)
  txt(861, 272, [边界框], size: 9.5pt)
  txt(861, 296, [Regression], size: 9.5pt)
  arr((784, 284), (816, 284), stroke: 1.0pt, scale: 0.5)

  // 全连接层 → 两个分支（SVD 标注）
  ln(((660, 225), (644, 225), (644, 116), (668, 116)), stroke: 1.0pt)
  arr((660, 116), (668, 116), stroke: 1.0pt, scale: 0.5)
  ln(((644, 225), (644, 284), (668, 284)), stroke: 1.0pt)
  arr((662, 284), (668, 284), stroke: 1.0pt, scale: 0.5)
  txt(634, 132, [SVD], size: 8pt, anchor: "east")
  txt(634, 270, [SVD], size: 8pt, anchor: "east")
})
