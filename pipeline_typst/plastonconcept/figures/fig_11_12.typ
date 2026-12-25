// =====================================================================
// 图 11.12 —— 拉伸/压缩下 γ→ε 马氏体相变与位错滑移示意图
// 原图:figures/fig_11_12.png(1018×751)
// 左列 (a)(c)(e) 为拉伸(Tension),右列 (b)(d)(f) 为压缩(Compression);
// 虚线为滑移带,灰带为 ε 马氏体/孪晶 γ_T,粗黑箭头为切变方向,
// ⊥ 为界面位错,两侧空心大箭头为外加应力方向。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 1018
#let H = 751
#let wcm = 14.5
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.0pt, lang: "en")

// 斜率为 s(像素)的快滑移带虚线簇
#let slip-dash(x0, y0, x1, y1, s: 0.62, gap: 21) = {
  let h = y1 - y0
  let w = x1 - x0
  let span = h / s + w
  let n = int(span / gap)
  for k in range(0, n + 1) {
    let xa = x0 - h / s + k * gap // 与底边 y1 的交点
    let pts = ()
    if xa >= x0 and xa <= x1 {
      pts = ((xa, y1), (xa + h / s, y0))
    } else if xa < x0 {
      let yb = y1 - s * (x0 - xa)
      pts = ((x0, yb), (x0 + (yb - y0) / s, y0))
    } else {
      let yt = y1 - s * (xa - x0)
      let xr = x0 + (y1 - y0) / s
      // 从右边 x1 到上边 y0
      let x_at_top = x1 + (y1 - y0) / s - (x1 - xa)
      pts = ((x1, y1 - s * (x1 - xa)), (x1 + (y1 - (y1 - s * (x1 - xa))) / s, y0))
    }
    // 裁剪到矩形内
    let (a, b) = pts
    let ax = calc.max(x0, calc.min(x1, a.at(0)))
    let ay = calc.max(y0, calc.min(y1, a.at(1)))
    let bx = calc.max(x0, calc.min(x1, b.at(0)))
    let by = calc.max(y0, calc.min(y1, b.at(1)))
    if calc.abs(ay - by) > 4 {
      draw.line(P(ax, ay), P(bx, by), stroke: rgb("#444444") + 0.8pt, dash: (4.6pt, 2.4pt))
    }
  }
}

// 空心块状大箭头（指向 dir = +1 右 / -1 左）
#let big-arrow(x, y, dir: 1, len: 74, hl: 24, sh: 11, hh: 22) = {
  let p = ((0, -sh), (len - hl, -sh), (len - hl, -hh), (len, 0), (len - hl, hh), (len - hl, sh), (0, sh))
  let pts = p.map(q => (x + dir * q.at(0), y + q.at(1)))
  ln(pts, close: true, fill: white, stroke: black + 1.8pt)
}

// 粗黑切变箭头（a→b，双箭头可选）
#let shear(a, b, head: 13, wing: 6, both: false, th: 2.2pt) = {
  let (x0, y0) = (a.at(0), a.at(1))
  let (x1, y1) = (b.at(0), b.at(1))
  let dx = x1 - x0
  let dy = y1 - y0
  let d = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / d
  let uy = dy / d
  let nx = -uy
  let ny = ux
  let xa = if both { x0 + ux * head * 0.6 } else { x0 }
  let xb = x1 - ux * head * 0.6
  draw.line(P(xa, y0 + uy * (xa - x0)), P(xb, y1 - uy * (x1 - xb)), stroke: black + th)
  // 末端箭头
  ln(((x1, y1), (x1 - ux * head + nx * wing, y1 - uy * head + ny * wing),
      (x1 - ux * head - nx * wing, y1 - uy * head - ny * wing)), close: true, fill: black, stroke: none)
  if both {
    ln(((x0, y0), (x0 + ux * head + nx * wing, y0 + uy * head + ny * wing),
        (x0 + ux * head - nx * wing, y0 + uy * head - ny * wing)), close: true, fill: black, stroke: none)
  }
}

// 灰色 ε 马氏体带：中心线 a→b，半宽 w
#let gray-band(a, b, w: 26, lines: 2) = {
  let (x0, y0) = (a.at(0), a.at(1))
  let (x1, y1) = (b.at(0), b.at(1))
  let dx = x1 - x0
  let dy = y1 - y0
  let d = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / d * w
  let ny = dx / d * w
  ln(((x0 - nx, y0 - ny), (x1 - nx, y1 - ny), (x1 + nx, y1 + ny), (x0 + nx, y0 + ny)),
     close: true, fill: rgb("#c9c9c9"), stroke: rgb("#888888") + 0.7pt)
  for k in range(1, lines + 1) {
    let f = k / (lines + 1) * 2 - 1
    draw.line(P(x0 + nx * f, y0 + ny * f), P(x1 + nx * f, y1 + ny * f), stroke: rgb("#777777") + 0.6pt)
  }
}

