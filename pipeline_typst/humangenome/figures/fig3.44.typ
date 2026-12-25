// =====================================================================
// 图 3.44 —— 木雕像照片：深褐色人形立像（大眼、长臂、肋骨刻线），
// 置于暖褐色渐变棚拍背景前；左侧白边中部有图版编号“A”。
// 原图：figures/fig3.44.png（344×386 px）
// 说明：照片以渐变色带与剪影矢量示意近似，保留编号“A”。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 344
#let H = 386
#let u = 9.0 / W
#set page(width: 9.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 棚拍背景（暖褐渐变，用同心色带近似） ----------
  draw.rect(P(120, 6), P(336, 382), fill: rgb("#9c8360"), stroke: none)
  for i in range(1, 12) {
    let t = i / 12
    draw.circle(P(220, 180), radius: ((1 - t * 0.82) * 150 * u), fill: rgb("#c4ad80").transparentize(t * 55%), stroke: none)
  }
  draw.rect(P(120, 300), P(336, 382), fill: rgb("#c9b088").transparentize(35%), stroke: none)
  draw.rect(P(120, 6), P(336, 82), fill: rgb("#8a7352").transparentize(30%), stroke: none)
  // 台面阴影
  draw.line(P(166, 366), P(260, 360), P(282, 372), P(188, 378), close: true, fill: rgb("#7a6548").transparentize(35%), stroke: none)

  // ---------- 木雕像（深褐色剪影 + 高光） ----------
  let WOOD = rgb("#3b2a1c")
  let HI = rgb("#7f5c3c")
  // 头部（长椭圆）
  draw.line(P(208, 44), P(224, 40), P(240, 52), P(244, 84), P(238, 110), P(224, 122), P(208, 118), P(200, 94), P(200, 64), close: true, fill: WOOD, stroke: 0.4pt + rgb("#1e150e"))
  // 头顶高光
  draw.line(P(212, 46), P(230, 50), P(236, 70), P(226, 66), P(214, 60), close: true, fill: HI, stroke: none)
  // 双眼（凸出白眼球与黑瞳）
  for cx in (214, 232) {
    draw.circle(P(cx, 74), radius: 5.5 * u, fill: rgb("#e6ddc8"), stroke: 0.6pt + rgb("#1e150e"))
    draw.circle(P(cx + 0.6, 75), radius: 2.4 * u, fill: rgb("#1a120c"), stroke: none)
    draw.circle(P(cx, 72), radius: 1.2 * u, fill: rgb("#f6f0e2"), stroke: none)
  }
  // 眉脊、鼻、嘴
  draw.line(P(206, 66), P(222, 64), P(240, 68), stroke: 2.2pt + rgb("#2a1c12"))
  draw.line(P(222, 74), P(220, 94), P(226, 96), P(228, 82), stroke: 1.5pt + rgb("#2a1c12"))
  draw.line(P(212, 104), P(226, 102), P(238, 106), stroke: 1.6pt + rgb("#2a1c12"))
  draw.line(P(214, 108), P(234, 110), stroke: 0.8pt + rgb("#1e150e"))
  // 两侧耳/垂饰
  draw.line(P(198, 70), P(192, 88), P(198, 102), stroke: 3.4pt + WOOD)
  draw.line(P(244, 72), P(250, 90), P(246, 104), stroke: 3.0pt + WOOD)
  // 颈
  draw.rect(P(214, 118), P(234, 150), fill: WOOD, stroke: none)
  // 躯干（肩窄、腹微凸）
  draw.line(P(202, 148), P(226, 144), P(248, 152), P(252, 196), P(244, 244), P(248, 286), P(236, 306), P(216, 306), P(202, 286), P(204, 240), P(196, 196), close: true, fill: WOOD, stroke: 0.4pt + rgb("#1e150e"))
  // 胸腹短刻线（肋骨/纹饰）
  for i in range(0, 7) {
    draw.line(P(210, 176 + i * 7), P(238, 173 + i * 7), stroke: 0.7pt + rgb("#8a6a48"))
  }
  // 胸腹高光
  draw.line(P(206, 160), P(216, 156), P(214, 200), P(204, 196), close: true, fill: HI.transparentize(30%), stroke: none)
  // 双臂（细长下垂，略外张）
  draw.line(P(202, 152), P(192, 196), P(184, 244), P(186, 280), stroke: 7pt + WOOD)
  draw.line(P(248, 154), P(258, 194), P(266, 240), P(264, 280), stroke: 7pt + WOOD)
  draw.line(P(192, 196), P(186, 240), stroke: 1.0pt + HI.transparentize(40%))
  draw.line(P(258, 196), P(264, 240), stroke: 1.0pt + HI.transparentize(50%))
  // 双腿
  draw.line(P(214, 300), P(212, 342), P(212, 360), stroke: 8pt + WOOD)
  draw.line(P(234, 300), P(238, 342), P(240, 360), stroke: 8pt + WOOD)
  draw.line(P(210, 310), P(208, 352), stroke: 1.2pt + HI.transparentize(40%))
  // 脚
  draw.line(P(204, 358), P(216, 358), P(218, 366), P(202, 366), close: true, fill: WOOD, stroke: none)
  draw.line(P(234, 360), P(246, 360), P(248, 368), P(232, 368), close: true, fill: WOOD, stroke: none)

  // ---------- 左侧图版编号 A ----------
  draw.content(P(8, 244), anchor: "west", text(font: "Times New Roman", size: 8.2pt, weight: "bold", fill: rgb("#111111"))[A])
})
