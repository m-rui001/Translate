// ============================================================
// 图 18.3 —— (a) 公用电话照片（矢量示意重绘）；
//             (b) 电话使用过程的状态转换图（Handset off Hook /
//                 Handset on Hook / Call Connected，自环 1/2/3）
// 原图：figures/fig_18_3.png（1475×769 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1475
#let H = 769
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en", size: 10pt)

// 三次贝塞尔采样为折线
#let bez(p0, p1, p2, p3, n: 28) = {
  let pts = ()
  for i in range(n + 1) {
    let t = i / n
    let s = 1 - t
    let x = s * s * s * p0.at(0) + 3 * s * s * t * p1.at(0) + 3 * s * t * t * p2.at(0) + t * t * t * p3.at(0)
    let y = s * s * s * p0.at(1) + 3 * s * s * t * p1.at(1) + 3 * s * t * t * p2.at(1) + t * t * t * p3.at(1)
    pts.push(P(x, y))
  }
  pts
}

// 状态图自环：从圆周角 a0 出发、绕到圆周角 a1，向外鼓出 k 像素（屏幕角度制）
#let loop(cx, cy, r, a0, a1, k) = {
  let f(a) = (cx + r * calc.cos(a * 1deg), cy + r * calc.sin(a * 1deg))
  let p0 = f(a0)
  let p3 = f(a1)
  let p1 = (p0.at(0) + k * calc.cos(a0 * 1deg), p0.at(1) + k * calc.sin(a0 * 1deg))
  let p2 = (p3.at(0) + k * calc.cos(a1 * 1deg), p3.at(1) + k * calc.sin(a1 * 1deg))
  draw.line(..bez(p0, p1, p2, p3),
    stroke: (paint: ink, thickness: 1.5pt), mark: (end: "stealth", size: 5pt))
}

