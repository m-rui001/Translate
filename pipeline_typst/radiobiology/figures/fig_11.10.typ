// =====================================================================
// 图 11.10 —— 金属配合物/微量元素（Cu, Zn, Mn, Se）及 MT、SOD、GPx、
// 抗氧化酶、转录因子、DNA 修复与 DNA 损伤抑制之间的机制网络。
// 原图：fig_11.10.png（940×715 px）
// 纯 CeTZ：左侧金属元素列、各功能框/图标（简化）、蓝色/紫色箭头、
// 右侧 DNA damage 大括号。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 940
#let H = 715
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.85pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 5.85pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let purple = rgb("#5a2d8a")
#let blue = rgb("#2b4f9c")
#let gray = rgb("#e0e0e6")

// 箭头
#let arrow(x1, y1, x2, y2, th: 1.4pt, color: blue) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: color, thickness: th))
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x2, y2), P(x2 - ux * 10 - uy * 5, y2 - uy * 10 + ux * 5), stroke: (paint: color, thickness: th))
  draw.line(P(x2, y2), P(x2 - ux * 10 + uy * 5, y2 - uy * 10 - ux * 5), stroke: (paint: color, thickness: th))
}
// 图标框（含标题文字和简化内部图形）
#let iconbox(x0, y0, x1, y1, title1, title2) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#f6f2fa"), stroke: (paint: rgb("#9a8ab0"), thickness: 1.4pt))
  // 内部上区白色
  draw.rect(P(x0 + 4, y0 + 4), P(x1 - 4, y0 + 95), fill: white, stroke: none)
  // 图标占位：几条彩色小线段
  draw.line(P(x0 + 30, y0 + 70), P(x1 - 30, y0 + 70), stroke: (paint: rgb("#7a5a9a"), thickness: 3pt))
  draw.circle(P((x0 + x1) / 2, y0 + 50), radius: 22 * u, fill: rgb("#d8c8e8"), stroke: (paint: rgb("#9a7ab8"), thickness: 1pt))
  T((x0 + x1) / 2, y0 + 98, title1, size: 6.17pt)
  if title2 != "" {
    T((x0 + x1) / 2, y0 + 126, title2, size: 5.53pt)
  }
}
// 方框标签
#let labelbox(x0, y0, x1, y1, size: 6.5pt, lh: 20, ..lines) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#e8e2f0"), stroke: (paint: rgb("#8a7aa0"), thickness: 1.2pt))
  let ts = lines.pos()
  let n = ts.len()
  let cy = (y0 + y1) / 2
  for i in range(n) {
    T((x0 + x1) / 2, cy + (i - (n - 1) / 2) * lh, ts.at(i), size: size)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 右侧大括号主竖线（置于各框下层）
  draw.line(P(842, 8), P(842, 680), stroke: (paint: purple, thickness: 1.6pt))

  // ================= 左侧金属列 =================
  draw.rect(P(18, 220), P(102, 445), fill: rgb("#e8f0f8"), stroke: none)
  let mets = ((52, "Cu", rgb("#cfe6f2")), (100, "Zn", rgb("#dceccf")), (148, "Mn", rgb("#d0d8ec")), (215, "Se", rgb("#f2e6a0")))
  for (my, lab, col) in mets {
    draw.circle(P(60, my), radius: 24 * u, fill: col, stroke: none)
    T(60, my, lab, size: 7.8pt, weight: "bold")
  }
  // "Or" 与 "Metal complex"
  T(60, 185, [或], size: 6.5pt)
  draw.content(P(82, 315), text(size: 7.8pt, weight: "bold", rotate(-90deg, reflow: true)[金属配合物]), anchor: "center")

  // ================= 顶部三个图标框 =================
  iconbox(140, 10, 305, 148, [提高 SOD], [清除氧化剂])
  iconbox(360, 10, 565, 148, [提高 GPx 及], [硫氧还蛋白还原酶活性])
  iconbox(650, 10, 835, 148, [抑制 ROS 生成], "")
  // GPx 标签（图标内）
  T(405, 68, [GPx], size: 5.85pt)

  // ================= 中右：MT 相关框 =================
  // MT gene 图标
  draw.circle(P(215, 200), radius: 18 * u, fill: rgb("#7ac050"), stroke: none)
  T(215, 200, [Zn²⁺], size: 6.5pt)
  draw.rect(P(190, 232), P(270, 250), fill: rgb("#f0d8a0"), stroke: (paint: rgb("#c0a060"), thickness: 1pt))
  T(230, 241, [MT-1], size: 5.85pt)
  // DNA
  for i in range(0, 8) {
    let xx = 180 + i * 8
    let yy = 268 + 6 * calc.sin(i * 0.8)
    draw.line(P(xx, yy), P(xx + 8, 268 - 6 * calc.sin(i * 0.8)), stroke: (paint: blue, thickness: 2pt))
  }
  T(185, 295, [MT 基因], size: 6.5pt)
  // 激活箭头
  draw.line(P(270, 275), P(365, 320), stroke: (paint: black, thickness: 2.2pt))
  draw.line(P(365, 320), P(355, 308), stroke: 2.2pt)
  draw.line(P(365, 320), P(352, 320), stroke: 2.2pt)
  T(340, 356, [MT 基因], size: 6.5pt)
  T(338, 384, [激活], size: 6.5pt)
  // 方框 大量生成 MT
  labelbox(380, 295, 625, 395, [大量生成], [金属硫蛋白（MT）], size: 6.17pt, lh: 24)
  // 图标：弯曲蛋白
  for k in range(4) {
    draw.line(P(450 + k * 25, 300 + k * 12), P(470 + k * 25, 285 + k * 12), stroke: (paint: rgb("#7a6a8a"), thickness: 2pt))
  }

  // ================= 中下：抑制 ROS / NF-κB =================
  // 抑制 ROS
  labelbox(650, 195, 835, 285, [抑制 ROS 生成])
  // 图标（DNA 交叉）
  for i in range(0, 6) {
    draw.line(P(690 + i * 12, 200), P(720 + i * 12, 226), stroke: (paint: blue, thickness: 2pt))
    draw.line(P(720 + i * 12, 200), P(690 + i * 12, 226), stroke: (paint: rgb("#e08a9a"), thickness: 2pt))
  }
  // 抑制 NF-κB
  draw.rect(P(650, 395), P(835, 515), fill: rgb("#e8e2f0"), stroke: (paint: rgb("#8a7aa0"), thickness: 1.2pt))
  draw.circle(P(710, 420), radius: 20 * u, fill: rgb("#4a3a8a"), stroke: none)
  T(710, 420, [NF-κB], size: 5.2pt, fill: white)
  for i in range(0, 7) {
    let xx = 670 + i * 20
    draw.line(P(xx, 470), P(xx + 20, 455), stroke: (paint: blue, thickness: 5pt))
  }
  T(742.5, 495, [抑制 NF-κB 信号], size: 6.5pt)

  // ================= 右下：DNA 修复 =================
  draw.rect(P(650, 555), P(900, 675), fill: rgb("#e8e2f0"), stroke: (paint: rgb("#8a7aa0"), thickness: 1.2pt))
  T(760, 603, [触发 DNA 修复蛋白], size: 5.2pt)
  T(760, 627, [及酶类抗氧化剂], size: 5.2pt)
  // 图标
  draw.circle(P(720, 565), radius: 16 * u, fill: rgb("#e8c060"), stroke: none)
  for i in range(0, 8) {
    let xx = 690 + i * 22
    draw.line(P(xx, 560), P(xx + 16, 548), stroke: (paint: blue, thickness: 3pt))
  }
  // 竖排文字
  draw.content(P(866, 615), text(size: 6.3pt, rotate(-90deg, reflow: true)[DNA 糖基化酶]), anchor: "center")
  draw.content(P(884, 615), text(size: 6.3pt, rotate(-90deg, reflow: true)[GSH 过氧化物酶]), anchor: "center")

  // ================= 左下：抑制 DNA 断裂 =================
  labelbox(90, 525, 280, 650, [抑制 DNA 链], [断裂形成])
  // 图标
  for i in range(0, 7) {
    let xx = 130 + i * 16
    draw.line(P(xx, 540), P(xx + 10, 560), stroke: (paint: blue, thickness: 4pt))
    draw.line(P(xx, 560), P(xx + 10, 540), stroke: (paint: blue, thickness: 4pt))
  }

  // ================= 中下：稳定锌指结构域 =================
  draw.rect(P(330, 500), P(590, 660), fill: rgb("#e8e2f0"), stroke: (paint: rgb("#8a7aa0"), thickness: 1.2pt))
  T(460, 628, [稳定转录因子], size: 5.85pt)
  T(460, 648, [的锌指结构域], size: 5.85pt)
  // 图标：绿色环 + DNA
  for i in range(0, 25) {
    let a = i * 14deg
    draw.circle(P(450 + 25 * calc.cos(a), 530 + 12 * calc.sin(a)), radius: 6 * u, fill: rgb("#9ad070"), stroke: none)
  }
  for i in range(0, 8) {
    let xx = 410 + i * 14
    draw.line(P(xx, 525), P(xx + 14, 545), stroke: (paint: blue, thickness: 2pt))
  }
  T(460, 562, [p53], size: 5.2pt)
  T(460, 580, [AP-1], size: 5.2pt)
  T(460, 598, [NF-κB], size: 5.2pt)

  // ================= 箭头网络 =================
  // 金属列到各框
  arrow(108, 260, 195, 148, color: blue)
  arrow(108, 300, 360, 148, color: blue)
  arrow(105, 240, 380, 260, color: blue)
  arrow(108, 350, 650, 240, color: blue)
  arrow(108, 320, 330, 560, color: blue)
  arrow(108, 385, 360, 540, color: blue)
  arrow(108, 420, 650, 420, color: blue)
  // 连接框
  arrow(625, 330, 650, 250, color: purple)
  arrow(625, 360, 650, 440, color: purple)
  arrow(590, 580, 650, 600, color: purple)
  // 金属列到左下框（紫）
  arrow(108, 430, 180, 520, color: purple)
  // 抑制 DNA strand break 箭头
  draw.line(P(240, 650), P(240, 680), stroke: (paint: purple, thickness: 1.4pt))
  // 阻断箭头到 DNA damage
  draw.line(P(842, 345), P(860, 345), stroke: (paint: purple, thickness: 1.6pt))
  // 阻断符号（竖线）
  draw.line(P(850, 328), P(850, 362), stroke: (paint: purple, thickness: 2pt))
  // DNA damage 竖框
  draw.rect(P(862, 180), P(912, 390), fill: rgb("#f0f0f0"), stroke: (paint: black, thickness: 1.4pt))
  draw.content(P(887, 285), text(size: 7.15pt, rotate(-90deg, reflow: true)[DNA 损伤]), anchor: "center")
  // 闪电
  let bolt = ((820, 100), (845, 150), (830, 152), (850, 195), (835, 197), (855, 235))
  for i in range(bolt.len() - 1) {
    draw.line(P(bolt.at(i).at(0), bolt.at(i).at(1)), P(bolt.at(i + 1).at(0), bolt.at(i + 1).at(1)), stroke: (paint: rgb("#e09030"), thickness: 3pt))
  }
})
