// =====================================================================
// 图 11.17 —— 哈桑卢：带有金银花（忍冬）贴花的银烧杯（1977 年冬季以后：图 1）
// 原图：figures/fig_11.17.jpg（979×683）
// 说明：展开的扇形杯壁：上缘与下缘为弧形，两侧外撇；自上而下：
//   1) 上缘忍冬纹带（连弧 + 棕榈叶/花苞贴花）；
//   2) 凸棱带（平行线）；
//   3) 主浮雕带：左侧行马 + 双人战车（弓手驾车）、两名对向持器人物、
//      右侧立马、最右弓手；
//   4) 凸棱带；5) 第二浮雕带：牵引者与两只牡羊/狮形兽、右端羚羊；
//   6) 凸棱带 + 下缘忍冬纹带。
//   忍冬纹以重复的连弧 + 花苞示意；人物与动物为简化线描。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 979
#let H = 683
#let u = 17.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 17.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 6pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let dark = rgb("#444444")

// 上缘弧：y = 15 + k (x-490)^2
#let topy(x) = 15 + 0.000598 * (x - 490) * (x - 490)
// 左边线、右边线（由 y 求 x）
#let xl(y) = 15 + 0.57 * (y - 150)
#let xr(y) = 965 - 0.53 * (y - 160)
// 下缘弧
#let boty(x) = 650 + 0.0004 * (x - 500) * (x - 500)

// 沿上缘偏移 off 画曲线（在 [x0,x1] 区间内）
#let band(off, x0: 25, x1: 955, th: 0.7pt, col: ink) = {
  let pts = ()
  let n = 40
  for i in range(n + 1) {
    let xx = x0 + (x1 - x0) * i / n
    pts.push((xx, topy(xx) + off))
  }
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  draw.line(..arr, stroke: (paint: col, thickness: th, join: "round"))
}

// 折线
#let pl(pts, th: 0.7pt, col: ink, close: false, fill: none) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  draw.line(close: close, ..arr, stroke: (paint: col, thickness: th), fill: fill)
}
// 实心多边形
#let sol(pts, col) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  draw.line(close: true, ..arr, fill: col, stroke: none)
}
// 椭圆
#let ell(x, y, rx, ry, th: 0.7pt, fill: white) = {
  draw.circle(P(x, y), radius: (rx * L, ry * L), fill: fill, stroke: (paint: ink, thickness: th))
}
// 斜线小排线
#let hatch(x0, y0, x1, y1, step: 5, col: dark) = {
  let n = int(((x1 - x0) + (y1 - y0)) / step)
  for i in range(n) {
    let t = i * step
    let xa = x0 + calc.max(0, t - (y1 - y0))
    let xb = x0 + calc.min(t, x1 - x0)
    let ya = y0 + calc.max(0, t - (x1 - x0))
    let yb = y0 + calc.min(t, y1 - y0)
    draw.line(P(xa, yb), P(xb, ya), stroke: (paint: col, thickness: 0.45pt))
  }
}

// 忍冬纹带：沿上缘偏移 off 处排列连弧 + 花苞（花苞位于弧间凹处，向上突出）
#let honeysuckle(off, x0: 40, x1: 940, step: 60, h: 38, base: ink) = {
  let n = int((x1 - x0) / step)
  for i in range(n) {
    let xa = x0 + i * step
    let xb = xa + step
    let ya = topy(xa) + off
    let yb = topy(xb) + off
    let xm = (xa + xb) / 2
    let ym = topy(xm) + off
    // 连弧（两个反向半圆组成 S 形卷草）
    pl(((xa, ya), (xa + step * 0.3, ya - h * 0.55), (xm, ya - h * 0.75), (xb - step * 0.1, yb - h * 0.2), (xb, yb)), th: 1.6pt, col: base)
    // 填充的卷草茎（小实心）
    sol(((xa + step * 0.25, ya - h * 0.2), (xa + step * 0.5, ya - h * 0.5), (xa + step * 0.75, ya - h * 0.2), (xa + step * 0.5, ya - h * 0.1)), base)
    // 花苞（棕榈叶/莲瓣）：三片叶
    pl(((xm, ym - h * 0.55), (xm, ym - h * 1.55)), th: 1.5pt, col: base)
    pl(((xm, ym - h * 1.2), (xm - 12, ym - h * 1.55), (xm - 16, ym - h * 1.2)), th: 1.3pt, col: base)
    pl(((xm, ym - h * 1.2), (xm + 12, ym - h * 1.55), (xm + 16, ym - h * 1.2)), th: 1.3pt, col: base)
    pl(((xm, ym - h * 1.45), (xm - 5, ym - h * 1.7), (xm + 5, ym - h * 1.7)), th: 1.3pt, col: base)
  }
}

