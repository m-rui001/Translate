// =====================================================================
// 图 6.18 —— 电容传声器工程图（左：正视图；中：侧视图；右：谐振腔剖面）
// 原图：pipeline_typst/understandingacoustics/figures/fig_6_18.png（1120×520 px）
// 说明：零件轮廓按原图比例矢量重绘，保留全部英文标注、引线与尺寸符号。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 1120
#let Hp = 520
#let Wc = 16
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "en")

#let ink = luma(20)
#let thin = 0.55pt + ink
#let mid = 0.9pt + ink
#let center = (paint: ink, thickness: 0.5pt, dash: (6pt, 4pt, 1.5pt, 4pt))

// 圆内交叉网纹
#let netting(cx, cy, r, step: 9) = {
  // 45° 两组平行弦
  let k = -r + step
  while k < r {
    let half = calc.sqrt(r * r - k * k)
    // 弦 x - y = k（在圆内）
    let xa = k + (k + 0) * 0 // 端点由圆参数求出
    // 参数化直线：方向 (1,1)，点 (k/2, -k/2)
    let px = k / 2
    let py = -k / 2
    // 与圆交点半长 t = sqrt(r^2 - k^2/2)/sqrt(1)
    let t = calc.sqrt(calc.max(0, r * r - k * k / 2))
    draw.line(
      P(cx + px - t / calc.sqrt(2), cy + py - t / calc.sqrt(2)),
      P(cx + px + t / calc.sqrt(2), cy + py + t / calc.sqrt(2)),
      stroke: 0.4pt + ink,
    )
    draw.line(
      P(cx + px - t / calc.sqrt(2), cy - py + t / calc.sqrt(2)),
      P(cx + px + t / calc.sqrt(2), cy - py - t / calc.sqrt(2)),
      stroke: 0.4pt + ink,
    )
    k += step
  }
}

