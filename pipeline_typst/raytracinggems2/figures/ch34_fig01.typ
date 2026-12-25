// ============================================================
// 图 34-1：电影角色“绵羊”的两组毛发渲染对比（浅色/深色绒毛）
// 原图 ch34_fig01.png（849×471）：左右两个浅灰棚拍面板，各站一只正面
// 绵羊——蓬松卷曲的羊毛、长而下垂的双耳、灰褐色脸与深色鼻口、
// 四条深色短腿；左羊羊毛偏浅黄褐，右羊偏深褐。底部深绿色分隔线。
// 角色渲染为矢量示意近似。
// ============================================================
#set page(width: 849pt, height: 471pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)

// 椭圆
#let oval(cx, cy, rx, ry, fill, stroke: none, w: 0pt, rot: 0deg) = {
  let a = rot.rad()
  let pts = ()
  for i in range(22) {
    let t = i / 22 * 2 * calc.pi
    let x = rx * calc.cos(t)
    let y = ry * calc.sin(t)
    pts += (P(cx + x * calc.cos(a) - y * calc.sin(a), cy + x * calc.sin(a) + y * calc.cos(a)),)
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}
// 平滑闭合形
#let blob(pts, fill, stroke: none) = {
  let q = ()
  for p in pts { q += (P(p.at(0), p.at(1)),) }
  draw.catmull(..q, close: true, fill: fill, stroke: stroke)
}

