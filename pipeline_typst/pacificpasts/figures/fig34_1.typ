// 图 34.1　石制砍砸/刮削器三视图与比例尺（原图 948×742，照片矢量示意近似）
// 语义：白底上一件打制石器的正面、侧面、背面，左下为顶视剖面，右下黑白比例尺；
//       正面贴有白色标签「B3/13 MAH-6 / MARIA/10 / 740」。
#import "_kit_pp.typ": *

#fig(948, 742, wcm: 14.0, h => {
  let (rect, ellipse, pl, ln, txt, curve) = (h.rect, h.ellipse, h.pl, h.ln, h.txt, h.curve)
  rect(0, 0, 948, 742, fill: white)
  let st1 = rgb("#8d7f62")
  let st2 = rgb("#a99873")
  let st3 = rgb("#74684f")
  let std = rgb("#5d523d")

  // 正面（左，椭圆形石片）
  let face = (
    (86, 64), (196, 26), (254, 44), (284, 140), (270, 240), (330, 330),
    (362, 430), (352, 520), (300, 590), (228, 622), (150, 606), (92, 540),
    (62, 430), (72, 300), (102, 200), (100, 120),
  )
  curve(face, fill: st2, stroke: st(std, 1.2pt), close: true)
  // 正面左半偏红褐
  curve(((88, 180), (130, 100), (206, 86), (236, 180), (238, 330), (286, 440), (270, 560), (190, 596), (120, 540), (78, 420), (74, 280)),
        fill: rgb("#a9825c"), stroke: none, close: true)
  // 表面片疤
  for (x, y, r) in ((150, 180, 34), (200, 300, 42), (260, 430, 36), (200, 480, 30)) {
    ellipse(x, y, r, r * 1.2, fill: none, stroke: st(rgb("#8c7352"), 0.6pt))
  }
  // 白色标签（竖排，旋转 90°）
  pl(((160, 196), (188, 194), (190, 352), (162, 354)), fill: rgb("#f3f1ea"), stroke: st(rgb("#c9c5b8"), 0.5pt), close: true)
  txt(176, 276, rotate(-90deg, reflow: true, [
    #text(size: 8pt, fill: rgb("#222222"), font: "Courier New")[B3/13 MAH-6]
  ]), size: 8pt)
  txt(196, 276, rotate(-90deg, reflow: true, [
    #text(size: 7.5pt, fill: rgb("#222222"), font: "Courier New")[MARIA/10]
  ]), size: 7.5pt)
  txt(214, 276, rotate(-90deg, reflow: true, [
    #text(size: 7.5pt, fill: rgb("#222222"), font: "Courier New")[740]
  ]), size: 7.5pt)

  // 侧面（中，窄长条）
  curve(((430, 28), (458, 22), (486, 80), (500, 200), (508, 360), (496, 520), (462, 620), (434, 540), (446, 380), (438, 240), (428, 110)),
        fill: st2, stroke: st(std, 1pt), close: true)
  curve(((450, 80), (470, 200), (476, 380), (462, 540)), stroke: st(std, 0.8pt))

  // 背面（右，较宽）
  let back = (
    (640, 44), (730, 30), (792, 64), (822, 160), (812, 260), (852, 350),
    (872, 450), (842, 540), (760, 588), (680, 592), (616, 540), (592, 440),
    (604, 330), (628, 240), (612, 150), (618, 84),
  )
  curve(back, fill: st1, stroke: st(std, 1.2pt), close: true)
  for (x, y, r) in ((690, 150, 40), (760, 260, 44), (790, 430, 42), (700, 470, 36)) {
    ellipse(x, y, r, r * 1.15, fill: none, stroke: st(rgb("#6a5f48"), 0.6pt))
  }

  // 左下顶视剖面（细长片）
  curve(((60, 632), (110, 610), (250, 620), (360, 650), (368, 680), (320, 700), (200, 690), (80, 668)), fill: st3, stroke: st(std, 1pt), close: true)

  // 右下比例尺（黑白相间 5 段）
  let x0 = 524
  let y0 = 666
  for i in range(0, 5) {
    rect(x0 + i * 48, y0, x0 + (i + 1) * 48, y0 + 18, fill: if calc.rem(i, 2) == 0 { rgb("#111111") } else { white }, stroke: st(rgb("#111111"), 0.6pt))
  }
})
