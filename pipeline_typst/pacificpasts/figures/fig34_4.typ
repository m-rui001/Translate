// 图 34.4　红色燧石石器两视图（原图 454×318，照片矢量示意近似）
// 语义：白底上左右两件（正背）红褐色打制石器，左件墨书「5890」，底部比例尺。
#import "_kit_pp.typ": *

#fig(454, 318, wcm: 9.0, h => {
  let (rect, ellipse, pl, ln, txt, curve) = (h.rect, h.ellipse, h.pl, h.ln, h.txt, h.curve)
  rect(0, 0, 454, 318, fill: white)
  let red = rgb("#9d6a55")
  let red-l = rgb("#b58469")
  let red-d = rgb("#7a4d3a")
  let edge = rgb("#5e3a2c")

  // 左件（正面）
  let a = ((38, 96), (56, 52), (96, 26), (140, 28), (166, 66), (182, 120), (204, 142),
           (204, 172), (192, 210), (176, 248), (140, 274), (96, 276), (62, 250), (42, 208), (24, 176), (30, 128))
  curve(a, fill: red, stroke: st(edge, 1pt), close: true)
  for (x, y, rx, ry) in ((80, 100, 26, 40), (132, 150, 30, 46), (92, 210, 28, 34)) {
    ellipse(x, y, rx, ry, fill: red-l, stroke: st(red-d, 0.6pt))
  }
  curve(((44, 180), (70, 220), (104, 232), (88, 196), (58, 170)), fill: none, stroke: st(red-d, 0.7pt), close: true)
  // 墨书 5890（竖向）
  txt(104, 158, rotate(-90deg, reflow: true, text(size: 8pt, fill: rgb("#1c1c1c"), font: "Courier New")[5890]), size: 8pt)

  // 右件（背面）
  let b = ((274, 74), (300, 40), (336, 30), (360, 48), (382, 92), (402, 118), (420, 142),
           (424, 176), (410, 220), (388, 256), (348, 278), (306, 270), (278, 242), (262, 200), (248, 164), (260, 118))
  curve(b, fill: red, stroke: st(edge, 1pt), close: true)
  for (x, y, rx, ry) in ((320, 110, 30, 36), (370, 172, 30, 40), (320, 214, 32, 34)) {
    ellipse(x, y, rx, ry, fill: red-l, stroke: st(red-d, 0.6pt))
  }
  curve(((276, 130), (320, 152), (360, 136), (392, 160)), stroke: st(red-d, 0.7pt))
  curve(((290, 190), (330, 214), (360, 240)), stroke: st(red-d, 0.7pt))

  // 底部比例尺（黑白 5 段）
  for i in range(0, 5) {
    rect(164 + i * 32, 292, 164 + (i + 1) * 32, 304,
         fill: if calc.rem(i, 2) == 0 { rgb("#151515") } else { white }, stroke: st(rgb("#151515"), 0.5pt))
  }
})
