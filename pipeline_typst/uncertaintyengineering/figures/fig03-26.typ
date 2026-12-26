// =====================================================================
// 图 3.26 —— 风轮/机舱隔振系统的三类力学模型示意
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-26.png（1000×669 px）
// (a) 两自由度基准模型：上部质量 m_b（受重力 m_b g）、下部质量 m_w（受 m_w g）
//     及弹簧阻尼 k_b/b_b、k_w/b_w，底部抗力 F_r+(m_b+m_w)g，位移基准 z_b、z_w、z_r；
// (b) 参数可变模型：k_b、b_b 可调（斜箭头表示可变），底部为粗糙路面激励 z_r，
//     波长为 λ = Ω/(2π v)；
// (c) 能量流模型：外部能量输入 |Q̇| 与压力 P_a 作用于系统，底部连接 F_r ż_r = v D_s。
// 所有几何尺寸与文字位置均按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 1000
#set page(width: 14cm + 0.50 * 1cm, height: 669 * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")

// 实心三角箭头头部
#let head(x, y, tx, ty, size: 12) = {
  let dx = tx - x
  let dy = ty - y
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let px = -uy
  let py = ux
  let bx = tx - ux * size
  let by = ty - uy * size
  let hw = size * 0.38
  draw.line(
    P(tx, ty),
    P(bx + px * hw, by + py * hw),
    P(bx - px * hw, by - py * hw),
    close: true,
    fill: c-ink,
    stroke: none,
  )
}

// 带箭头直线
#let arrow(x0, y0, x1, y1, th: 1.1pt) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: th + c-ink)
  head(x0, y0, x1, y1)
}

// 矩形质量块
#let block(x0, y0, x1, y1, label) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.1pt + c-ink)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), label, anchor: "center")
}

// 竖直弹簧：x 位置，从 y0 到 y1 的完整连接（含两段引线）
#let spring(x, y0, y1, amp: 6.5, n: 11) = {
  let z0 = y0 + (y1 - y0) * 0.22
  let z1 = y1 - (y1 - y0) * 0.30
  draw.line(P(x, y0), P(x, z0), stroke: 1.0pt + c-ink)
  let pts = ((x, z0),)
  for i in range(n) {
    let t = (i + 0.5) / n
    let y = z0 + (z1 - z0) * t
    let s = if calc.even(i) { 1 } else { -1 }
    pts.push((x + s * amp, y))
  }
  pts.push((x, z1))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.0pt + c-ink)
  draw.line(P(x, z1), P(x, y1), stroke: 1.0pt + c-ink)
}

// 竖直阻尼器：x 位置，从 y0 到 y1 的完整连接（活塞 + 开口杯）
#let damper(x, y0, y1, half: 9) = {
  let zc0 = y0 + (y1 - y0) * 0.30 // 杯口
  let zc1 = y0 + (y1 - y0) * 0.62 // 杯底
  let zp = (zc0 + zc1) / 2       // 活塞板
  draw.line(P(x, y0), P(x, zp), stroke: 1.0pt + c-ink)
  draw.line(P(x - half, zp), P(x + half, zp), stroke: 1.8pt + c-ink)
  draw.line(P(x - half, zc0), P(x - half, zc1), stroke: 1.0pt + c-ink)
  draw.line(P(x + half, zc0), P(x + half, zc1), stroke: 1.0pt + c-ink)
  draw.line(P(x - half, zc1), P(x + half, zc1), stroke: 1.0pt + c-ink)
  draw.line(P(x, zc1), P(x, y1), stroke: 1.0pt + c-ink)
}

// 小圆滚子
#let roller(x, y, r: 6) = draw.circle(P(x, y), radius: r * u, fill: white, stroke: 1.0pt + c-ink)

// 正弦路面（折线采样）
#let wavy(x0, x1, y0, amp: 6, period: 80) = {
  let pts = ()
  let n = int((x1 - x0) / 4)
  for i in range(n + 1) {
    let x = x0 + (x1 - x0) * i / n
    let y = y0 + amp * calc.sin((x - x0) / period * 2 * calc.pi)
    pts.push((x, y))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.1pt + c-ink)
}

