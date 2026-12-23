// =====================================================================
// 图 4.46 —— 连续相（org/mi/aq）中单液滴、Janus 二聚液滴与多重乳液的示意
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_46.png（1057×387 px）
//
// 左侧：org / mi / aq 连续相方框 → 乳液形态示意（mi 行仅有单液滴），
//       下方列标题 Single droplets / Dimers/Janus droplets / Multiple emulsions；
// 右侧：6 幅显微照片（160×160，灰阶矢量示意近似），每幅左上角“2φ/3φ”标签、
//       左下角 70×70 微型形态示意框（内容与原图逐滴对应）。
// 示意框与微型框位置、尺寸、液滴坐标均按原图像素实测。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 18
#let u = W / 1057
#set page(width: W * 1cm, height: 387 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en", fill: black)

#let P(x, y) = (x * u, -y * u)

// 颜色（原图取色）
#let c-blk = rgb("#221F20")
#let c-yel = rgb("#FDBD29")
#let c-blu = rgb("#18AEE4")
#let c-gry = rgb("#939597")
#let c-wh = rgb("#FFFFFF")

// 圆
#let circ(x, y, r, fill) = { draw.circle(P(x, y), radius: r * u, fill: fill, stroke: none) }
// 两色 Janus 二聚液滴：左侧大圆 + 右侧小圆（叠压给出胶囊状外形）
#let dimer(xl, yl, rl, xr, yr, rr, cleft, cright) = {
  circ(xl, yl, rl, cleft)
  circ(xr, yr, rr, cright)
}
// 水平箭头（向右，箭头翼 ±8 px）
#let arr(x0, x1, y) = {
  draw.line(P(x0, y), P(x1 - 1, y), stroke: (paint: c-blk, thickness: 1.2pt))
  draw.line(P(x1, y), P(x1 - 8, y - 8), stroke: (paint: c-blk, thickness: 1.2pt))
  draw.line(P(x1, y), P(x1 - 8, y + 8), stroke: (paint: c-blk, thickness: 1.2pt))
}
// 示意框（圆角 70×70）
#let sbox(x0, y0, fill) = {
  draw.rect(P(x0, y0), P(x0 + 70, y0 + 70), radius: 8 * u, fill: fill, stroke: none)
}

