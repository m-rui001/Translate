// =====================================================================
// 图 ch01_fig21 —— 面向海洋遥感图像的多任务 CNN 分支结构
// 原图 924×222：输入图像 → 特征提取（卷积-池化堆叠）→ 分类/定位/检测三块 → 输出
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 940
#let H = 240
#let wcm = 14.8
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.5pt, lang: "zh", region: "cn")

#let trap = (x0, y0, x1, y1, fillc) => {
  draw.line(P(x0, y0), P(x1, y0 + (y1 - y0) * 0.2), P(x1, y0 + (y1 - y0) * 0.8), P(x0, y1), close: true, fill: fillc, stroke: 0.7pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 输入图像（三张堆叠，橙框；内容用灰阶纹理示意）
  txt(18, 16, [输入图像], size: 8pt, anchor: "west")
  let imgs = ((20, 66, rgb("#8a9aa6")), (36, 46, rgb("#a8b6c0")), (52, 26, rgb("#d0d8de")))
  for im in imgs {
    rect(im.at(0), im.at(1), im.at(0) + 62, im.at(1) + 82, fill: im.at(2), stroke: (paint: rgb("#e6b400"), thickness: 1.4pt))
  }
  // 最前一张画遥感纹理（简单条带）
  for i in range(6) {
    ln(((55 + i * 9, 32), (55 + i * 9, 104)), stroke: (paint: rgb("#6d7d88"), thickness: 1.5pt))
  }
  for i in range(4) {
    ln(((54, 48 + i * 15), (112, 48 + i * 15)), stroke: (paint: rgb("#e0a030"), thickness: 2.5pt))
  }
  arr((124, 110), (168, 110), stroke: 1.6pt, fill: rgb("#4a86e8"), scale: 0.7)

  // 特征提取：卷积/池化堆叠
  txt(300, 36, [特征提取], size: 9.5pt)
  let fx = 182
  let layers = (
    (fx, 76, fx + 46, 148),
    (fx + 66, 86, fx + 96, 142),
    (fx + 116, 86, fx + 148, 142),
    (fx + 166, 86, fx + 200, 142),
    (fx + 226, 96, fx + 252, 134),
    (fx + 272, 100, fx + 294, 130),
  )
  for l in layers { trap(l.at(0), l.at(1), l.at(2), l.at(3), rgb("#e8edf1")) }
  // 连接线
  ln(((fx + 46, 112), (fx + 66, 112)), stroke: 0.7pt)
  ln(((fx + 96, 112), (fx + 116, 112)), stroke: 0.7pt)
  ln(((fx + 148, 112), (fx + 166, 112)), stroke: 0.7pt)
  ln(((fx + 200, 112), (fx + 226, 112)), stroke: 0.7pt)
  ln(((fx + 252, 112), (fx + 272, 112)), stroke: 0.7pt)
  // 三个小立方体堆叠（池化/特征图）
  for s in ((fx + 100, 92), (fx + 152, 92), (fx + 280, 98)) {
    rect(s.at(0), s.at(1), s.at(0) + 20, s.at(1) + 28, fill: rgb("#f0f0f0"), stroke: 0.7pt)
  }

  // 分支箭头
  let blue = rgb("#4a86e8")
  arr((512, 110), (556, 70), stroke: 1.6pt, fill: blue, scale: 0.7)
  arr((512, 110), (556, 110), stroke: 1.6pt, fill: blue, scale: 0.7)
  arr((512, 110), (556, 150), stroke: 1.6pt, fill: blue, scale: 0.7)

  // 三个功能块
  let 模块s = (
    (566, 30, 676, 74, rgb("#b7b7b7"), "分类模块"),
    (566, 88, 676, 132, rgb("#a8c8e8"), "定位模块"),
    (566, 146, 676, 190, rgb("#ffe599"), "检测模块"),
  )
  for b in 模块s {
    rect(b.at(0), b.at(1), b.at(2), b.at(3), fill: b.at(4), stroke: 0.7pt)
    txt((b.at(0) + b.at(2)) / 2, (b.at(1) + b.at(3)) / 2, b.at(5), size: 8pt)
    arr((b.at(2), (b.at(1) + b.at(3)) / 2), (b.at(2) + 28, (b.at(1) + b.at(3)) / 2), stroke: 1.4pt, fill: blue, scale: 0.65)
    txt(b.at(2) + 32, (b.at(1) + b.at(3)) / 2 - 14, [输出], size: 8pt, anchor: "west")
  }
  // 右侧输出文字
  txt(756, 48, [类别：海冰（SI）], size: 8pt, anchor: "west")
  txt(756, 102, [目标坐标：], size: 8pt, anchor: "west")
  txt(756, 118, [（x, y, w, h）], size: 8pt, anchor: "west")
  txt(756, 160, [目标坐标与类别：], size: 8pt, anchor: "west")
  txt(756, 176, [（x, y, w, h, 军舰）], size: 8pt, anchor: "west")
})
