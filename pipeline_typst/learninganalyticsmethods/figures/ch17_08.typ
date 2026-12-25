// 原图：figures/ch17_07.png（716×307px）。时间网络三维可视化：时空棱镜中的连续快照序列。
// 黑色线框为时空盒（横轴 time 0–25，含 0/5/10/15/20/25 刻度）；四个时间截面（t≈4,9,16,23）
// 上各有粉红色椭圆节点簇与黑色有向边，另有少量未连接的孤立节点。
// 原图 17_08 与 17_07 完全相同（同一截图重复使用）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *

#let W = 716
#let H = 307
#let u = 14.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14cm, height: 14 * 307 / 716 * 1cm, margin: 0pt, fill: white)

#let PINK = rgb("#c85a78")
#let FRAME = rgb("#444444")

// 各时间截面的节点团簇中心与规模（在截面局部坐标中：u 沿截面水平，v 沿竖直）
#let clusters = (
  (4, 0.20, 0.58, 26), (9, 0.24, 0.55, 28), (16, 0.22, 0.55, 24), (23, 0.55, 0.42, 20),
)

#context canvas({
  BG(P, W, H)
  // 时空盒：左下前棱（时间轴）与深度/竖直棱
  let b0 = (10, 209)
  let b25 = (503, 170)
  let depth = (212, -112)
  let up = (0, -125)
  let add(a, b) = (a.at(0) + b.at(0), a.at(1) + b.at(1))
  // 底面前后棱与右侧棱
  draw.line(P(b0.at(0), b0.at(1)), P(b25.at(0), b25.at(1)), stroke: 1pt + FRAME)
  draw.line(P(b0.at(0) + depth.at(0), b0.at(1) + depth.at(1)), P(b25.at(0) + depth.at(0), b25.at(1) + depth.at(1)), stroke: 0.7pt + rgb("#888888"))
  draw.line(P(b25.at(0), b25.at(1)), P(b25.at(0) + depth.at(0), b25.at(1) + depth.at(1)), stroke: 1pt + FRAME)
  // 顶面棱
  let t0 = add(b0, up)
  let t25 = add(b25, up)
  draw.line(P(t0.at(0), t0.at(1)), P(t25.at(0), t25.at(1)), stroke: 1pt + FRAME)
  draw.line(P(t25.at(0), t25.at(1)), P(t25.at(0) + depth.at(0), t25.at(1) + depth.at(1)), stroke: 1pt + FRAME)
  draw.line(P(t0.at(0), t0.at(1)), P(t0.at(0) + depth.at(0), t0.at(1) + depth.at(1)), stroke: 0.8pt + FRAME)
  draw.line(P(b0.at(0), b0.at(1)), P(t0.at(0), t0.at(1)), stroke: 1pt + FRAME)
  draw.line(P(b25.at(0), b25.at(1)), P(t25.at(0), t25.at(1)), stroke: 0.8pt + rgb("#888888"))
  // 左轴刻度（无文字）
  for k in range(0, 6) {
    let yy = b0.at(1) - k * 22
    draw.line(P(b0.at(0), yy), P(b0.at(0) - 6, yy), stroke: 0.8pt + FRAME)
  }
  // 时间轴刻度 0,5,10,15,20,25
  for k in range(0, 6) {
    let t = k * 5
    let xx = b0.at(0) + t / 25 * (b25.at(0) - b0.at(0))
    let yy = b0.at(1) + t / 25 * (b25.at(1) - b0.at(1))
    draw.line(P(xx, yy), P(xx + 4, yy + 4), stroke: 0.8pt + FRAME)
    draw.content(P(xx - 3, yy + 18), text(font: "Arial", size: 9.2pt, fill: rgb("#222222"))[#t], padding: 0pt)
  }
  draw.content(P(250, 292), text(font: "Arial", size: 11pt, fill: rgb("#222222"))[time], padding: 0pt)

  // 每个时间截面：半透明平行四边形 + 节点簇
  for c in clusters {
    let (t, fu, fv, cnt) = c
    let base = (b0.at(0) + t / 25 * (b25.at(0) - b0.at(0)), b0.at(1) + t / 25 * (b25.at(1) - b0.at(1)))
    // 截面局部坐标基：横向 uvec=(1,0)，纵深 dvec=depth，向上 uvec 与深度混合（近似平行四边形）
    let U = 120.0
    let V = 112.0
    let Dv = (1.0, -0.52)
    let p0 = (base.at(0) + 24, base.at(1) - 6)
    let p1 = (p0.at(0) + U, p0.at(1) + U * Dv.at(1))
    let p2 = (p1.at(0), p1.at(1) - V)
    let p3 = (p0.at(0), p0.at(1) - V)
    draw.line(P(p0.at(0), p0.at(1)), P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), P(p3.at(0), p3.at(1)), close: true,
      fill: rgb("#f4f4f4").transparentize(40%), stroke: 0.5pt + rgb("#c0c0c0"))
    // 簇中心（局部坐标 0..1 映射到截面平行四边形）
    let cx = p0.at(0) + fu * U + fv * 30
    let cy = p0.at(1) + fu * U * Dv.at(1) - fv * V
    // 团簇：若干粉色椭圆节点（沿斜向椭圆盘排布）+ 黑色边
    for k in range(cnt) {
      let ang = k * 2.399
      let rr = 4 + 6.5 * calc.sqrt(k)
      let nx = cx + rr * 1.5 * calc.cos(ang)
      let ny = cy + rr * 0.55 * calc.sin(ang) - 6
      draw.circle(P(nx, ny), radius: (4.4 * u * 1cm, 2.2 * u * 1cm), fill: PINK, stroke: 0.5pt + rgb("#3a1a22"))
    }
    // 黑色连线（从簇中心/前几个节点向外放射），营造原图密集黑线团
    for k in range(0, cnt) {
      if calc.rem(k, 2) != 0 { continue }
      let ang = k * 2.399
      let rr = 5 + 7 * calc.sqrt(k)
      let x1 = cx + 2
      let y1 = cy - 4
      let x2 = cx + rr * 1.5 * calc.cos(ang)
      let y2 = cy + rr * 0.55 * calc.sin(ang) - 6
      draw.line(P(x1, y1), P(x2, y2), stroke: 0.55pt + rgb("#1a1a1a"),
        mark: (end: "stealth", fill: rgb("#1a1a1a"), scale: 0.35))
    }
    // 簇外孤立的少量节点（原图截面上方/下方散落）
    if t == 4 {
      for (ox, oy) in ((95, 60), (130, 55), (160, 62), (100, 95), (150, 150), (120, 190)) {
        draw.circle(P(base.at(0) + ox, base.at(1) - oy), radius: (5 * u * 1cm, 2.4 * u * 1cm), fill: PINK, stroke: 0.5pt + rgb("#3a1a22"))
      }
    }
    if t == 9 {
      for (ox, oy) in ((60, 40), (95, 50), (170, 95), (150, 170), (60, 200)) {
        draw.circle(P(base.at(0) + ox, base.at(1) - oy), radius: (5 * u * 1cm, 2.4 * u * 1cm), fill: PINK, stroke: 0.5pt + rgb("#3a1a22"))
      }
    }
    if t == 16 {
      for (ox, oy) in ((40, 42), (175, 60), (150, 165)) {
        draw.circle(P(base.at(0) + ox, base.at(1) - oy), radius: (5 * u * 1cm, 2.4 * u * 1cm), fill: PINK, stroke: 0.5pt + rgb("#3a1a22"))
      }
    }
  }
})
