// 图 14.4　拉包尔港内的「Maria」号（原图 948×707，老照片矢量示意近似）
// 语义：泛黄相纸上的棕褐色海港照片：双桅帆船停泊，右侧木栈桥与小艇，远处山坡；
//       左上手写编号 34250，右上有紫色划销章，下方手写德文图注。
#import "_kit_pp.typ": *

#fig(948, 707, wcm: 14.0, h => {
  let (rect, ellipse, circle, pl, ln, txt, curve) = (h.rect, h.ellipse, h.circle, h.pl, h.ln, h.txt, h.curve)
  rect(0, 0, 948, 707, fill: rgb("#f2eee6"))
  // 照片区域
  let px0 = 108
  let py0 = 70
  let px1 = 824
  let py1 = 558
  rect(px0, py0, px1, py1, fill: rgb("#8a7670"))
  // 天空/远山（上部较暗）
  rect(px0, py0, px1, py0 + 118, fill: rgb("#77625c"))
  curve(((px0, py0 + 110), (300, py0 + 84), (520, py0 + 92), (700, py0 + 70), (px1, py0 + 100), (px1, py0 + 150), (px0, py0 + 150)), fill: rgb("#8c7871"), stroke: none, close: true)
  // 水面
  rect(px0, py0 + 126, px1, py1, fill: rgb("#9a867e"))
  for i in range(0, 26) {
    let y = py0 + 140 + i * 16
    ln((px0 + 10, y), (px1 - 12, y + 6), stroke: st(rgb("#8a7670"), 0.5pt))
  }
  // 左上深色树影倒影
  for (x, y, rx, ry) in ((200, 150, 150, 26), (380, 180, 140, 22), (620, 130, 120, 22), (700, 160, 80, 18)) {
    ellipse(x, y, rx, ry, fill: rgb("#5e4c47"), stroke: none)
  }
  // 右侧岸边树丛
  for (x, y, r) in ((780, 420, 46), (820, 400, 34), (760, 470, 40), (700, 500, 36), (740, 528, 28)) {
    circle(x, y, r, fill: rgb("#5a4a45"), stroke: none)
  }
  // 左下岸滩/树影
  for (x, y, rx, ry) in ((200, 520, 80, 40), (270, 540, 70, 30), (420, 540, 40, 20)) {
    ellipse(x, y, rx, ry, fill: rgb("#4f403b"), stroke: none)
  }
  // 帆船（双桅，船体白色带深色边）
  // 主桅
  ln((404, 470), (396, 236), stroke: st(rgb("#2c2421"), 2.4pt))
  ln((404, 470), (436, 300), stroke: st(rgb("#2c2421"), 1.4pt))
  ln((450, 460), (452, 286), stroke: st(rgb("#2c2421"), 2pt))
  ln((452, 330), (500, 420), stroke: st(rgb("#3a2f2b"), 1pt))
  // 帆（收起，呈三角/条状）
  pl(((398, 260), (392, 380), (378, 430), (404, 410), (410, 330)), fill: rgb("#cfc5b8"), stroke: st(rgb("#4a3d38"), 0.8pt), close: true)
  pl(((452, 300), (490, 400), (464, 380), (454, 340)), fill: rgb("#c0b5a7"), stroke: st(rgb("#4a3d38"), 0.8pt), close: true)
  // 船体
  let hull = ((338, 428), (420, 420), (500, 430), (512, 452), (490, 474), (384, 476), (346, 458))
  curve(hull, fill: rgb("#e2d8cb"), stroke: st(rgb("#3a2e2a"), 1.2pt), close: true)
  pl(((342, 452), (510, 456), (492, 476), (382, 476)), fill: rgb("#3a2f2b"), stroke: none, close: true)
  // 甲板篷
  pl(((400, 412), (468, 410), (474, 432), (396, 434)), fill: rgb("#c9bfb0"), stroke: st(rgb("#4a3d38"), 0.8pt), close: true)
  // 栈桥（右侧伸向画面中）
  pl(((600, 420), (668, 394), (682, 408), (612, 438)), fill: rgb("#5c4a42"), stroke: none, close: true)
  ln((596, 418), (600, 470), stroke: st(rgb("#3a2e2a"), 2pt))
  pl(((590, 470), (624, 458), (628, 468), (594, 482)), fill: rgb("#4a3a34"), stroke: none, close: true)
  // 栈桥尽头小艇
  curve(((570, 478), (600, 470), (622, 474), (618, 488), (584, 492)), fill: rgb("#ded4c7"), stroke: st(rgb("#3a2e2a"), 0.8pt), close: true)
  // 水面船影
  ellipse(418, 500, 90, 16, fill: rgb("#7d6a63"), stroke: none)
  // 照片划痕
  for (x, y0, y1) in ((260, 90, 540), (520, 120, 280), (700, 440, 540)) {
    ln((x, y0), (x + 4, y1), stroke: st(rgb("#c2b3a8"), 0.4pt))
  }

  // 左上手写编号 34250（蓝紫色）
  txt(150, 28, [34250], size: 19pt, fill: rgb("#4e3f8a"), anchor: "west", font: "Segoe Script", angle: -3deg)
  // 右上紫色划销章
  rect(716, 14, 854, 42, fill: rgb("#b79ab2"), stroke: st(rgb("#7a5f7a"), 0.8pt), radius: 3pt)
  for i in range(0, 4) {
    ln((726, 22 + i * 5), (848, 26 + i * 5), stroke: st(rgb("#5b3f86"), 1.4pt))
  }
  // 下方手写德文图注
  let hand = "Segoe Script"
  txt(14, 606, [Kutter Maria im Hafen von Ralum, Cape Nelson, Britisch-Neu-], size: 10.5pt, fill: rgb("#3a3630"), anchor: "west", font: hand, angle: -1deg)
  txt(130, 642, [Guinea.], size: 10.5pt, fill: rgb("#3a3630"), anchor: "west", font: hand, angle: -1deg)
  txt(610, 636, [(Roll. Dr. Pöch).], size: 10.5pt, fill: rgb("#3a3630"), anchor: "west", font: hand, angle: -1deg)
  txt(700, 672, [987], size: 6pt, fill: rgb("#77706a"), anchor: "west")
})
