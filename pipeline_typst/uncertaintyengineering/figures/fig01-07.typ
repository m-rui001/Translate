// =====================================================================
// 图 1.7 —— 双作用液压缸系统示意与阶跃响应
// 原图：pipeline_typst/uncertaintyengineering/figures/fig01-07.png（811×472 px）
// 画面：(a) 双作用液压缸通过 A、B 两腔连到虚框内的“可能的液压阀”组，
// 下方为压力源 P 与油箱 T；右侧标 F(t)、V(t) 两路箭头；
// (b) 两幅阶跃响应曲线：F(t) 力（伸出/缩回）与 V(t) 速度随时间 t。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 811
#set page(width: 14cm, height: 472 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

// 小阀符号（两位两通/换向阀的简化：左右两格 + 内部箭头）
#let valve(x, y, w: 44, h: 24) = {
  draw.rect(P(x, y), P(x + w / 2, y + h), stroke: 1.0pt + ink)
  draw.rect(P(x + w / 2, y), P(x + w, y + h), stroke: 1.0pt + ink)
  draw.line(P(x + w / 4, y + 4), P(x + w / 4, y + h - 4), stroke: 0.8pt + ink)
  draw.line(P(x + w / 4, y + 4), P(x + w / 4 - 3, y + 9), stroke: 0.8pt + ink)
  draw.line(P(x + w / 4, y + 4), P(x + w / 4 + 3, y + 9), stroke: 0.8pt + ink)
  draw.line(P(x + w * 3 / 4, y + h - 4), P(x + w * 3 / 4, y + 4), stroke: 0.8pt + ink)
  draw.line(P(x + w * 3 / 4, y + h - 4), P(x + w * 3 / 4 - 3, y + h - 9), stroke: 0.8pt + ink)
  draw.line(P(x + w * 3 / 4, y + h - 4), P(x + w * 3 / 4 + 3, y + h - 9), stroke: 0.8pt + ink)
}

// 小箭头（水平）
#let arrow-h(x0, x1, y) = {
  draw.line(P(x0, y), P(x1, y), stroke: 1.2pt + ink)
  let s = if x1 > x0 { 1 } else { -1 }
  draw.line(P(x1, y), P(x1 - 12 * s, y - 5), P(x1 - 12 * s, y + 5), close: true, fill: ink, stroke: none)
}

