// =====================================================================
// 图 2.9 —— 曼哈顿的居住隔离：2018 年曼哈顿各人口普查区黑人家庭比例
// 原图：pipeline_typst/allocationmicro/figures/fig2_9.png（882×1480 px）
// 来源：Sethi and Somanathan [89]，使用美国社区调查 2018 年街区数据。
// 8 级色标：0–5%、5–10%、10–15%、15–20%、20–40%、40–60%、60–80%、80–100%；
// 中央白色矩形为中央公园。本图为手工矢量重绘：按原图分布逐区着色。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 882
#let H = 1480
#let u = 10 / W
#set page(width: 10cm, height: H * u * 1cm, margin: 0pt)

// 8 级色标（由深到浅）
#let c0 = rgb("#222f5b")
#let c1 = rgb("#2b3e7a")
#let c2 = rgb("#31489b")
#let c3 = rgb("#3c5ab5")
#let c4 = rgb("#4a9cc7")
#let c5 = rgb("#7fc9b5")
#let c6 = rgb("#e6e6b0")
#let c7 = rgb("#fcfbe0")
#let ctract = (c0, c1, c2, c3, c4, c5, c6, c7)
#let cgray = rgb("#5c5c5c")

// 局部坐标（s 横向、t 沿岛轴向上）→ 页面像素坐标（岛屿向右上方倾斜）
#let ox = 155
#let oy = 1390
#let L2P(s, t) = (ox + 0.937 * (s - 100) + 0.35 * t, oy + 0.35 * (s - 100) - 0.937 * t)

// 岛屿半宽随 t 的变化（手工量取）
#let hw-list = ((0, 30), (40, 72), (120, 122), (250, 156), (400, 150), (600, 134),
               (800, 120), (950, 100), (1100, 86), (1220, 72), (1310, 56), (1380, 38), (1430, 8))
#let hw(t) = {
  let i = 0
  while i < hw-list.len() - 2 and hw-list.at(i + 1).at(0) < t { i += 1 }
  let a = hw-list.at(i)
  let b = hw-list.at(calc.min(i + 1, hw-list.len() - 1))
  let f = calc.min(1, calc.max(0, (t - a.at(0)) / (b.at(0) - a.at(0))))
  a.at(1) + (b.at(1) - a.at(1)) * f
}

// 根据位置挑选色级（近似重现原图：上城深蓝、哈莱姆浅黄、东侧青绿、中下城深蓝）
#let pick(t, sf, row, col, nc) = {
  if t > 1395 { return c7 }
  if t > 1300 {
    if sf > 0.66 { return c4 }
    return if sf > 0.42 { c1 } else { c0 }
  }
  if t > 1160 {
    if sf > 0.72 { return c4 }
    if sf > 0.5 { return c2 }
    return c0
  }
  if t > 980 {
    if sf > 0.78 { return c4 }
    if sf > 0.5 { return c6 }
    return c0
  }
  if t > 830 {
    if sf > 0.74 { return c5 }
    if sf > 0.36 { return c6 }
    if sf > 0.22 { return c2 }
    return c0
  }
  if t > 660 {
    if sf > 0.78 { return c5 }
    if sf > 0.42 { return c6 }
    return c0
  }
  if t > 445 {
    // 中央公园两侧
    if sf > 0.72 { return c5 }
    if sf > 0.40 { return c4 }
    return c0
  }
  if t > 330 {
    if sf > 0.66 { return c4 }
    if sf > 0.45 { return c1 }
    if calc.rem(row * 7 + col * 3, 13) == 0 { return c2 }
    return c0
  }
  if t > 190 {
    if sf > 0.7 { return c2 }
    if sf < 0.18 { return c2 }
    if calc.rem(row + col, 4) == 0 { return c1 }
    return c0
  }
  // 下端（下东区/金融区）
  if t < 95 and sf > 0.6 { return c4 }
  if t < 95 and sf > 0.45 { return c3 }
  if t < 145 and sf < 0.2 { return c3 }
  if sf > 0.8 { return c4 }
  if calc.rem(row * 3 + col, 5) == 0 { return c2 }
  c0
}

#canvas({
  bg(W, H, u)

  // ---------- 图例 ----------
  draw.content(P(26, 20, u), anchor: "west", text(font: pfont, size: 8.5pt)[黑人家庭])
  let labels = ("0% to 5%", "5% to 10%", "10% to 15%", "15% to 20%",
                "20% to 40%", "40% to 60%", "60% to 80%", "80% to 100%")
  for (i, lab) in labels.enumerate() {
    let yy = 30 + i * 22
    draw.rect(P(26, yy, u), P(50, yy + 18, u), fill: ctract.at(i), stroke: (paint: cgray, thickness: lw(1.4, u)))
    draw.content(P(56, yy + 9, u), anchor: "west", text(font: pfont, size: 7pt)[#lab])
  }

  // ---------- 岛屿轮廓（白底） ----------
  let outline = ()
  for k in range(0, 41) {
    let t = k / 40 * 1430
    let pt = L2P(100 - hw(t), t)
    outline.push(pt)
  }
  for k in range(0, 41) {
    let t = (1 - k / 40) * 1430
    let pt = L2P(100 + hw(t), t)
    outline.push(pt)
  }
  draw.line(..tr(outline, u), close: true, fill: white, stroke: (paint: cgray, thickness: lw(1.6, u)))

  // ---------- 人口普查区（局部网格逐块填色） ----------
  let rowH = 39.0
  let rowGap = 2.2
  let tStart = 5.0
  let nrow = int((1430 - tStart) / (rowH + rowGap))
  for row in range(nrow) {
    let ta = tStart + row * (rowH + rowGap)
    let tb = ta + rowH
    let tm = (ta + tb) / 2
    let h = calc.min(hw(ta), hw(tb))
    let sL = 100 - h + 2.0
    let sR = 100 + h - 2.0
    let w = sR - sL
    if w < 12 { continue }
    let nc = if w >= 250 { 10 } else if w >= 200 { 9 } else if w >= 155 { 8 } else if w >= 115 { 7 } else if w >= 80 { 6 } else { 5 }
    let cw = (w - (nc - 1) * 1.6) / nc
    // 中央公园所在的 t 区间：跳过公园占据的列，改为白色长条
    let inPark = tm > 450 and tm < 700
    for col in range(nc) {
      let sa = sL + col * (cw + 1.6)
      let sb = sa + cw
      if inPark and sb > 52 and sa < 148 { continue }
      let sf = (sa + sb) / 2 - sL
      let sf = sf / w
      let colr = pick(tm, sf, row, col, nc)
      let quad = (L2P(sa, ta), L2P(sb, ta), L2P(sb, tb), L2P(sa, tb))
      draw.line(..tr(quad, u), close: true, fill: colr, stroke: (paint: cgray, thickness: lw(1.1, u)))
    }
    // 中央公园：横跨两列的白色长条
    if inPark {
      let pa = 52
      let pb = 148
      let quad = (L2P(pa, ta), L2P(pb, ta), L2P(pb, tb), L2P(pa, tb))
      draw.line(..tr(quad, u), close: true, fill: white, stroke: (paint: cgray, thickness: lw(1.1, u)))
    }
  }
})