// 简化四足兽：cx, cy 躯干中心，s 尺度，kind: "horse"/"ram"/"deer"/"lion"
#let beast(cx, cy, s: 1, kind: "马", face: -1) = {
  // 躯干
  ell(cx, cy, 42 * s, 18 * s, th: 0.8pt, fill: rgb("#fbfbfb"))
  // 颈与头（face=-1 朝左，face=1 朝右）
  let fx = cx + face * 34 * s
  pl(((fx, cy - 8 * s), (cx + face * 58 * s, cy - 46 * s), (cx + face * 72 * s, cy - 44 * s), (cx + face * 78 * s, cy - 34 * s), (cx + face * 62 * s, cy - 30 * s), (cx + face * 46 * s, cy - 6 * s)), th: 0.8pt, close: true, fill: rgb("#fbfbfb"))
  // 耳
  pl(((cx + face * 64 * s, cy - 44 * s), (cx + face * 68 * s, cy - 54 * s), (cx + face * 58 * s, cy - 46 * s)), th: 0.7pt, close: true, fill: ink)
  // 眼
  draw.circle(P(cx + face * 64 * s, cy - 38 * s), radius: 2 * s * L, fill: ink, stroke: none)
  // 鬃毛/角
  if kind == "ram" {
    pl(((cx + face * 56 * s, cy - 40 * s), (cx + face * 40 * s, cy - 36 * s), (cx + face * 36 * s, cy - 22 * s), (cx + face * 48 * s, cy - 26 * s)), th: 1.4pt)
  } else if kind == "鹿" {
    draw.line(P(cx + face * 66 * s, cy - 48 * s), P(cx + face * 70 * s, cy - 74 * s), stroke: (paint: ink, thickness: 1.2pt))
    draw.line(P(cx + face * 70 * s, cy - 74 * s), P(cx + face * 82 * s, cy - 84 * s), stroke: (paint: ink, thickness: 1.2pt))
    draw.line(P(cx + face * 70 * s, cy - 74 * s), P(cx + face * 60 * s, cy - 86 * s), stroke: (paint: ink, thickness: 1.2pt))
  }
  // 腿（四腿）
  for i in range(4) {
    let lx = cx + (-26 + i * 17) * s
    draw.line(P(lx, cy + 12 * s), P(lx + (if i < 2 { face * 5 } else { -face * 4 }) * s, cy + 56 * s), stroke: (paint: ink, thickness: 1.3pt))
  }
  // 尾
  if kind == "狮" {
    draw.line(P(cx - face * 42 * s, cy - 4 * s), P(cx - face * 56 * s, cy - 26 * s), P(cx - face * 50 * s, cy - 44 * s), stroke: (paint: ink, thickness: 1.6pt))
  } else {
    draw.line(P(cx - face * 42 * s, cy - 6 * s), P(cx - face * 48 * s, cy + 20 * s), stroke: (paint: ink, thickness: 1.2pt))
  }
  // 鞍/躯干纹（排线）
  hatch(cx - 24 * s, cy - 14 * s, cx + 18 * s, cy + 12 * s, step: 7, col: dark)
}

