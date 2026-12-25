// =====================================================================
// 图 2.6 —— L 参数为 2–7 时大气损失锥半宽随磁纬的变化（CeTZ 重绘）
// 原图：pipeline_typst/radiationbelts/figures/fig2_6.png（974×843 px）
// 纵轴：损失锥宽度（度）0–90；横轴：磁纬 λ（度）0–70；
// 六条曲线对应 L=2,3,4,5,6,7（由青绿到紫）。
// 曲线形态按原图逐点量取：λ→λ_max 时损失锥半宽趋于 90°。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 974
#let H = 843
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)

#canvas({
  bg(W, H, u)

  let x0 = 72
  let x1 = 935
  let y0 = 34
  let y1 = 628
  let X(lam) = x0 + lam / 70 * (x1 - x0)
  let Y(deg) = y1 - deg / 90 * (y1 - y0)

  // 坐标框与刻度
  draw.rect(P(x0, y0, u), P(x1, y1, u), fill: none, stroke: (paint: ink, thickness: lw(1.2, u)))
  for k in range(0, 8) {
    let xx = X(k * 10)
    draw.line(P(xx, y1, u), P(xx, y1 - 9, u), stroke: (paint: ink, thickness: lw(1.0, u)))
    draw.line(P(xx, y0, u), P(xx, y0 + 9, u), stroke: (paint: ink, thickness: lw(1.0, u)))
    draw.content(P(xx, y1 + 26, u), anchor: "center", text(font: pfont, size: 11pt)[#(k * 10)])
  }
  for k in range(0, 10) {
    let yy = Y(k * 10)
    draw.line(P(x0, yy, u), P(x0 + 9, yy, u), stroke: (paint: ink, thickness: lw(1.0, u)))
    draw.line(P(x1, yy, u), P(x1 - 9, yy, u), stroke: (paint: ink, thickness: lw(1.0, u)))
    draw.content(P(x0 - 12, yy, u), anchor: "east", text(font: pfont, size: 11pt)[#(k * 10)])
  }
  draw.content(P((x0 + x1) / 2, y1 + 68, u), anchor: "center", text(font: pfont, size: 13pt)[λ \[°\]])
  rtxt(18, (y0 + y1) / 2, u, text(font: pfont, size: 13pt)[损失锥宽度 \[°\]])

  // ---------- 六条损失锥曲线（偶极场解析式） ----------
  // 对磁力线 L：λ_max 满足 cos²λ_max = 1/L；局地损失锥半宽满足
  //   sin²α_lc(λ) = B(λ)/B(λ_max)，  B(λ) ∝ cos⁶λ / sqrt(1+3 sin²λ)
  let bfield(lam) = {
    let c = calc.cos(lam)
    let s = calc.sin(lam)
    c * c * c * c * c * c / calc.sqrt(1 + 3 * s * s)
  }
  let data = (
    (2, rgb("#2aa7a0")), (3, rgb("#3897c7")), (4, rgb("#3f7fc4")),
    (5, rgb("#4a63bd")), (6, rgb("#5a4bb5")), (7, rgb("#7a3fa6")),
  )
  for (L, col) in data {
    let lm = calc.acos(1 / calc.sqrt(L))
    let bm = bfield(lm)
    let ps = ()
    for k in range(0, 61) {
      let lam = lm * k / 60
      let ratio = calc.min(1, bm / bfield(lam))
      let alpha = calc.asin(calc.sqrt(ratio)) / 1deg
      ps.push((X(lam / 1deg), Y(alpha)))
    }
    curve(ps, u, color: col, w: lw(1.9, u), seg: 6)
    // 左上角图例：与原图一致，彩色 L=2..7
    draw.content(P(130, 36 + (L - 2) * 46, u), anchor: "center", text(font: pfont, size: 18pt, fill: col)[L=#L])
  }
})
