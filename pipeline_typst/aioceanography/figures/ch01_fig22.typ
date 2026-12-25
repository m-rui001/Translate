// =====================================================================
// 图 ch01_fig22 —— 海洋遥感图像的三类分类任务示意
// 原图 924×269：输入图像 → 特征提取 → 二分类/多分类/多标签分类输出
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 940
#let H = 270
#let wcm = 14.8
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let trap = (x0, y0, x1, y1, fillc) => {
  draw.line(P(x0, y0), P(x1, y0 + (y1 - y0) * 0.2), P(x1, y0 + (y1 - y0) * 0.8), P(x0, y1), close: true, fill: fillc, stroke: 0.7pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 输入图像（三张堆叠，橙框；灰阶纹理示意）
  txt(14, 16, [输入图像], size: 8.5pt, anchor: "west")
  let imgs = ((18, 68, rgb("#7c8589")), (32, 48, rgb("#b8bec2")), (46, 28, rgb("#e2e5e7")))
  for im in imgs {
    rect(im.at(0), im.at(1), im.at(0) + 62, im.at(1) + 78, fill: im.at(2), stroke: (paint: rgb("#e6b400"), thickness: 1.4pt))
  }
  for i in range(5) {
    ln(((50 + i * 10, 34), (50 + i * 10, 104)), stroke: (paint: rgb("#8a949a"), thickness: 1.4pt))
  }
  arr((118, 104), (158, 104), stroke: 1.8pt, fill: rgb("#4a86e8"), scale: 0.7)

  // 特征提取网络堆叠
  txt(286, 34, [特征提取], size: 9.5pt)
  let fx = 168
  let layers = (
    (fx, 68, fx + 44, 140), (fx + 60, 78, fx + 92, 132), (fx + 112, 78, fx + 144, 132),
    (fx + 160, 78, fx + 194, 132), (fx + 214, 88, fx + 244, 124), (fx + 262, 92, fx + 288, 120),
  )
  for l in layers { trap(l.at(0), l.at(1), l.at(2), l.at(3), rgb("#e8edf1")) }
  for seg in ((fx + 44, fx + 60), (fx + 92, fx + 112), (fx + 144, fx + 160), (fx + 194, fx + 214), (fx + 244, fx + 262)) {
    ln(((seg.at(0), 104), (seg.at(1), 104)), stroke: 0.7pt)
  }
  for s in ((fx + 96, 84), (fx + 148, 84), (fx + 270, 90)) {
    rect(s.at(0), s.at(1), s.at(0) + 18, s.at(1) + 26, fill: rgb("#f0f0f0"), stroke: 0.7pt)
  }

  // 分支箭头
  let blue = rgb("#4a86e8")
  arr((486, 104), (528, 56), stroke: 1.8pt, fill: blue, scale: 0.7)
  arr((486, 104), (528, 104), stroke: 1.8pt, fill: blue, scale: 0.7)
  arr((486, 104), (528, 152), stroke: 1.8pt, fill: blue, scale: 0.7)

  // 输出说明
  txt(538, 24, [输出], size: 8.6pt, weight: "bold", anchor: "west")
  txt(548, 44, [二分类：], size: 8.8pt, anchor: "west")
  txt(548, 62, [海冰（SI）或非海冰], size: 8.8pt, anchor: "west")

  txt(548, 106, [多分类：], size: 8.8pt, anchor: "west")
  txt(548, 124, [海冰 / 雨胞 / ⋯ / 风条纹], size: 8.8pt, anchor: "west")

  txt(548, 168, [多标签分类：], size: 8.8pt, anchor: "west")
  txt(548, 186, [海冰 / 雨胞 / ⋯ / 风条纹], size: 8.8pt, anchor: "west")
  txt(548, 208, [晴 / 雨 / ⋯ / 雾], size: 8.8pt, anchor: "west")
})
