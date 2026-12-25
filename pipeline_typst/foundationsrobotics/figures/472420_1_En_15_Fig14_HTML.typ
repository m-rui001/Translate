// 图 15.14  Gym 接口：模型与环境的状态/动作/奖励交互
// 原图 1182×306
#import "_kit.typ": *
#fig(1182, 306, wcm: 14, h => {
  let (P, rect, circle, ellipse, txt, ln, pl, arr, curve) = (h.P, h.rect, h.circle, h.ellipse, h.txt, h.ln, h.pl, h.arr, h.curve)
  let blk = rgb("#111111")
  let lw = st(blk, 2.4pt)
  // ======== 左侧：大脑图标表示模型 ========
  txt(158, 28, "模型", size: 27pt)
  let pink = rgb("#cf6290")
  let pink-d = rgb("#a84570")
  // 大脑外形（多个重叠椭圆构成）
  ellipse(158, 130, 120, 86, fill: pink, stroke: st(rgb("#7a2f52"), 2pt))
  ellipse(110, 170, 62, 42, fill: rgb("#e07aa4"), stroke: st(rgb("#7a2f52"), 2pt))
  ellipse(130, 200, 34, 18, fill: rgb("#d86a98"), stroke: st(rgb("#7a2f52"), 2pt))
  // 脑沟（曲线）
  let sulci = (
    ((60, 110), (100, 96), (140, 110), (180, 96), (230, 110)),
    ((70, 140), (110, 130), (150, 146), (200, 132), (250, 142)),
    ((70, 170), (120, 160), (170, 176), (230, 164)),
    ((110, 88), (130, 120), (128, 156)),
    ((180, 86), (166, 116), (170, 152)),
    ((220, 100), (210, 130), (212, 160)),
    ((80, 190), (130, 182), (170, 196)),
  )
  for s in sulci { curve(s, stroke: st(rgb("#7a2f52"), 2pt)) }
  // ======== 右侧：Gym 框 ========
  rect(826, 2, 1180, 304, fill: white, stroke: lw)
  txt(1004, 34, "健身房", size: 27pt)
  rect(896, 72, 1110, 286, fill: white, stroke: lw)
  txt(1004, 118, "实际", size: 25pt)
  txt(1004, 150, "系统", size: 25pt)
  // 四旋翼俯视示意
  let cx = 1004
  let cy = 226
  for (dx, dy) in ((-40, -16), (40, -16), (-40, 16), (40, 16)) {
    ellipse(cx + dx, cy + dy, 30, 12, fill: white, stroke: lw)
  }
  ln((cx - 46, cy - 24), (cx + 46, cy + 24), stroke: lw)
  ln((cx - 46, cy + 24), (cx + 46, cy - 24), stroke: lw)
  circle(cx, cy, 10, fill: rgb("#333333"), stroke: none)
  // ======== 接口框与箭头 ========
  rect(584, 70, 804, 124, fill: rgb("#efefef"), stroke: st(blk, 2pt))
  txt(694, 97, "x = reset()", size: 25pt)
  rect(584, 174, 804, 228, fill: rgb("#efefef"), stroke: st(blk, 2pt))
  txt(692, 201, "x, r, d, i = step(a)", size: 24pt)
  // 水平箭头
  arr((572, 97), (326, 97), col: blk, t: 3pt, scale: 0.65)
  txt(446, 74, [$x_0$], size: 28pt)
  arr((326, 174), (572, 174), col: blk, t: 3pt, scale: 0.65)
  txt(446, 148, [$a_i$], size: 28pt)
  arr((572, 214), (326, 214), col: blk, t: 3pt, scale: 0.65)
  txt(444, 250, [$x_i, r_i, d_i, i_i$], size: 28pt)
})
