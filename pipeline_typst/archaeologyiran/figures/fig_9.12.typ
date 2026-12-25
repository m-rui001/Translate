// =====================================================================
// 图 9.12 —— 绿泥石（chlorite）雕花高足杯/碗及其刻纹线描与实物照片
// 原图：figures/fig_9.12.jpg（1041×484）
// 说明：上排为两段刻纹展开线描：左段两只长角羱羊与棕榈/莲枝；右段为
//       密集的兽、鸟、蛇与植物交织带。下排为四件深灰绿石雕高足杯
//       （喇叭形圈足），器壁满饰减地浮雕：长角兽、棕榈、莲枝等。
//       以灰笑石色块 + 浅刻线 + 深阴影示意，无文字标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1041
#let H = 484
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let stone = rgb("#5a5a58")
#let stoned = rgb("#3a3a38")
#let stonel = rgb("#8a8a86")
#let inc = rgb("#c8c8c2")
#let ln = (paint: ink, thickness: 0.7pt)

// 羱羊（长角，侧视向左；线描或浮雕浅线）
#let ibex(x, y, s: 1, line-only: true, col: ink, lw: 0.8pt) = {
  let c = if line-only { none } else { col }
  // 躯干
  draw.line(P(x, y - 6 * s), P(x - 18 * s, y - 12 * s), P(x - 36 * s, y - 8 * s), P(x - 42 * s, y + 2 * s),
    P(x - 34 * s, y + 10 * s), P(x - 12 * s, y + 10 * s), P(x + 4 * s, y + 4 * s), close: true,
    fill: c, stroke: (paint: if line-only { ink } else { col }, thickness: lw))
  // 腿
  for dx in (-30, -22, -14, -4) {
    draw.line(P(x + dx * s, y + 8 * s), P(x + (dx - 1) * s, y + 26 * s), stroke: (paint: if line-only { ink } else { col }, thickness: lw))
  }
  // 颈、头（朝左）
  draw.line(P(x - 32 * s, y - 8 * s), P(x - 44 * s, y - 26 * s), P(x - 52 * s, y - 26 * s), P(x - 46 * s, y - 12 * s),
    stroke: (paint: if line-only { ink } else { col }, thickness: lw * 1.6))
  // 长卷角（两道弧）
  draw.hobby(P(x - 48 * s, y - 30 * s), P(x - 62 * s, y - 42 * s), P(x - 76 * s, y - 36 * s), P(x - 72 * s, y - 24 * s),
    stroke: (paint: if line-only { ink } else { col }, thickness: lw * 1.1))
  draw.hobby(P(x - 46 * s, y - 32 * s), P(x - 58 * s, y - 46 * s), P(x - 72 * s, y - 42 * s),
    stroke: (paint: if line-only { ink } else { col }, thickness: lw * 0.9))
  // 尾
  draw.line(P(x + 2 * s, y - 4 * s), P(x + 8 * s, y - 10 * s), stroke: (paint: if line-only { ink } else { col }, thickness: lw))
}
// 棕榈/莲枝（扇形）
#let palmette(x, y, s: 1, line-only: true, col: ink, lw: 0.8pt) = {
  let c = if line-only { ink } else { col }
  // 中心茎
  draw.line(P(x, y), P(x, y + 14 * s), stroke: (paint: c, thickness: lw))
  // 放射枝
  for k in range(7) {
    let a = (-75 + k * 25) * 1deg
    let dx = 22 * s * calc.sin(a)
    let dy = 22 * s * calc.cos(a)
    let ex = x + dx
    let ey = y - dy
    // 枝梗 + 顶端花苞（双叶/圆点）
    if line-only {
      draw.line(P(x, y), P(ex, ey), stroke: (paint: c, thickness: lw))
      draw.circle(P(ex, ey), radius: 2.2 * s * u, fill: c, stroke: none)
    } else {
      draw.line(P(x, y + 2), P(ex, ey), stroke: (paint: c, thickness: lw * 1.2))
      draw.circle(P(ex, ey), radius: 2.4 * s * u, fill: rgb("#a8a8a2"), stroke: none)
    }
  }
  // 底部双叶
  draw.hobby(P(x, y + 4 * s), P(x - 12 * s, y + 10 * s), P(x - 16 * s, y + 2 * s),
    stroke: (paint: c, thickness: lw))
  draw.hobby(P(x, y + 4 * s), P(x + 12 * s, y + 10 * s), P(x + 16 * s, y + 2 * s),
    stroke: (paint: c, thickness: lw))
}
// 简化小兽
#let beast(x, y, s: 1, col: ink, lw: 0.7pt, flip: false) = {
  let d = if flip { -1 } else { 1 }
  draw.line(P(x, y), P(x + d * 16 * s, y - 8 * s), P(x + d * 34 * s, y - 4 * s), P(x + d * 36 * s, y + 6 * s),
    P(x + d * 20 * s, y + 8 * s), P(x + d * 2 * s, y + 6 * s), close: true, stroke: (paint: col, thickness: lw))
  for dx in (2, 10, 24, 30) {
    draw.line(P(x + d * dx * s, y + 7 * s), P(x + d * dx * s, y + 20 * s), stroke: (paint: col, thickness: lw))
  }
  draw.line(P(x + d * 32 * s, y - 6 * s), P(x + d * 42 * s, y - 16 * s), stroke: (paint: col, thickness: lw))
}
// 鸟
#let bird(x, y, s: 1, col: ink, lw: 0.7pt) = {
  draw.line(P(x, y), P(x + 10 * s, y - 10 * s), P(x + 26 * s, y - 8 * s), P(x + 34 * s, y - 2 * s),
    P(x + 22 * s, y + 4 * s), P(x + 4 * s, y + 4 * s), close: true, stroke: (paint: col, thickness: lw))
  draw.line(P(x + 10 * s, y + 2 * s), P(x - 4 * s, y + 10 * s), stroke: (paint: col, thickness: lw))
}
// 蛇/波状藤
#let snake(x0, x1, y, amp, col: ink, lw: 0.7pt) = {
  let n = 6
  let pts = ()
  for k in range(n + 1) {
    let xx = x0 + (x1 - x0) * k / n
    let yy = y + if calc.even(k) { amp } else { -amp }
    pts.push(P(xx, yy))
  }
  draw.hobby(..pts, stroke: (paint: col, thickness: lw))
}

