// 图 11.2  多机器人系统的三种通信结构：(a) 集中式 (b) 分散式 (c) 分布式
// 原图 1358×299
#import "_kit.typ": *
#fig(1358, 299, wcm: 14, h => {
  let (P, rect, circle, ellipse, txt, ln, pl, arr) = (h.P, h.rect, h.circle, h.ellipse, h.txt, h.ln, h.pl, h.arr)
  let blk = rgb("#111111")
  let gray = rgb("#4a4a4a")
  // 水滴形四旋翼无人机图标（示意）
  let drone(cx, cy, s: 1.0) = {
    // 机臂
    ln((cx - 34 * s, cy - 18 * s), (cx + 34 * s, cy + 18 * s), stroke: st(gray, 3 * s * 1pt))
    ln((cx - 34 * s, cy + 18 * s), (cx + 34 * s, cy - 18 * s), stroke: st(gray, 3 * s * 1pt))
    // 机身
    ellipse(cx, cy, 12 * s, 10 * s, fill: gray, stroke: st(blk, 0.8 * s * 1pt))
    // 四个旋翼（浅灰椭圆）
    for (dx, dy) in ((-36, -20), (36, -20), (-36, 20), (36, 20)) {
      ellipse(cx + dx * s, cy + dy * s, 15 * s, 4 * s, fill: rgb("#c9c9c9"), stroke: st(gray, 0.8 * s * 1pt))
    }
    // 云台
    circle(cx, cy + 16 * s, 6 * s, fill: gray, stroke: st(blk, 0.6 * s * 1pt))
  }
  // GPS 卫星图标（斜置太阳能板 + 中心圆）
  let gps(cx, cy, ang: -35deg) = {
    let a = ang
    let cs = calc.cos(a)
    let sn = calc.sin(a)
    let pt(dx, dy) = (cx + dx * cs - dy * sn, cy + dx * sn + dy * cs)
    // 两侧太阳能板
    pl((pt(-40, -8), pt(-14, -8), pt(-14, 8), pt(-40, 8)), fill: rgb("#222222"), stroke: st(blk, 1pt), close: true)
    pl((pt(14, -8), pt(40, -8), pt(40, 8), pt(14, 8)), fill: rgb("#222222"), stroke: st(blk, 1pt), close: true)
    circle(cx, cy, 9, fill: white, stroke: st(blk, 1.5pt))
    // 通信弧
    ln((cx - 48, cy + 10), (cx - 52, cy + 4), stroke: st(gray, 1.5pt))
    ln((cx - 44, cy + 16), (cx - 50, cy + 16), stroke: st(gray, 1.5pt))
  }
  let dbl(a, b) = arr(a, b, col: blk, t: 2pt, scale: 0.55, both: true)
  // ================= (a) 集中式 =================
  drone(225, 48)
  drone(62, 198, s: 0.9)
  drone(352, 198, s: 0.9)
  gps(78, 62, ang: -35deg)
  txt(104, 100, "GPS", size: 16pt)
  gps(372, 62, ang: 35deg)
  // 笔记本电脑
  rect(186, 150, 266, 208, fill: white, stroke: st(blk, 3pt), radius: 8pt)
  rect(178, 214, 274, 234, fill: rgb("#444444"), stroke: st(blk, 2pt), radius: 5pt)
  circle(258, 224, 4, fill: rgb("#dddddd"), stroke: none)
  rect(210, 190, 242, 196, fill: rgb("#bbbbbb"), stroke: none)
  dbl((225, 76), (225, 148))
  dbl((106, 200), (180, 200))
  dbl((272, 196), (342, 196))
  txt(225, 276, "(a)", size: 18pt)
  // ================= (b) 分散式 =================
  drone(680, 48)
  drone(520, 198, s: 0.9)
  drone(680, 198, s: 0.9)
  drone(845, 198, s: 0.9)
  dbl((680, 78), (680, 176))
  dbl((560, 202), (640, 202))
  dbl((718, 202), (805, 202))
  txt(680, 276, "(b)", size: 18pt)
  // ================= (c) 分布式 =================
  drone(1132, 48)
  drone(972, 198, s: 0.9)
  drone(1132, 198, s: 0.9)
  drone(1298, 198, s: 0.9)
  dbl((1128, 82), (1105, 170))
  dbl((1134, 78), (1134, 176))
  dbl((1140, 80), (1180, 166))
  dbl((1012, 208), (1092, 208))
  dbl((1170, 208), (1260, 208))
  txt(1132, 276, "(c)", size: 18pt)
})
