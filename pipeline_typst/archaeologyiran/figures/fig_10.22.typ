// =====================================================================
// 图 10.22 —— 伊朗及邻近地区早青铜时代杯形器（beaker）类型与出土地对照
// 原图：figures/fig_10.22.jpg（1041×632）
// 说明：四行器物线图，每件标注出土地（Kalleh Nissar / Tepe Giyan /
//       Tepe Guran / Chigha Sabz / Godin Tepe / Kamtarlan II / Susa /
//       ‘Bactriana’ / Nehavand / Chaman / Tello/Girsu / Luristan），
//       部分器物右侧附剖面轮廓，左侧附陶印/别针小件；中部有 0–10 cm 比例尺。
//       器物以简化矢量的杯形轮廓（白底 + 右半排线阴影 + 破口锯齿 + 圈足）近似重绘，
//       位置、大小、标签与原图对应。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1041
#let H = 632
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 16.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.0pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let grey = rgb("#b6b6b6")

// ---------- 轮廓比例（从上口 t=0 到底部 t=1，宽度相对上口半宽的比例） ----------
#let FLARE = (1.0, 0.99, 0.95, 0.88, 0.83, 0.80, 0.80, 0.84, 0.91, 1.0)   // 束腰外撇杯
#let TULIP = (1.0, 0.97, 0.92, 0.86, 0.82, 0.80, 0.79, 0.80, 0.82, 0.86)   // 下收杯
#let BOWL = (1.0, 0.98, 0.95, 0.90, 0.84, 0.76, 0.66, 0.56, 0.46, 0.38)    // 碗形
#let CYL = (0.98, 0.99, 0.99, 0.98, 0.97, 0.97, 0.97, 0.98, 0.99, 1.0)     // 筒形
#let TALL = (1.0, 0.98, 0.95, 0.92, 0.90, 0.90, 0.91, 0.93, 0.96, 1.0)     // 近似直筒微束腰

// 生成杯形左右轮廓点列（像素坐标）
#let prof(rats, x0, y0, x1, y1, n: 23) = {
  let cx = (x0 + x1) / 2
  let hw = (x1 - x0) / 2
  let left = ()
  let right = ()
  let m = rats.len() - 1
  for i in range(n + 1) {
    let t = i / n
    let f = t * m
    let i0 = int(calc.floor(f))
    let i1 = calc.min(i0 + 1, m)
    let w = rats.at(i0) * (1 - (f - i0)) + rats.at(i1) * (f - i0)
    let yy = y0 + (y1 - y0) * t
    left.push(P(cx - hw * w, yy))
    right.push(P(cx + hw * w, yy))
  }
  (cx: cx, hw: hw, left: left, right: right)
}

// 杯形器物（半剖面：左半白描、右半排线阴影）
#let vessel(x0, y0, x1, y1, rats: FLARE, shade: true, foot: true, stroke: 0.9pt) = {
  let pr = prof(rats, x0, y0, x1, y1)
  let pts = pr.left + pr.right.rev()
  draw.line(close: true, ..pts, fill: white, stroke: (paint: ink, thickness: stroke))
  if shade {
    // 右半部：浅灰填充 + 斜排线
    let half = (P(pr.cx, y0),) + pr.right + (P(pr.cx, y1),)
    draw.line(close: true, ..half, fill: grey, stroke: none)
    // 排线：沿右边界等比内缩的平行曲线
    for k in range(1, 9) {
      let line = ()
      for i in range(0, 21) {
        let t = i / 20
        let f = t * (rats.len() - 1)
        let i0 = int(calc.floor(f))
        let i1 = calc.min(i0 + 1, rats.len() - 1)
        let w = rats.at(i0) * (1 - (f - i0)) + rats.at(i1) * (f - i0)
        line.push(P(pr.cx + pr.hw * w * k / 9, y0 + (y1 - y0) * t))
      }
      draw.line(..line, stroke: (paint: rgb("#6e6e6e"), thickness: 0.4pt))
    }
  }
  if foot {
    let fw = (x1 - x0) * 0.36
    draw.rect(P(pr.cx - fw, y1 - 3), P(pr.cx + fw, y1 + 2), fill: white, stroke: (paint: ink, thickness: 0.8pt))
    draw.line(P(pr.cx - fw, y1 - 2), P(pr.cx + fw, y1 - 2), stroke: (paint: ink, thickness: 0.5pt))
  }
}

