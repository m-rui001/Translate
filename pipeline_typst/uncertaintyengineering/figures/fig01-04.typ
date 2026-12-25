// =====================================================================
// 图 1.4 —— 使用阶段应力与设计/生产阶段强度的不确定性分布对比
// 原图：pipeline_typst/uncertaintyengineering/figures/fig01-04.png（946×555 px）
// (a) 应力分布 p(θ_U)（左）与强度分布 p(θ'_P)、p(θ_P)（右），中间灰带为
//     “可能的失效”区间；右侧以黑色圆点标出设计/生产取值点；
// (b) 应力分布 p(θ'_U)、p(θ_U)（左）与强度分布 p(θ_P)（右）的另一种情形。
// 曲线均为高斯钟形密度（以原图逐点核对峰位、峰高与宽度后解析采样绘制），
// 坐标轴、圆点、点划线、灰带与全部文字位置均按原图像素设定。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 946
#set page(width: 14cm, height: 555 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-band = rgb("#b5b5b5")

// 高斯钟形曲线（屏幕像素坐标；基线 yb=355，峰顶 yp，中心 cx，标准差 sigma）
#let bell(cx, yp, sigma, yb: 355) = {
  let amp = yb - yp
  let pts = ()
  for i in range(0, 121) {
    let x = cx - 3 * sigma + 6 * sigma * i / 120
    let y = yb - amp * calc.exp(-0.5 * ((x - cx) / sigma) * ((x - cx) / sigma))
    pts.push((x, y))
  }
  pts
}

// 实心小箭头（水平方向）
#let harrow(x0, x1, y, dir) = {
  draw.line(P(x0, y), P(x1, y), stroke: 1.2pt + c-ink)
  let tip = x1
  let bx = if dir == "right" { x1 - 15 } else { x1 + 15 }
  let s = if dir == "right" { 1 } else { -1 }
  draw.line(P(tip, y), P(bx, y - 6), P(bx, y + 6), close: true, fill: c-ink, stroke: none)
}

// 坐标轴：竖轴 x，横轴 y，横轴右端到 xr，竖轴顶端到 yt
#let axes(x, y, xr, yt) = {
  draw.line(P(x, y), P(xr, y), stroke: 1.2pt + c-ink)
  // 横轴箭头
  draw.line(P(xr + 14, y), P(xr - 2, y - 6), P(xr - 2, y + 6), close: true, fill: c-ink, stroke: none)
  draw.line(P(x, y), P(x, yt), stroke: 1.2pt + c-ink)
  // 竖轴箭头
  draw.line(P(x, yt - 14), P(x - 6, yt + 2), P(x + 6, yt + 2), close: true, fill: c-ink, stroke: none)
}

// 黑色圆点
#let dot(x, y) = draw.circle(P(x, y), radius: 5.5 * u, fill: c-ink, stroke: none)

