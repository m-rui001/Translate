// =====================================================================
// 图 7.10 —— 跷跷板上的儿童（力矩/杠杆平衡插画，矢量示意近似）
// 原图：figures/fig7.10.png（1140×604）
// 左侧三名儿童、中央站立一名、右侧两名；支点为带剖面线的锥形座。
// 原图为手绘卡通，此处用简笔线条重绘（人物造型为示意近似）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1140
#let H = 604
#let k = kit(W, H, wcm: 14.0)
#let (P, txt, u) = (k.P, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let sk = st(ink, 2.6pt)

// 头部：圆脸 + 眼睛 + 微笑 + 头发
#let head(cx, cy, r: 26, hair: "short") = {
  draw.circle(P(cx, cy), radius: r * u, stroke: sk)
  draw.circle(P(cx - r * 0.35, cy - r * 0.1), radius: 2.4 * u, fill: ink)
  draw.circle(P(cx + r * 0.35, cy - r * 0.1), radius: 2.4 * u, fill: ink)
  let pts = ()
  for i in range(7) {
    let a = (25 + 130 * i / 6) * calc.pi / 180
    pts.push(P(cx + r * 0.4 * calc.cos(a), cy + r * 0.25 + r * 0.35 * calc.sin(a)))
  }
  draw.line(..pts, stroke: st(ink, 2.0pt))
  if hair == "short" {
    for i in range(5) {
      let a = (200 + i * 35) * calc.pi / 180
      draw.line(P(cx + r * 0.1, cy - r * 0.2), P(cx + r * 1.05 * calc.cos(a), cy + r * 1.0 * calc.sin(a)), stroke: sk)
    }
  } else if hair == "long" {
    draw.line(..range(9).map(i => {
      let a = (150 + i * 30) * calc.pi / 180
      P(cx + r * 1.15 * calc.cos(a), cy - r * 0.2 + r * 1.7 * calc.sin(a))
    }), stroke: sk)
  } else if hair == "bun" {
    draw.circle(P(cx, cy - r * 0.95), radius: r * 0.38 * u, stroke: sk)
    draw.line(..range(7).map(i => {
      let a = (195 + i * 25) * calc.pi / 180
      P(cx + r * 1.05 * calc.cos(a), cy + r * 0.9 * calc.sin(a))
    }), stroke: sk)
  }
}

