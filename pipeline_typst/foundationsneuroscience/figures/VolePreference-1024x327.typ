// ============================================================
// 图：田鼠配偶偏好测试（VolePreference-1024x327）
// 左：共同生活并交配 24 小时；中：偏好测试箱，受试田鼠可与
// 配偶（Partner）或陌生田鼠（Stranger）共处；右：柱状图显示
// 草原田鼠（单配制）对配偶的偏好显著，而山田鼠无此偏好。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 16cm, height: 16 * 327 / 1024 * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt)
#let u = 16 / 1024
#let P(x, y) = (x * u, -y * u)

// 配色（取自原图像素）
#let INKV  = rgb("#1a1a1a")
#let BROWN = rgb("#c7b299")
#let GRAYM = rgb("#b3b3b3")

// 一只正面朝向的田鼠：cx,cy 为头部外接框中心（约 64×82 px）
// fill 控制毛色：棕色（配偶）、灰色（受试/陌生）、白色（陌生田鼠）
#let vole(cx, cy, fill) = {
  let Q(x, y) = ((cx + x) * u, -(cy + y) * u)
  // 头部轮廓（对称的蛋形/盾形：顶部圆润，下端收窄成尖吻）
  let segs = (
    ((0, -41), (14, -40), (-4, -42), (6, -41)),
    ((14, -40), (27, -28), (21, -38), (25, -34)),
    ((27, -28), (32, -12), (31, -22), (32, -16)),
    ((32, -12), (29, 8), (33, -4), (31, 2)),
    ((29, 8), (15, 33), (25, 20), (20, 27)),
    ((15, 33), (0, 41), (9, 38), (4, 40)),
    ((0, 41), (-15, 33), (-4, 40), (-9, 38)),
    ((-15, 33), (-29, 8), (-20, 27), (-25, 20)),
    ((-29, 8), (-32, -12), (-31, 2), (-33, -4)),
    ((-32, -12), (-27, -28), (-32, -16), (-31, -22)),
    ((-27, -28), (-14, -40), (-25, -34), (-21, -38)),
    ((-14, -40), (0, -41), (-6, -41), (4, -42)),
  )
  let pts = sample-segs(segs, Q, n: 6)
  draw.line(..pts, close: true, fill: fill, stroke: (paint: INKV, thickness: 1.5pt))
  // 头顶毛发（向左上翘起的两撇黑线）
  draw.bezier(Q(-33, -31), Q(-2, -40), Q(-28, -43), Q(-15, -46), stroke: (paint: INKV, thickness: 1.7pt, cap: "round"))
  draw.bezier(Q(-26, -31), Q(2, -40), Q(-21, -40), Q(-9, -43), stroke: (paint: INKV, thickness: 1.7pt, cap: "round"))
  // 两侧耳（圆形毛色填充覆盖轮廓，再画外侧 C 形黑弧）
  draw.circle(Q(-28, 7), radius: 8 * u, fill: fill, stroke: none)
  draw.circle(Q(28, 7), radius: 8 * u, fill: fill, stroke: none)
  draw.bezier(Q(-23, 0), Q(-23, 14), Q(-33, -4), Q(-35, 12), stroke: (paint: INKV, thickness: 1.9pt, cap: "round"))
  draw.bezier(Q(23, 0), Q(23, 14), Q(33, -4), Q(35, 12), stroke: (paint: INKV, thickness: 1.9pt, cap: "round"))
  // 额部横弧（头顶与面部的分界）
  draw.bezier(Q(-30, -10), Q(30, -10), Q(-12, -3), Q(12, -3), stroke: (paint: INKV, thickness: 1.3pt, cap: "round"))
  // 胡须（每侧 3 根浅灰细线）
  for (a, b) in (((-5, 35), (-19, 32)), ((-6, 37), (-21, 38)), ((-4, 39), (-15, 44)),
                 ((5, 35), (19, 32)), ((6, 37), (21, 38)), ((4, 39), (15, 44))) {
    draw.line(Q(a.at(0), a.at(1)), Q(b.at(0), b.at(1)), stroke: (paint: rgb("#8a8a8a"), thickness: 0.8pt))
  }
  // 鼻（黑色倒三角）
  draw.line(..(Q(-4, 34), Q(4, 34), Q(0, 41)), close: true, fill: INKV, stroke: none)
}

