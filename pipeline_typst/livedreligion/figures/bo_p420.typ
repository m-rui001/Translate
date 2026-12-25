// =====================================================================
// 图（第 19 章 图 3）—— 所谓“piazzuola”轴测重建（带建入前矿墙的陵墓）
// 原图：pipeline_typst/livedreligion/figures/bo_p420.jpg（787×721）
// 据 Tolotti 1953, 147, fig. 34。轴测线稿：场地由挡墙围合，
// 中央为半圆形凿岩纪念区，右侧有建入旧矿墙的矩形陵墓与拱券。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 787
#set page(width: W * 1cm, height: 721 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let ln = rgb("#333333")
#let lt = rgb("#8a8a8a")
#let A(x, y, z) = (360 + x + 0.5 * y, 30 + (120 - z - 0.4 * y) * 2.5)
#let edge(p, q, col: ln, w: 1pt) = draw.line(P(..A(..p)), P(..A(..q)), stroke: w + col)

#context canvas({
  draw.rect(P(0, 0), P(787, 721), fill: white, stroke: none)

  // 场地外围挡墙（多边形台地）
  let ring = ((-300, -110, 0), (110, -150, 0), (330, -40, 0), (330, 170, 0), (-60, 230, 0), (-300, 120, 0))
  for i in range(6) {
    let p = ring.at(i)
    let q = ring.at(calc.rem(i + 1, 6))
    edge(p, q, w: 1.2pt)
    // 挡墙立面（高度 26）
    edge((p.at(0), p.at(1), 0), (p.at(0), p.at(1), 26), w: 0.9pt)
    edge((q.at(0), q.at(1), 0), (q.at(0), q.at(1), 26), w: 0.9pt)
    edge((p.at(0), p.at(1), 26), (q.at(0), q.at(1), 26), w: 0.9pt)
  }

  // 中央半圆形纪念区（凿岩半圆 + 弧形低墙）
  let prev = none
  for i in range(0, 31) {
    let a = (180 + i * 6) * 1deg
    let xx = -60 + 95 * calc.cos(a)
    let yy = 70 + 62 * calc.sin(a)
    let p = (xx, yy, 0)
    if prev != none { edge(prev, p, w: 1pt) }
    prev = p
  }
  // 半圆内铺地弧线
  for r in (35, 60, 82) {
    let prev = none
    for i in range(0, 31) {
      let a = (180 + i * 6) * 1deg
      let p = (-60 + r * calc.cos(a), 70 + r * 0.65 * calc.sin(a), 0)
      if prev != none { edge(prev, p, col: lt, w: 0.6pt) }
      prev = p
    }
  }
  // 中央矩形小龛/墓
  edge((-80, 48, 0), (-80, 96, 0), w: 1pt)
  edge((-80, 96, 0), (-30, 96, 0), w: 1pt)
  edge((-30, 96, 0), (-30, 48, 0), w: 1pt)
  edge((-80, 48, 0), (-80, 48, 32))
  edge((-30, 48, 0), (-30, 48, 32))
  edge((-80, 48, 32), (-30, 48, 32))
  edge((-80, 96, 32), (-30, 96, 32))
  edge((-80, 48, 32), (-80, 96, 32))
  edge((-30, 48, 32), (-30, 96, 32))

  // 右侧矩形陵墓（建入旧矿墙）
  let tomb = ((150, -60, 0), (310, -60, 0), (310, 30, 0), (150, 30, 0))
  for i in range(4) {
    edge(tomb.at(i), tomb.at(calc.rem(i + 1, 4)), w: 1pt)
  }
  edge((150, -60, 0), (150, -60, 78), w: 1.1pt)
  edge((310, -60, 0), (310, -60, 78), w: 1.1pt)
  edge((150, -60, 78), (310, -60, 78), w: 1.1pt)
  edge((150, -60, 78), (150, 30, 78), w: 1.1pt)
  edge((310, -60, 78), (310, 30, 78), w: 1.1pt)
  edge((150, 30, 78), (310, 30, 78), w: 1.1pt)
  edge((310, -60, 78), (310, 30, 78), w: 0.8pt)
  // 陵墓正面拱券
  let prev = none
  for i in range(0, 13) {
    let a = (0 + i * 15) * 1deg
    let xx = 230 + 26 * calc.cos(a)
    let yy = -60
    let zz = 34 + 26 * calc.sin(a)
    let p = (xx, yy, zz)
    if prev != none { edge(prev, p, w: 0.9pt) }
    prev = p
  }
  edge((204, -60, 0), (204, -60, 34), w: 0.9pt)
  edge((256, -60, 0), (256, -60, 34), w: 0.9pt)
  // 陵墓门前台阶
  for k in range(0, 3) {
    edge((196 + k * 8, -72 + k * 5, 2 + k * 2), (264 - k * 8, -72 + k * 5, 2 + k * 2), col: lt, w: 0.7pt)
  }

  // 左侧矩形墓/结构
  edge((-250, 40, 0), (-170, 40, 0), w: 1pt)
  edge((-170, 40, 0), (-170, 110, 0), w: 1pt)
  edge((-170, 110, 0), (-250, 110, 0), w: 1pt)
  edge((-250, 110, 0), (-250, 40, 0), w: 1pt)
  edge((-250, 40, 0), (-250, 40, 40))
  edge((-250, 110, 0), (-250, 110, 40))
  edge((-250, 40, 40), (-250, 110, 40))
  edge((-170, 40, 0), (-170, 40, 40))
  edge((-170, 40, 40), (-170, 110, 40))
  edge((-250, 40, 40), (-170, 40, 40))
  edge((-250, 110, 40), (-170, 110, 40))

  // 零散碎石块
  for (x, y) in ((-210, -60), (-120, -90), (40, -100), (120, 110), (-20, 150), (200, 120)) {
    draw.line(P(..A(x, y, 0)), P(..A(x + 14, y + 6, 8)), P(..A(x + 26, y - 2, 0)), close: true, stroke: 0.6pt + lt, fill: rgb("#eeeeee"))
  }

  // 地面纹理短线
  for k in range(0, 40) {
    let x = -280 + calc.rem(k * 61, 560)
    let y = -80 + calc.rem(k * 37, 280)
    edge((x, y, 0), (x + 10, y + 4, 0), col: rgb("#cccccc"), w: 0.4pt)
  }
})