// 旋转 ⊥ 位错符号
#let perp(x, y, rot: 35deg, s: 5.5) = {
  draw.line(P(x, y), P(x - s * calc.sin(rot), y + s * calc.cos(rot)), stroke: black + 1.7pt)
  draw.line(P(x - s * 0.85 * calc.cos(rot), y + s * 0.85 * calc.sin(rot)),
            P(x + s * 0.85 * calc.cos(rot), y - s * 0.85 * calc.sin(rot)), stroke: black + 1.7pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部栏目标题（带下划线）
  txt(250, 30, [拉伸], size: 17pt)
  draw.line(P(170, 42), P(332, 42), stroke: black + 1.6pt)
  txt(745, 30, [压缩], size: 17pt)
  draw.line(P(632, 42), P(862, 42), stroke: black + 1.6pt)

  // ============ (a) 拉伸：γ→ε ============
  txt(28, 76, [(a)], size: 16.0pt, weight: "bold")
  slip-dash(60, 82, 470, 232)
  gray-band((125, 228), (392, 97), w: 27, lines: 2)
  txt(238, 158, [$epsilon$], size: 19pt, weight: "bold")
  txt(300, 200, [$gamma$], size: 19pt, weight: "bold")
  // 切变双箭头（左下）
  shear((92, 220), (198, 166), both: true)
  // 黑色单箭头（右上，沿带）
  shear((358, 132), (416, 96))
  // 位错 ⊥
  perp(400, 100, rot: 30deg)
  perp(388, 94, rot: 30deg)
  perp(380, 88, rot: 30deg)
  // 外加拉应力空箭头
  big-arrow(14, 150, dir: -1)
  big-arrow(384, 150, dir: 1)

  // ============ (b) 压缩：γ→ε ============
  txt(552, 76, [(b)], size: 16.0pt, weight: "bold")
  slip-dash(585, 82, 1005, 232)
  // 两个小灰带（右上、左下）
  gray-band((748, 118), (806, 86), w: 20, lines: 1)
  gray-band((660, 226), (714, 194), w: 20, lines: 1)
  txt(760, 158, [$gamma$], size: 19pt, weight: "bold")
  shear((680, 142), (738, 102), both: false)
  shear((712, 224), (770, 184), both: true)
  shear((770, 222), (818, 186))
  perp(746, 108, rot: -55deg)
  perp(744, 100, rot: -55deg)
  perp(672, 220, rot: -55deg)
  perp(716, 198, rot: -55deg)
  big-arrow(542, 150, dir: 1)
  big-arrow(912, 150, dir: -1)

  // ============ (c) 拉伸：γ_T 孪晶 ============
  txt(28, 326, [(c)], size: 16.0pt, weight: "bold")
  slip-dash(60, 332, 470, 478)
  gray-band((118, 472), (392, 338), w: 27, lines: 2)
  txt(238, 408, [$gamma_T$], size: 18pt, weight: "bold")
  txt(300, 448, [$gamma$], size: 19pt, weight: "bold")
  shear((88, 462), (196, 408), both: true)
  shear((360, 372), (414, 336))
  for k in range(0, 3) {
    perp(404 - k * 8, 340 + k * 6, rot: 30deg)
  }
  big-arrow(14, 400, dir: -1)
  big-arrow(384, 400, dir: 1)

  // ============ (d) 压缩：γ ============
  txt(552, 326, [(d)], size: 16.0pt, weight: "bold")
  slip-dash(585, 332, 1005, 478)
  gray-band((766, 362), (812, 330), w: 18, lines: 1)
  gray-band((660, 472), (712, 440), w: 18, lines: 1)
  txt(760, 408, [$gamma$], size: 19pt, weight: "bold")
  shear((680, 392), (738, 352))
  shear((712, 472), (768, 432), both: true)
  perp(774, 358, rot: -55deg)
  perp(668, 466, rot: -55deg)
  big-arrow(542, 400, dir: 1)
  big-arrow(912, 400, dir: -1)

  // ============ (e) 拉伸：位错滑移 ============
  txt(28, 574, [(e)], size: 16.0pt, weight: "bold")
  slip-dash(60, 580, 470, 726)
  txt(242, 652, [$gamma$], size: 19pt, weight: "bold")
  // 滑移带上的位错与箭头
  shear((160, 682), (218, 640), th: 1.8pt)
  shear((236, 668), (346, 596), th: 1.8pt)
  shear((340, 598), (424, 552), th: 1.8pt)
  perp(214, 650, rot: 30deg, s: 4.2)
  perp(344, 604, rot: 30deg, s: 4.2)
  perp(400, 566, rot: 30deg, s: 4.2)
  perp(150, 692, rot: 30deg, s: 4.2)
  big-arrow(14, 652, dir: -1)
  big-arrow(384, 652, dir: 1)

  // ============ (f) 压缩：位错滑移 ============
  txt(552, 574, [(f)], size: 16.0pt, weight: "bold")
  slip-dash(585, 580, 1005, 726)
  txt(760, 652, [$gamma$], size: 19pt, weight: "bold")
  shear((680, 656), (750, 600), th: 1.8pt)
  shear((700, 720), (772, 666), both: true, th: 1.8pt)
  shear((842, 674), (894, 634), th: 1.8pt)
  perp(748, 610, rot: -55deg, s: 4.2)
  perp(722, 690, rot: -55deg, s: 4.2)
  perp(840, 680, rot: -55deg, s: 4.2)
  perp(880, 644, rot: -55deg, s: 4.2)
  big-arrow(542, 652, dir: 1)
  big-arrow(912, 652, dir: -1)
})