// 破口杯（上沿呈残破锯齿）
#let broken(x0, y0, x1, y1, rats: FLARE, shade: true) = {
  let pr = prof(rats, x0, y0, x1, y1)
  // 顶部锯齿：从右向左生成 6 个起伏点
  let top = ()
  for i in range(6) {
    let t = i / 5
    top.push(P(x0 + (x1 - x0) * t, y0 + (if calc.even(i) { -4 } else { 5 }) - 4 * calc.sin(t * 3.14)))
  }
  let pts = pr.left.slice(2) + pr.left.slice(0, 2).rev() + top + pr.right.slice(0, 2) + pr.right.slice(2).rev()
  draw.line(close: true, ..pts, fill: white, stroke: (paint: ink, thickness: 0.9pt))
  if shade {
    let half = (P(pr.cx, y0),) + pr.right.slice(1)
    draw.line(close: true, ..half, fill: grey, stroke: none)
    for k in range(1, 8) {
      let line = ()
      for i in range(0, 21) {
        let t = i / 20
        let f = t * (rats.len() - 1)
        let i0 = int(calc.floor(f))
        let i1 = calc.min(i0 + 1, rats.len() - 1)
        let w = rats.at(i0) * (1 - (f - i0)) + rats.at(i1) * (f - i0)
        line.push(P(pr.cx + pr.hw * w * k / 8, y0 + (y1 - y0) * t))
      }
      draw.line(..line, stroke: (paint: rgb("#6e6e6e"), thickness: 0.4pt))
    }
  }
}

// 剖面轮廓（虚线，表示口径与腹线）
#let outline(x0, y0, x1, y1, rats: FLARE, bottom: true) = {
  let pr = prof(rats, x0, y0, x1, y1)
  draw.line(close: true, ..(pr.left + pr.right.rev()), fill: white,
    stroke: (paint: ink, thickness: 0.7pt, dash: (2.5pt, 2pt)))
  if not bottom {
    // 仅保留上口与左侧曲线（底部开口）
    draw.line(P(pr.cx + pr.hw, y0), P(pr.cx + pr.hw * rats.at(4), y1), stroke: none)
  }
}

// 左侧环形把手（向左的半圆环，双线）
#let handle(x0, yc, r) = {
  let pts = ()
  let pts2 = ()
  for i in range(13) {
    let a = -90deg + i * 15deg
    pts.push(P(x0 - r * calc.cos(a), yc + r * calc.sin(a)))
    pts2.push(P(x0 - (r - 4.5) * calc.cos(a), yc + (r - 4.5) * calc.sin(a)))
  }
  draw.line(..pts, stroke: (paint: ink, thickness: 1.1pt))
  draw.line(..pts2, stroke: (paint: ink, thickness: 0.8pt))
}

// 陶印/别针小件（竖直细杆 + 上端环 + 下端珠）
#let pin(x, y0, y1) = {
  draw.line(P(x, y0 + 5), P(x, y1 - 4), stroke: (paint: ink, thickness: 2.0pt))
  draw.circle(P(x, y0 + 5), radius: 4.5 * L, fill: white, stroke: (paint: ink, thickness: 0.9pt))
  draw.circle(P(x + 13, (y0 + y1) / 2), radius: 2.5 * L, fill: white, stroke: (paint: ink, thickness: 0.7pt))
}

