// 图 2.8  对两个圆分别应用 enclose、embed 与 expose 函数的结果
#set page(width: 12cm, height: 3.21cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let PXW = 814
#let PXH = 218
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

// 棋盘格圆（红黑相间方格，裁剪在圆形内）
#let checker(cx, cy, r) = {
  let reg = { draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: none) }
  draw.clip(reg, {
    let s = r / 5.0
    for ix in range(-5, 6) {
      for iy in range(-5, 6) {
        if calc.rem(ix + iy, 2) == 0 {
          draw.rect(P(cx + ix * s, cy + iy * s), P(cx + (ix + 1) * s, cy + (iy + 1) * s),
            fill: rgb(215, 35, 35), stroke: none)
        }
      }
    }
  })
  draw.circle(P(cx, cy), radius: r * u, fill: none, stroke: (paint: black, thickness: 1.0pt))
}

#let plain(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: (paint: black, thickness: 1.0pt))
}

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  // Initial：两个分离的圆
  plain(105, 105, 52)
  checker(205, 105, 52)
  content(P(155, 195), text(size: fs(25))[Initial])

  // Enclose：把红色圆包入左侧白圆内部
  plain(370, 105, 74)
  checker(370, 112, 42)
  content(P(370, 195), text(size: fs(25))[Enclose])

  // Embed：红色圆嵌入并部分覆盖白圆
  plain(560, 100, 60)
  checker(600, 105, 44)
  content(P(580, 195), text(size: fs(25))[Embed])

  // Expose：红色圆较大，白圆被暴露/挖空一部分
  plain(690, 85, 42)
  checker(700, 118, 62)
  draw.circle(P(690, 85), radius: 42 * u, fill: white, stroke: (paint: black, thickness: 1.0pt))
  content(P(730, 195), text(size: fs(25))[Expose])
})
