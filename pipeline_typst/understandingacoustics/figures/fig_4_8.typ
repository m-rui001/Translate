// =====================================================================
// 图 4.8 —— 微型动圈/拾振器的剖视图（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_8.png（800×321 px）
//
// 水平圆柱壳体：外壁与端部法兰以斜线阴影表示，中央为轴向通孔；
// 右侧法兰带台阶；标号 8、12、14 分别指左端壁、顶壁与右端法兰。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 800
#let H = 321
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.5pt)
#let thin = stroke(paint: ink, thickness: 0.8pt)

// 斜线填充多边形（按水平条带扫描：对每条 45° 斜线求与多边形的交段）
#let hatch-poly(poly, step: 7) = {
  // 逐条 y = -x + b 扫描，检测内部区间（多边形为简单凸/凹，用射线法）
  let inside(x, y) = {
    let c = false
    let j = poly.len() - 1
    for i in range(0, poly.len()) {
      let (xi, yi) = poly.at(i)
      let (xj, yj) = poly.at(j)
      if ((yi > y) != (yj > y)) and (x < (xj - xi) * (y - yi) / (yj - yi) + xi) {
        c = not c
      }
      j = i
    }
    c
  }
  let b = 40.0
  while b < 420 {
    let segs = ()
    let start = none
    for xi in range(40, 790) {
      let x = xi * 1.0
      let y = b - x
      let ins = inside(x, y)
      if ins and start == none {
        start = x
      } else if not ins and start != none {
        segs.push((start, x - 1))
        start = none
      }
    }
    if start != none { segs.push((start, 789)) }
    for (xa, xb) in segs {
      if xb - xa > 2 {
        draw.line(P(xa, b - xa), P(xb, b - xb), stroke: thin)
      }
    }
    b += step
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 上半壁（斜线阴影） ----------
  let top = ((55, 105), (615, 105), (670, 60), (740, 60), (740, 145), (640, 145), (640, 150), (55, 150))
  draw.line(..top.map(p => P(p.at(0), p.at(1))), close: true, stroke: st, fill: white)
  hatch-poly(top, step: 7)

  // ---------- 下半壁（斜线阴影） ----------
  let bot = ((55, 180), (640, 180), (640, 185), (740, 185), (740, 275), (670, 275), (615, 215), (55, 215))
  draw.line(..bot.map(p => P(p.at(0), p.at(1))), close: true, stroke: st, fill: white)
  hatch-poly(bot, step: 7)

  // ---------- 左端壁（阴影块） ----------
  draw.line(P(55, 105), P(55, 215), stroke: st)

  // ---------- 内部线圈（中间密排斜线区） ----------
  draw.rect(P(205, 112), P(600, 148), fill: rgb("#dddddd"), stroke: thin)
  for i in range(0, 55) {
    let x = 208 + i * 7
    draw.line(P(x, 112), P(x - 25, 148), stroke: thin)
  }
  draw.rect(P(205, 182), P(600, 212), fill: rgb("#dddddd"), stroke: thin)
  for i in range(0, 55) {
    let x = 208 + i * 7
    draw.line(P(x, 182), P(x - 25, 212), stroke: thin)
  }

  // ---------- 标号与引线 ----------
  // 12：顶壁
  draw.content(P(180, 55), text(size: 11pt, fill: ink, font: ("Arial",))[12], anchor: "center")
  let lead12 = ((196, 66), (225, 86), (265, 102), (290, 108))
  draw.line(..lead12.map(p => P(p.at(0), p.at(1))), stroke: st)
  // 8：左端
  draw.content(P(4, 230), text(size: 11pt, fill: ink, font: ("Arial",))[8], anchor: "center")
  let lead8 = ((10, 218), (20, 205), (40, 188), (56, 202))
  draw.line(..lead8.map(p => P(p.at(0), p.at(1))), stroke: st)
  // 14：右端法兰
  draw.content(P(736, 202), text(size: 11pt, fill: ink, font: ("Arial",))[14], anchor: "center")
  let lead14 = ((742, 188), (755, 175), (770, 168))
  draw.line(..lead14.map(p => P(p.at(0), p.at(1))), stroke: st)

  // 右上角折断符号（弯曲线 + 箭头）
  let brk = ()
  for i in range(0, 21) {
    let t = i / 20
    brk.push(P(728 + 55 * t, 12 + 22 * calc.sin(t * 2.2 * calc.pi)))
  }
  draw.line(..brk, stroke: st)
  draw.line(P(732, 22), P(722, 14), stroke: st, mark: (end: "stealth", scale: 0.7))
})
