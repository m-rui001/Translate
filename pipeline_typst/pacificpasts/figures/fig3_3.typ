// 图 3.3　石锛 7721 及 IFRAO 比例尺（原图 948×632，照片矢量示意近似）
// 语义：白底上横向石锛（深灰褐色，一端刃面斜削），右上编号 7721，下方 IFRAO 10 cm 彩色比例尺。
#import "_kit_pp.typ": *

#fig(948, 632, wcm: 14.0, h => {
  let (rect, ellipse, circle, pl, ln, txt, curve) = (h.rect, h.ellipse, h.circle, h.pl, h.ln, h.txt, h.curve)
  rect(0, 0, 948, 632, fill: white)
  let stone = rgb("#6d6656")
  let stone-d = rgb("#4c463a")
  let stone-l = rgb("#928a76")

  // 投影
  ellipse(480, 388, 386, 26, fill: rgb("#e7e7e4"))
  // 石锛主体（长条形，左端平齊，右端斜刃）
  let body = (
    (84, 206), (120, 196), (250, 206), (400, 202), (540, 194), (660, 184), (770, 178), (850, 190),
    (906, 232), (930, 320), (924, 360), (840, 372), (720, 372), (598, 378), (470, 388), (360, 398),
    (250, 398), (180, 376), (108, 358), (72, 324), (60, 276),
  )
  curve(body, fill: stone, stroke: st(stone-d, 1.2pt), close: true)
  // 刃面（右端较浅的斜削面）
  pl(((760, 182), (850, 190), (906, 232), (930, 320), (924, 360), (836, 372), (780, 300), (746, 220)),
     fill: rgb("#857c68"), stroke: st(stone-d, 0.8pt), close: true)
  // 上缘高光
  curve(((90, 210), (280, 210), (520, 200), (740, 184), (880, 204)), stroke: st(stone-l, 4pt))
  // 表面片疤与凹坑
  for (x, y, rx, ry) in ((180, 300, 36, 20), (300, 260, 30, 22), (420, 330, 40, 20), (520, 250, 36, 22),
                         (660, 320, 34, 24), (760, 240, 30, 20), (220, 350, 30, 14)) {
    ellipse(x, y, rx, ry, fill: rgb("#7d7664"), stroke: st(stone-d, 0.5pt))
  }
  for (x, y, rx, ry) in ((330, 232, 10, 6), (600, 224, 12, 8), (810, 262, 8, 6)) {
    ellipse(x, y, rx, ry, fill: rgb("#464034"), stroke: none)
  }
  // 下缘暗影
  curve(((80, 330), (220, 388), (420, 392), (640, 378), (850, 368)), stroke: st(rgb("#3d382e"), 3pt))

  // 右上编号
  txt(918, 46, [7721], size: 17pt, fill: rgb("#111111"), anchor: "east", font: "Arial")

  // IFRAO 比例尺
  rect(360, 432, 770, 562, fill: white, stroke: st(rgb("#cccccc"), 0.5pt))
  for i in range(0, 10) {
    rect(404 + i * 35, 438, 404 + (i + 1) * 35, 472,
         fill: if calc.rem(i, 2) == 0 { rgb("#111111") } else { white }, stroke: st(rgb("#111111"), 0.4pt))
  }
  txt(364, 484, [IFRAO], size: 9pt, fill: rgb("#111111"), anchor: "west", weight: "bold", font: "Arial")
  txt(556, 484, [10 cm], size: 9pt, fill: rgb("#111111"), anchor: "west", font: "Arial")
  txt(366, 512, [Herschel 2003], size: 5pt, fill: rgb("#333333"), anchor: "west", font: "Arial")
  let cols = (rgb("#1d4f9c"), rgb("#1e8f3e"), rgb("#f2e21c"), rgb("#d62820"), rgb("#6b5a3a"), rgb("#888888"), rgb("#111111"))
  for i in range(0, 7) {
    rect(404 + i * 52, 504, 404 + (i + 1) * 52, 552, fill: cols.at(i), stroke: st(rgb("#333333"), 0.4pt))
  }
  for i in range(0, 7) {
    rect(366 + i * 2, 514 + i * 4, 400, 518 + i * 4, fill: cols.at(calc.rem(i, 4)), stroke: none)
  }
})
