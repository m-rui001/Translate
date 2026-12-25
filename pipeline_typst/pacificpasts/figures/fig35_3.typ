// 图 35.3　龟形骨环与龟形小饰件（原图 844×641，照片矢量示意近似）
// 语义：白底上一件大号龟形骨环（四足与头尾外伸，中央大圆孔），右侧一枚同形小饰件。
#import "_kit_pp.typ": *

#fig(844, 641, wcm: 13.0, h => {
  let (rect, ellipse, circle, pl, ln, curve) = (h.rect, h.ellipse, h.circle, h.pl, h.ln, h.curve)
  rect(0, 0, 844, 641, fill: white)
  let bone = rgb("#dcc9a0")
  let bone-d = rgb("#9c8354")
  let bone-dd = rgb("#6e5a35")
  let bone-l = rgb("#f0e4c4")

  // 大环投影
  ellipse(330, 548, 190, 26, fill: rgb("#ececec"))

  // 龟头（顶部）
  curve(((250, 122), (262, 68), (288, 30), (316, 22), (344, 42), (362, 86), (372, 124)), fill: bone, stroke: st(bone-d, 1.2pt), close: true)
  curve(((272, 96), (292, 48), (322, 40), (346, 70)), stroke: st(bone-l, 2.5pt))
  // 左前足（带三个爪指）
  curve(((244, 176), (196, 162), (154, 170), (120, 196), (88, 226), (70, 262), (58, 302),
         (72, 326), (88, 300), (86, 346), (102, 356), (112, 300), (128, 330), (146, 330),
         (144, 280), (164, 250), (190, 244), (222, 226)), fill: bone, stroke: st(bone-d, 1.2pt), close: true)
  // 左后足
  curve(((246, 470), (198, 500), (140, 520), (92, 536), (68, 560), (86, 584), (110, 570), (104, 606),
         (124, 616), (136, 578), (150, 610), (174, 600), (174, 560), (208, 540), (250, 520)),
        fill: bone, stroke: st(bone-d, 1.2pt), close: true)
  // 右前足
  curve(((424, 172), (470, 150), (520, 154), (560, 178), (592, 202), (612, 236), (628, 268), (616, 294),
         (592, 282), (580, 322), (558, 312), (548, 274), (524, 292), (510, 278), (520, 246), (484, 236), (446, 224)),
        fill: bone, stroke: st(bone-d, 1.2pt), close: true)
  // 尾巴（底部三叉）
  curve(((270, 528), (280, 566), (258, 598), (272, 632), (300, 614), (330, 632), (338, 648),
         (360, 620), (388, 640), (414, 640), (432, 612), (410, 584), (398, 550), (384, 530)),
        fill: bone, stroke: st(bone-d, 1.2pt), close: true)

  // 环体（大圆环）
  circle(334, 318, 174, fill: bone, stroke: st(bone-d, 1.4pt))
  circle(334, 318, 116, fill: white, stroke: st(bone-d, 1.4pt))
  // 环内圈深色磨蚀
  circle(334, 318, 136, fill: none, stroke: st(bone-dd, 9pt))
  circle(334, 318, 150, fill: none, stroke: st(bone-l, 3pt))
  // 环面斑点风化
  for (x, y, r) in ((210, 360, 6), (234, 420, 8), (290, 470, 5), (404, 196, 6), (460, 300, 7), (446, 398, 5)) {
    circle(x, y, r, fill: rgb("#b39a6b"), stroke: none)
  }
  // 龟甲刻线（环面上的短横纹）
  for i in range(0, 7) {
    let a = (i * 26 + 16) * 1deg
    let x = 334 + 158 * calc.cos(a)
    let y = 318 + 158 * calc.sin(a)
    ln((x - 6, y - 3), (x + 6, y + 3), stroke: st(bone-d, 0.8pt))
  }

  // 右侧小龟形饰件
  let cx = 748
  let cy = 356
  curve(((cx - 22, cy - 46), (cx + 2, cy - 62), (cx + 22, cy - 44), (cx + 34, cy - 10),
         (cx + 50, cy + 10), (cx + 72, cy + 8), (cx + 76, cy + 40), (cx + 56, cy + 46),
         (cx + 54, cy + 78), (cx + 24, cy + 76), (cx + 16, cy + 40), (cx, cy + 56),
         (cx - 18, cy + 38), (cx - 26, cy + 12), (cx - 40, cy - 8), (cx - 34, cy - 34)),
        fill: rgb("#e3d5b4"), stroke: st(bone-d, 1pt), close: true)
  circle(cx + 8, cy + 2, 14, fill: white, stroke: st(bone-dd, 1.2pt))
})
