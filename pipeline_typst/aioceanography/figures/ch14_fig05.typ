// =====================================================================
// 图 ch14_fig05 —— 基于 SAR 与潮汐模型的潮滩 DEM 构建流程
// 原图 924×407：验潮站数据 → 校正 → 海洋潮汐 预测模型；
// SAR 影像 + 多时相 潮滩水线 → 基于 DCNN 的 模型；
// 潮位评估后生成 Tidal Flats DEM
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 924
#let H = 407
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

#let blue = rgb("#3068c8")

// 圆角矩形
#let rbox(x0, y0, x1, y1, fillc, body) = {
  rect(x0, y0, x1, y1, fill: fillc, stroke: (paint: blue, thickness: 1.0pt), radius: 4pt)
  txt((x0 + x1) / 2, (y0 + y1) / 2, body, size: 9.5pt, fill: blue)
}
// 椭圆
#let oval(cx, cy, rx, ry, fillc, body, size: 10pt) = {
  ell(cx, cy, rx, ry, fill: fillc, stroke: (paint: blue, thickness: 1.0pt))
  txt(cx, cy, body, size: size, fill: blue)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部：潮位数据 → 模型 =================
  rbox(18, 22, 206, 64, rgb("#eef4fc"), [验潮站数据])
  // 虚线 校正 箭头
  arr((206, 44), (310, 44), stroke: (paint: rgb("#555555"), thickness: 0.9pt), fill: rgb("#555555"), scale: 0.6)
  txt(258, 36, [校正], size: 9.5pt, style: "italic")
  oval(410, 56, 112, 38, rgb("#eef4fc"), [海洋潮汐预测模型])
  // 重写两行
  ell(410, 56, 112, 38, fill: rgb("#eef4fc"), stroke: (paint: blue, thickness: 1.0pt))
  txt(410, 46, [海洋潮汐], size: 9.5pt, fill: blue)
  txt(410, 64, [预测模型], size: 9.5pt, fill: blue)

  // 右上到右下折线箭头
  ln(((522, 56), (652, 56), (652, 268)), stroke: (paint: black, thickness: 1.6pt))
  arr((652, 268), (652, 280), stroke: 1.6pt, scale: 0.6)

  // ================= 中部：DCNN 模型 =================
  oval(340, 152, 104, 44, rgb("#eef4fc"), [基于 DCNN 的模型], size: 11pt)
  ell(340, 152, 104, 44, fill: rgb("#eef4fc"), stroke: (paint: blue, thickness: 1.0pt))
  txt(340, 142, [基于 DCNN 的], size: 11pt, fill: blue)
  txt(340, 162, [模型], size: 11pt, fill: blue)

  // ================= 底部两个输入 =================
  rbox(18, 290, 220, 354, rgb("#f5d0a8"), [SAR 影像])
  rbox(376, 286, 586, 352, rgb("#dce6f5"), [多时相潮滩水线])
  rect(376, 286, 586, 352, fill: rgb("#dce6f5"), stroke: (paint: blue, thickness: 1.0pt), radius: 4pt)
  txt(481, 311, [多时相], size: 9.5pt, fill: blue)
  txt(481, 330, [潮滩水线], size: 9.5pt, fill: blue)

  // SAR → DCNN（黑色弧线）
  ln(((96, 290), (96, 240), (204, 196), (240, 184)), stroke: (paint: black, thickness: 1.8pt))
  arr((232, 188), (246, 182), stroke: 1.8pt, scale: 0.7)
  // SAR → 水线（虚线 人工提取）
  arr((220, 330), (372, 330), stroke: (paint: rgb("#555555"), thickness: 0.9pt), fill: rgb("#555555"), scale: 0.6)
  txt(296, 322, [人工提取], size: 8pt, style: "italic")
  // 水线 → DCNN（绿色虚线 模型 训练）
  ln(((424, 286), (372, 226), (340, 198)), stroke: (paint: rgb("#3a8a3a"), thickness: 1.0pt), dash: "dashed")
  arr((340, 198), (336, 190), stroke: 1.0pt, fill: rgb("#3a8a3a"), scale: 0.6)
  ln(((476, 286), (404, 226), (356, 196)), stroke: (paint: rgb("#3a8a3a"), thickness: 1.0pt), dash: "dashed")
  arr((356, 196), (350, 188), stroke: 1.0pt, fill: rgb("#3a8a3a"), scale: 0.6)
  txt(352, 234, [模型], size: 9pt, weight: "bold")
  txt(352, 252, [训练], size: 9pt, weight: "bold")
  // DCNN → 水线（红色弧线 自动提取）
  ln(((436, 162), (520, 186), (540, 250), (512, 282)), stroke: (paint: rgb("#c03030"), thickness: 1.8pt))
  arr((516, 280), (508, 288), stroke: 1.8pt, fill: rgb("#c03030"), scale: 0.7)
  txt(480, 180, [自动提取], size: 9.5pt, fill: rgb("#c03030"), style: "italic", weight: "bold")

  // 水线 → Tidal Flats DEM（潮位 评估 双线箭头）
  ln(((586, 320), (808, 320)), stroke: 1.8pt)
  ln(((586, 328), (800, 328)), stroke: 1.8pt)
  arr((800, 328), (808, 328), stroke: 1.8pt, scale: 0.6)
  txt(690, 296, [潮位], size: 10.5pt)
  txt(690, 314, [评估], size: 10.5pt)

  // 右下：Tidal Flats DEM
  rbox(810, 288, 914, 352, rgb("#f5d0a8"), [Tidal Flats; DEM])
  rect(810, 288, 914, 352, fill: rgb("#f5d0a8"), stroke: (paint: blue, thickness: 1.0pt), radius: 4pt)
  txt(862, 310, [Tidal Flats], size: 10pt)
  txt(862, 330, [DEM], size: 10pt)
})