// 阶跃响应曲线
#let step-plot(x, y, w, h, title, curves) = {
  // 坐标轴
  draw.line(P(x, y), P(x + w, y), stroke: 1.1pt + ink)
  draw.line(P(x, y + 20), P(x, y - h), stroke: 1.1pt + ink)
  // 箭头
  draw.line(P(x + w, y), P(x + w - 10, y - 4), P(x + w - 10, y + 4), close: true, fill: ink, stroke: none)
  draw.line(P(x, y - h), P(x - 4, y - h + 10), P(x + 4, y - h + 10), close: true, fill: ink, stroke: none)
  for c in curves {
    draw.line(..c.map(p => P(p.at(0), p.at(1))), stroke: 1.3pt + ink)
  }
  draw.content(P(x + w / 2, y + 42), text(size: 11pt, style: "italic")[#title], anchor: "center")
}

#canvas({
  draw.rect(P(0, 0), P(811, 472), fill: white, stroke: none)

  // =================== (a) 液压回路示意 ===================
  // 双作用液压缸缸体与活塞杆
  draw.rect(P(205, 40), P(390, 125), stroke: 1.3pt + ink)
  draw.line(P(232, 45), P(232, 120), stroke: 1.0pt + ink)
  draw.rect(P(232, 55), P(470, 95), stroke: 1.1pt + ink, fill: white)
  // 端口 A/B 三角
  draw.line(P(212, 125), P(205, 145), P(219, 145), close: true, fill: ink, stroke: none)
  draw.line(P(360, 125), P(353, 145), P(367, 145), close: true, fill: ink, stroke: none)
  draw.line(P(212, 145), P(212, 172), stroke: 1.1pt + ink)
  draw.line(P(360, 145), P(360, 172), stroke: 1.1pt + ink)
  // 引出线：双作用液压缸
  draw.line(P(188, 66), P(205, 72), stroke: 0.9pt + ink)
  draw.content(P(112, 44), text(size: 11pt)[双作用], anchor: "center")
  draw.content(P(112, 78), text(size: 11pt)[液压缸], anchor: "center")
  // 力 F(t) 与速度 V(t) 箭头
  arrow-h(445, 495, 55)
  draw.content(P(482, 26), text(size: 12pt)[$F(t)$], anchor: "center")
  arrow-h(495, 445, 88)
  draw.content(P(482, 113), text(size: 12pt)[$V(t)$], anchor: "center")

  // 可能的液压阀（虚线框 + 8 个阀符号）
  draw.rect(P(144, 170), P(440, 330), stroke: (paint: ink, thickness: 1.0pt, dash: "dashed"))
  for row in (0, 1) {
    for col in range(4) {
      valve(162 + col * 68, 195 + row * 65)
    }
  }
  draw.line(P(120, 360), P(145, 330), stroke: 0.9pt + ink)
  draw.content(P(63, 330), text(size: 10.5pt)[可能的], anchor: "center")
  draw.content(P(63, 358), text(size: 10.5pt)[液压阀], anchor: "center")

  // 压力源 P 与油箱 T 符号
  draw.circle(P(220, 398), radius: 14 * u, stroke: 1.1pt + ink)
  draw.line(P(207, 398), P(233, 398), stroke: 0.9pt + ink)
  draw.content(P(220, 370), text(size: 11pt, style: "italic")[P], anchor: "center")
  draw.line(P(330, 384), P(350, 384), stroke: 1.1pt + ink)
  draw.line(P(330, 390), P(330, 402), stroke: 1.1pt + ink)
  draw.line(P(350, 390), P(350, 402), stroke: 1.1pt + ink)
  draw.line(P(330, 402), P(350, 402), stroke: 1.1pt + ink)
  draw.content(P(362, 372), text(size: 11pt, style: "italic")[T], anchor: "center")
  // 管路
  draw.line(P(220, 330), P(220, 384), stroke: 1.1pt + ink)
  draw.line(P(340, 330), P(340, 384), stroke: 1.1pt + ink)

  draw.content(P(65, 448), text(size: 11pt)[(a)], anchor: "center")

  // =================== (b) 阶跃响应 ===================
  // 上图：F(t) 力（伸出、缩回阶梯）
  let fx = 590
  let fy = 190
  draw.line(P(fx, fy), P(fx + 190, fy), stroke: 1.1pt + ink)
  draw.line(P(fx, fy + 10), P(fx, fy - 110), stroke: 1.1pt + ink)
  draw.line(P(fx, fy), P(fx + 40, fy), P(fx + 40, fy - 70), P(fx + 135, fy - 70),
            P(fx + 135, fy + 45), P(fx + 190, fy + 45), stroke: 1.3pt + ink)
  draw.content(P(fx + 150, fy - 78), text(size: 9.5pt)[伸出], anchor: "center")
  draw.content(P(fx + 150, fy + 32), text(size: 9.5pt)[缩回], anchor: "center")
  draw.content(P(fx + 95, fy - 125), text(size: 11pt)[$F(t)$], anchor: "center")
  draw.content(P(fx - 16, fy - 40), text(size: 9.5pt)[力], anchor: "center")

  // 下图：V(t) 速度
  let vx = 590
  let vy = 420
  draw.line(P(vx, vy), P(vx + 190, vy), stroke: 1.1pt + ink)
  draw.line(P(vx, vy + 10), P(vx, vy - 110), stroke: 1.1pt + ink)
  draw.line(P(vx, vy - 70), P(vx + 35, vy - 70), P(vx + 35, vy - 95), P(vx + 110, vy - 95),
            P(vx + 110, vy - 35), P(vx + 150, vy - 35), P(vx + 150, vy - 70), P(vx + 190, vy - 70),
            stroke: 1.3pt + ink)
  draw.content(P(vx + 95, vy - 125), text(size: 11pt)[$V(t)$], anchor: "center")
  draw.content(P(vx + 95, vy + 35), text(size: 10pt)[时间 t], anchor: "center")
  draw.content(P(770, 460), text(size: 11pt)[(b)], anchor: "center")
})