// 高足杯（雕花石杯）：cx 中心、top 口沿 y、w 口宽、h 杯身+足总高
#let goblet(cx, top, w, h, footw, footH, kind: 0) = {
  let bw = w * 0.34
  let bodyH = h - footH
  let yb = top + bodyH
  // 杯身（U 形）
  draw.line(P(cx - w / 2, top), P(cx - w * 0.48, top + bodyH * 0.45), P(cx - w * 0.32, top + bodyH * 0.85),
    P(cx, yb), P(cx + w * 0.32, top + bodyH * 0.85), P(cx + w * 0.48, top + bodyH * 0.45),
    P(cx + w / 2, top), close: true, fill: stone, stroke: ln)
  // 口沿内缘（椭圆暗面）
  draw.line(P(cx - w / 2, top), P(cx - w * 0.3, top + 7), P(cx, top + 10), P(cx + w * 0.3, top + 7),
    P(cx + w / 2, top), stroke: (paint: stoned, thickness: 2.2pt))
  // 圈足（上细下宽喇叭形）
  draw.line(P(cx - bw / 2, yb), P(cx - bw * 0.7, yb + footH * 0.35), P(cx - footw / 2, yb + footH * 0.88),
    P(cx - footw * 0.46, h + top), P(cx + footw * 0.46, h + top), P(cx + footw / 2, yb + footH * 0.88),
    P(cx + bw * 0.7, yb + footH * 0.35), P(cx + bw / 2, yb), close: true, fill: rgb("#4a4a48"), stroke: ln)
  // 足底缘
  draw.line(P(cx - footw * 0.46, h + top), P(cx - footw * 0.3, h + top - 6), P(cx + footw * 0.3, h + top - 6),
    P(cx + footw * 0.46, h + top), stroke: (paint: stoned, thickness: 1.8pt))
  // 器身左侧高光
  draw.hobby(P(cx - w * 0.4, top + 12), P(cx - w * 0.42, top + bodyH * 0.42), P(cx - w * 0.3, top + bodyH * 0.76),
    stroke: (paint: stonel, thickness: 2.4pt))
  // 雕刻纹饰（浅线）—— 按 kind 布置
  let yc = top + bodyH * 0.5
  if kind == 0 {
    // 羱羊 + 莲枝
    ibex(cx - w * 0.08, yc - 4, s: w / 260, line-only: false, col: inc, lw: 0.9pt)
    palmette(cx - w * 0.36, yc - 14, s: w / 300, line-only: false, col: inc, lw: 0.8pt)
    palmette(cx + w * 0.36, yc - 14, s: w / 300, line-only: false, col: inc, lw: 0.8pt)
    snake(cx - w * 0.34, cx + w * 0.34, yc + 26, 4, col: inc, lw: 0.7pt)
  } else if kind == 1 {
    // 大角兽 + 棕榈
    ibex(cx, yc - 2, s: w / 230, line-only: false, col: inc, lw: 0.9pt)
    palmette(cx + w * 0.34, yc - 20, s: w / 290, line-only: false, col: inc, lw: 0.8pt)
    palmette(cx - w * 0.36, yc + 12, s: w / 320, line-only: false, col: inc, lw: 0.8pt)
    snake(cx - w * 0.32, cx + w * 0.32, yc + 30, 4, col: inc, lw: 0.7pt)
  } else if kind == 2 {
    // 兽与植物密集（含残口）
    beast(cx - w * 0.06, yc - 12, s: w / 340, col: inc, lw: 0.8pt)
    palmette(cx - w * 0.34, yc - 16, s: w / 300, line-only: false, col: inc, lw: 0.8pt)
    palmette(cx + w * 0.32, yc - 8, s: w / 300, line-only: false, col: inc, lw: 0.8pt)
    bird(cx + w * 0.18, yc + 6, s: w / 380, col: inc, lw: 0.7pt)
    snake(cx - w * 0.32, cx + w * 0.32, yc + 30, 4, col: inc, lw: 0.7pt)
  } else {
    // 兽、鸟、莲枝
    beast(cx - w * 0.02, yc - 14, s: w / 330, col: inc, lw: 0.8pt, flip: true)
    palmette(cx - w * 0.34, yc - 10, s: w / 300, line-only: false, col: inc, lw: 0.8pt)
    palmette(cx + w * 0.34, yc - 16, s: w / 300, line-only: false, col: inc, lw: 0.8pt)
    bird(cx - w * 0.06, yc + 16, s: w / 380, col: inc, lw: 0.7pt)
    snake(cx - w * 0.3, cx + w * 0.3, yc + 40, 3, col: inc, lw: 0.7pt)
  }
  // 器身裂纹（残件）
  if kind == 2 {
    draw.line(P(cx - w * 0.26, top + 4), P(cx - w * 0.1, top + 16), P(cx - w * 0.16, top + 30), P(cx - w * 0.02, top + 48),
      stroke: (paint: rgb("#1a1a1a"), thickness: 2.4pt))
    // 缺块（黑）
    draw.line(P(cx - w * 0.24, top + 2), P(cx - w * 0.04, top + 6), P(cx - w * 0.14, top + 36), close: true,
      fill: rgb("#111110"), stroke: none)
  }
  if kind == 3 {
    // 底部小缺口
    draw.line(P(cx - footw * 0.3, h + top - 2), P(cx - footw * 0.15, h + top - 14), P(cx - footw * 0.05, h + top - 2),
      fill: rgb("#2a2a28"), stroke: none)
    draw.line(P(cx - w * 0.16, top + bodyH - 18), P(cx - w * 0.08, top + bodyH - 4), stroke: (paint: rgb("#2a2a28"), thickness: 1.6pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上排：刻纹展开线描 =================
  // 左段：羱羊 + 莲枝 + 羱羊
  ibex(100, 70, s: 1.5, line-only: true)
  palmette(190, 30, s: 1.6, line-only: true)
  ibex(280, 66, s: 1.5, line-only: true)
  palmette(330, 34, s: 1.4, line-only: true)
  snake(20, 340, 102, 4, lw: 0.9pt)

  // 右段：密集兽群/植物/鸟/蛇
  let x0 = 500
  let palmline = (
    (x0 + 22, 24), (x0 + 78, 16), (x0 + 140, 26), (x0 + 204, 16),
    (x0 + 270, 24), (x0 + 334, 16), (x0 + 398, 26), (x0 + 460, 16), (x0 + 512, 24),
  )
  for pt in palmline { palmette(pt.at(0), pt.at(1), s: 1.1, line-only: true) }
  ibex(x0 + 4, 70, s: 1.05, line-only: true)
  beast(x0 + 56, 82, s: 1.15)
  ibex(x0 + 128, 72, s: 1.05, line-only: true)
  beast(x0 + 168, 84, s: 1.15)
  ibex(x0 + 238, 74, s: 1.05, line-only: true)
  beast(x0 + 280, 84, s: 1.1)
  ibex(x0 + 352, 72, s: 1.05, line-only: true)
  beast(x0 + 392, 84, s: 1.15)
  ibex(x0 + 462, 74, s: 1.05, line-only: true)
  bird(x0 + 88, 34, s: 1.0)
  bird(x0 + 242, 32, s: 1.0)
  bird(x0 + 400, 36, s: 1.0)
  snake(x0 + 4, x0 + 510, 104, 3, lw: 0.8pt)

  // ================= 下排：四件高足石杯 =================
  goblet(122, 172, 190, 300, 168, 120, kind: 0)
  goblet(366, 172, 188, 300, 166, 120, kind: 1)
  goblet(640, 172, 190, 300, 150, 120, kind: 2)
  goblet(906, 172, 194, 300, 168, 120, kind: 3)
})