// 斜线阴影柱（白色背景 + 水平细横线）
#let hatch-bar(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: INKV, thickness: 1.4pt))
  let yy = y0 + 8
  while yy < y1 - 2 {
    draw.line(P(x0 + 1.5, yy), P(x1 - 1.5, yy), stroke: (paint: INKV, thickness: 1.0pt))
    yy += 7
  }
}

#context canvas({
  import draw: *

  // 白底
  rect(P(0, 0), P(1024, 327), fill: white, stroke: none)

  // ================= 左：共同生活 24 小时 =================
  T(P(109, 11), [同居], size: 9.5pt)
  T(P(110, 37), [24 小时], size: 9.5pt)
  // 外框
  draw.rect(P(1, 60), P(218, 321), fill: none, stroke: (paint: INKV, thickness: 1.3pt))
  vole(67, 192, BROWN)
  vole(148, 193, GRAYM)

  // ================= 中：偏好测试箱 =================
  T(P(316, 38), [配偶], size: 9.5pt)
  T(P(623, 39), [陌生], size: 9.5pt)
  // 外框与两条内部分隔线
  draw.rect(P(243, 60), P(697, 322), fill: none, stroke: (paint: INKV, thickness: 1.3pt))
  draw.line(P(394, 60), P(394, 255), stroke: (paint: INKV, thickness: 1.3pt))
  draw.line(P(546, 60), P(546, 255), stroke: (paint: INKV, thickness: 1.3pt))
  // 上方的配偶田鼠（棕色）、下方的受试田鼠（灰色）、右上的陌生田鼠（白色）
  vole(317, 118, BROWN)
  vole(472, 192, GRAYM)
  vole(605, 118, white)
  // 受试田鼠底部的双向弧形箭头（指向左/右两个选择区）
  draw.bezier(P(470, 253), P(402, 300), P(447, 286), P(428, 302), stroke: (paint: INKV, thickness: 2.6pt, cap: "round"))
  draw.bezier(P(470, 253), P(538, 300), P(493, 286), P(512, 302), stroke: (paint: INKV, thickness: 2.6pt, cap: "round"))
  draw.line(..(P(382, 290), P(399, 281), P(402, 299)), close: true, fill: INKV, stroke: none)
  draw.line(..(P(558, 290), P(541, 281), P(538, 299)), close: true, fill: INKV, stroke: none)

  // ================= 右：柱状图 =================
  // 纵轴标题（逆时针旋转 90°）
  vtext(u, 736, 168, [共处时间], size: 9.5pt)
  // 图例：棕色方块 = 配偶；斜线方块 = 陌生
  draw.rect(P(914, 74), P(940, 96), fill: BROWN, stroke: (paint: INKV, thickness: 1.2pt))
  hatch-bar(914, 97, 940, 122)
  T(P(983, 83), [配偶], size: 8.5pt)
  T(P(987, 118), [陌生], size: 8.5pt)
  // 柱：草原田鼠（偏好配偶）
  draw.rect(P(780, 124), P(815, 297), fill: BROWN, stroke: (paint: INKV, thickness: 1.4pt))
  hatch-bar(815, 245, 851, 297)
  // 柱：山田鼠（无明显偏好）
  draw.rect(P(918, 246), P(953, 297), fill: BROWN, stroke: (paint: INKV, thickness: 1.4pt))
  hatch-bar(953, 246, 989, 297)
  // 坐标轴
  draw.line(P(759, 62), P(759, 297), stroke: (paint: INKV, thickness: 1.5pt))
  draw.line(P(759, 297), P(1020, 297), stroke: (paint: INKV, thickness: 1.5pt))
  // 横轴类别
  T(P(849, 314), [草原田鼠], size: 8.8pt)
  T(P(966, 314), [山地田鼠], size: 8.8pt)
})
