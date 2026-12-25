// =====================================================================
// 图 5.1 —— 概率密度与尾部事件（手绘风格）
// 原图：figures/fig-5-1.png（765×408）
// 钟形概率密度曲线（均值 μ、标准差 σ），两侧 μ−ε 与 μ+ε 之外的
// 尾部用斜线阴影标出，分别对应事件 {X ≤ μ−ε} 与 {X ≥ μ+ε}。
// 所有坐标按原图像素量取（左上原点），CeTZ 中翻转 y 轴绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 765
#let H = 408
#let WCM = 14.0
#let (P, ln, arr, pl, curve, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

// 钟形密度曲线的采样点（像素坐标，自左向右）
#let curve-pts = (
  (60, 299), (80, 296), (100, 293), (120, 289), (140, 282), (160, 274),
  (180, 262), (200, 248), (220, 231), (234, 218), (250, 197), (270, 172),
  (290, 147), (310, 110), (330, 68), (350, 35), (374, 27), (390, 32),
  (400, 38), (420, 60), (440, 90), (460, 122), (480, 152), (500, 180),
  (520, 203), (540, 223), (560, 240), (580, 254), (600, 264), (620, 274),
  (640, 283), (660, 290), (680, 295), (700, 298), (715, 299),
)

// 线性插值得到曲线在 x 处的 y（供阴影线裁剪使用）
#let ycurve(x) = {
  let ys = 299
  for i in range(curve-pts.len() - 1) {
    let (x0, y0) = curve-pts.at(i)
    let (x1, y1) = curve-pts.at(i + 1)
    if x >= x0 and x <= x1 {
      ys = y0 + (y1 - y0) * (x - x0) / (x1 - x0)
    }
  }
  ys
}

// 在 [x0, x1] 区间内、曲线与基线 (y=299) 之间的区域画 45° 斜线阴影
#let hatch(x0, x1, step: 8) = {
  let s = x0 - (299 - ycurve(x0))
  while s < x1 {
    let seg = ()
    let t = calc.max(0, x0 - s)
    while s + t <= x1 and 299 - t >= ycurve(s + t) - 0.5 {
      if seg.len() < 2 { seg.push((s + t, 299 - t)) } else { seg.at(1) = (s + t, 299 - t) }
      t += 1
    }
    if seg.len() == 2 and seg.at(1).at(0) - seg.at(0).at(0) >= 3 {
      draw.line(P(seg.at(0).at(0), seg.at(0).at(1)), P(seg.at(1).at(0), seg.at(1).at(1)), stroke: st(luma(70), 0.55pt))
    }
    s += step
  }
}

#context canvas({
  // 白色满幅底板，固定包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 左右尾部阴影
  hatch(60, 234)
  hatch(531, 715)

  // 基线（x 轴）与右端箭头
  draw.line(P(38, 299), P(738, 299), stroke: st(ink, 1.6pt))
  draw.line(P(724, 285), P(742, 299), P(724, 312), fill: ink, stroke: none, close: true)

  // 密度曲线
  curve(curve-pts, stroke: st(ink, 1.7pt))

  // 三条竖直分割线：μ−ε、μ、μ+ε
  draw.line(P(234, 218), P(234, 299), stroke: st(ink, 1.4pt))
  draw.line(P(374, 28), P(374, 299), stroke: st(ink, 1.6pt))
  draw.line(P(531, 214), P(531, 299), stroke: st(ink, 1.4pt))

  // 文字标注（手写体）
  txt(120, 244, [P(X≤μ−ε)], size: 11.5pt)
  txt(640, 244, [P(X≥μ+ε)], size: 11.5pt)
  txt(230, 326, [μ−ε], size: 11.5pt)
  txt(374, 326, [μ], size: 11.5pt)
  txt(531, 326, [μ+ε], size: 11.5pt)
})