#let arrow(x1, y1, x2, y2, curve: 0) = {
  if curve == 0 {
    draw.line(P(x1, y1), P(x2, y2),
      stroke: (paint: ink, thickness: 1.5pt), mark: (end: "stealth", size: 5pt))
  } else {
    // 按中点法线偏移画弧线箭头
    let mx = (x1 + x2) / 2
    let my = (y1 + y2) / 2
    let dx = x2 - x1
    let dy = y2 - y1
    let l = calc.sqrt(dx * dx + dy * dy)
    let nx = -dy / l
    let ny = dx / l
    let c1 = (x1 + dx * 0.25 + nx * curve, y1 + dy * 0.25 + ny * curve)
    let c2 = (x1 + dx * 0.75 + nx * curve, y1 + dy * 0.75 + ny * curve)
    draw.line(..bez((x1, y1), c1, c2, (x2, y2)),
      stroke: (paint: ink, thickness: 1.5pt), mark: (end: "stealth", size: 5pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 公用电话照片（示意） =================
  draw.content(P(18, 20), anchor: "west", text(size: 11pt)[(a)])
  // 照片外框与背景
  draw.rect(P(8, 32), P(545, 758), fill: rgb("#9fa69c"), stroke: (paint: rgb("#222222"), thickness: 2.6pt))
  draw.rect(P(10, 525), P(543, 756), fill: rgb("#7b8573"), stroke: none)
  // 左侧“999”标牌
  draw.rect(P(16, 42), P(118, 600), fill: rgb("#dedede"), stroke: none)
  for (yy) in (140, 330, 520) {
    draw.content(P(70, yy), anchor: "center", text(size: 58pt, weight: "bold", fill: rgb("#4a4a4a"))[9])
  }
  // 电话机体金属底板
  draw.rect(P(130, 48), P(432, 596), radius: 14 * u, fill: rgb("#cfcfcf"),
    stroke: (paint: rgb("#808080"), thickness: 2pt))
  // 顶部 BT 标志块
  draw.rect(P(162, 88), P(232, 132), fill: rgb("#bcbcbc"), stroke: (paint: rgb("#888888"), thickness: 1pt))
  draw.content(P(197, 110), anchor: "center", text(size: 10pt, weight: "bold", fill: rgb("#555555"))[BT])
  draw.circle(P(262, 108), radius: 7 * u, fill: rgb("#888888"))
  // 键盘区
  draw.rect(P(165, 180), P(322, 452), fill: rgb("#e4e4e4"), stroke: (paint: rgb("#999999"), thickness: 1pt))
  for (i, yy) in (212, 258, 304).enumerate() {
    draw.circle(P(190, yy), radius: 15 * u, fill: white, stroke: (paint: rgb("#555555"), thickness: 1.2pt))
    draw.content(P(190, yy), anchor: "center", text(size: 9pt, weight: "bold")[#(i + 1)])
    draw.rect(P(214, yy - 7), P(302, yy + 7), fill: white, stroke: (paint: rgb("#bbbbbb"), thickness: 0.8pt))
  }
  // 下部金属块
  draw.rect(P(142, 474), P(402, 566), radius: 6 * u, fill: rgb("#c2c2c2"),
    stroke: (paint: rgb("#8a8a8a"), thickness: 1.2pt))
  // 听筒（深色手柄）
  draw.rect(P(330, 88), P(426, 200), radius: 18 * u, fill: rgb("#555555"), stroke: none)
  draw.rect(P(336, 180), P(420, 520), radius: 20 * u, fill: rgb("#3d3d3d"), stroke: none)
  draw.rect(P(348, 490), P(422, 580), radius: 22 * u, fill: rgb("#2f2f2f"), stroke: none)
  draw.circle(P(380, 150), radius: 26 * u, fill: rgb("#4a4a4a"))
  // 电话线（螺旋线示意为粗曲线）
  let cord = bez((388, 584), (470, 800), (70, 800), (120, 430), n: 60)
  draw.line(..cord, stroke: (paint: rgb("#6a6a6a"), thickness: 3.4pt))
  draw.line(..bez((388, 584), (452, 776), (100, 776), (118, 430), n: 60),
    stroke: (paint: rgb("#9a9a9a"), thickness: 1.2pt))

  // ================= (b) 状态转换图 =================
  draw.content(P(590, 20), anchor: "west", text(size: 11pt)[(b)])

  // 三个状态圆
  let state(cx, cy, r, l1, l2) = {
    draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: (paint: ink, thickness: 1.7pt))
    draw.content(P(cx, cy - 22), anchor: "center", text(size: 10.4pt)[#l1])
    draw.content(P(cx, cy + 22), anchor: "center", text(size: 10.4pt)[#l2])
  }
  let off = (1025, 185, 120)
  let on = (838, 495, 128)
  let call = (1205, 495, 128)
  state(off.at(0), off.at(1), off.at(2), [听筒], [摘机])
  state(on.at(0), on.at(1), on.at(2), [听筒], [挂机])
  state(call.at(0), call.at(1), call.at(2), [通话], [已连接])

  // 初始状态黑点与箭头
  draw.circle(P(728, 260), radius: 14 * u, fill: ink)
  arrow(742, 276, 783, 374)

  // 自环：以状态圆外接一个小圆环，并在接入点画箭头（指向状态圆内）
  let selfloop(cx, cy, r, phi, label, lx, ly, rl: 50) = {
    let d = r + rl * 0.72
    let ox = cx + d * calc.cos(phi * 1deg)
    let oy = cy + d * calc.sin(phi * 1deg)
    draw.circle(P(ox, oy), radius: rl * u, fill: white, stroke: (paint: ink, thickness: 1.5pt))
    // 接入点箭头（在状态圆周上，指向圆心）
    let px = cx + (r + 2) * calc.cos(phi * 1deg)
    let py = cy + (r + 2) * calc.sin(phi * 1deg)
    let ux = -calc.cos(phi * 1deg)
    let uy = -calc.sin(phi * 1deg)
    let nx = -uy
    let ny = ux
    draw.line(
      P(px, py),
      P(px + ux * 26 + nx * 11, py + uy * 26 + ny * 11),
      P(px + ux * 26 - nx * 11, py + uy * 26 - ny * 11),
      fill: ink, stroke: none, close: true,
    )
    draw.content(P(lx, ly), anchor: "center", text(size: 10.4pt)[#label])
  }
  // Handset on Hook 的三个自环（左 1、左下 2、下 3）
  selfloop(on.at(0), on.at(1), on.at(2), 180, [1], 585, 500)
  selfloop(on.at(0), on.at(1), on.at(2), 140, [2], 640, 672)
  selfloop(on.at(0), on.at(1), on.at(2), 90, [3], 838, 742)
  // Call Connected 的三个自环（右 1、右下 2、下 3）
  selfloop(call.at(0), call.at(1), call.at(2), -8, [1], 1450, 450)
  selfloop(call.at(0), call.at(1), call.at(2), 45, [2], 1436, 660)
  selfloop(call.at(0), call.at(1), call.at(2), 90, [3], 1240, 742)

  // 状态间转换
  // Handset on Hook -> Handset off Hook：Pick Up
  arrow(904, 386, 962, 290, curve: 14)
  // Handset off Hook -> Handset on Hook：Put Down
  arrow(964, 296, 898, 384, curve: -12)
  // Handset off Hook -> Call Connected：1 / 2 / 3
  arrow(1088, 266, 1142, 385, curve: -6)
  arrow(1100, 250, 1174, 377, curve: 8)
  arrow(1112, 236, 1212, 368, curve: 30)
  // Call Connected -> Handset on Hook：Put Down
  arrow(1077, 495, 966, 495, curve: 20)

  // 转换标签
  let lab(x, y, s) = draw.content(P(x, y), anchor: "center", text(size: 10.4pt)[#s])
  lab(875, 296, [拿起听筒])
  lab(950, 340, [放下听筒])
  lab(1098, 332, [1])
  lab(1148, 302, [2])
  lab(1198, 252, [3])
  lab(1022, 462, [放下])
  lab(1022, 528, [听筒])
}, length: 1cm)