// 人物：x 中心，by 脚底，h 身高；arm: "bow"/"fwd"/"up"/"staff"
#let person(x, by, h: 120, arm: "fwd", robe: true) = {
  let hy = by - h
  if robe {
    pl(((x - 10, hy + 20), (x + 10, hy + 20), (x + 16, by), (x - 16, by)), th: 0.8pt, close: true, fill: rgb("#fbfbfb"))
    for i in range(3) {
      draw.line(P(x - 7 + i * 7, hy + 36), P(x - 9 + i * 7, by - 4), stroke: (paint: ink, thickness: 0.45pt))
    }
    // 裙摆排线
    hatch(x - 10, hy + 52, x + 10, by - 4, step: 5, col: dark)
  } else {
    pl(((x - 8, hy + 18), (x + 8, hy + 18), (x + 10, hy + 46), (x - 10, hy + 46)), th: 0.8pt, close: true, fill: rgb("#fbfbfb"))
    draw.line(P(x - 5, hy + 46), P(x - 6, by), stroke: (paint: ink, thickness: 1.3pt))
    draw.line(P(x + 5, hy + 46), P(x + 6, by), stroke: (paint: ink, thickness: 1.3pt))
  }
  // 头
  ell(x, hy + 9, 7, 8)
  // 头发/头巾
  sol(((x - 8, hy + 4), (x - 10, hy + 16), (x - 2, hy + 16), (x + 2, hy + 4)), ink)
  // 须
  sol(((x + 2, hy + 11), (x + 8, hy + 13), (x + 9, hy + 20), (x + 3, hy + 22)), ink)
  // 手臂
  if arm == "弓" {
    draw.line(P(x + 8, hy + 26), P(x + 30, hy + 26), stroke: (paint: ink, thickness: 1.2pt))
    pl(((x + 30, hy + 4), (x + 42, hy + 26), (x + 30, hy + 48)), th: 1.2pt)
    draw.line(P(x + 18, hy + 26), P(x + 44, hy + 26), stroke: (paint: ink, thickness: 0.6pt))
  } else if arm == "up" {
    draw.line(P(x + 8, hy + 24), P(x + 22, hy + 2), stroke: (paint: ink, thickness: 1.2pt))
  } else if arm == "staff" {
    draw.line(P(x + 12, hy + 20), P(x + 16, by), stroke: (paint: ink, thickness: 1.2pt))
  } else {
    draw.line(P(x + 8, hy + 26), P(x + 26, hy + 38), stroke: (paint: ink, thickness: 1.2pt))
  }
}

