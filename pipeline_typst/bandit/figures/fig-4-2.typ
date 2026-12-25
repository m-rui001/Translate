// =====================================================================
// 图 4.2 —— follow-the-leader 的遗憾直方图
// 原图：figures/fig-4-2.png（906×530，R 风格绘图）
// 均值 μ1=0.5、μ2=0.6 的伯努利赌博机，1000 次试验的伪遗憾分布：
// 大量样本集中在 0 附近与 10 附近，中间几乎为空。
// 柱高按原图像素量取（纵轴刻度 0/200/400，柱宽 0.5）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 906
#let H = 530
#let WCM = 14.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 坐标系：x 像素 = 64.5 + 48.55 * 值；y 像素 = 458 − 0.8 * 频数
#let xpx(v) = 64.5 + 48.55 * v
#let ypx(v) = 458 - 0.8 * v
#let xlim = (16, 598)
#let ylim = (16, 499)

// 20 个柱子的频数（由原图像素高度换算，总和约 1000）
#let counts = (502.5, 40, 17.5, 13.75, 7.5, 2.5, 3.75, 1.25, 1.25, 1.25, 1.25, 1.25, 1.25, 1.25, 1.25, 1.25, 2.5, 5, 15, 376.25)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 直方图柱体（灰色填充、黑色边框）
  for (i, c) in counts.enumerate() {
    let x0 = xpx(0.5 * i)
    let x1 = xpx(0.5 * (i + 1))
    let y0 = ypx(c)
    rect(x0, y0, x1, 458, fill: rgb("#8c8c8c"), stroke: st(ink, 1.1pt))
  }

  // 绘图外框
  rect(xlim.at(0), ylim.at(0), xlim.at(1), ylim.at(1), fill: none, stroke: st(ink, 1.1pt))

  // 刻度线（R 风格：朝内）
  for v in (0, 200, 400) {
    let y = ypx(v)
    ln((xlim.at(0), y), (xlim.at(0) + 10, y), stroke: st(ink, 1pt))
    ln((xlim.at(1), y), (xlim.at(1) - 10, y), stroke: st(ink, 1pt))
    txt(xlim.at(0) - 5, y, str(v), size: 10pt, anchor: "east")
  }
  for v in (0, 2, 4, 6, 8, 10) {
    let x = xpx(v)
    ln((x, ylim.at(1)), (x, ylim.at(1) - 10), stroke: st(ink, 1pt))
    ln((x, ylim.at(0)), (x, ylim.at(0) + 10), stroke: st(ink, 1pt))
    txt(x, ylim.at(1) + 20, str(v), size: 10pt)
  }

  // 图例框
  rect(616, 17, 889, 66, fill: white, stroke: st(ink, 1.1pt))
  rect(624, 27, 648, 56, fill: rgb("#8c8c8c"), stroke: st(ink, 1pt))
  txt(658, 42, [跟随领先者], size: 9.4pt, anchor: "west")
})
