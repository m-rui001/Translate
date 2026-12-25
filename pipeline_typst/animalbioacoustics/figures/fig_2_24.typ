// 图 2.24 声级校准器（SC-941）外观（矢量产品示意近似）
#set page(width: 11cm, height: 7.2cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 561
#let H = 367
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(35)

// 倾斜的金色/银色圆柱体：用带圆端的多边形近似
#let body(offx, offy, fill, stroke) = {
  // 主体轮廓（右端圆、左端斜切）
  draw.line(..(P(35 + offx, 145 + offy), P(470 + offx, 58 + offy), P(520 + offx, 75 + offy), P(535 + offx, 130 + offy), P(530 + offx, 190 + offy), P(505 + offx, 222 + offy), P(40 + offx, 315 + offy), P(20 + offx, 290 + offy), P(15 + offx, 230 + offy), P(20 + offx, 175 + offy)), close: true, fill: fill, stroke: stroke)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 阴影
  let sh = range(24).map(i => {
    let a = i * 15deg
    P(280 + calc.cos(a) * 230, 330 + calc.sin(a) * 18)
  })
  draw.line(..sh, close: true, fill: luma(228), stroke: none)

  // 左端黑色端盖
  body(0, 0, luma(35), luma(20))
  // 中间金色声耦合腔
  body(150, -27, rgb("#d8a83a"), rgb("#a87c1e"))
  // 右侧银色机身
  body(285, -52, rgb("#c9c9c9"), rgb("#8c8c8c"))
  // 右端黑色端盖
  draw.line(..(P(430, 42), P(500, 28), P(528, 56), P(532, 118), P(506, 140), P(440, 152)), close: true, fill: luma(30), stroke: luma(20))
  // 左端面圆孔
  let ell(cx, cy, rx, ry, fill: white, stroke: 1pt + ink) = {
    let pts = range(28).map(i => {
      let a = i * 12.857deg
      P(cx + calc.cos(a) * rx, cy + calc.sin(a) * ry)
    })
    draw.line(..pts, close: true, fill: fill, stroke: stroke)
  }
  ell(48, 232, 18, 64)
  ell(48, 232, 7, 26, fill: luma(40), stroke: luma(40))
  // 面板文字区（黑色牌子）
  draw.line(..(P(205, 122), P(330, 96), P(342, 155), P(212, 184)), close: true, fill: luma(28), stroke: luma(20))
  draw.content(P(266, 132), anchor: "center", text(size: 4.8pt, fill: white)[电池测试])
  draw.content(P(266, 145), anchor: "center", text(size: 4.2pt, fill: white)[SC-941])
  draw.content(P(266, 158), anchor: "center", text(size: 4.2pt, fill: white)[声级校准器])
  draw.content(P(286, 116), anchor: "center", text(size: 4.2pt, fill: white)[1KHz 94dB])
  // 电池仓小窗
  draw.line(..(P(252, 140), P(280, 134), P(283, 150), P(255, 156)), close: true, fill: luma(170), stroke: luma(120))
  // 高光
  draw.line(P(190, 190), P(450, 136), stroke: 1.2pt + luma(245))
})