// ---- 显微照片近似：液滴亮环 + 内暗芯 + 高光 ------------------------
#let mic-drop(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, fill: rgb("#4E4E4E"), stroke: (paint: rgb("#B4B4B4"), thickness: 1.8pt))
  draw.circle(P(cx, cy), radius: r * 0.78 * u, fill: rgb("#3C3C3C"), stroke: (paint: rgb("#8A8A8A"), thickness: 1.1pt))
  draw.circle(P(cx - r * 0.22, cy - r * 0.26), radius: r * 0.30 * u, fill: rgb("#969696"), stroke: none)
}
// 亮团（亮核，用于 3φ 亮场照片）
#let mic-bright(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, fill: rgb("#9E9E9E"), stroke: (paint: rgb("#CFCFCF"), thickness: 1.4pt))
  draw.circle(P(cx, cy), radius: r * 0.62 * u, fill: rgb("#BEBEBE"), stroke: none)
  draw.circle(P(cx, cy), radius: r * 0.30 * u, fill: rgb("#DADADA"), stroke: none)
}
// 照片底板 + 照明渐变（同心圆近似）
#let mic-base(x0, y0, x1, y1, lx, ly, lr) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#2C2C2C"), stroke: none)
  for k in range(9) {
    let t = k / 8
    let gy = int(calc.round(46 + 64 * t))
    draw.circle(P(lx, ly), radius: lr * (1 - 0.84 * t) * u, fill: rgb(gy, gy, gy), stroke: none)
  }
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1057, 387), fill: white, stroke: none)

  // ===================================================================
  // 一、左侧：Continuous phase 括线 → org / mi / aq
  // ===================================================================
  draw.content(P(29.5, 170.5), anchor: "center",
    text(size: 10pt, rotate(-90deg, reflow: true)[Continuous phase]))
  // 竖直连接线（org 行 → aq 行）与三支右向箭头
  draw.line(P(53, 76), P(53, 267), stroke: (paint: c-blk, thickness: 1.2pt))
  arr(53, 71, 76)
  arr(40, 71, 176)
  arr(53, 71, 267)
  // 三个连续相方框
  let rows = ((44, "org", c-yel, c-blk), (141, "mi", c-gry, c-blk), (232, "aq", c-blu, c-blk))
  for (y0, name, col, tcol) in rows {
    sbox(79, y0, col)
  }
  draw.content(P(113.5, 84), anchor: "center", text(size: 10pt, fill: c-blk)[org])
  draw.content(P(113, 177), anchor: "center", text(size: 10pt, fill: c-blk)[mi])
  draw.content(P(112.5, 275), anchor: "center", text(size: 10pt, fill: c-blk)[aq])
  // 方框 → 示意框的箭头
  arr(160, 232, 79)
  arr(160, 232, 176)
  arr(160, 232, 267)

  // ===================================================================
  // 二、中间：乳液形态示意框（行 org / mi / aq，mi 行仅单液滴）
  // ===================================================================
  // --- 第 1 行 org（黄底） ---
  sbox(243, 43, c-yel)
  circ(257, 56, 5.5, c-blu); circ(288, 56, 8, c-wh); circ(274, 80, 8, c-blu)
  circ(257, 98, 5.5, c-wh); circ(295, 96, 12, c-blu)
  sbox(339, 44, c-yel)
  dimer(368, 60, 13, 389, 58, 9, c-blu, c-wh)
  dimer(356, 92, 12.5, 372.5, 92, 12, c-blu, c-wh)
  sbox(431, 43, c-yel)
  circ(472, 75, 25, c-wh)
  circ(454, 75, 6.5, c-blu); circ(473, 63, 6.5, c-blu); circ(478, 84, 10.5, c-blu)
  circ(445, 56, 5.5, c-blu); circ(442, 104, 5.5, c-blu); circ(491, 104, 5.5, c-wh)

  // --- 第 2 行 mi（灰底，仅单液滴） ---
  sbox(244, 141, c-gry)
  circ(258, 154, 5, c-blu); circ(289, 154, 8.5, c-wh); circ(270, 176, 8, c-blu)
  circ(257, 196, 6.5, c-wh); circ(296, 194, 13, c-blu)

  // --- 第 3 行 aq（蓝底） ---
  sbox(243, 231, c-blu)
  circ(256, 243, 5.5, c-gry); circ(288, 243, 8, c-wh); circ(269, 266, 8.5, c-gry)
  circ(256, 285, 6, c-wh); circ(294, 284, 13, c-gry)
  sbox(339, 231, c-blu)
  dimer(368, 246, 13, 389, 244, 9, c-yel, c-wh)
  dimer(356, 278, 12.5, 372.5, 278, 12, c-yel, c-wh)
  sbox(431, 231, c-blu)
  circ(470, 262, 25, c-wh)
  circ(454, 262, 6, c-yel); circ(472, 250, 6, c-yel); circ(478, 271, 10, c-yel)
  circ(444, 243, 5, c-yel); circ(442, 291, 5, c-yel); circ(490, 290, 5, c-wh)

  // 列标题（左对齐，原图 x = 246 / 345 / 433）
  draw.content(P(246, 321.5), anchor: "west", text(size: 9pt)[Single])
  draw.content(P(246, 342.5), anchor: "west", text(size: 9pt)[droplets])
  draw.content(P(345, 323), anchor: "west", text(size: 9pt)[Dimers/])
  draw.content(P(345, 344.5), anchor: "west", text(size: 9pt)[Janus])
  draw.content(P(345, 365.5), anchor: "west", text(size: 9pt)[droplets])
  draw.content(P(433, 325.5), anchor: "west", text(size: 9pt)[Multiple])
  draw.content(P(433, 345), anchor: "west", text(size: 9pt)[emulsions])

  // ===================================================================
  // 三、右侧 6 幅显微照片（160×160，灰阶示意近似）
  // ===================================================================
  let photos = (
    (553, 12, 712, 172, (640, 90, 80),
      ((590, 48, 34), (672, 46, 30), (592, 110, 34), (666, 104, 30), (636, 152, 28), (694, 150, 18)), ()),
    (719, 12, 877, 172, (800, 90, 80),
      ((750, 50, 34), (830, 46, 30), (760, 110, 32), (836, 104, 30), (798, 152, 26), (868, 148, 20)), ()),
    (884, 12, 1044, 171, (970, 90, 90),
      ((960, 102, 32), (918, 52, 12), (948, 40, 10), (982, 36, 10), (1008, 54, 12), (904, 80, 10),
       (1002, 92, 12), (922, 128, 10), (976, 140, 12), (1016, 120, 10), (938, 160, 10), (1000, 158, 10)),
      ((905, 60, 8), (1030, 40, 10), (940, 70, 7))),
    (553, 177, 712, 336, (630, 250, 85),
      ((592, 205, 32), (640, 195, 24), (690, 205, 26), (636, 246, 28), (698, 246, 26), (566, 292, 36), (628, 312, 24), (690, 302, 28)), ()),
    (719, 177, 877, 336, (795, 232, 90),
      ((750, 200, 26), (742, 258, 28), (840, 250, 28), (798, 306, 26), (742, 314, 24)), ((795, 232, 34),)),
    (884, 177, 1044, 336, (960, 260, 85),
      ((925, 208, 28), (985, 212, 26), (940, 266, 30), (996, 276, 24), (906, 314, 26), (965, 320, 24)), ()),
  )
  // 由左到右、由上到下绘制，随后用白色间隔条裁切边缘
  for (x0, y0, x1, y1, light, drops, brights) in photos {
    mic-base(x0, y0, x1, y1, light.at(0), light.at(1), light.at(2))
    for (cx, cy, r) in drops { mic-drop(cx, cy, r) }
    for (cx, cy, r) in brights { mic-bright(cx, cy, r) }
  }
  // 白色间隔条与外围留白（对溢出照片边界的液滴做矩形裁切）
  draw.rect(P(525, 0), P(1057, 12), fill: white, stroke: none)
  draw.rect(P(525, 336), P(1057, 387), fill: white, stroke: none)
  draw.rect(P(1044, 0), P(1057, 387), fill: white, stroke: none)
  draw.rect(P(525, 0), P(553, 387), fill: white, stroke: none)
  draw.rect(P(712, 0), P(719, 387), fill: white, stroke: none)
  draw.rect(P(877, 0), P(884, 387), fill: white, stroke: none)
  draw.rect(P(553, 172), P(1044, 177), fill: white, stroke: none)

  // 顶部相态标签框（左上角）
  let tags = (
    (553, 12, "2φ"), (719, 12, "3φ"), (884, 12, "3φ"),
    (553, 177, "2φ"), (719, 177, "3φ"), (884, 177, "3φ"),
  )
  for (x0, y0, tag) in tags {
    draw.rect(P(x0 + 1, y0 + 2), P(x0 + 37, y0 + 29), radius: 2 * u, fill: white, stroke: (paint: rgb("#6D6E70"), thickness: 1.0pt))
    draw.content(P(x0 + 19, y0 + 15.5), anchor: "center", text(size: 10pt)[#tag])
  }

  // 左下角微型形态示意框（70×70）
  // 照片 1（2φ）：蓝底黄滴
  sbox(554, 100, c-blu)
  circ(568, 112, 5.5, c-yel); circ(600, 112, 8, c-yel); circ(585, 136, 8.5, c-yel)
  circ(568, 154, 5, c-yel); circ(606, 152, 12.5, c-yel)
  // 照片 2（3φ）：蓝底白/黄滴
  sbox(720, 100, c-blu)
  circ(733, 112, 5.5, c-wh); circ(750, 136, 8, c-wh); circ(772, 152, 13, c-wh)
  circ(765, 112, 8.5, c-yel); circ(733, 154, 5.5, c-yel)
  // 照片 3（3φ）：黄底 Janus 二聚（蓝+白）
  sbox(885, 99, c-yel)
  dimer(915, 114, 13, 934, 112, 9, c-blu, c-wh)
  dimer(902, 146, 12.5, 918, 147, 11, c-blu, c-wh)
  // 照片 4（2φ）：黄底蓝滴
  sbox(555, 265, c-yel)
  circ(568, 277, 5, c-blu); circ(600, 278, 8.5, c-blu); circ(586, 301, 8, c-blu)
  circ(568, 320, 5.5, c-blu); circ(606, 318, 13, c-blu)
  // 照片 5（3φ）：蓝底 Janus 二聚（灰+黄）
  sbox(720, 265, c-blu)
  dimer(750, 279, 12, 769, 279, 8.5, c-gry, c-yel)
  dimer(746, 314, 13, 757, 314, 9, c-gry, c-yel)
  // 照片 6（3φ）：黄底白色大滴（内含蓝滴）+ 零散蓝/白
  sbox(884, 265, c-yel)
  circ(924, 296, 25, c-wh)
  circ(907, 297, 6.5, c-blu); circ(926, 284, 6, c-blu); circ(931, 305, 10.5, c-blu)
  circ(898, 277, 5.5, c-blu); circ(895, 325, 5.5, c-blu); circ(944, 325, 5.5, c-wh)
})
