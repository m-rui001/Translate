// =====================================================================
// 图 4.36 —— 屈曲载荷不确定度 U_Fc 随几何缩放因子 MD = MI 的变化
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-36.png（970×772 px）
// 曲线在 MD=1（真实物理模型 D'=10 mm、l'=200 mm，空心圆）处连续，
// 在 MD<1（缩小缩放）和 MD>1（放大缩放）两侧随缩放因子变化；
// 在 MD=0.6 与 MD=3 处因公差区间（ISO 2768-1）出现不连续跳变。
// 水平参考线 U_{F_c'} = 0.085（缩小模型临界载荷不确定度）；MD=1 处另有虚线参考与缩放方向双箭头。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 970
#set page(width: 14cm, height: 772 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")

// 坐标映射：x 0..5 → 121..942；y 0..0.3 → 666..35
#let fx(v) = 121 + v / 5 * 821
#let fy(v) = 666 - v / 0.3 * 631

#canvas({
  draw.rect(P(0, 0), P(970, 772), fill: white, stroke: none)

  // ======================= 坐标轴 =======================
  draw.line(P(121, 25), P(121, 666), stroke: 1.1pt + c-ink)
  draw.line(P(121, 666), P(942, 666), stroke: 1.1pt + c-ink)
  // y 刻度 0..0.3（步长 0.05）
  for i in range(7) {
    let v = i * 0.05
    let yy = fy(v)
    draw.line(P(112, yy), P(121, yy), stroke: 0.9pt + c-ink)
    let lab = if i == 0 { "0" } else if i == 4 { "0.2" } else if i == 6 { "0.3" } else { "0.0" + str(i) }
    // 0.05 -> 0.05；0.1 -> 0.1；0.15 -> 0.15；0.25 -> 0.25
    let labs = ("0", "0.05", "0.1", "0.15", "0.2", "0.25", "0.3")
    draw.content(P(102, yy), text(size: 12pt)[#(labs.at(i))], anchor: "east")
  }
  // x 刻度 0..5
  for i in range(6) {
    let xx = fx(i)
    draw.line(P(xx, 666), P(xx, 675), stroke: 0.9pt + c-ink)
    draw.content(P(xx, 694), text(size: 12pt)[#str(i)], anchor: "center")
  }
  draw.content(P(520, 742), text(size: 12.5pt)[几何缩放因子 MD = MI], anchor: "center")
  draw.content(
    P(42, 345),
    text(size: 11.5pt, rotate(-90deg, reflow: true)[屈曲载荷不确定度 $U_(F_c)$]),
    anchor: "center",
  )

  // ======================= 水平参考线与 MD=1 虚线 =======================
  draw.line(P(fx(0.5), fy(0.085)), P(fx(1.85), fy(0.085)), stroke: 0.9pt + c-ink)
  draw.line(P(fx(1.85), fy(0.085)), P(fx(1.85), fy(0.099)), stroke: 0.9pt + c-ink)
  draw.line(P(fx(1), 20), P(fx(1), 666), stroke: (paint: c-ink, thickness: 0.8pt, dash: (6pt, 4pt)))

  // ======================= U_Fc 曲线（四段） =======================
  // 段 1：MD 0.14..0.6，陡降
  let s1 = range(30).map(i => {
    let x = 0.14 + (0.6 - 0.14) * i / 29
    (x, 0.042 / x)
  })
  draw.line(..s1.map(p => P(fx(p.at(0)), fy(p.at(1)))), stroke: 1.3pt + c-ink)
  // 段 2：0.6..1.0（跳变后缓慢下降）
  let s2 = ((0.6, 0.140), (0.65, 0.128), (0.7, 0.119), (0.75, 0.111), (0.8, 0.105), (0.85, 0.100), (0.9, 0.095), (0.95, 0.090), (1.0, 0.085))
  draw.line(..s2.map(p => P(fx(p.at(0)), fy(p.at(1)))), stroke: 1.3pt + c-ink)
  // 段 3：1.0..3.0
  let s3 = ((1.0, 0.085), (1.1, 0.079), (1.2, 0.074), (1.35, 0.068), (1.5, 0.062), (1.75, 0.056), (2.0, 0.051), (2.25, 0.046), (2.5, 0.041), (2.75, 0.036), (3.0, 0.032))
  draw.line(..s3.map(p => P(fx(p.at(0)), fy(p.at(1)))), stroke: 1.3pt + c-ink)
  // 段 4：3.0..5.0（跳变后缓慢下降）
  let s4 = ((3.0, 0.040), (3.15, 0.039), (3.3, 0.037), (3.5, 0.035), (3.75, 0.033), (4.0, 0.031), (4.3, 0.029), (4.6, 0.028), (4.8, 0.027), (5.0, 0.027))
  draw.line(..s4.map(p => P(fx(p.at(0)), fy(p.at(1)))), stroke: 1.3pt + c-ink)
  // 跳变竖线
  draw.line(P(fx(0.6), fy(0.065)), P(fx(0.6), fy(0.140)), stroke: 1.0pt + c-ink)
  draw.line(P(fx(3.0), fy(0.032)), P(fx(3.0), fy(0.040)), stroke: 1.0pt + c-ink)

  // ======================= MD=1 处圆点与缩放方向箭头 =======================
  draw.circle(P(fx(1), fy(0.25)), radius: 10 * u, fill: c-ink, stroke: none)
  // 双向水平箭头（在 y=0.25 高度）
  draw.line(P(fx(0.14), fy(0.25)), P(fx(1.82), fy(0.25)), stroke: 1.0pt + c-ink)
  draw.line(P(fx(0.14), fy(0.25)), P(fx(0.14) + 14, fy(0.25) - 6), P(fx(0.14) + 14, fy(0.25) + 6), close: true, fill: c-ink, stroke: none)
  draw.line(P(fx(1.82), fy(0.25)), P(fx(1.82) - 14, fy(0.25) - 6), P(fx(1.82) - 14, fy(0.25) + 6), close: true, fill: c-ink, stroke: none)
  draw.content(P(fx(0.55), fy(0.286)), text(size: 12pt)[缩小], anchor: "center")
  draw.content(P(fx(0.55), fy(0.270)), text(size: 12pt)[缩放], anchor: "center")
  draw.content(P(fx(1.36), fy(0.286)), text(size: 12pt)[放大], anchor: "center")
  draw.content(P(fx(1.36), fy(0.270)), text(size: 12pt)[缩放], anchor: "center")

  // ======================= 空心圆（真实物理模型） =======================
  draw.circle(P(fx(1), fy(0.085)), radius: 13 * u, fill: white, stroke: 1.2pt + c-ink)
  draw.line(P(fx(1.02), fy(0.092)), P(fx(1.77), fy(0.170)), stroke: 0.9pt + c-ink)
  draw.content(P(fx(1.85), fy(0.185)), text(size: 12pt)[真实物理模型：$D' = 10$ mm], anchor: "west")
  draw.content(P(fx(2.2), fy(0.163)), text(size: 12pt)[$l' = 200$ mm], anchor: "west")

  // ======================= 各标注 =======================
  draw.content(P(fx(1.85), fy(0.122)), text(size: 12pt)[$U_(F_c') = 0.085$], anchor: "west")

  // U_Fc 标签与引线
  draw.line(P(fx(2.35), fy(0.075)), P(fx(2.68), fy(0.050)), stroke: 0.9pt + c-ink)
  draw.content(P(fx(2.32), fy(0.080)), text(size: 12pt)[$U_(F_c)$], anchor: "west")

  // 不连续原因说明
  draw.line(P(fx(3.0), fy(0.080)), P(fx(3.0), fy(0.042)), stroke: 0.9pt + c-ink)
  draw.line(P(fx(3.0), fy(0.042)), P(fx(2.97), fy(0.050)), P(fx(3.03), fy(0.050)), close: true, fill: c-ink, stroke: none)
  draw.content(P(fx(3.06), fy(0.100)), text(size: 12pt)[因以下因素而不连续：], anchor: "west")
  draw.content(P(fx(3.10), fy(0.084)), text(size: 12pt)[公差由参数区间], anchor: "west")
  draw.content(P(fx(3.12), fy(0.069)), text(size: 12pt)[确定], anchor: "west")
  draw.content(P(fx(3.16), fy(0.052)), text(size: 11pt)[(ISO 2768-1)], anchor: "west")
})