// 一只绵羊：dx 为水平平移量（左羊 0，右羊 430），dark 为深色变体
#let sheep(dx, dark) = {
  let wool-hi = if dark { rgb(126, 108, 82) } else { rgb(202, 180, 142) }
  let wool-mid = if dark { rgb(92, 76, 56) } else { rgb(166, 144, 108) }
  let wool-lo = if dark { rgb(64, 52, 38) } else { rgb(128, 108, 78) }
  let wool-str = if dark { rgb(54, 44, 32) } else { rgb(112, 94, 66) }
  let wool-lite = if dark { rgb(158, 140, 112) } else { rgb(228, 208, 172) }
  let face-col = if dark { rgb(132, 114, 96) } else { rgb(146, 128, 108) }
  let face-hi = if dark { rgb(160, 142, 122) } else { rgb(174, 156, 136) }
  let leg-col = rgb(58, 48, 40)

  // ===== 四条腿与蹄 =====
  for l in ((166, 352, 176, 404), (206, 360, 210, 412), (252, 356, 250, 404), (296, 348, 302, 396)) {
    draw.line(P(dx + l.at(0), 340), P(dx + l.at(2), l.at(3)),
      stroke: (paint: leg-col, thickness: 16pt, cap: "round"))
    oval(dx + l.at(2), l.at(3) + 2, 11, 7, rgb(34, 28, 24))
  }
  // 腿后面的阴影
  oval(dx + 236, 398, 86, 12, rgb(120, 120, 120, 90))

  // ===== 羊毛主体（大椭圆，分三层明暗） =====
  oval(dx + 232, 232, 146, 162, wool-lo)
  oval(dx + 228, 218, 138, 150, wool-mid)
  oval(dx + 210, 196, 110, 120, wool-hi)
  oval(dx + 258, 274, 90, 92, wool-mid)
  // 羊毛卷曲纹理（大量小弧线/圈，确定性分布覆盖身体）
  for i in range(260) {
    let fx = calc.rem(i * 0.6180339887 + 0.11, 1)
    let fy = calc.rem(i * 0.7548776662 + 0.37, 1)
    let th = i * 2.399963
    let rr = calc.sqrt(calc.rem(i * 0.37 + 0.03, 1)) * 0.94
    let x = dx + 232 + 140 * rr * calc.cos(th)
    let y = 228 + 154 * rr * calc.sin(th)
    let r = 6 + 8 * fx
    let col = if calc.rem(i, 4) == 0 { wool-lite } else if calc.rem(i, 4) == 1 { wool-str } else if calc.rem(i, 4) == 2 { wool-hi } else { wool-lo }
    // 用开口椭圆弧模拟卷毛
    let pts = ()
    let a0 = i * 0.9
    for k in range(8) {
      let a = a0 + k / 7 * 4.2
      pts += (P(x + r * calc.cos(a), y + r * 0.82 * calc.sin(a)),)
    }
    draw.catmull(..pts, stroke: (paint: col, thickness: 2.0pt + 1.2pt * fy, cap: "round"))
  }
  // 身体外缘的垂落毛束（下缘与左缘）
  for i in range(38) {
    let t = i / 37
    let a = calc.pi * 0.5 + t * calc.pi * 1.0
    let x = dx + 232 + 140 * calc.cos(a) + 6 * calc.sin(i * 1.7)
    let y = 230 + 156 * calc.sin(a)
    let len = 18 + 20 * calc.abs(calc.sin(i * 1.3 + 0.5))
    draw.catmull(P(x, y), P(x + 5 * calc.sin(i), y + len * 0.6), P(x + 9 * calc.sin(i * 1.9), y + len),
      stroke: (paint: wool-str, thickness: 2.4pt, cap: "round"))
  }
  // 头顶的蓬松羊毛（额前）
  oval(dx + 282, 72, 62, 42, wool-mid)
  oval(dx + 270, 58, 50, 32, wool-hi)
  for i in range(34) {
    let x = dx + 232 + i * 3.4 + 4 * calc.sin(i * 1.9)
    let y = 46 + 16 * calc.sin(i * 0.7) + 8 * calc.cos(i * 1.3)
    let r = 7 + 5 * calc.abs(calc.sin(i * 2.1))
    oval(x, y, r, r * 0.8, if calc.rem(i, 3) == 0 { wool-lite } else if calc.rem(i, 3) == 1 { wool-hi } else { wool-mid })
  }

  // ===== 双耳（长而下垂/外展） =====
  // 左耳（垂在脸侧）
  blob(((dx + 150, 138), (dx + 122, 150), (dx + 98, 176), (dx + 96, 206),
    (dx + 110, 214), (dx + 136, 192), (dx + 168, 162)), rgb(104, 88, 72), stroke: 1.4pt + rgb(60, 50, 40))
  blob(((dx + 146, 148), (dx + 120, 166), (dx + 108, 194), (dx + 122, 196),
    (dx + 146, 172), (dx + 164, 156)), rgb(150, 124, 106))
  // 右耳（向右伸出）
  blob(((dx + 330, 128), (dx + 368, 122), (dx + 408, 132), (dx + 414, 148),
    (dx + 390, 162), (dx + 350, 166), (dx + 326, 156)), rgb(96, 80, 66), stroke: 1.4pt + rgb(56, 46, 38))
  blob(((dx + 340, 134), (dx + 374, 130), (dx + 398, 138), (dx + 378, 150),
    (dx + 344, 154)), rgb(144, 118, 100))

  // ===== 脸（灰褐色长脸） =====
  blob(((dx + 258, 88), (dx + 292, 78), (dx + 326, 96), (dx + 338, 142),
    (dx + 336, 186), (dx + 322, 222), (dx + 296, 240), (dx + 272, 228),
    (dx + 252, 190), (dx + 246, 140)), face-col, stroke: 1.4pt + rgb(78, 64, 52))
  // 额头与鼻梁高光
  blob(((dx + 280, 96), (dx + 316, 98), (dx + 328, 140), (dx + 322, 178),
    (dx + 300, 168), (dx + 288, 140)), face-hi)
  oval(dx + 306, 142, 16, 30, face-hi, rot: -6deg)
  // 鼻头与鼻孔（深色）
  oval(dx + 312, 182, 22, 17, rgb(86, 70, 58))
  oval(dx + 302, 186, 7, 5, rgb(30, 24, 20))
  oval(dx + 322, 185, 7, 5, rgb(30, 24, 20))
  // 嘴（一条深色弧线 + 下唇）
  draw.catmull(P(dx + 282, 204), P(dx + 302, 212), P(dx + 324, 208), P(dx + 334, 196),
    stroke: (paint: rgb(58, 44, 36), thickness: 5pt, cap: "round"))
  oval(dx + 306, 224, 22, 10, rgb(120, 100, 84))
  // 眼睛（半闭、带浅蓝灰眼白）
  for e in ((dx + 286, 134), (dx + 326, 130)) {
    oval(e.at(0), e.at(1), 14, 11, rgb(204, 204, 204), stroke: 1.4pt + rgb(64, 54, 44))
    oval(e.at(0) + 1, e.at(1) + 1, 8, 8, rgb(108, 126, 148))
    draw.circle(P(e.at(0) + 2, e.at(1) + 1), radius: 4, fill: rgb(24, 24, 24), stroke: none)
    draw.circle(P(e.at(0) - 1, e.at(1) - 2), radius: 1.8, fill: rgb(240, 240, 240), stroke: none)
    // 上眼睑（半垂）
    draw.catmull(P(e.at(0) - 15, e.at(1) - 3), P(e.at(0), e.at(1) - 10), P(e.at(0) + 15, e.at(1) - 4),
      stroke: (paint: rgb(84, 68, 54), thickness: 4pt, cap: "round"))
  }
  // 左眼下的脸部阴影
  oval(dx + 266, 168, 8, 26, rgb(118, 100, 84), rot: 10deg)
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 471), fill: white, stroke: none)

  // ===== 左右两个棚拍面板 =====
  draw.rect(P(12, 12), P(420, 422), fill: rgb(228, 229, 230), stroke: 1pt + rgb(140, 140, 140))
  draw.rect(P(438, 12), P(848, 422), fill: rgb(228, 229, 230), stroke: 1pt + rgb(140, 140, 140))
  // 面板中央较亮的背景光
  for i in range(5) {
    let col = rgb(236 + i * 3, 237 + i * 3, 238 + i * 3)
    oval(216, 200, 190 - i * 22, 190 - i * 22, col)
    oval(643, 200, 190 - i * 22, 190 - i * 22, col)
  }

  // 左羊（浅毛色）与右羊（深毛色）
  sheep(0, false)
  sheep(430, true)

  // 底部深绿色分隔线
  draw.line(P(14, 455), P(836, 455), stroke: 5pt + rgb(0, 71, 49))
})
