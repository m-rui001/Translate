// 图 6.6 EIOPA 名单中 LEI 的名义金额分配到每个报告部门的百分比
// 原图 750×395：左侧饼图（NULL 61%、INVF 23%、OTHR 10%、Other 6%），
// 右侧将 Other 6% 进一步分解为 UCIT 3%、CDTI 1%、ORPI 1%、AIFD 1%、NFC 0%。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 750
#let H = 395
#let wcm = 13.0
#let u = wcm / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let ink = luma(30)
#let grayline = luma(110)

#let c-null = rgb("#2a3e9d")
#let c-invf = rgb("#fcb61a")
#let c-othr = rgb("#ec5021")
#let c-other = rgb("#c5dd9f")
#let c-ucit = rgb("#6bc108")
#let c-cdti = rgb("#4bacd7")
#let c-orpi = rgb("#077d17")
#let c-aifd = rgb("#753caf")
#let c-nfc = rgb("#969696")

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC", "Noto Serif SC"), size: 13pt, lang: "zh", region: "cn")

// 饼图：圆心与半径（px）
#let cx = 196.0
#let cy = 197.0
#let rad = 193.0

// 用圆弧采样点构造扇区路径（角度为数学角，逆时针为正，度）
#let wedge(a0, a1, col) = {
  let pts = (P(cx, cy),)
  let n = int(calc.max(8, calc.round((a1 - a0) / 3)))
  for i in range(n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    pts.push(P(cx + rad * calc.cos(a), cy - rad * calc.sin(a)))
  }
  draw.line(..pts, fill: col, stroke: none, close: true)
}

#canvas({
  draw.rect(P(0, H), P(W, 0), fill: white, stroke: none)

  // 饼图各扇区：INVF、OTHR、other、NULL（角度按原图边界量取）
  wedge(48.3, 129.6, c-invf)
  wedge(6.4, 48.3, c-othr)
  wedge(-13.3, 6.4, c-other)
  wedge(129.6, 346.7, c-null)

  // 连接到右侧分解柱的两条引导线
  draw.line(P(391, 177), P(503, 62), stroke: 0.8pt + grayline)
  draw.line(P(382, 231), P(503, 333), stroke: 0.8pt + grayline)

  // 右侧分解柱（Other 6%）
  let bx0 = 503
  let bx1 = 639
  let parts = (
    (62, 215, c-ucit), (216, 257, c-cdti), (258, 296, c-orpi),
    (297, 325, c-aifd), (326, 333, c-nfc),
  )
  for (yt, yb, col) in parts {
    draw.rect(P(bx0, yt), P(bx1, yb + 1), fill: col, stroke: none)
  }

  // 饼图内标签
  draw.content(P(200, 47), text(size: 13.5pt)[INVF 23%], anchor: "center")
  draw.content(P(324, 126), text(size: 13.5pt)[OTHR], anchor: "center")
  draw.content(P(324, 160), text(size: 13.5pt)[10%], anchor: "center")
  draw.content(P(422, 175), text(size: 13.5pt)[其他], anchor: "center")
  draw.content(P(422, 208), text(size: 13.5pt)[6%], anchor: "center")
  draw.content(P(103, 256), text(size: 13.5pt)[NULL 61%], anchor: "center")

  // 右侧部门标签
  let labs = (
    (143, "UCIT 3%"), (233, "CDTI 1%"), (274, "ORPI 1%"), (310, "AIFD 1%"), (333, "NFC 0%"),
  )
  for (yy, lab) in labs {
    draw.content(P(650, yy), text(size: 11.5pt)[#lab], anchor: "west")
  }
})