#canvas({
  draw.rect(P(0, 0), P(1000, 669), fill: white, stroke: none)

  // =================== 面板 (a) ===================
  // 质量块
  block(8, 102, 238, 173, [])
  draw.content(P(161, 120), text(size: 12pt)[$m_b$], anchor: "center")
  block(70, 273, 175, 332, [])
  draw.content(P(148, 300), text(size: 12pt)[$m_w$], anchor: "center")
  // 重力箭头
  arrow(25, 108, 25, 160)
  draw.content(P(88, 120), text(size: 11pt)[$m_b g$], anchor: "center")
  arrow(85, 275, 85, 330)
  draw.content(P(50, 303), text(size: 11pt)[$m_w g$], anchor: "center")
  arrow(339, 102, 339, 167)
  draw.content(P(360, 130), text(size: 11pt)[$g$], anchor: "center")
  // 上组弹簧/阻尼（m_b → m_w）
  spring(102, 173, 273)
  damper(150, 173, 273)
  draw.content(P(62, 210), text(size: 11pt)[$k_b$], anchor: "center")
  draw.content(P(188, 210), text(size: 11pt)[$b_b$], anchor: "center")
  // 下组弹簧/阻尼（m_w → 底部）
  spring(102, 332, 430)
  damper(150, 332, 430)
  draw.content(P(62, 362), text(size: 11pt)[$k_w$], anchor: "center")
  draw.content(P(188, 362), text(size: 11pt)[$b_w$], anchor: "center")
  // 底部横梁与滚子
  draw.line(P(100, 430), P(158, 430), stroke: 1.0pt + c-ink)
  roller(127, 436)
  // 位移基准 z_b、z_w、z_r
  draw.line(P(238, 160), P(262, 160), stroke: 0.8pt + c-ink)
  arrow(264, 168, 264, 94)
  draw.content(P(293, 116), text(size: 11pt)[$z_b$], anchor: "center")
  draw.line(P(175, 322), P(258, 322), stroke: 0.8pt + c-ink)
  arrow(264, 342, 264, 256)
  draw.content(P(293, 270), text(size: 11pt)[$z_w$], anchor: "center")
  draw.line(P(160, 432), P(258, 432), stroke: 0.8pt + c-ink)
  arrow(264, 448, 264, 404)
  draw.content(P(293, 408), text(size: 11pt)[$z_r$], anchor: "center")
  // 底部抗力
  arrow(127, 516, 127, 442)
  draw.content(P(252, 470), text(size: 9.5pt)[$F_r + (m_b + m_w) g$], anchor: "center")
  draw.content(P(165, 655), text(size: 11pt)[(a)], anchor: "center")

  // =================== 面板 (b) ===================
  block(392, 90, 612, 160, [])
  draw.content(P(490, 108), text(size: 12pt)[$m_b$], anchor: "center")
  block(450, 268, 555, 326, [])
  draw.content(P(525, 298), text(size: 12pt)[$m_w$], anchor: "center")
  // 可变弹簧/阻尼（k_b、b_b 上划斜箭头）
  spring(480, 160, 268)
  damper(520, 160, 268)
  arrow(462, 222, 499, 194)
  arrow(503, 230, 541, 202)
  // 下组弹簧/阻尼
  spring(480, 326, 418)
  damper(525, 326, 418)
  draw.content(P(438, 362), text(size: 11pt)[$k_w$], anchor: "center")
  draw.content(P(566, 362), text(size: 11pt)[$b_w$], anchor: "center")
  // 底部横梁 + 滚子 + 波浪路面
  draw.line(P(462, 418), P(538, 418), stroke: 1.0pt + c-ink)
  roller(500, 428)
  wavy(378, 642, 438, amp: 5, period: 75)
  draw.line(P(378, 438), P(642, 438), stroke: (paint: c-ink, thickness: 0.6pt, dash: "dashed"))
  // z_r 激励标注
  draw.content(P(398, 402), text(size: 11pt)[$z_r$], anchor: "center")
  arrow(420, 462, 420, 410)
  // 波长尺寸线（两端箭头向外 + 端部竖线）
  let dy = 470
  draw.line(P(420, dy), P(598, dy), stroke: 0.9pt + c-ink)
  head(470, dy, 418, dy)
  head(548, dy, 600, dy)
  draw.line(P(420, dy - 9), P(420, dy + 9), stroke: 0.9pt + c-ink)
  draw.line(P(600, dy - 9), P(600, dy + 9), stroke: 0.9pt + c-ink)
  // 波长公式
  draw.content(P(535, 496), text(size: 13pt)[$lambda = frac(Omega, 2 pi v)$], anchor: "center")
  draw.content(P(490, 655), text(size: 11pt)[(b)], anchor: "center")

  // =================== 面板 (c) ===================
  // 虚线边界框
  draw.line(
    P(680, 55), P(957, 55), P(957, 495), P(680, 495),
    close: true,
    stroke: (paint: c-ink, thickness: 1.0pt, dash: "dashed"),
  )
  // m_b 与中间力块
  block(712, 82, 932, 155, [])
  draw.content(P(820, 120), text(size: 12pt)[$m_b$], anchor: "center")
  draw.line(P(822, 155), P(822, 188), stroke: 1.0pt + c-ink)
  draw.rect(P(730, 186), P(930, 238), fill: white, stroke: 1.1pt + c-ink)
  draw.content(P(830, 212), text(size: 8.5pt)[$F_0 + Delta F_p + Delta F_a$], anchor: "center")
  draw.line(P(822, 236), P(822, 270), stroke: 1.0pt + c-ink)
  // m_w 与弹簧阻尼
  block(760, 270, 860, 330, [])
  draw.content(P(830, 300), text(size: 12pt)[$m_w$], anchor: "center")
  spring(790, 330, 432)
  damper(830, 330, 432)
  draw.content(P(750, 362), text(size: 11pt)[$k_w$], anchor: "center")
  draw.content(P(872, 362), text(size: 11pt)[$b_w$], anchor: "center")
  draw.line(P(776, 432), P(852, 432), stroke: 1.0pt + c-ink)
  roller(812, 436)
  wavy(690, 950, 444, amp: 6, period: 80)

  // 顶部能量输入箭头（双线箭头）与 |Q̇|
  draw.line(P(850, 66), P(934, 37), stroke: 1.0pt + c-ink)
  draw.line(P(854, 73), P(938, 44), stroke: 1.0pt + c-ink)
  head(922, 40, 948, 31, size: 15)
  draw.content(P(902, 14), text(size: 13pt)[$|dot(Q)|$], anchor: "center")
  // 右侧压力 P_a（双线箭头，指向左下方）
  draw.line(P(955, 204), P(916, 230), stroke: 1.0pt + c-ink)
  draw.line(P(959, 211), P(920, 237), stroke: 1.0pt + c-ink)
  head(930, 225, 904, 244, size: 15)
  draw.content(P(934, 174), text(size: 11pt)[$P_a$], anchor: "center")
  // 底部能量流（双线竖直箭头）
  draw.line(P(723, 540), P(723, 512), stroke: 1.0pt + c-ink)
  draw.line(P(730, 540), P(730, 512), stroke: 1.0pt + c-ink)
  head(726, 518, 726, 500, size: 14)
  draw.content(P(828, 514), text(size: 12pt)[$F_r dot(z)_r = v D_s$], anchor: "center")
  draw.content(P(815, 655), text(size: 11pt)[(c)], anchor: "center")

  // =================== 图例 ===================
  // 左：力（实心粗箭头）
  draw.line(P(20, 592), P(148, 592), stroke: 1.6pt + c-ink)
  head(135, 592, 158, 592, size: 15)
  draw.content(P(178, 590), text(size: 10.5pt)[力], anchor: "west")
  // 右：能量流（空心双线箭头）
  draw.line(P(670, 586), P(785, 586), stroke: 1.0pt + c-ink)
  draw.line(P(670, 593), P(785, 593), stroke: 1.0pt + c-ink)
  head(775, 590, 798, 590, size: 15)
  draw.content(P(870, 590), text(size: 10.5pt)[能量流], anchor: "center")
})
