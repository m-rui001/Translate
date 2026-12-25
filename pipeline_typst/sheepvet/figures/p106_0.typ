// =====================================================================
// p106_0 —— 正态分布单侧尾部概率示意（X、i、s、P 标注）
// 原图：p106_0.jpg（901×511）
// 内容：黑色正态曲线（均值 445，标准差约 103px，峰值 y=61，基线 y=438）；
//       x=445 处竖直蓝线；右侧 x≥605 的尾部填红；
//       红色双向箭头标出 X（445→605），基线下方标 i 与 s（s 处有小竖线）；
//       字母 P 及弯曲引线指向尾部曲线边缘。
// 说明：曲线按正态解析式用解析像素公式采样绘制，其余元素按原图像素定位。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 901
#let H = 511
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let mu = 445.0            // 均值（像素）
#let sigma = 103.0         // 标准差（像素）
#let base = 438.0          // 基线 y
#let height = 377.0        // 峰值高度（像素）
#let gauss(x) = base - height * calc.exp(-0.5 * calc.pow((x - mu) / sigma, 2))

// 曲线采样点（自左向右，步长 8px）
#let xs = range(0, 87).map(i => 100.0 + i * 8)
#let cpts = xs.map(x => (x, gauss(x)))
// 尾部区域（x ≥ 605）
#let tail = cpts.filter(p => p.at(0) >= 605)

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 红色尾部面积 ----------------
  draw.line(
    ..tail.map(p => P(p.at(0), p.at(1))),
    P(784, base), P(605, base),
    close: true, fill: rgb("#f00000"), stroke: none,
  )

  // ---------------- 正态曲线（黑色） ----------------
  pl(cpts, stroke: st(rgb("#222222"), 1.0pt))

  // ---------------- 基线与竖直参考线 ----------------
  draw.line(P(95, base), P(790, base), stroke: st(rgb("#333333"), 1.0pt))
  draw.line(P(mu, 24), P(mu, base), stroke: st(rgb("#1a3a9a"), 1.2pt))
  // 基线下方小竖线（s 位置）
  draw.line(P(655, base), P(655, base + 14), stroke: st(rgb("#333333"), 1.0pt))

  // ---------------- 红色双向箭头 X ----------------
  draw.line(P(mu, 425), P(605, 425), stroke: st(rgb("#e00000"), 1.1pt), mark: (start: "stealth", end: "stealth", scale: 0.7, fill: rgb("#e00000")))
  txt(530, 406, [X], size: 11pt)

  // ---------------- 下方标注 i、s ----------------
  txt(445, 458, [i], size: 11pt)
  txt(655, 462, [s], size: 11pt, weight: "bold")

  // ---------------- 字母 P 与弯曲引线 ----------------
  txt(686, 312, [P], size: 11pt, weight: "bold")
  draw.line(P(690, 322), P(676, 332), P(655, 344), P(638, 352), stroke: st(rgb("#333333"), 0.8pt))
})