// 车轮
#let wheel(cx, cy, r: 26) = {
  draw.circle(P(cx, cy), radius: r * L, stroke: (paint: ink, thickness: 1.4pt))
  draw.circle(P(cx, cy), radius: (r - 4) * L, stroke: (paint: ink, thickness: 0.6pt))
  for i in range(8) {
    let a = 2 * calc.pi * i / 8
    draw.line(P(cx, cy), P(cx + (r - 4) * calc.cos(a), cy + (r - 4) * calc.sin(a)), stroke: (paint: ink, thickness: 0.7pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 杯壁轮廓（扇形） ====================
  // 上缘
  band(0, x0: 15, x1: 965, th: 1.0pt)
  // 左侧边、右侧边
  pl(((15, 150), (90, 300), (190, 480), (300, 650)), th: 1.0pt)
  pl(((965, 160), (890, 310), (800, 490), (700, 650)), th: 1.0pt)
  // 下缘
  let botp = ()
  for i in range(41) {
    let xx = 300 + 400 * i / 40
    botp.push((xx, boty(xx)))
  }
  pl(botp, th: 1.0pt)

  // ==================== 1) 上缘忍冬纹带 ====================
  band(78, x0: 40, x1: 940, th: 0.8pt)
  honeysuckle(80, x0: 40, x1: 940, step: 60, h: 40)
  // 凸棱带（平行线 + 排线）
  band(112, x0: 46, x1: 934, th: 0.7pt)
  band(132, x0: 52, x1: 928, th: 0.7pt)
  hatch(60, 120, 420, 150, step: 6, col: dark)
  hatch(600, 112, 920, 160, step: 7, col: dark)

  // ==================== 2) 主浮雕带（战车与人物） ====================
  // 左：行马（朝右）
  beast(180, 232, s: 1.05, kind: "马", face: 1)
  // 战车与双人（弓手 + 驾车者）
  // 车厢
  pl(((300, 160), (336, 156), (340, 214), (302, 218)), th: 0.8pt, close: true, fill: rgb("#f0f0f0"))
  hatch(304, 160, 336, 214, step: 6, col: dark)
  wheel(340, 226, r: 26)
  // 驾车者（站立车厢内，持弓）
  person(322, 214, h: 100, arm: "弓", robe: false)
  // 缰绳与辕
  draw.line(P(300, 200), P(220, 210), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(286, 150), P(236, 190), stroke: (paint: ink, thickness: 0.9pt))
  // 中左：两名对向人物（一人举杯/器，一人持物）
  person(430, 258, h: 122, arm: "up", robe: false)
  person(500, 258, h: 122, arm: "fwd", robe: false)
  // 两人之间的器物（屈臂/长杖）
  draw.line(P(452, 190), P(486, 190), stroke: (paint: ink, thickness: 1.0pt))
  // 右侧立马（朝左）
  beast(620, 212, s: 1.05, kind: "马", face: -1)
  // 马鞍/缰
  draw.line(P(560, 180), P(590, 168), stroke: (paint: ink, thickness: 0.8pt))
  // 最右弓手（朝右，拉弓）
  person(842, 250, h: 128, arm: "弓", robe: false)
  // 弓手的长杖/掷矛
  draw.line(P(820, 160), P(760, 168), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(760, 168), P(752, 160), stroke: (paint: ink, thickness: 1.0pt))

  // 凸棱带 2
  band(300, x0: 110, x1: 880, th: 0.7pt)
  band(322, x0: 120, x1: 874, th: 0.7pt)
  hatch(150, 320, 380, 352, step: 6, col: dark)
  hatch(560, 320, 840, 360, step: 7, col: dark)

  // ==================== 3) 第二浮雕带（牵兽者与动物） ====================
  // 左端小兽（局部，朝右）
  beast(150, 470, s: 0.8, kind: "ram", face: 1)
  // 右向人物（牵兽，举手）
  person(228, 508, h: 116, arm: "up", robe: false)
  // 第一只牡羊（朝左）
  beast(318, 452, s: 1.05, kind: "ram", face: -1)
  // 第二只兽（朝右，颈部有鬃/卷角）
  beast(470, 432, s: 1.1, kind: "狮", face: 1)
  // 背向人物（弯腰牵引）
  person(648, 496, h: 118, arm: "fwd", robe: false)
  // 牵绳
  draw.line(P(232, 436), P(292, 420), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(620, 430), P(560, 420), stroke: (paint: ink, thickness: 0.9pt))
  // 右端羚羊（朝左，长角）
  beast(760, 470, s: 0.9, kind: "鹿", face: -1)

  // 凸棱带 3
  band(430, x0: 200, x1: 800, th: 0.7pt)
  band(452, x0: 210, x1: 794, th: 0.7pt)
  hatch(240, 470, 500, 510, step: 6, col: dark)
  hatch(520, 460, 760, 510, step: 7, col: dark)

  // ==================== 4) 下缘忍冬纹带 ====================
  // 下部带宽收窄：沿中轴（斜线）手工排列一排忍冬纹
  for i in range(9) {
    let cx = 330 + i * 40
    let cy = 560 - (i - 4) * (i - 4) * 1.2
    // 连弧
    pl(((cx - 20, cy + 22), (cx - 12, cy), (cx, cy - 12), (cx + 12, cy), (cx + 20, cy + 22)), th: 1.6pt, col: ink)
    sol(((cx - 10, cy + 6), (cx, cy - 8), (cx + 10, cy + 6), (cx, cy + 12)), ink)
    // 花苞
    pl(((cx, cy - 14), (cx, cy - 32)), th: 1.4pt, col: ink)
    pl(((cx, cy - 24), (cx - 9, cy - 34), (cx - 12, cy - 24)), th: 1.2pt, col: ink)
    pl(((cx, cy - 24), (cx + 9, cy - 34), (cx + 12, cy - 24)), th: 1.2pt, col: ink)
  }
  // 下部边界弧线
  for (off, f) in ((0, 1.0), (8, 1.0)) {
    let pts = ()
    for i in range(31) {
      let xx = 320 + 380 * i / 30
      pts.push((xx, 520 + (xx - 500) * (xx - 500) * 0.0012 + off))
    }
    pl(pts, th: 0.9pt)
  }
})
