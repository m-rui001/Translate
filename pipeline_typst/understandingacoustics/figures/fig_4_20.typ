// =====================================================================
// 图 4.20 —— 螺旋弹簧与螺栓式阻尼/驱动示意（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_20.png（401×618 px）
//
// 顶部固定板悬挂一根竖直螺旋弹簧，弹簧下端连接一根倾斜的螺纹杆（螺栓）；
// 右侧大箭头表示上下振动方向，底部两条弧形箭头表示旋转方向。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 401
#let H = 618
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 2.0pt)
#let thin = stroke(paint: ink, thickness: 1.2pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 顶部固定板（黑色圆角条） ----------
  draw.rect(P(108, 10), P(395, 28), radius: 7 * u, fill: ink, stroke: none)
  for i in range(0, 8) {
    let x = 150 + i * 32
    draw.line(P(x, 12), P(x, 26), stroke: stroke(paint: white, thickness: 1.2pt))
  }

  // ---------- 竖直螺旋弹簧 ----------
  let sx = 185
  let top = 30
  let bot = 468
  let n = 19
  let amp = 62
  let pitch = (bot - top) / n
  // 用上下交替的椭圆弧拼成弹簧
  let coil = ()
  for i in range(0, n) {
    let yc = top + (i + 0.5) * pitch
    if calc.rem(i, 2) == 0 {
      // 前半弧（左→右，下凸）
      for k in range(0, 16) {
        let t = k / 15
        let a = -calc.pi + calc.pi * t
        coil.push(P(sx + amp / 2 * calc.cos(a), yc + pitch * 0.52 * calc.sin(a)))
      }
    } else {
      // 后半弧（右→左，上凸）
      for k in range(0, 16) {
        let t = k / 15
        let a = calc.pi * t
        coil.push(P(sx + amp / 2 * calc.cos(a), yc - pitch * 0.52 * calc.sin(a)))
      }
    }
  }
  draw.line(..coil, stroke: st)

  // 弹簧底端连接钩
  draw.line(P(sx, bot), P(sx + 12, bot + 6), stroke: st)
  draw.line(P(sx + 12, bot + 6), P(sx + 26, bot - 2), stroke: st)

  // ---------- 倾斜螺纹杆 ----------
  // 主杆：从右上 (245,448) 到左下 (150,570)
  let ax = 245
  let ay = 448
  let bx = 150
  let by = 570
  let dx = bx - ax
  let dy = by - ay
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let nx = -uy
  let ny = ux
  // 粗黑杆体
  let r = 17
  draw.line(P(ax + nx * r, ay + ny * r), P(bx + nx * r, by + ny * r), stroke: stroke(paint: ink, thickness: 26pt))
  draw.line(P(ax - nx * r, ay - ny * r), P(bx - nx * r, by - ny * r), stroke: stroke(paint: ink, thickness: 26pt))
  // 两端螺纹（垂直短斜线，白底细条上）
  let draw-thread(t0, t1) = {
    let x0 = ax + dx * t0
    let y0 = ay + dy * t0
    let x1 = ax + dx * t1
    let y1 = ay + dy * t1
    draw.line(P(x0, y0), P(x1, y1), stroke: stroke(paint: white, thickness: 22pt))
    let k = 0
    while k < 10 {
      let tt = t0 + (t1 - t0) * k / 9
      let cxp = ax + dx * tt
      let cyp = ay + dy * tt
      draw.line(
        P(cxp + nx * 15 + ux * 3, cyp + ny * 15 + uy * 3),
        P(cxp - nx * 15 - ux * 3, cyp - ny * 15 - uy * 3),
        stroke: stroke(paint: ink, thickness: 2.0pt),
      )
      k += 1
    }
    draw.line(P(x0, y0), P(x1, y1), stroke: stroke(paint: ink, thickness: 1.0pt))
  }
  draw-thread(0.0, 0.24)
  draw-thread(0.76, 1.0)
  // 中段两道环形凹槽
  draw.line(P(ax + dx * 0.42 + nx * 18, ay + dy * 0.42 + ny * 18), P(ax + dx * 0.42 - nx * 18, ay + dy * 0.42 - ny * 18), stroke: stroke(paint: rgb("#999999"), thickness: 3pt))
  draw.line(P(ax + dx * 0.55 + nx * 18, ay + dy * 0.55 + ny * 18), P(ax + dx * 0.55 - nx * 18, ay + dy * 0.55 - ny * 18), stroke: stroke(paint: rgb("#999999"), thickness: 3pt))
  // 下端圆形端头
  draw.circle(P(bx - 14, by - 12), radius: 23 * u, fill: white, stroke: st)
  draw.circle(P(bx - 14, by - 12), radius: 15 * u, fill: white, stroke: thin)
  draw.circle(P(bx - 14, by - 12), radius: 7 * u, fill: white, stroke: thin)
  // 上端小螺纹柱（斜向插入）
  draw.line(P(262, 430), P(290, 470), stroke: st)
  for i in range(0, 6) {
    let t = i / 5
    let px = 273 + 26 * t
    let py = 450 + 38 * t
    draw.line(P(px - 8, py - 2), P(px + 8, py + 4), stroke: thin)
  }

  // ---------- 右侧上下振动大箭头 ----------
  // 空心粗箭头（向上 + 向下）
  draw.line(..( (
    (270, 300), (306, 300), (306, 238), (334, 238), (288, 180),
    (242, 238), (270, 238),
  ) ).map(p => P(p.at(0), p.at(1))), close: true, stroke: st, fill: white)
  draw.line(..( (
    (270, 375), (306, 375), (306, 442), (334, 442), (288, 500),
    (242, 442), (270, 442),
  ) ).map(p => P(p.at(0), p.at(1))), close: true, stroke: st, fill: white)

  // ---------- 底部两条弧形箭头 ----------
  // 左侧弧（从底部中间向左上盘旋，箭头在左上）
  let arc1 = ()
  for i in range(0, 41) {
    let a = (85 + 240 * i / 40) * 1deg
    arc1.push((180 + 175 * calc.cos(a), 502 + 96 * calc.sin(a)))
  }
  // 画成双线粗弧
  let arc1-out = ()
  let arc1-in = ()
  for i in range(0, 41) {
    let a = (85 + 240 * i / 40) * 1deg
    arc1-out.push(P(180 + 182 * calc.cos(a) * 1.02, 505 + 99 * calc.sin(a)))
    arc1-in.push(P(180 + 150 * calc.cos(a) * 1.02, 505 + 78 * calc.sin(a)))
  }
  // 仅画左半与底部（避免与右侧弧重叠）
  let half = range(0, 22)
  for (i) in half {
    let a = (110 + 170 * i / 21) * 1deg
    // 用粗线近似
  }
  // 简化：直接画一条粗弧（下半圆）
  let low = ()
  for i in range(0, 37) {
    let a = (350 - 200 * i / 36) * 1deg
    low.push(P(230 + 160 * calc.cos(a), 505 + 88 * calc.sin(a)))
  }
  draw.line(..low, stroke: stroke(paint: ink, thickness: 5pt))
  // 左侧箭头（指向左上）
  draw.line(..((12, 512), (96, 462), (68, 512), (60, 500)).map(p => P(p.at(0), p.at(1))), close: true, stroke: st, fill: white)
  // 右侧弧（从底部向右，箭头在右）
  let low2 = ()
  for i in range(0, 26) {
    let a = (185 - 100 * i / 25) * 1deg
    low2.push(P(230 + 160 * calc.cos(a), 505 + 88 * calc.sin(a)))
  }
  draw.line(..low2, stroke: stroke(paint: ink, thickness: 5pt))
  draw.line(..((352, 470), (385, 500), (330, 512), (338, 496)).map(p => P(p.at(0), p.at(1))), close: true, stroke: st, fill: white)
})
