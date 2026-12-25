// =====================================================================
// 图 8.8 —— 管段微元两端体积速度 Û 与声压 p̂、p̂−Δp̂（长度 Δx）
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_8.png（717×286 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 717
#let Hp = 286
#let Wc = 13
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")

#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 圆柱管段（左端椭圆 + 右端半椭圆 + 上下母线）
  let xl = 230
  let xr = 560
  let yt = 16
  let yb = 200
  // 左端椭圆
  draw.circle(P((xl + 240) / 2, (yt + yb) / 2), radius: 0, stroke: none)
  // 用采样椭圆近似左端
  let cx = xl
  let cy = (yt + yb) / 2
  let rx = 48
  let ry = (yb - yt) / 2
  for i in range(0, 60) {
    let a = 2 * calc.pi * i / 60
    let b = 2 * calc.pi * (i + 1) / 60
    draw.line(
      P(cx + rx * calc.cos(a), cy - ry * calc.sin(a)),
      P(cx + rx * calc.cos(b), cy - ry * calc.sin(b)),
      stroke: 1.3pt + ink,
    )
  }
  // 上下母线
  draw.line(P(xl, yt), P(xr - 48, yt), stroke: 1.3pt + ink)
  draw.line(P(xl, yb), P(xr - 48, yb), stroke: 1.3pt + ink)
  // 右端弧（仅画右半椭圆）
  for i in range(0, 30) {
    let a = -calc.pi / 2 + calc.pi * i / 30
    let b = -calc.pi / 2 + calc.pi * (i + 1) / 30
    draw.line(
      P(xr - 48 + rx * calc.cos(a), cy - ry * calc.sin(a)),
      P(xr - 48 + rx * calc.cos(b), cy - ry * calc.sin(b)),
      stroke: 1.3pt + ink,
    )
  }

  // 左侧箭头 Û
  draw.line(P(8, cy), P(30, cy), stroke: 1.3pt + ink)
  draw.content(P(72, cy), text(size: 14pt)[$hat(U)$], anchor: "center")
  draw.line(P(112, cy), P(190, cy), stroke: 1.3pt + ink)
  draw.line(P(190, cy), P(174, cy - 8), stroke: 1.3pt + ink)
  draw.line(P(190, cy), P(174, cy + 8), stroke: 1.3pt + ink)

  // 右侧箭头 Û
  draw.line(P(570, cy), P(600, cy), stroke: 1.3pt + ink)
  draw.content(P(646, cy), text(size: 14pt)[$hat(U)$], anchor: "center")
  draw.line(P(682, cy), P(712, cy), stroke: 1.3pt + ink)
  draw.line(P(712, cy), P(696, cy - 8), stroke: 1.3pt + ink)
  draw.line(P(712, cy), P(696, cy + 8), stroke: 1.3pt + ink)

  // 底部 Δx 尺寸
  let yl = 244
  draw.line(P(xl, yb + 8), P(xl, yl + 14), stroke: 0.8pt + ink)
  draw.line(P(xr, yb + 8), P(xr, yl + 14), stroke: 0.8pt + ink)
  draw.line(P(xl, yl), P(346, yl), stroke: 0.8pt + ink)
  draw.line(P(382, yl), P(xr, yl), stroke: 0.8pt + ink)
  draw.line(P(xl, yl), P(xl + 16, yl - 8), stroke: 0.8pt + ink)
  draw.line(P(xl, yl), P(xl + 16, yl + 8), stroke: 0.8pt + ink)
  draw.line(P(xr, yl), P(xr - 16, yl - 8), stroke: 0.8pt + ink)
  draw.line(P(xr, yl), P(xr - 16, yl + 8), stroke: 0.8pt + ink)
  draw.content(P((xl + xr) / 2, yl), text(size: 13pt)[$Delta x$], anchor: "center")

  // 底部两端声压标注
  draw.content(P(xl, 276), text(size: 13pt)[$hat(p)$], anchor: "center")
  draw.content(P(xr, 276), text(size: 13pt)[$hat(p) - Delta hat(p)$], anchor: "center")
})
