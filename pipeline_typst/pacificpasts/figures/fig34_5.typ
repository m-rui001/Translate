// 图 34.5　黑色玄武岩石锛三视图与横剖（原图 454×413，照片矢量示意近似）
// 语义：白底上三幅立视与左下一幅横剖，石面黑亮带黄褐色风化斑，右下比例尺。
#import "_kit_pp.typ": *

#fig(454, 413, wcm: 9.0, h => {
  let (rect, ellipse, pl, ln, txt, curve) = (h.rect, h.ellipse, h.pl, h.ln, h.txt, h.curve)
  rect(0, 0, 454, 413, fill: white)
  let blk = rgb("#2e3130")
  let blk-l = rgb("#4a4e4b")
  let tan = rgb("#9c8054")
  let tan-l = rgb("#b89a68")

  // 正视（左，梯形）
  let a = ((48, 28), (90, 22), (122, 40), (154, 300), (150, 316), (80, 312), (24, 290), (38, 150))
  curve(a, fill: blk, stroke: st(rgb("#151615"), 1pt), close: true)
  // 黄褐风化斑
  for (x, y, rx, ry) in ((74, 60, 20, 16), (104, 100, 18, 20), (78, 150, 22, 26), (120, 210, 20, 18), (66, 240, 20, 24), (108, 270, 24, 20)) {
    ellipse(x, y, rx, ry, fill: tan, stroke: st(rgb("#7e6742"), 0.5pt))
  }
  curve(((54, 40), (70, 46), (66, 110), (58, 150)), stroke: st(blk-l, 2pt))

  // 侧视（中，窄）
  curve(((210, 28), (226, 24), (238, 80), (238, 250), (230, 302), (220, 308), (206, 260), (202, 120)), fill: blk, stroke: st(rgb("#151615"), 1pt), close: true)
  ellipse(222, 96, 8, 26, fill: tan, stroke: none)
  ellipse(220, 190, 8, 34, fill: tan, stroke: none)
  ellipse(222, 260, 6, 18, fill: tan, stroke: none)

  // 背视（右）
  let c = ((330, 26), (392, 20), (418, 40), (420, 180), (404, 300), (366, 312), (324, 300), (308, 230), (314, 90))
  curve(c, fill: blk, stroke: st(rgb("#151615"), 1pt), close: true)
  for (x, y, rx, ry) in ((348, 52, 16, 16), (388, 72, 16, 18), (352, 120, 16, 24), (390, 160, 14, 20), (338, 180, 14, 24), (386, 236, 16, 20)) {
    ellipse(x, y, rx, ry, fill: tan, stroke: st(rgb("#7e6742"), 0.5pt))
  }
  curve(((346, 36), (408, 34)), stroke: st(blk-l, 2.5pt))

  // 左下横剖（扁透镜形）
  curve(((20, 370), (70, 348), (120, 342), (158, 352), (150, 374), (100, 386), (40, 382)), fill: rgb("#55594f"), stroke: st(rgb("#151615"), 1pt), close: true)
  curve(((28, 368), (80, 352), (140, 350)), stroke: st(rgb("#8d8f80"), 2pt))
  curve(((40, 380), (100, 382), (146, 370)), stroke: st(rgb("#242622"), 2.5pt))

  // 比例尺
  for i in range(0, 5) {
    rect(246 + i * 30, 370, 246 + (i + 1) * 30, 380,
         fill: if calc.rem(i, 2) == 0 { rgb("#141414") } else { white }, stroke: st(rgb("#141414"), 0.5pt))
  }
})
