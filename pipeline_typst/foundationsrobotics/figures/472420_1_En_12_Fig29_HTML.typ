// 图 12.29  腿部驱动链爆炸图与轴承位置（原图 1358×579）
// 语义：浅灰底上沿左下—右上排列的 exploded 装配链：4 个黑色舵机、若干白色连接支架、
//       金色螺母/螺栓、轴承与螺钉；底部黑字 BEARINGS 用引线指向 4 处轴承。
#import "_kit.typ": *

#fig(1358, 579, wcm: 14.0, h => {
  let (P, rect, ellipse, circle, ln, pl, txt) = (h.P, h.rect, h.ellipse, h.circle, h.ln, h.pl, h.txt)
  rect(0, 0, 1358, 579, fill: rgb("#f1f1f1"))
  let white = rgb("#e2e2e2")
  let white-d = rgb("#b8b8b8")
  let blk = rgb("#1e1e1e")
  let blk-l = rgb("#343434")
  let gold = rgb("#b99a3c")
  let gold-d = rgb("#7d651e")

  // 通用括号元件
  let bracket(x, y, s: 1.0, ang: 0deg) = {
    // 白色 L 形支架（两孔）
    pl(((x, y), (x + 70 * s, y - 10 * s), (x + 84 * s, y + 66 * s), (x + 50 * s, y + 76 * s), (x + 14 * s, y + 68 * s), (x, y + 20 * s)),
       fill: white, stroke: st(white-d, 1.2pt), close: true)
    circle(x + 34 * s, y + 18 * s, 12 * s, fill: rgb("#cccccc"), stroke: st(rgb("#888888"), 0.9pt))
    circle(x + 40 * s, y + 48 * s, 8 * s, fill: rgb("#cccccc"), stroke: st(rgb("#888888"), 0.9pt))
  }
  // 黑色舵机
  let servo(x, y, s: 1.0) = {
    pl(((x, y), (x + 84 * s, y - 8 * s), (x + 96 * s, y + 54 * s), (x + 88 * s, y + 66 * s), (x + 6 * s, y + 72 * s), (x - 4 * s, y + 22 * s)),
       fill: blk, stroke: st(rgb("#0d0d0d"), 1.2pt), close: true)
    for i in range(0, 3) {
      ln((x + 10 * s, y + 16 * s + i * 12 * s), (x + 76 * s, y + 10 * s + i * 12 * s), stroke: st(blk-l, 1.2pt))
    }
    circle(x + 6 * s, y + 14 * s, 8 * s, fill: rgb("#4a4a4a"), stroke: st(rgb("#111111"), 0.8pt))
  }
  // 金色螺母/螺栓
  let nut(x, y, s: 1.0) = {
    pl(((x, y), (x + 22 * s, y - 4 * s), (x + 26 * s, y + 12 * s), (x + 8 * s, y + 18 * s), (x - 4 * s, y + 8 * s)),
       fill: gold, stroke: st(gold-d, 0.9pt), close: true)
    circle(x + 10 * s, y + 6 * s, 4 * s, fill: gold-d, stroke: none)
  }
  // 轴承（银灰圆盘）
  let bearing(x, y, r) = {
    circle(x, y, r, fill: rgb("#cfcfcf"), stroke: st(rgb("#6f6f6f"), 1.2pt))
    circle(x, y, r * 0.62, fill: rgb("#f4f4f4"), stroke: st(rgb("#8f8f8f"), 0.9pt))
    circle(x, y, r * 0.30, fill: rgb("#5a5a5a"), stroke: st(rgb("#333333"), 0.8pt))
  }

  // ---------- 从左到右的装配链 ----------
  // 最左：黑色小电机 + 白方板 + 螺丝
  pl(((62, 78), (84, 74), (88, 126), (66, 130)), fill: blk, stroke: st(rgb("#111111"), 1pt), close: true)
  pl(((92, 66), (146, 60), (152, 128), (98, 136)), fill: white, stroke: st(white-d, 1.2pt), close: true)
  for (x, y) in ((116, 84), (118, 104), (120, 122)) { circle(x, y, 5, fill: rgb("#888888"), stroke: none) }
  for (x, y) in ((214, 60), (232, 52), (120, 152), (118, 212)) {
    pl(((x, y), (x + 18, y - 3), (x + 20, y + 8), (x + 2, y + 12)), fill: rgb("#9a9a9a"), stroke: st(rgb("#666666"), 0.7pt), close: true)
  }
  // 第 1 组：支架 + 舵机 + 轴承
  bracket(212, 118, s: 1.12)
  servo(288, 136, s: 1.15)
  bearing(380, 114, 24)
  nut(398, 160, s: 1.2)
  // 第 2 组
  bracket(372, 174, s: 1.05)
  bracket(462, 188, s: 0.95)
  servo(546, 206, s: 1.15)
  bearing(620, 210, 24)
  nut(662, 220, s: 1.2)
  // 第 3 组
  bracket(627, 226, s: 1.05)
  bracket(680, 244, s: 1.0)
  servo(760, 272, s: 1.18)
  bearing(824, 256, 24)
  nut(872, 286, s: 1.2)
  // 第 4 组（右下，含较大轴承与长螺栓）
  bracket(960, 346, s: 1.1)
  servo(1040, 342, s: 1.2)
  bracket(1110, 338, s: 1.12)
  bearing(1024, 244, 26)
  bearing(1052, 296, 20)
  bearing(1044, 474, 22)
  // 金色长螺栓（右下）
  ln((1210, 470), (1290, 432), stroke: st(gold, 10pt))
  circle(1290, 430, 10, fill: gold, stroke: st(gold-d, 1pt))
  ln((1290, 400), (1300, 476), stroke: st(gold, 8pt))
  // 散落小金螺母
  for (x, y) in ((436, 150), (660, 134), (744, 220), (920, 294), (986, 316)) { nut(x, y, s: 1.05) }
  // 散落小螺钉
  for (x, y) in ((366, 260), (594, 286), (734, 330), (1160, 340), (1160, 414), (1176, 480)) {
    ln((x, y), (x + 18, y - 4), stroke: st(rgb("#9a9a9a"), 3pt))
  }

  // ---------- BEARINGS 标注 ----------
  txt(600, 532, [轴承], size: 17pt, fill: rgb("#111111"), anchor: "west", font: "Arial")
  ln((542, 556), (740, 556), stroke: st(rgb("#111111"), 1.6pt))
  // 四条指向轴承的引线
  ln((232, 520), (232, 230), stroke: st(rgb("#111111"), 1.2pt))
  ln((232, 520), (500, 520), stroke: st(rgb("#111111"), 1.2pt))
  ln((508, 520), (508, 268), stroke: st(rgb("#111111"), 1.2pt))
  ln((794, 520), (794, 306), stroke: st(rgb("#111111"), 1.2pt))
  ln((794, 520), (1074, 520), stroke: st(rgb("#111111"), 1.2pt))
  ln((1074, 520), (1074, 388), stroke: st(rgb("#111111"), 1.2pt))
})
