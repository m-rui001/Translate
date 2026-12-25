// =====================================================================
// 图 9.17 —— 带有填充导管、中央圆盘与隔膜的腔体截面示意图
// 原图：pipeline_typst/understandingacoustics/figures/fig_9_17.png（600×586 px）
// 说明：灰色点纹表示实体（壳体/中央盘），白色为腔体 V、导管、填充管与端口 S/D。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 600
#let Hp = 586
#let Wc = 13
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#let ink = luma(20)
#let linecol = luma(70)
#let solid = rgb("#d9d9d9")

// 带双箭头的尺寸线
#let dim(p0, p1, al: 9) = {
  let a = al * u
  draw.line(p0, p1, stroke: 0.8pt + ink)
  let (x0, y0) = p0
  let (x1, y1) = p1
  let dx = x1 - x0
  let dy = y1 - y0
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L
  let uy = dy / L
  let px = -uy * a * 0.45
  let py = ux * a * 0.45
  draw.line(p0, (x0 + ux * a + px, y0 + uy * a + py), stroke: 0.8pt + ink)
  draw.line(p0, (x0 + ux * a - px, y0 + uy * a - py), stroke: 0.8pt + ink)
  draw.line(p1, (x1 - ux * a + px, y1 - uy * a + py), stroke: 0.8pt + ink)
  draw.line(p1, (x1 - ux * a - px, y1 - uy * a - py), stroke: 0.8pt + ink)
}

// 单箭头
#let arr(p0, p1, al: 12) = {
  let a = al * u
  draw.line(p0, p1, stroke: 0.8pt + ink)
  let (x0, y0) = p0
  let (x1, y1) = p1
  let dx = x1 - x0
  let dy = y1 - y0
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L
  let uy = dy / L
  let px = -uy * a * 0.4
  let py = ux * a * 0.4
  draw.line(p1, (x1 - ux * a + px, y1 - uy * a + py), stroke: 0.8pt + ink)
  draw.line(p1, (x1 - ux * a - px, y1 - uy * a - py), stroke: 0.8pt + ink)
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // ---------- 实体区域（壳体 + 中央圆盘）----------
  // 上壁
  draw.rect(P(8, 70), P(588, 160), fill: solid, stroke: 0.8pt + linecol)
  // 下壁
  draw.rect(P(8, 345), P(588, 425), fill: solid, stroke: 0.8pt + linecol)
  // 左壁（被端口 S 分为上下两段）
  draw.rect(P(8, 160), P(60, 200), fill: solid, stroke: 0.8pt + linecol)
  draw.rect(P(8, 300), P(60, 345), fill: solid, stroke: 0.8pt + linecol)
  // 右壁（被端口 D 分为上下两段）
  draw.rect(P(520, 160), P(588, 200), fill: solid, stroke: 0.8pt + linecol)
  draw.rect(P(520, 290), P(588, 345), fill: solid, stroke: 0.8pt + linecol)
  // 中央圆盘（竖直灰色带）
  draw.rect(P(280, 160), P(320, 195), fill: solid, stroke: 0.8pt + linecol)
  draw.rect(P(280, 235), P(320, 345), fill: solid, stroke: 0.8pt + linecol)

  // ---------- 点纹（仅实体区域）----------
  for ix in range(0, 59) {
    for iy in range(0, 42) {
      let x = 14 + ix * 10
      let y = 76 + iy * 8.2
      let in-solid = (
        (y >= 70 and y <= 160 and not (x >= 286 and x <= 310))
        or (y >= 345 and y <= 425)
        or (x >= 8 and x <= 60 and ((y >= 160 and y <= 200) or (y >= 300 and y <= 345)))
        or (x >= 520 and x <= 588 and ((y >= 160 and y <= 200) or (y >= 290 and y <= 345)))
        or (x >= 280 and x <= 320 and ((y >= 160 and y <= 195) or (y >= 235 and y <= 345)))
      )
      if in-solid {
        draw.circle(P(x, y), radius: 0.9 * u, fill: luma(95), stroke: none)
      }
    }
  }

  // ---------- 填充导管（顶部白色竖管，贯穿上壁至导管顶部）----------
  draw.rect(P(286, 0), P(310, 195), fill: white, stroke: 0.8pt + linecol)

  // ---------- 导通槽 / 导管（白色水平通道）----------
  draw.rect(P(210, 195), P(390, 235), fill: white, stroke: 0.8pt + linecol)
  // 腔体 V 白色区域边界的加强描边
  draw.rect(P(60, 160), P(520, 345), fill: none, stroke: 0.8pt + linecol)

  // 端口 S（左侧缺口）与 D（右侧缺口）边界
  draw.line(P(8, 200), P(60, 200), stroke: 0.8pt + linecol)
  draw.line(P(8, 300), P(60, 300), stroke: 0.8pt + linecol)
  draw.line(P(520, 200), P(588, 200), stroke: 0.8pt + linecol)
  draw.line(P(520, 290), P(588, 290), stroke: 0.8pt + linecol)

  // ---------- 文字标注 ----------
  draw.content(P(300, 24), text(size: 13pt)[填充导管], anchor: "center")
  draw.content(P(300, 216), text(size: 11pt)[导管], anchor: "center")
  draw.content(P(108, 272), text(size: 12pt, style: "italic")[V], anchor: "center")
  draw.content(P(32, 252), text(size: 13pt, style: "italic")[S], anchor: "center")
  draw.content(P(554, 246), text(size: 13pt, style: "italic")[D], anchor: "center")
  draw.content(P(132, 212), text(size: 12pt, style: "italic")[A], anchor: "center")

  // A 的双箭头指向左壁与中央圆盘
  arr(P(112, 204), P(72, 185))
  arr(P(152, 204), P(276, 185))

  // 2r_d 竖直尺寸
  dim(P(410, 195), P(410, 235))
  draw.content(P(422, 200), text(size: 12pt)[$2r_d$], anchor: "west")
  // L_d 水平尺寸
  dim(P(210, 264), P(390, 264))
  draw.content(P(300, 268), text(size: 12pt)[$L_d$], anchor: "north")

  // 底部三处指示箭头与文字
  draw.content(P(70, 455), text(size: 12pt)[振膜], anchor: "center")
  draw.content(P(300, 455), text(size: 12pt)[中央圆盘], anchor: "center")
  draw.content(P(500, 455), text(size: 12pt)[外壳], anchor: "center")
  arr(P(90, 440), P(56, 322), al: 12)
  arr(P(300, 440), P(300, 424), al: 12)
  arr(P(500, 440), P(500, 424), al: 12)
})