// 标签
#let txt(x, y, s, anchor: "center", sz: 7.0pt) = {
  draw.content(P(x, y), text(size: sz)[#s], anchor: anchor)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 第一行 ====================
  // ---- Kalleh Nissar：印章 + 带把杯 + 剖面 ----
  pin(26, 22, 66)
  draw.rect(P(18, 62), P(40, 68), fill: white, stroke: (paint: ink, thickness: 0.8pt))
  handle(76, 50, 17)
  vessel(76, 18, 148, 80, rats: FLARE, shade: true)
  outline(157, 22, 188, 80, rats: FLARE)
  txt(17, 115, "Kalleh Nissar", anchor: "west")

  // ---- Tepe Guran（上中）：长针 + 大杯 ----
  pin(247, 6, 96)
  handle(306, 60, 29)
  vessel(306, 10, 418, 108, rats: FLARE, shade: false)
  // 右侧阴影半（剖面式重灰）
  draw.line(close: true, P(362, 10), P(418, 10), P(404, 96), P(388, 108), P(362, 108),
    fill: rgb("#6b6b6b"), stroke: none)
  for k in range(6) {
    draw.line(P(366 + k * 8, 12), P(366 + k * 8, 106), stroke: (paint: rgb("#3c3c3c"), thickness: 0.5pt))
  }
  txt(267, 138, "泰佩·古兰", anchor: "west")

  // ---- Chigha Sabz：残片杯 + 剖面 ----
  broken(496, 104, 578, 196, rats: FLARE, shade: true)
  // 残片中部的缺口与补片线
  draw.line(close: true, P(526, 112), P(548, 120), P(542, 150), P(528, 168), P(520, 140),
    fill: white, stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(560, 108), P(570, 130), P(562, 160), stroke: (paint: ink, thickness: 0.7pt))
  outline(600, 104, 654, 196, rats: FLARE)
  txt(516, 222, "奇加萨布兹", anchor: "west")

  // ---- Tepe Guran（右上）：杯 + 剖面 ----
  vessel(695, 14, 768, 112, rats: FLARE, shade: true)
  outline(776, 18, 812, 112, rats: FLARE)
  txt(697, 136, "泰佩·古兰", anchor: "west")

  // ---- Godin Tepe：杯 + 剖面 ----
  vessel(852, 14, 930, 104, rats: FLARE, shade: true, foot: false)
  draw.line(P(858, 98), P(922, 98), stroke: (paint: ink, thickness: 2.0pt))
  outline(936, 14, 972, 108, rats: FLARE)
  txt(853, 134, "戈丁泰佩", anchor: "west")

  // ==================== 第二行 ====================
  // ---- Tepe Giyan（左）：印章 + 带把杯 + 剖面 ----
  pin(26, 152, 196)
  draw.rect(P(18, 192), P(40, 198), fill: white, stroke: (paint: ink, thickness: 0.8pt))
  handle(76, 180, 17)
  vessel(76, 150, 148, 212, rats: FLARE, shade: true)
  outline(157, 154, 188, 212, rats: FLARE)
  txt(17, 250, "泰佩·吉延", anchor: "west")

  // ---- Tepe Guran（中下）：长针 + 大杯 ----
  pin(247, 140, 228)
  handle(306, 190, 29)
  vessel(306, 144, 418, 232, rats: FLARE, shade: false)
  draw.line(close: true, P(362, 144), P(418, 144), P(404, 222), P(388, 232), P(362, 232),
    fill: rgb("#5f5f5f"), stroke: none)
  for k in range(6) {
    draw.line(P(366 + k * 8, 146), P(366 + k * 8, 230), stroke: (paint: rgb("#333333"), thickness: 0.5pt))
  }
  txt(267, 270, "泰佩·古兰", anchor: "west")

  // ---- Kamtarlan II（左）----
  vessel(695, 160, 755, 262, rats: FLARE, shade: true)
  outline(778, 163, 812, 262, rats: FLARE)
  txt(703, 288, "卡姆塔尔兰 II", anchor: "west")

  // ---- Kamtarlan II（右，虚线轮廓杯 + 残片剖面）----
  outline(854, 166, 940, 268, rats: FLARE)
  broken(854, 180, 936, 268, rats: TULIP, shade: true)
  outline(948, 190, 998, 264, rats: FLARE)
  txt(847, 290, "卡姆塔尔兰 II", anchor: "west")

  // ==================== 第三行（中部，含比例尺） ====================
  // 比例尺：0–10 cm 棋盘格
  let sx = 420
  let sy = 284
  for i in range(10) {
    for j in range(2) {
      if calc.even(i + j) {
        draw.rect(P(sx + i * 14.6, sy + j * 10), P(sx + (i + 1) * 14.6, sy + (j + 1) * 10), fill: ink, stroke: none)
      } else {
        draw.rect(P(sx + i * 14.6, sy + j * 10), P(sx + (i + 1) * 14.6, sy + (j + 1) * 10), fill: white, stroke: none)
      }
    }
  }
  txt(420, sy + 36, "0 1", anchor: "west")
  txt(464, sy + 36, "5", anchor: "west")
  txt(506, sy + 36, "10 cm", anchor: "west")

  // ---- Susa 大罐 ----
  vessel(8, 306, 180, 472, rats: TALL, shade: true, foot: false)
  draw.line(P(10, 470), P(62, 476), P(150, 470), P(178, 464), stroke: (paint: ink, thickness: 1.6pt))
  txt(10, 502, "苏萨", anchor: "west")

  // ---- Susa 残片 1（仅左半口沿与腹）----
  let pr1 = prof(FLARE, 208, 374, 322, 472)
  draw.line(..pr1.left, stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(pr1.cx, 374), P(pr1.cx, 468), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(208, 374), P(pr1.cx, 374), stroke: (paint: ink, thickness: 0.9pt))
  // 左半内数条水平细划（器表阴影）
  for k in range(8) {
    let yy = 392 + k * 9
    draw.line(P(222, yy), P(292, yy), stroke: (paint: rgb("#888"), thickness: 0.4pt))
  }
  txt(214, 502, "苏萨", anchor: "west")

  // ---- Susa 三件（半白半阴影杯）----
  vessel(345, 374, 450, 472, rats: FLARE, shade: true)
  txt(345, 502, "苏萨", anchor: "west")
  vessel(476, 374, 590, 472, rats: FLARE, shade: true)
  txt(478, 502, "苏萨", anchor: "west")

  // ---- ‘Bactriana’ 两件 ----
  vessel(634, 328, 750, 472, rats: FLARE, shade: false)
  outline(634, 328, 750, 472, rats: FLARE)
  draw.line(P(692, 330), P(692, 470), stroke: (paint: ink, thickness: 0.8pt))
  txt(638, 502, [‘Bactriana’], anchor: "west")
  // 第二件：右半厚阴影
  vessel(788, 328, 896, 476, rats: FLARE, shade: false)
  draw.line(close: true, P(842, 328), P(896, 328), P(880, 404), P(870, 476), P(842, 476), fill: rgb("#6a6a6a"), stroke: none)
  for k in range(7) {
    draw.line(P(846 + k * 7.5, 330), P(846 + k * 7.5, 474), stroke: (paint: rgb("#3a3a3a"), thickness: 0.45pt))
  }
  // 底部斜排线带
  for k in range(8) {
    draw.line(P(800 + k * 9, 470), P(812 + k * 9, 458), stroke: (paint: ink, thickness: 0.5pt))
  }
  txt(790, 502, [‘Bactriana’], anchor: "west")

  // ---- Nehavand：深色筒形杯 ----
  let prN = prof(CYL, 962, 354, 1034, 468)
  draw.line(close: true, ..(prN.left + prN.right.rev()), fill: rgb("#4a4a4a"), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(close: true, P(964, 354), P(1000, 346), P(1032, 354), P(1000, 364), fill: rgb("#2e2e2e"), stroke: (paint: ink, thickness: 0.8pt))
  txt(962, 502, "Nehavand", anchor: "west")

  // ==================== 第四行（底部） ====================
  // ---- Tepe Giyan ----
  broken(8, 508, 78, 594, rats: FLARE, shade: true)
  txt(12, 617, "泰佩·吉延", anchor: "west")

  // ---- Kamtarlan II ----
  broken(94, 516, 166, 600, rats: TULIP, shade: true)
  outline(172, 518, 206, 600, rats: FLARE)
  txt(96, 617, "卡姆塔尔兰 II", anchor: "west")

  // ---- Tepe Giyan ----
  vessel(268, 530, 334, 598, rats: BOWL, shade: true)
  txt(266, 617, "泰佩·吉延", anchor: "west")

  // ---- Chaman：右半深阴影杯 ----
  vessel(364, 510, 428, 598, rats: TULIP, shade: false)
  draw.line(close: true, P(396, 510), P(428, 510), P(422, 560), P(416, 598), P(396, 598), fill: rgb("#5a5a5a"), stroke: none)
  for k in range(5) {
    draw.line(P(400 + k * 6, 512), P(400 + k * 6, 596), stroke: (paint: rgb("#333"), thickness: 0.5pt))
  }
  outline(434, 518, 466, 598, rats: TULIP)
  txt(386, 617, "Chaman", anchor: "west")

  // ---- Tello/Girsu：满排线杯 ----
  vessel(528, 528, 584, 602, rats: CYL, shade: false)
  for k in range(14) {
    let xx = 530 + k * 4
    draw.line(P(xx, 532), P(xx + 2, 600), stroke: (paint: rgb("#444"), thickness: 0.8pt))
    draw.line(P(xx + 2, 532), P(xx, 600), stroke: (paint: rgb("#666"), thickness: 0.5pt))
  }
  txt(526, 617, "Tello/Girsu", anchor: "west")

  // ---- Luristan：杯 + 骑马/英雄纹饰 ----
  vessel(620, 528, 670, 604, rats: TULIP, shade: false)
  txt(629, 617, "卢里斯坦", anchor: "west")
  // 右侧纹饰（简化：两骑马人物与一立柱）
  let fig = rgb("#4a4a4a")
  // 左骑者（马身 + 颈 + 四腿 + 骑者）
  draw.line(P(686, 552), P(716, 550), P(724, 562), P(710, 574), P(690, 572), P(682, 562), close: true, fill: rgb("#d8d8d8"), stroke: (paint: fig, thickness: 1.0pt))
  draw.line(P(684, 556), P(676, 544), P(682, 538), stroke: (paint: fig, thickness: 1.1pt))  // 马颈与头
  for lx in (690, 702, 712) {
    draw.line(P(lx, 572), P(lx, 592), stroke: (paint: fig, thickness: 1.1pt))
  }
  draw.circle(P(700, 536), radius: 4.5 * L, fill: fig, stroke: none)       // 骑者头
  draw.line(P(700, 540), P(700, 552), stroke: (paint: fig, thickness: 1.3pt)) // 骑者躯干
  draw.line(P(696, 548), P(684, 556), stroke: (paint: fig, thickness: 1.0pt)) // 持缰
  // 右骑者
  draw.line(P(744, 558), P(770, 556), P(780, 568), P(764, 582), P(746, 580), P(738, 568), close: true, fill: rgb("#d8d8d8"), stroke: (paint: fig, thickness: 1.0pt))
  draw.line(P(742, 562), P(734, 550), P(740, 544), stroke: (paint: fig, thickness: 1.1pt))
  for lx in (744, 756, 768) {
    draw.line(P(lx, 580), P(lx, 600), stroke: (paint: fig, thickness: 1.1pt))
  }
  draw.circle(P(754, 542), radius: 4.5 * L, fill: fig, stroke: none)
  draw.line(P(754, 546), P(754, 558), stroke: (paint: fig, thickness: 1.3pt))
  // 右侧立柱/旗杆
  draw.line(P(786, 530), P(786, 600), stroke: (paint: fig, thickness: 1.4pt))

  // ---- Kamtarlan II（残片大杯）----
  broken(818, 508, 900, 604, rats: FLARE, shade: false)
  // 破口大缺口
  draw.line(close: true, P(848, 566), P(862, 552), P(876, 568), P(870, 588), P(854, 594), P(842, 580),
    fill: rgb("#3a3a3a"), stroke: (paint: ink, thickness: 0.8pt))
  txt(820, 617, "卡姆塔尔兰 II", anchor: "west")

  // ---- Tepe Giyan（最右）----
  vessel(944, 514, 998, 600, rats: TALL, shade: true, foot: false)
  txt(948, 617, "泰佩·吉延", anchor: "west")
})
