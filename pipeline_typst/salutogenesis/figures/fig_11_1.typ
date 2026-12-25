// =====================================================================
// 图 11.1 —— 连贯感（SOC）及其三个维度（CeTZ 手工重绘）
// 原图：pipeline_typst/salutogenesis/figures/fig_11_1.png（1000×225 px）
//
// 上方灰底横框为 “SENSE OF COHERENCE (SOC)”，下方三个灰底框分别为
// Comprehensibility / Manageability / Meaningfulness，框间以蓝色双向箭头相连。
// 这与 Antonovsky 关于 SOC 三成分的表述一致。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.0
#let pw = 1000
#let ph = 225
#let u = W / pw
#set page(width: W * 1cm, height: ph * u * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-fill = rgb("#D8DAD9")
#let c-edge = rgb("#111111")
#let c-ink = rgb("#111111")
#let box-stroke = stroke(paint: c-edge, thickness: 1.2pt)

// 灰底矩形框
#let box(x0, y0, x1, y1) = draw.rect(P(x0, y0), P(x1, y1), fill: c-fill, stroke: box-stroke)

// 蓝色双向箭头：两端三角 + 中间圆角细杆
#let dbl-arrow(x0, x1, y) = {
  let h = 11      // 箭头半高
  let hl = 18     // 箭头长度
  let sw = 6      // 杆粗
  let fillc = rgb("#B8C9EC")
  let edge = rgb("#3F6DB5")
  let st = stroke(paint: edge, thickness: 1.2pt)
  // 左三角
  draw.line(P(x0, y), P(x0 + hl, y - h), P(x0 + hl, y + h), close: true, fill: fillc, stroke: st)
  // 右三角
  draw.line(P(x1, y), P(x1 - hl, y - h), P(x1 - hl, y + h), close: true, fill: fillc, stroke: st)
  // 中间杆（上下两条线 + 两端竖线封口）
  draw.line(P(x0 + hl, y - sw / 2), P(x1 - hl, y - sw / 2), stroke: st)
  draw.line(P(x0 + hl, y + sw / 2), P(x1 - hl, y + sw / 2), stroke: st)
}

#canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)

  // 顶部主框
  box(4, 3, 996, 59)
  draw.content(
    P(500, 31),
    text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 14pt, fill: c-ink)[连贯感（SOC）],
    anchor: "center",
  )

  // 底部三个维度框
  box(4, 167, 294, 220)
  box(387, 167, 639, 220)
  box(730, 167, 996, 220)
  let sub(body) = text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 11.5pt, fill: c-ink, body)
  draw.content(P(149, 193.5), sub[可理解性], anchor: "center")
  draw.content(P(513, 193.5), sub[可管理性], anchor: "center")
  draw.content(P(863, 193.5), sub[意义], anchor: "center")

  // 两个双向箭头
  dbl-arrow(305, 378, 194)
  dbl-arrow(648, 722, 194)
})
