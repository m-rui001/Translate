// =====================================================================
// 图 ch13_fig02 —— 基于改进 U-Net 的漂浮/沉水藻类覆盖率反演流程
// 原图 923×148：光学图像 / SAR 图像 → 改进 UNet 模型
// （防过拟合 输入）→ 藻类覆盖-1/2 → 藻类融合 → 比例
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 923
#let H = 148
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

#let bx = (x0, y0, x1, y1, body, size: 8.5pt) => {
  rect(x0, y0, x1, y1, fill: white, stroke: (paint: black, thickness: 0.9pt))
  txt((x0 + x1) / 2, (y0 + y1) / 2, body, size: size)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 左侧两个输入
  bx(10, 10, 124, 40, [光学图像])
  bx(10, 86, 124, 116, [SAR 图像])
  // 汇合折线
  ln(((124, 25), (156, 25), (156, 65)), stroke: 0.9pt)
  ln(((124, 101), (156, 101), (156, 65)), stroke: 0.9pt)
  arr((156, 65), (176, 65), stroke: 0.9pt, scale: 0.5)
  // 改进 U-Net
  bx(178, 48, 344, 82, [改进 UNet 模型])
  // 防过拟合
  bx(196, 104, 328, 134, [防过拟合])
  arr((262, 104), (262, 84), stroke: 0.9pt, scale: 0.5)
  // 分叉到 藻类覆盖-1 / 2
  ln(((344, 65), (368, 65), (368, 26), (382, 26)), stroke: 0.9pt)
  ln(((368, 65), (368, 102), (382, 102)), stroke: 0.9pt)
  arr((372, 26), (382, 26), stroke: 0.9pt, scale: 0.5)
  arr((372, 102), (382, 102), stroke: 0.9pt, scale: 0.5)
  bx(384, 10, 548, 42, [藻类覆盖-1])
  bx(384, 86, 548, 118, [藻类覆盖-2])
  // 汇合到 藻类融合
  ln(((548, 26), (576, 26), (576, 65)), stroke: 0.9pt)
  ln(((548, 102), (576, 102), (576, 65)), stroke: 0.9pt)
  arr((576, 65), (612, 65), stroke: 0.9pt, scale: 0.5)
  bx(614, 48, 720, 82, [藻类融合])
  arr((720, 65), (746, 65), stroke: 0.9pt, scale: 0.5)
  // 最终比例
  bx(748, 38, 856, 94, [漂浮与沉水比例])
  // 重写为两行
  rect(748, 38, 856, 94, fill: white, stroke: (paint: black, thickness: 0.9pt))
  txt(802, 56, [漂浮与], size: 8.5pt)
  txt(802, 76, [沉水比例], size: 8.5pt)
})
