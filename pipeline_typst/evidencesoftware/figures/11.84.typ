// =====================================================================
// 图 11.84 —— 作者博客读者的生日月份分布（玫瑰图）
// 原图：figures/11.84.png（642×614）
// 十二个红色扇形表示各月人数；绿色箭头为平均合成向量；月份标签为蓝色。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 642
#let H = 614
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, arrow, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.arrow, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cx = 330
  let cy = 330
  let R = 255
  let r0 = R * 0.16
  let blu = rgb("#1020d0")
  // 12 个月（从一月起顺时针，一月位于顶部偏右；这里令一月开始角为 -75°）
  let vals = (0.22, 0.88, 0.55, 0.12, 0.72, 0.10, 0.46, 0.34, 1.00, 0.06, 0.82, 0.64)
  let names = ("一月", "二月", "3月", "4月", "5月", "六月", "七月", "八月", "九月", "十月", "十一月", "十二月")
  let start = -75deg
  for m in range(12) {
    let a0 = start + m * 30deg + 0.8deg
    let a1 = start + (m + 1) * 30deg - 0.8deg
    let r = R * (0.16 + 0.80 * vals.at(m))
    let p0 = (cx + r0 * calc.cos(a0), cy + r0 * calc.sin(a0))
    let p1 = (cx + r * calc.cos(a0), cy + r * calc.sin(a0))
    let p2 = (cx + r * calc.cos(a1), cy + r * calc.sin(a1))
    let p3 = (cx + r0 * calc.cos(a1), cy + r0 * calc.sin(a1))
    line((p0, p1, p2, p3), close: true, c: rgb("#e02020"), w: 3.0, fill: rgb("#f01818"))
    // 标签位置
    let am = start + (m + 1) * 30deg
    let lr = R + 62
    let lx = cx + lr * calc.cos(am)
    let ly = cy + lr * calc.sin(am)
    if m == 7 {
      // 八月标签在原图中带浅红背景框
      rect(lx - 48, ly - 26, lx + 48, ly + 26, fill: rgb("#f4b0b0"), c: rgb("#e06040"), w: 2.0)
    }
    txt(lx, ly, names.at(m), px: 30, c: blu)
  }
  // 绿色平均向量（指向右下方约 20°）
  arrow((cx, cy), (cx + R * 0.80 * calc.cos(20deg), cy + R * 0.80 * calc.sin(20deg)), c: rgb("#10c010"), w: 5.0, head: 20)
})
