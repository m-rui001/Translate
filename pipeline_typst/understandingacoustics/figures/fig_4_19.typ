// =====================================================================
// 图 4.19 —— 螺旋弹簧与悬臂刀片式弹性元件（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_19.png（717×486 px）
//
// 左：圆柱螺旋弹簧的圈（截面为阴影圆，半径 R，线径 d）；
// 右：四层悬臂弯刀形簧片（板厚/宽度 2b，悬伸长度 R，左端固定块阴影）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 717
#let H = 486
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.4pt)
#let thin = stroke(paint: ink, thickness: 1.0pt)
#let arrow = (end: "stealth", scale: 0.75)

// 阴影圆
#let hatched-circle(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, stroke: st, fill: white)
  let yy = cy - r + 5
  while yy < cy + r {
    let t = (yy - cy) / r
    let half = r * calc.sqrt(calc.max(0, 1 - t * t))
    if half > 1 {
      draw.line(P(cx - half, yy), P(cx + half, yy), stroke: thin)
    }
    yy += 7
  }
}

// 阴影矩形
#let hatched-rect(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), stroke: st, fill: white)
  let i = 0
  while i < 60 {
    let x = x0 + i * 8
    let p1 = (x, y1)
    let p2 = (x + (y1 - y0), y0)
    // 裁剪到矩形内（逐参数求交）
    let ax = calc.max(x0, calc.min(x1, p1.at(0)))
    let ay = if ax <= x { y1 } else { y1 - (ax - x) }
    let bx = calc.max(x0, calc.min(x1, p2.at(0)))
    let by = y0 + (bx - x)
    if ax < x1 and bx > x0 {
      draw.line(P(calc.max(ax, x0), ay), P(calc.min(bx, x1), by), stroke: thin)
    }
    i += 1
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：螺旋弹簧 =================
  // 竖向轴线
  draw.line(P(132, 45), P(132, 400), stroke: thin)
  draw.line(P(132, 45), P(132, 8), stroke: st, mark: arrow)
  // 左右交替的线圈圆
  let rc = 29
  let rights = (115, 215, 315, 430)
  let lefts = (170, 270, 365)
  // 顶部水平线
  draw.line(P(28, 100), P(213, 100), stroke: st)
  for i in rights.enumerate() {
    let (k, yy) = i
    hatched-circle(213, yy, rc)
    if k < rights.len() - 1 {
      // 斜连线：右圈顶部 → 左圈顶部
      draw.line(P(188, yy - 10), P(60, lefts.at(k) + 26), stroke: st)
      draw.line(P(182, yy + 6), P(64, lefts.at(k) - 26), stroke: st)
    }
  }
  for (k, yy) in lefts.enumerate() {
    hatched-circle(33, yy, rc)
    // 斜连线：左圈顶部 → 下一右圈
    draw.line(P(60, yy - 24), P(190, rights.at(k + 1) + 22), stroke: st)
    draw.line(P(60, yy + 22), P(185, rights.at(k + 1) - 10), stroke: st)
  }
  // 底部收尾弧（半圆小弧）
  draw.line(P(60, 415), P(213, 430), stroke: st)
  let tail = ()
  for i in range(0, 21) {
    let a = (180 * i / 20) * 1deg
    tail.push(P(190 + 25 * calc.cos(a), 420 + 22 * calc.sin(a)))
  }
  draw.line(..tail, stroke: st)

  // 轴线底部箭头
  draw.line(P(132, 300), P(132, 425), stroke: st, mark: arrow)

  // 尺寸 d
  draw.line(P(232, 294), P(330, 294), stroke: thin)
  draw.line(P(232, 360), P(330, 360), stroke: thin)
  draw.line(P(285, 272), P(285, 292), stroke: thin, mark: (end: "stealth", scale: 0.6))
  draw.line(P(285, 388), P(285, 362), stroke: thin, mark: (end: "stealth", scale: 0.6))
  draw.content(P(285, 328), text(size: 11pt, fill: ink, font: "Times New Roman", style: "italic")[d], anchor: "center")

  // 尺寸 R
  draw.line(P(132, 440), P(132, 480), stroke: thin)
  draw.line(P(213, 440), P(213, 480), stroke: thin)
  draw.line(P(140, 466), P(205, 466), stroke: thin, mark: (start: "stealth", end: "stealth", scale: 0.7))
  draw.content(P(172, 466), text(size: 12pt, fill: ink, font: "Times New Roman", style: "italic")[R], anchor: "center")

  // ================= 右：悬臂刀片 =================
  // 竖向轴线
  draw.line(P(520, 40), P(520, 482), stroke: thin)
  draw.line(P(520, 42), P(520, 4), stroke: st, mark: arrow)
  // 右侧固定块（4 个）
  let rblocks = ((90, 160), (190, 258), (290, 358), (390, 458))
  for (y0, y1) in rblocks { hatched-rect(585, y0, 635, y1) }
  // 左侧固定块（4 个）
  hatched-rect(408, 95, 478, 112)
  hatched-rect(408, 140, 478, 202)
  hatched-rect(408, 240, 478, 300)
  hatched-rect(408, 338, 478, 398)
  draw.line(P(408, 100), P(408, 440), stroke: thin)
  // 底部小楔块
  draw.line(P(528, 422), P(635, 422), stroke: st)
  draw.line(P(528, 422), P(585, 415), stroke: st)
  draw.line(P(585, 415), P(635, 415), stroke: st)
  // 四片弯刀形簧片（上表面直、下表面下凹的楔形）
  // 第 1 片（顶部细片）
  draw.line(P(478, 96), P(585, 92), stroke: st)
  draw.line(P(585, 92), P(585, 160), stroke: st)
  // 第 2~4 片
  for (yb, yt) in ((168, 196), (266, 296), (366, 396)) {
    let top = ()
    let bot = ()
    for i in range(0, 21) {
      let t = i / 20
      let x = 478 + (585 - 478) * t
      top.push(P(x, yb + (yt - yb) * t))
      bot.push(P(x, yb + 44 + (yt + 58 - yb - 44) * t - 18 * calc.sin(calc.pi * t)))
    }
    draw.line(..(top + bot.rev()), close: true, stroke: st, fill: white)
  }
  // 第 1 片下边缘弧
  let b1 = ()
  for i in range(0, 21) {
    let t = i / 20
    let x = 478 + 107 * t
    b1.push(P(x, 108 + 20 * t + 8 * calc.sin(calc.pi * t)))
  }
  draw.line(..b1, stroke: st)

  // 顶部 2b 尺寸
  draw.line(P(570, 18), P(570, 92), stroke: thin)
  draw.line(P(635, 18), P(635, 92), stroke: thin)
  draw.line(P(535, 35), P(566, 35), stroke: thin, mark: (end: "stealth", scale: 0.7))
  draw.line(P(670, 35), P(639, 35), stroke: thin, mark: (end: "stealth", scale: 0.7))
  draw.content(P(602, 32), text(size: 11pt, fill: ink, font: "Times New Roman")[2b], anchor: "center")

  // 右侧 2b 尺寸
  draw.line(P(652, 280), P(688, 280), stroke: thin)
  draw.line(P(652, 350), P(688, 350), stroke: thin)
  draw.line(P(672, 256), P(672, 278), stroke: thin, mark: (end: "stealth", scale: 0.6))
  draw.line(P(672, 374), P(672, 352), stroke: thin, mark: (end: "stealth", scale: 0.6))
  draw.content(P(700, 316), text(size: 11pt, fill: ink, font: "Times New Roman")[2b], anchor: "center")

  // 底部 R 尺寸
  draw.line(P(520, 440), P(520, 482), stroke: thin)
  draw.line(P(608, 440), P(608, 482), stroke: thin)
  draw.line(P(528, 466), P(600, 466), stroke: thin, mark: (start: "stealth", end: "stealth", scale: 0.7))
  draw.content(P(565, 466), text(size: 12pt, fill: ink, font: "Times New Roman", style: "italic")[R], anchor: "center")
})
