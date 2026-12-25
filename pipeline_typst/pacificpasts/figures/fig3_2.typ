// 图 3.2　石锛 4506 及 IFRAO 比例尺（原图 948×631，照片矢量示意近似）
// 语义：白底上横向石锛（灰褐色，表面白色风化斑），右上编号 4506，下方 IFRAO 10 cm 彩色比例尺。
#import "_kit_pp.typ": *

#fig(948, 631, wcm: 14.0, h => {
  let (rect, ellipse, circle, pl, ln, txt, curve) = (h.rect, h.ellipse, h.circle, h.pl, h.ln, h.txt, h.curve)
  rect(0, 0, 948, 631, fill: white)
  let stone = rgb("#7a7160")
  let stone-d = rgb("#5a5244")
  let stone-l = rgb("#a09580")
  let chalk = rgb("#e9e6dc")

  // 投影
  ellipse(480, 386, 380, 28, fill: rgb("#e6e6e3"))
  // 石锛主体（长梯形，左圆钝右刃口）
  let body = (
    (84, 168), (150, 128), (260, 118), (420, 108), (590, 96), (720, 92), (842, 104), (906, 124),
    (924, 186), (918, 260), (836, 316), (720, 336), (598, 352), (470, 360), (320, 352),
    (180, 344), (96, 322), (70, 260),
  )
  curve(body, fill: stone, stroke: st(stone-d, 1.2pt), close: true)
  // 上缘受光面
  curve(((120, 156), (300, 120), (560, 104), (800, 110), (900, 140)), stroke: st(stone-l, 4pt))
  // 白色风化斑
  for (x, y, rx, ry) in ((190, 300, 42, 24), (300, 240, 40, 36), (420, 200, 50, 44), (500, 270, 34, 24),
                         (640, 150, 46, 26), (760, 160, 54, 34), (850, 150, 34, 26), (300, 160, 26, 18)) {
    ellipse(x, y, rx, ry, fill: chalk, stroke: none)
  }
  // 深色斑
  for (x, y, rx, ry) in ((160, 260, 16, 12), (560, 210, 20, 12), (700, 240, 18, 10)) {
    ellipse(x, y, rx, ry, fill: rgb("#3f3a31"), stroke: none)
  }
  // 下缘暗影
  curve(((100, 326), (240, 350), (440, 362), (640, 352), (820, 320)), stroke: st(rgb("#4a4337"), 3pt))

  // 右上编号
  txt(902, 46, [4506], size: 17pt, fill: rgb("#111111"), anchor: "east", font: "Arial")
  txt(922, 46, [4506], size: 17pt, fill: rgb("#111111"), anchor: "east", font: "Arial")

  // IFRAO 比例尺（底板）
  rect(244, 444, 588, 548, fill: white, stroke: st(rgb("#cccccc"), 0.5pt))
  // 上排黑白 10cm 块
  for i in range(0, 10) {
    rect(286 + i * 28.8, 450, 286 + (i + 1) * 28.8, 478,
         fill: if calc.rem(i, 2) == 0 { rgb("#111111") } else { white }, stroke: st(rgb("#111111"), 0.4pt))
  }
  // 左侧 IFRAO 文字与 10 cm
  txt(248, 498, [IFRAO], size: 8pt, fill: rgb("#111111"), anchor: "west", weight: "bold", font: "Arial")
  txt(404, 498, [10 cm], size: 8pt, fill: rgb("#111111"), anchor: "west", font: "Arial")
  txt(250, 524, [Herschel 2003], size: 4.5pt, fill: rgb("#333333"), anchor: "west", font: "Arial")
  // 下排彩色块
  let cols = (rgb("#1d4f9c"), rgb("#1e8f3e"), rgb("#f2e21c"), rgb("#d62820"), rgb("#6b5a3a"), rgb("#888888"), rgb("#111111"))
  for i in range(0, 7) {
    rect(286 + i * 42.5, 500, 286 + (i + 1) * 42.5, 540, fill: cols.at(i), stroke: st(rgb("#333333"), 0.4pt))
  }
  // 左侧阶梯小色条
  for i in range(0, 7) {
    rect(248 + i * 2, 510 + i * 4, 282, 514 + i * 4, fill: cols.at(calc.rem(i, 4)), stroke: none)
  }
})
