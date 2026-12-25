// 图 17.1  单条腿的 3D 打印机构（含驱动轴与张紧轮，原图 886×394）
// 语义：白底渲染的腿部机构：左端为方形舵机座与金色输出轴/六角螺母，中间与右端为
//       白色 3D 打印连杆和圆形张紧轮，两处黑色舵机夹持在白色支架之间，最右端为足垫。
#import "_kit.typ": *

#fig(886, 394, wcm: 13.0, h => {
  let (P, rect, ellipse, circle, ln, pl, txt) = (h.P, h.rect, h.ellipse, h.circle, h.ln, h.pl, h.txt)
  rect(0, 0, 886, 394, fill: white)
  let whitec = rgb("#e6e4dc")
  let white-d = rgb("#bdb9ae")
  let white-l = rgb("#f4f2ec")
  let blk = rgb("#161514")
  let blk-l = rgb("#2f2d2b")
  let gold = rgb("#b9933f")
  let gold-l = rgb("#d8b45f")
  let gold-d = rgb("#7d6120")

  // 投影
  ellipse(440, 356, 330, 24, fill: rgb("#eeeeec"))

  // ---------- 左端：方形舵机座 + 金色输出轴 ----------
  // 金色圆柱轴（向左前伸出）
  pl(((14, 276), (196, 246), (206, 284), (24, 320)), fill: gold, stroke: st(gold-d, 1.4pt), close: true)
  ellipse(19, 298, 13, 25, fill: rgb("#6b5220"), stroke: st(gold-d, 1.2pt))
  ellipse(16, 296, 8, 16, fill: rgb("#8a6d2a"), stroke: none)
  // 高光
  ln((40, 282), (180, 256), stroke: st(gold-l, 4pt))
  // 舵机座（白色方盒，带两片夹爪状叉耳）
  pl(((90, 196), (170, 182), (176, 206), (122, 218), (120, 236), (174, 226), (180, 248), (120, 264),
      (122, 300), (252, 274), (262, 346), (128, 372), (90, 358)), fill: whitec, stroke: st(white-d, 1.8pt), close: true)
  // 盒上的二枚银螺钉
  for (x, y) in ((150, 196), (196, 188)) {
    circle(x, y, 8, fill: rgb("#cfcfcf"), stroke: st(rgb("#7d7d7d"), 1.2pt))
    ln((x - 4, y), (x + 4, y), stroke: st(rgb("#555555"), 1.2pt))
  }
  // 金色六角螺母（轴根）
  pl(((188, 240), (224, 232), (238, 256), (230, 280), (198, 284), (184, 262)), fill: gold-l, stroke: st(gold-d, 1.2pt), close: true)
  // 竖向金色立柱
  rect(290, 250, 320, 360, fill: gold, stroke: st(gold-d, 1.4pt))
  rect(290, 240, 320, 252, fill: gold-l, stroke: st(gold-d, 1pt))

  // ---------- 中部：黑色舵机 + 白色连杆 ----------
  // 第一段黑舵机（倾斜）
  pl(((252, 140), (360, 108), (390, 176), (398, 236), (290, 260), (264, 232)), fill: blk, stroke: st(rgb("#0b0a0a"), 2pt), close: true)
  pl(((270, 150), (352, 124), (366, 162), (284, 188)), fill: blk-l, stroke: none, close: true)
  // 中间白色连杆（大切向板）
  pl(((300, 248), (390, 214), (472, 210), (522, 250), (500, 300), (430, 330), (350, 340), (302, 310)),
     fill: whitec, stroke: st(white-d, 1.8pt), close: true)
  // 大圆形张紧轮
  circle(462, 268, 62, fill: whitec, stroke: st(white-d, 1.8pt))
  circle(462, 268, 30, fill: white-l, stroke: st(white-d, 1.4pt))
  circle(462, 268, 8, fill: rgb("#9c9c9c"), stroke: st(rgb("#666666"), 1pt))
  // 轮上小螺钉
  for (x, y) in ((420, 230), (504, 232), (420, 306), (504, 306)) {
    circle(x, y, 6, fill: rgb("#c6c6c6"), stroke: st(rgb("#7d7d7d"), 1pt))
  }

  // ---------- 右半：第二段黑舵机 + 白色支架 + 足垫 ----------
  // 第二段黑舵机
  pl(((516, 66), (660, 40), (686, 104), (700, 170), (560, 196), (512, 150)), fill: blk, stroke: st(rgb("#0b0a0a"), 2pt), close: true)
  pl(((534, 78), (648, 56), (662, 92), (548, 118)), fill: blk-l, stroke: none, close: true)
  // 上端圆形张紧轮（右上）
  circle(672, 102, 62, fill: whitec, stroke: st(white-d, 1.8pt))
  circle(672, 102, 30, fill: white-l, stroke: st(white-d, 1.4pt))
  circle(672, 102, 8, fill: rgb("#9c9c9c"), stroke: st(rgb("#666666"), 1pt))
  for (x, y) in ((628, 62), (716, 66), (630, 142), (714, 140)) {
    circle(x, y, 6, fill: rgb("#c6c6c6"), stroke: st(rgb("#7d7d7d"), 1pt))
  }
  // 连接板（中右斜板，带 4 枚青灰螺钉）
  pl(((514, 112), (588, 98), (612, 168), (590, 220), (520, 208)), fill: whitec, stroke: st(white-d, 1.8pt), close: true)
  for (x, y) in ((540, 128), (570, 122), (548, 162), (578, 156)) {
    circle(x, y, 8, fill: rgb("#9a9a9a"), stroke: st(rgb("#555555"), 1.2pt))
  }
  // 右下白色支架（圆轮 + 基座）
  circle(790, 168, 64, fill: whitec, stroke: st(white-d, 1.8pt))
  circle(790, 168, 30, fill: white-l, stroke: st(white-d, 1.4pt))
  circle(790, 168, 8, fill: rgb("#9c9c9c"), stroke: st(rgb("#666666"), 1pt))
  pl(((700, 196), (840, 188), (862, 250), (836, 300), (710, 292), (686, 250)), fill: whitec, stroke: st(white-d, 1.8pt), close: true)
  // 足端（灰白底座 + 金柱 + 深灰脚垫）
  rect(704, 292, 848, 326, fill: whitec, stroke: st(white-d, 1.8pt), radius: 4pt)
  for x in (736, 770, 804) {
    rect(x, 326, x + 14, 350, fill: gold, stroke: st(gold-d, 1pt))
  }
  rect(716, 350, 836, 372, fill: rgb("#d9d7d0"), stroke: st(white-d, 1.6pt), radius: 4pt)
  rect(728, 372, 824, 392, fill: rgb("#6d6b66"), stroke: st(rgb("#3d3b37"), 1.4pt), radius: 4pt)
})
