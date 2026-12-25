// =====================================================================
// 图 11.4 —— Exp3 的不稳定性：不同 α 对应遗憾分布的箱须图
// 原图：figures/fig-11-4.png（952×789，ggplot 风格）
// 时域 n = 10^4、m = 500 次重复；纵轴遗憾（−1000..4000），横轴 α。
// 方框为四分位数（中位数与上四分位数重合，故不可见），菱形为均值，
// 圆点为四分位距之外的值。各元素位置按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 952
#let H = 789
#let WCM = 14.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let fillc = rgb("#7f7f7f")
#let gridc = rgb("#b4b4b4")

// 五组箱须图数据（像素坐标）：
// (中心 x, 箱顶, 箱底, 中位线, 上须帽, 下须帽, 均值菱形 y, 离群点 y 列表)
#let groups = (
  (294, 487, 526, 487, 487, 540, 483, (95,)),
  (409, 466, 524, 466, 466, 541, 491, (98,)),
  (524, 462, 526, 462, 462, 543, 491, (715,)),
  (638, 482, 532, 482, 482, 547, 493, (103,)),
  (753, 508.5, 508.5, 508.5, 508.5, 508.5, 482, (540.5, 553.5, 110)),
)
#let labels = ("0.28", "0.285", "0.29", "0.295", "0.3")
#let bw = 44.5   // 箱半宽
#let cw = 36     // 须帽半宽

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 水平网格线
  for y in (62, 166, 271, 375, 480, 584) {
    draw.line(P(171, y), P(854, y), stroke: st(gridc, 0.8pt))
  }
  // 左侧纵轴（带箭头）与刻度
  draw.line(P(193, 598), P(193, 40), stroke: st(ink, 1.2pt))
  draw.line(P(184, 54), P(193, 38), P(202, 54), fill: ink, stroke: none, close: true)
  for (y, lab) in ((62, "4,000"), (166, "3,000"), (271, "2,000"), (375, "1,000"), (480, "0"), (584, "−1,000")) {
    draw.line(P(171, y), P(193, y), stroke: st(ink, 1pt))
    txt(160, y, lab, size: 10pt, anchor: "east")
  }

  // 各组箱须图
  for (i, g) in groups.enumerate() {
    let (cx, top, bot, med, capt, capb, my, outs) = g
    // 须线
    draw.line(P(cx, top), P(cx, capt), stroke: st(ink, 1.2pt))
    draw.line(P(cx, bot), P(cx, capb), stroke: st(ink, 1.2pt))
    draw.line(P(cx - cw, capt), P(cx + cw, capt), stroke: st(ink, 1.2pt))
    draw.line(P(cx - cw, capb), P(cx + cw, capb), stroke: st(ink, 1.2pt))
    // 箱体（填灰、黑边）
    rect(cx - bw, top, cx + bw, bot, fill: fillc, stroke: st(ink, 1.2pt))
    // 中位线（与上四分位数重合时加粗显示）
    draw.line(P(cx - bw, med - 1), P(cx + bw, med - 1), stroke: st(ink, 2.6pt))
    // 均值菱形
    draw.line(P(cx, my - 7), P(cx + 7, my), P(cx, my + 7), P(cx - 7, my), fill: fillc, stroke: st(ink, 1pt), close: true)
    // 离群点（灰色实心圆）
    for y in outs {
      draw.circle(P(cx, y), radius: 7.5 * u, fill: fillc, stroke: st(ink, 1pt))
    }
    // 横轴刻度与旋转标签
    draw.line(P(cx, 598), P(cx, 606), stroke: st(ink, 1pt))
    txt(cx - 12, 652, labels.at(i), size: 10pt, angle: -45deg)
  }
  txt(505, 768, [α], size: 11pt)
})