#canvas({
  draw.rect(P(0, 0), P(946, 555), fill: white, stroke: none)

  // =================== 面板 (a) ===================
  axes(69, 355, 430, 85)
  // 灰带“可能的失效”
  draw.rect(P(256, 160), P(301, 355), fill: c-band, stroke: none)
  // 三条密度曲线
  draw.line(..bell(188, 170, 30).map(p => P(p.at(0), p.at(1))), stroke: 1.3pt + c-ink)
  draw.line(..bell(292, 92, 20).map(p => P(p.at(0), p.at(1))), stroke: 1.3pt + c-ink)
  draw.line(..bell(303, 203, 21).map(p => P(p.at(0), p.at(1))), stroke: 1.3pt + c-ink)
  // 点划线（均值位置）
  draw.line(P(186, 170), P(186, 340), stroke: (paint: c-ink, thickness: 1.0pt, dash: "dash-dotted"))
  draw.line(P(303, 122), P(303, 340), stroke: (paint: c-ink, thickness: 1.0pt, dash: "dash-dotted"))
  // 黑点
  dot(186, 270)
  dot(302, 233)
  dot(302, 271)
  // p 标注与箭头
  draw.content(P(145, 240), text(size: 10pt)[$p(theta_U)$], anchor: "center")
  harrow(178, 236, 247, "right")
  draw.content(P(440, 227), text(size: 10pt)[$p(theta'_P)$], anchor: "center")
  harrow(380, 336, 230, "left")
  draw.content(P(440, 272), text(size: 10pt)[$p(theta_P)$], anchor: "center")
  harrow(380, 348, 272, "left")
  // 已驾驭的不确定性
  draw.content(P(240, 22), text(size: 12pt)[已驾驭的不确定性], anchor: "center")
  draw.line(P(268, 36), P(306, 104), stroke: 0.9pt + c-ink)
  // 可能的 / 失效（竖排文字）
  draw.content(P(233, 96), text(size: 11pt, rotate(-90deg, reflow: true)[可能的]), anchor: "center")
  draw.content(P(265, 128), text(size: 11pt, rotate(-90deg, reflow: true)[失效]), anchor: "center")
  // 横轴刻度 θ̄_U、θ̄_P
  draw.content(P(188, 392), text(size: 11pt)[$overline(theta)_U$], anchor: "center")
  draw.content(P(303, 392), text(size: 11pt)[$overline(theta)_P$], anchor: "center")
  // 纵轴标题（两列竖排）
  draw.content(P(52, 215), text(size: 9.5pt, rotate(-90deg, reflow: true)[概率]), anchor: "center")
  draw.content(P(30, 215), text(size: 9.5pt, rotate(-90deg, reflow: true)[密度函数]), anchor: "center")
  // 底部阶段说明
  draw.content(P(172, 438), text(size: 9.5pt)[(C) 使用], anchor: "center")
  draw.content(P(172, 466), text(size: 9.5pt)[阶段：], anchor: "center")
  draw.content(P(172, 494), text(size: 9.5pt)[应力], anchor: "center")
  draw.content(P(318, 438), text(size: 9.5pt)[(A) 设计 与], anchor: "center")
  draw.content(P(318, 466), text(size: 9.5pt)[(B) 生产阶段：], anchor: "center")
  draw.content(P(318, 494), text(size: 9.5pt)[强度], anchor: "center")
  draw.content(P(223, 525), text(size: 11pt)[(a)], anchor: "center")

  // =================== 面板 (b) ===================
  axes(517, 355, 878, 85)
  draw.rect(P(677, 165), P(722, 355), fill: c-band, stroke: none)
  draw.line(..bell(653, 95, 19).map(p => P(p.at(0), p.at(1))), stroke: 1.3pt + c-ink)
  draw.line(..bell(655, 188, 30).map(p => P(p.at(0), p.at(1))), stroke: 1.3pt + c-ink)
  draw.line(..bell(764, 195, 28).map(p => P(p.at(0), p.at(1))), stroke: 1.3pt + c-ink)
  draw.line(P(655, 140), P(655, 340), stroke: (paint: c-ink, thickness: 1.0pt, dash: "dash-dotted"))
  draw.line(P(764, 145), P(764, 340), stroke: (paint: c-ink, thickness: 1.0pt, dash: "dash-dotted"))
  dot(655, 232)
  dot(655, 270)
  dot(764, 265)
  draw.content(P(580, 213), text(size: 10pt)[$p(theta'_U)$], anchor: "center")
  harrow(619, 647, 213, "right")
  draw.content(P(580, 248), text(size: 10pt)[$p(theta_U)$], anchor: "center")
  harrow(619, 647, 248, "right")
  draw.content(P(838, 262), text(size: 10pt)[$p(theta_P)$], anchor: "center")
  harrow(800, 744, 255, "left")
  draw.content(P(700, 20), text(size: 12pt)[已驾驭的不确定性], anchor: "center")
  draw.line(P(677, 35), P(648, 100), stroke: 0.9pt + c-ink)
  draw.content(P(676, 98), text(size: 11pt, rotate(-90deg, reflow: true)[可能的]), anchor: "center")
  draw.content(P(708, 130), text(size: 11pt, rotate(-90deg, reflow: true)[失效]), anchor: "center")
  draw.content(P(655, 392), text(size: 11pt)[$overline(theta)_U$], anchor: "center")
  draw.content(P(764, 392), text(size: 11pt)[$overline(theta)_P$], anchor: "center")
  draw.content(P(632, 438), text(size: 9.5pt)[(C) 使用], anchor: "center")
  draw.content(P(632, 466), text(size: 9.5pt)[阶段：], anchor: "center")
  draw.content(P(632, 494), text(size: 9.5pt)[应力], anchor: "center")
  draw.content(P(782, 438), text(size: 9.5pt)[(A) 设计 与], anchor: "center")
  draw.content(P(782, 466), text(size: 9.5pt)[(B) 生产阶段：], anchor: "center")
  draw.content(P(782, 494), text(size: 9.5pt)[强度], anchor: "center")
  draw.content(P(668, 525), text(size: 11pt)[(b)], anchor: "center")
  // 横轴标题“特性 θ”
  draw.content(P(898, 398), text(size: 10pt)[特性 $theta$], anchor: "center")
})