// 简笔人物：头 + 躯干 + 腿
#let kid(hx, hy, r, tx, ty, bx, by, hair: "short", skirt: false, dark: false, dots: false) = {
  head(hx, hy, r: r, hair: hair)
  // 躯干（梯形）
  let pts = ((tx - r * 0.9, ty), (tx + r * 0.9, ty), (bx + r * 0.75, by), (bx - r * 0.75, by))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true,
    fill: if dark { ink } else { white }, stroke: sk)
  if dots {
    for i in range(3) {
      for j in range(2) {
        draw.circle(P(tx - 8 + j * 16, ty + 18 + i * 20), radius: 1.8 * u, fill: ink)
      }
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 跷跷板 ============
  draw.line(P(52, 366), P(1010, 366), stroke: sk)
  draw.line(P(52, 386), P(1010, 386), stroke: sk)
  draw.circle(P(52, 376), radius: 10 * u, stroke: sk)
  draw.circle(P(1010, 376), radius: 10 * u, stroke: sk)
  // 支点锥体
  draw.line(P(575, 404), P(528, 560), P(602, 560), close: true, stroke: sk)
  draw.circle(P(575, 396), radius: 9 * u, stroke: sk)
  for i in range(7) {
    let yy = 420 + i * 19
    let half = 8 + i * 5
    draw.line(P(575 - half, yy), P(575 + half, yy), stroke: st(ink, 1.4pt))
    draw.line(P(575 - half, yy), P(575 - half + 14, yy + 17), stroke: st(ink, 1.4pt))
  }

  // ============ 左 1：男孩 ============
  kid(118, 188, 25, 112, 214, 108, 318, hair: "short", dark: false)
  // 短裤（阴影）
  draw.line(P(84, 318), P(134, 318), P(138, 352), P(88, 352), close: true,
    fill: rgb("#c8c8c8"), stroke: sk)
  for i in range(4) {
    draw.line(P(92 + i * 10, 322), P(98 + i * 10, 350), stroke: st(ink, 1.2pt))
  }
  // 腿与鞋
  draw.line(P(96, 352), P(112, 396), stroke: sk)
  draw.line(P(124, 352), P(146, 390), stroke: sk)
  draw.line(P(102, 400), P(132, 400), stroke: sk)
  draw.line(P(140, 394), P(166, 394), stroke: sk)
  // 手臂
  draw.line(P(130, 224), P(168, 252), stroke: sk)

  // ============ 左 2：长发女孩 ============
  kid(210, 212, 24, 204, 240, 202, 338, hair: "long")
  // 裙子（横线）
  draw.line(P(176, 338), P(232, 338), P(240, 390), P(168, 390), close: true, fill: white, stroke: sk)
  for i in range(4) {
    draw.line(P(176, 350 + i * 10), P(238, 350 + i * 10), stroke: st(ink, 1.4pt))
  }
  draw.line(P(186, 390), P(180, 428), stroke: sk)
  draw.line(P(214, 390), P(216, 428), stroke: sk)
  draw.line(P(170, 432), P(196, 432), stroke: sk)
  draw.line(P(206, 432), P(230, 432), stroke: sk)

  // ============ 左 3：浅发女孩 ============
  kid(270, 198, 25, 264, 224, 262, 312, hair: "short")
  // 黑裙
  draw.line(P(238, 312), P(292, 312), P(318, 400), P(228, 400), close: true, fill: ink, stroke: sk)
  draw.line(P(246, 400), P(250, 436), stroke: sk)
  draw.line(P(288, 400), P(298, 430), stroke: sk)
  draw.line(P(236, 440), P(262, 440), stroke: sk)
  draw.line(P(288, 434), P(316, 434), stroke: sk)
  // 举起的手臂（与中央女孩拉手）
  draw.line(P(252, 228), P(300, 218), stroke: sk)

  // ============ 中央女孩（站在梁上） ============
  kid(455, 68, 29, 452, 100, 450, 210, hair: "bun", dark: true)
  // 黑上衣已由 dark=true 填充；裙子
  draw.line(P(424, 208), P(478, 208), P(484, 242), P(418, 242), close: true, fill: ink, stroke: sk)
  // 双腿
  draw.line(P(440, 242), P(438, 360), stroke: sk)
  draw.line(P(462, 242), P(464, 360), stroke: sk)
  draw.line(P(428, 364), P(450, 364), stroke: sk)
  draw.line(P(456, 364), P(478, 364), stroke: sk)
  // 张开的双臂
  draw.line(P(430, 110), P(372, 186), stroke: sk)
  draw.line(P(474, 110), P(540, 180), stroke: sk)
  draw.line(P(540, 180), P(566, 176), stroke: sk)

  // ============ 右 1：男孩（外套点纹） ============
  kid(672, 200, 28, 668, 232, 672, 322, hair: "short", dots: true)
  // 黑裤
  draw.line(P(640, 322), P(704, 322), P(706, 356), P(642, 356), close: true, fill: ink, stroke: sk)
  draw.line(P(650, 356), P(648, 418), stroke: sk)
  draw.line(P(690, 356), P(696, 410), stroke: sk)
  draw.line(P(634, 422), P(662, 422), stroke: sk)
  draw.line(P(684, 414), P(710, 414), stroke: sk)

  // ============ 右 2：戴帽女孩 ============
  kid(770, 190, 27, 772, 220, 780, 318, hair: "bun")
  // 帽子
  draw.line(P(742, 176), P(798, 176), stroke: sk)
  draw.circle(P(772, 162), radius: 18 * u, stroke: sk)
  // 深色裤
  draw.line(P(748, 318), P(812, 318), P(814, 352), P(750, 352), close: true, fill: ink, stroke: sk)
  draw.line(P(760, 352), P(762, 408), stroke: sk)
  draw.line(P(800, 352), P(806, 404), stroke: sk)
  draw.line(P(752, 412), P(780, 412), stroke: sk)
  draw.line(P(796, 408), P(824, 408), stroke: sk)
})