// 斜线剖面填充（矩形）
#let hatch-rect(x0, y0, x1, y1, step: 9) = {
  let h = y1 - y0
  let xb = x0 - h + step
  while xb < x1 {
    let xa = calc.max(xb, x0)
    let xc = calc.min(xb + h, x1)
    draw.line(P(xa, y1 - (xa - xb)), P(xc, y1 - (xc - xb)), stroke: 0.38pt + ink)
    xb += step
  }
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // ==================== 左图：正视图 ====================
  let cx = 152
  let cy = 268
  draw.circle(P(cx, cy), radius: 180 * u, stroke: 1.3pt + ink, fill: white)
  draw.circle(P(cx, cy), radius: 148 * u, stroke: 0.9pt + ink, fill: none)
  draw.circle(P(cx, cy), radius: 125 * u, stroke: 0.9pt + ink, fill: none)
  // 中心网格区域
  netting(cx, cy, 96, step: 10)
  draw.circle(P(cx, cy), radius: 96 * u, stroke: 1.0pt + ink, fill: none)
  // 中心线
  draw.line(P(2, cy), P(310, cy), stroke: center)
  // 外圈小孔
  for a in (0deg, 45deg, 90deg, 135deg, 180deg, 225deg, 270deg, 315deg) {
    draw.circle(P(cx + 160 * calc.cos(a), cy - 160 * calc.sin(a)), radius: 4 * u, stroke: 0.7pt + ink, fill: white)
  }
  // 三个安装卡爪
  for a in (30deg, 150deg, 270deg) {
    let bx = cx + 118 * calc.cos(a)
    let by = cy - 118 * calc.sin(a)
    draw.circle(P(bx, by), radius: 13 * u, stroke: 0.8pt + ink, fill: white)
    draw.circle(P(bx, by), radius: 5 * u, stroke: 0.7pt + ink, fill: white)
  }
  // 左图标注
  draw.content(P(322, 118), text(size: 8pt)[驻极体], anchor: "west")
  draw.content(P(322, 140), text(size: 8pt)[薄膜], anchor: "west")
  draw.line(P(318, 126), P(146, 180), stroke: 0.6pt + ink)
  draw.content(P(372, 444), text(size: 8pt)[换能器], anchor: "west")
  draw.content(P(372, 466), text(size: 8pt)[固定], anchor: "west")
  draw.content(P(372, 488), text(size: 8pt)[支架], anchor: "west")
  draw.line(P(368, 456), P(168, 358), stroke: 0.6pt + ink)

  // ==================== 中图：侧视图 ====================
  // BNC 接头
  draw.rect(P(430, 252), P(466, 286), stroke: mid, fill: white)
  draw.rect(P(466, 246), P(490, 292), stroke: mid, fill: white)
  draw.line(P(436, 262), P(486, 262), stroke: thin)
  draw.line(P(436, 276), P(486, 276), stroke: thin)
  draw.content(P(430, 310), text(size: 8pt)[BNC], anchor: "west")
  // 主体（阶梯圆柱剖面）
  draw.line(
    P(490, 96), P(532, 96), P(532, 128), P(548, 128), P(548, 418), P(532, 418),
    P(532, 446), P(490, 446),
    stroke: mid, close: true, fill: white,
  )
  draw.line(P(490, 128), P(520, 128), stroke: thin)
  draw.line(P(490, 418), P(520, 418), stroke: thin)
  draw.line(P(490, 262), P(532, 262), stroke: center)
  // 内部振膜与支架（剖面线）
  draw.rect(P(512, 196), P(548, 330), stroke: mid, fill: white)
  hatch-rect(512, 196, 530, 330, step: 11)
  draw.rect(P(530, 220), P(548, 300), stroke: 0.7pt + ink, fill: white)
  // 右侧引出的中心电极
  draw.rect(P(618, 214), P(650, 288), stroke: mid, fill: white)
  draw.line(P(548, 252), P(618, 252), stroke: thin)
  draw.line(P(600, 232), P(618, 252), stroke: 0.6pt + ink)
  draw.content(P(628, 132), text(size: 8pt)[1266 装填], anchor: "west")
  draw.content(P(628, 154), text(size: 8pt)[环氧树脂], anchor: "west")
  draw.line(P(624, 140), P(548, 200), stroke: 0.6pt + ink)
  draw.content(P(632, 252), text(size: 8pt)[中心], anchor: "west")
  draw.content(P(632, 274), text(size: 8pt)[电极], anchor: "west")
  draw.content(P(586, 348), text(size: 8pt)[换能器], anchor: "west")
  draw.content(P(586, 370), text(size: 8pt)[固定], anchor: "west")
  draw.content(P(586, 392), text(size: 8pt)[支架], anchor: "west")
  draw.line(P(582, 360), P(548, 330), stroke: 0.6pt + ink)

  // ==================== 右图：谐振腔剖面 ====================
  // 外壳（U 形剖面）
  draw.line(
    P(786, 66), P(796, 66), P(796, 100), P(990, 100), P(990, 66), P(1000, 66),
    P(1000, 496), P(786, 496),
    stroke: mid, close: true, fill: white,
  )
  // 内腔
  draw.line(P(828, 128), P(958, 128), P(958, 372), P(828, 372), close: true, stroke: mid, fill: white)
  // 顶部与底部剖面线
  let k = 0
  while k < 20 {
    draw.line(P(788 + k * 11, 100), P(798 + k * 11, 66), stroke: 0.4pt + ink)
    draw.line(P(788 + k * 11, 496), P(798 + k * 11, 452), stroke: 0.4pt + ink)
    draw.line(P(788 + k * 11, 452), P(798 + k * 11, 410), stroke: 0.4pt + ink)
    k += 1
  }
  // 注胶线（顶部中央竖缝）
  draw.line(P(920, 62), P(920, 100), stroke: mid)
  draw.line(P(926, 62), P(926, 100), stroke: mid)
  // O 形圈座（四角小黑块）
  for (ox, oy) in ((804, 108), (974, 108), (804, 358), (974, 358)) {
    draw.rect(P(ox, oy), P(ox + 18, oy + 10), stroke: 0.5pt + ink, fill: ink)
  }
  // 尺寸 L（横向）与 a（纵向）
  draw.line(P(835, 176), P(952, 176), stroke: thin)
  draw.line(P(835, 170), P(835, 182), stroke: thin)
  draw.line(P(952, 170), P(952, 182), stroke: thin)
  draw.line(P(835, 176), P(846, 172), stroke: thin)
  draw.line(P(835, 176), P(846, 180), stroke: thin)
  draw.line(P(952, 176), P(941, 172), stroke: thin)
  draw.line(P(952, 176), P(941, 180), stroke: thin)
  draw.content(P(890, 160), text(size: 10pt)[L], anchor: "center")
  draw.line(P(912, 198), P(912, 332), stroke: thin)
  draw.line(P(906, 198), P(918, 198), stroke: thin)
  draw.line(P(906, 332), P(918, 332), stroke: thin)
  draw.line(P(912, 198), P(908, 210), stroke: thin)
  draw.line(P(912, 198), P(916, 210), stroke: thin)
  draw.line(P(912, 332), P(908, 320), stroke: thin)
  draw.line(P(912, 332), P(916, 320), stroke: thin)
  draw.content(P(890, 266), text(size: 10pt)[a], anchor: "center")

  // 右侧/上方文字标注
  draw.content(P(954, 16), text(size: 8pt)[环氧密封], anchor: "start")
  draw.content(P(954, 38), text(size: 8pt)[填充线], anchor: "start")
  draw.line(P(944, 28), P(923, 66), stroke: 0.6pt + ink)
  draw.content(P(648, 26), text(size: 8pt)[铟], anchor: "start")
  draw.content(P(648, 46), text(size: 8pt)[O 形圈座], anchor: "start")
  draw.line(P(712, 34), P(804, 110), stroke: 0.6pt + ink)
  draw.content(P(1000, 252), text(size: 8pt)[谐振器], anchor: "start")
  draw.content(P(1000, 274), text(size: 8pt)[壳体], anchor: "start")
  draw.line(P(996, 262), P(1000, 200), stroke: 0.6pt + ink)
})
