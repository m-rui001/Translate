// =====================================================================
// 图 4.6 —— 非线性波形的折叠与激波（多值区用黑色填充）
// 原图：figures/fig_4.6.png（1037×726 px）
//   (a) 空间波形 u(x)：波形在 x_b 与 x_a 之间出现折叠，折叠区填黑，激波位置 x_sh
//   (b) 时间波形 u(t)：折叠区对应 t_a 到 t_b，激波到达时刻 t_sh
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1037
#let H = 726
#let u = 15 / W
#set page(width: 15cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let pline(pts, stroke: 1.5pt) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)

// 锯齿状小段（轴上的断裂符号）
#let zig(x, y) = {
  let pts = ()
  for i in range(0, 9) {
    pts.push((x + i * 4, y + (if calc.rem(i, 2) == 0 { -5 } else { 5 })))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.1pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 空间波形 =================
  draw.content(P(110, 24), text(size: 11pt)[(a)], anchor: "center")
  // 坐标轴
  draw.line(P(20, 272), P(995, 272), stroke: 1.1pt)
  draw.line(P(995, 272), P(981, 266), stroke: 1.1pt)
  draw.line(P(995, 272), P(981, 278), stroke: 1.1pt)
  draw.content(P(1012, 272), text(size: 11pt)[x], anchor: "center")
  draw.line(P(20, 272), P(20, 45), stroke: 1.1pt)
  draw.line(P(20, 45), P(14, 60), stroke: 1.1pt)
  draw.line(P(20, 45), P(26, 60), stroke: 1.1pt)
  draw.content(P(14, 28), text(size: 11pt)[u], anchor: "center")
  zig(35, 272)

  // 主波形（左半支）：从 x=305 向下到波谷 (430,328)，上升穿零 (538,272) 到 (700,185)
  let left = ()
  for i in range(0, 121) {
    let t = i / 120
    // 用贝塞尔/正弦拟合：x∈[305,700], y 在 272→328→272→185
    let x = 305 + 395 * t
    let y = 272 + 58 * calc.sin(calc.pi * t * 1.15) - 95 * t * t
    left.push((x, y))
  }
  pline(left, stroke: 1.8pt)
  // 折叠区：从 (700,185) 继续到右上 (800,138)，再向下折回 (742,185)，向左下到 (695,232)，
  // 再回 (742,235)，形成黑色填充闭环，最后接尾支到 (935,272)
  let fold = ((700, 185), (745, 142), (782, 128), (800, 150), (782, 172), (742, 185), (700, 218), (695, 232), (712, 242), (742, 246))
  // 填黑多边形：上弧形 + 下弧形之间
  let blackpoly = ((700, 185), (745, 142), (782, 128), (800, 152), (763, 170), (742, 188), (705, 222), (700, 238), (738, 246))
  draw.line(..blackpoly.map(p => P(p.at(0), p.at(1))), close: true, fill: black, stroke: black)
  // 尾支：从 (742,246) 渐降回 x 轴 (935,272)
  let tail = ()
  for i in range(0, 61) {
    let t = i / 60
    tail.push((742 + 193 * t, 246 + 26 * calc.pow(t, 0.7)))
  }
  pline(tail, stroke: 1.8pt)

  // 折叠区竖向虚线 x_b, x_sh, x_a
  draw.line(P(700, 240), P(700, 315), stroke: (paint: black, thickness: 1pt, dash: (8pt, 6pt)))
  draw.line(P(742, 246), P(742, 315), stroke: (paint: black, thickness: 1pt, dash: (8pt, 6pt)))
  draw.line(P(800, 152), P(800, 315), stroke: (paint: black, thickness: 1pt, dash: (8pt, 6pt)))
  draw.content(P(696, 332), text(size: 11pt)[x#sub[b]], anchor: "center")
  draw.content(P(758, 332), text(size: 11pt)[x#sub[sh]], anchor: "center")
  draw.content(P(802, 332), text(size: 11pt)[x#sub[a]], anchor: "center")

  // ================= (b) 时间波形 =================
  draw.content(P(110, 476), text(size: 11pt)[(b)], anchor: "center")
  draw.line(P(20, 588), P(985, 588), stroke: 1.1pt)
  draw.line(P(985, 588), P(971, 582), stroke: 1.1pt)
  draw.line(P(985, 588), P(971, 594), stroke: 1.1pt)
  draw.content(P(1002, 588), text(size: 11pt)[t], anchor: "center")
  draw.line(P(20, 588), P(20, 355), stroke: 1.1pt)
  draw.line(P(20, 355), P(14, 370), stroke: 1.1pt)
  draw.line(P(20, 355), P(26, 370), stroke: 1.1pt)
  draw.content(P(14, 338), text(size: 11pt)[u], anchor: "center")
  zig(35, 588)

  // 左支：从 (150,588) 缓升到 (280,550)，再进入折叠区 (320,532) 附近
  let l2 = ()
  for i in range(0, 51) {
    let t = i / 50
    l2.push((150 + 140 * t, 588 - 38 * t * t))
  }
  pline(l2, stroke: 1.8pt)
  // 折叠区：从 (290,550) 上冲到 (290,410)，弧形顶到 (345,392)，再折下到 (365,560) 附近
  let l2b = ()
  for i in range(0, 51) {
    let t = i / 50
    // 抬升到上部平台
    l2b.push((290 + 5 * t, 550 - 118 * t * t))
  }
  pline(l2b, stroke: 1.8pt)
  let topc = ()
  for i in range(0, 41) {
    let t = i / 40
    topc.push((295 + 62 * t, 410 - 20 * calc.sin(calc.pi * t) + 2 * t))
  }
  pline(topc, stroke: 1.8pt)
  // 黑色填充折叠区（顶部弧 + 右侧中弧）
  let black2 = ((295, 410), (320, 394), (345, 392), (355, 408), (348, 430), (330, 460), (335, 500), (360, 548), (365, 562), (325, 562), (290, 548), (295, 500), (315, 450), (305, 425))
  draw.line(..black2.map(p => P(p.at(0), p.at(1))), close: true, fill: black, stroke: black)
  // 右支：从顶部 (350,392) 下降到 x 轴 (540,588)，再到波谷 (700,670)，回到 (795,588)
  let r2 = ()
  for i in range(0, 161) {
    let t = i / 160
    let x = 350 + 445 * t
    let y = if x < 540 {
      392 + 196 * calc.pow((x - 350) / 190, 1.3)
    } else if x < 700 {
      588 + 82 * calc.sin(calc.pi * (x - 540) / 160)
    } else {
      670 - 82 * calc.sin(calc.pi * (x - 700) / 95)
    }
    r2.push((x, y))
  }
  pline(r2, stroke: 1.8pt)

  // 时间标记：t_a, t_sh, t_b
  draw.line(P(290, 565), P(290, 635), stroke: (paint: black, thickness: 1pt, dash: (8pt, 6pt)))
  draw.line(P(325, 562), P(325, 635), stroke: (paint: black, thickness: 1pt, dash: (8pt, 6pt)))
  draw.line(P(365, 562), P(365, 635), stroke: (paint: black, thickness: 1pt, dash: (8pt, 6pt)))
  draw.content(P(288, 652), text(size: 11pt)[t#sub[a]], anchor: "center")
  draw.content(P(328, 652), text(size: 11pt)[t#sub[sh]], anchor: "center")
  draw.content(P(370, 652), text(size: 11pt)[t#sub[b]], anchor: "center")
})
