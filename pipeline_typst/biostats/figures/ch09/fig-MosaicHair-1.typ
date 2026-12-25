#import "../_vec_common.typ": *
// 头发颜色 × 眼睛颜色 列联表马赛克图（标准化残差着色）
#fig(800, 800, 11.5 / 800, P => {
  let top = 70
  let bot = 690
  let red = rgb("#f08080")
  let blue = rgb("#6a6aff")
  // 列：Black, Brown, Red, Blond；列宽按边缘频数
  let cols = (("Black", 65, 155), ("Brown", 170, 375), ("Red", 380, 415), ("Blond", 420, 690))
  for (s, xa, xb) in cols {
    t(P, (xa + xb) / 2, 50, s, size: 9pt, anchor: "center")
  }
  // 行：Brown（占大部）、Blue、Hazel、Green
  // Black 列：Brown 蓝（长），Blue 红（短）
  draw.rect(P(65, top), P(155, 380), fill: blue, stroke: (paint: black, thickness: 1pt))
  draw.rect(P(65, 380), P(155, 510), fill: red, stroke: (paint: black, thickness: 1pt))
  // Brown 列：Brown 白，Blue 红（很大）
  draw.rect(P(170, top), P(375, 300), fill: white, stroke: (paint: black, thickness: 1pt))
  draw.rect(P(170, 300), P(375, 470), fill: red, stroke: (paint: black, thickness: 1pt))
  // Red 列：Brown 白，Blue 白
  draw.rect(P(380, top), P(415, 430), fill: white, stroke: (paint: black, thickness: 1pt))
  draw.rect(P(380, 430), P(415, 520), fill: white, stroke: (paint: black, thickness: 1pt))
  // Blond 列：Brown 蓝（最大块），Blue 红
  draw.rect(P(420, top), P(690, 360), fill: blue, stroke: (paint: black, thickness: 1pt))
  draw.rect(P(420, 360), P(690, 400), fill: red, stroke: (paint: black, thickness: 1pt))
  // 底部 Hazel / Green 两行（虚线框小格）
  let dashst = (paint: black, thickness: 0.9pt, dash: "dashed")
  draw.rect(P(65, 515), P(155, 600), fill: none, stroke: dashst)
  draw.rect(P(170, 520), P(375, 690), fill: white, stroke: dashst)
  draw.rect(P(380, 525), P(415, 690), fill: white, stroke: dashst)
  draw.rect(P(420, 405), P(690, 500), fill: rgb("#f4a0a0"), stroke: dashst)
  draw.rect(P(420, 505), P(690, 690), fill: white, stroke: dashst)
  // 行标签
  for (y, s) in ((310, [Brown]), (430, [Blue]), (560, [Hazel]), (625, [Green])) {
    t(P, 55, y, s, size: 9pt, anchor: "end")
  }
  t(P, 345, 730, [Hair], size: 10pt, anchor: "center")
  t(P, 22, 380, [Eye], size: 10pt, anchor: "center", rot: -90deg)
  // 图例：颜色块 + 残差标签
  let leg(y, c, s, dash: none) = {
    let st = if dash == none { (paint: black, thickness: 1pt) } else { (paint: black, thickness: 0.8pt, dash: "dashed") }
    draw.rect(P(715, y), P(760, y + 55), fill: c, stroke: st)
    t(P, 765, y + 20, s, size: 8pt)
  }
  leg(130, blue, [>4])
  leg(190, rgb("#9a9af0"), [2:4])
  leg(250, white, [0:2])
  leg(310, white, [-2:0], dash: "dashed")
  leg(370, red, [-4:-2])
  leg(430, rgb("#ee2020"), [< -4])
  t(P, 725, 470, [Standardized 残差s], size: 8pt, anchor: "center", rot: -90deg)
})
