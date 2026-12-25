// =====================================================================
// 图 2.29 —— 辐射诱导的旁观者效应（bystander effect）信号传递示意：
// 上游信号（Gap junctions / Exosomes / Bystander factors / UV photons /
// Ca²⁺ flux）→ 细胞膜受体 → p53、ROS、NO、细胞因子、生物胺、TGFβ →
// 膜外传播（PROPAGATION）到邻近细胞。
// 原图：fig_2.29.png（934×1243 px）
// 纯 CeTZ 示意：脂双层条带、圆形图标、箭头、橙色渐变扇面与文字标签。
// 图标为简化矢量近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 934
#let H = 1243
#let wcm = 12
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let purple = rgb("#5a2d8a")
#let orange = rgb("#e08a20")
#let red = rgb("#c0392b")

// 膜条带（磷脂双层示意）
#let membrane(y0, y1) = {
  draw.rect(P(5, y0), P(925, y1), fill: rgb("#f5e6c8"), stroke: none)
  for i in range(0, 90) {
    let x = 8 + i * 10.2
    // 上排小圆
    draw.circle(P(x, y0 + 8), radius: 3 * u, fill: rgb("#e8c080"), stroke: none)
    // 下排小圆
    draw.circle(P(x, y1 - 8), radius: 3 * u, fill: rgb("#e8c080"), stroke: none)
    // 尾巴
    draw.line(P(x, y0 + 11), P(x, y0 + 25), stroke: (paint: rgb("#e0b060"), thickness: 1pt))
    draw.line(P(x, y1 - 11), P(x, y1 - 25), stroke: (paint: rgb("#e0b060"), thickness: 1pt))
  }
  draw.rect(P(5, y0), P(925, y1), fill: none, stroke: (paint: rgb("#e8c080"), thickness: 1pt))
}
// 箭头
#let arrow(x1, y1, x2, y2, th: 1.8pt, color: black) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: color, thickness: th))
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x2, y2), P(x2 - ux * 13 - uy * 7, y2 - uy * 13 + ux * 7), stroke: (paint: color, thickness: th))
  draw.line(P(x2, y2), P(x2 - ux * 13 + uy * 7, y2 - uy * 13 - ux * 7), stroke: (paint: color, thickness: th))
}
// 橙色渐变扇面（用水平细线，宽度随 y 变化；中心对称）
#let fan(cx, ytop, ybot, wtop, wbot, flip: false) = {
  let n = 60
  for i in range(n) {
    let t = i / (n - 1)
    let y = ytop + t * (ybot - ytop)
    let half = wtop / 2 + (wbot / 2 - wtop / 2) * t
    let col = rgb(int(250 - 5 * t), int(200 - 55 * t), int(120 - 40 * t))
    draw.line(P(cx - half, y), P(cx + half, y), stroke: (paint: col, thickness: 2.4 * 1pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部五个图标 =================
  let icons = (
    (95, "Gap\nJunctions"),
    (300, "Exosomes"),
    (450, "Bystander Factor\nMolecules"),
    (620, "Ultraviolet\nPhotons"),
    (800, "Calcium\nFlux"),
  )
  // 1. Gap junctions：两个细胞（粉红团）+ 红色弧箭头
  draw.circle(P(95, 70), radius: 48 * u, fill: white, stroke: (paint: rgb("#999999"), thickness: 1.4pt))
  for k in range(2) {
    let yy = 45 + k * 45
    for i in range(6) {
      let a = i * 60deg
      draw.circle(P(95 + 11 * calc.cos(a), yy + 11 * calc.sin(a)), radius: 8 * u, fill: rgb("#e08080"), stroke: (paint: rgb("#c05050"), thickness: 0.6pt))
    }
  }
  for k in range(2) {
    let yy = 55 + k * 32
    for i in range(10) {
      let a0 = (200 + i * 10) * 1deg
      let a1 = (200 + (i + 1) * 10) * 1deg
      draw.line(P(52 + 16 * calc.cos(a0), yy + 16 * calc.sin(a0)), P(52 + 16 * calc.cos(a1), yy + 16 * calc.sin(a1)), stroke: (paint: red, thickness: 1.2pt))
    }
  }
  // 2. Exosomes：橙色细胞簇
  draw.circle(P(300, 70), radius: 48 * u, fill: white, stroke: (paint: rgb("#999999"), thickness: 1.4pt))
  for i in range(13) {
    let a = i * 137deg
    let rr = 8 + calc.rem(i * 9, 26)
    draw.circle(P(300 + rr * calc.cos(a), 70 + rr * calc.sin(a)), radius: 9 * u, fill: rgb("#e8a040"), stroke: (paint: rgb("#c08020"), thickness: 0.6pt))
  }
  // 3. Bystander factor molecules：方框内 6 个红球
  draw.circle(P(450, 70), radius: 48 * u, fill: white, stroke: (paint: rgb("#999999"), thickness: 1.4pt))
  draw.rect(P(415, 45), P(485, 95), fill: none, stroke: (paint: purple, thickness: 1.8pt))
  for k in range(2) {
    for j in range(3) {
      draw.circle(P(428 + j * 22, 58 + k * 25), radius: 9 * u, fill: rgb("#c03040"), stroke: (paint: rgb("#801020"), thickness: 0.6pt))
    }
  }
  // 4. UV photons：紫色波浪箭头
  draw.circle(P(620, 70), radius: 48 * u, fill: white, stroke: (paint: rgb("#999999"), thickness: 1.4pt))
  let prev = P(578, 70)
  for i in range(1, 40) {
    let t = i / 39
    let x = 578 + t * 76
    let y = 70 + 10 * calc.sin(t * 4 * calc.pi) * calc.sin(t * calc.pi)
    draw.line(prev, P(x, y), stroke: (paint: purple, thickness: 2.2pt))
    prev = P(x, y)
  }
  draw.line(P(650, 70), P(668, 70), stroke: (paint: purple, thickness: 2.2pt))
  draw.line(P(668, 70), P(660, 64), stroke: (paint: purple, thickness: 2.2pt))
  draw.line(P(668, 70), P(660, 76), stroke: (paint: purple, thickness: 2.2pt))
  // 5. Calcium flux：同心圆+红核
  draw.circle(P(800, 70), radius: 48 * u, fill: white, stroke: (paint: rgb("#999999"), thickness: 1.4pt))
  for r in (12, 20, 28, 36) {
    draw.circle(P(800, 70), radius: r * u, fill: none, stroke: (paint: rgb("#666666"), thickness: 1pt))
  }
  draw.circle(P(800, 70), radius: 8 * u, fill: rgb("#c05050"), stroke: none)
  for i in range(6) {
    let a = i * 60deg
    draw.circle(P(800 + 36 * calc.cos(a), 70 + 36 * calc.sin(a)), radius: 3 * u, fill: red, stroke: none)
  }
  // 标签
  T(95, 160, [缝隙], size: 11pt)
  T(95, 180, [连接], size: 11pt)
  T(300, 160, [外泌体], size: 11pt)
  T(450, 160, [旁观者因子], size: 11pt)
  T(450, 180, [分子], size: 11pt)
  T(620, 160, [紫外], size: 11pt)
  T(620, 180, [光子], size: 11pt)
  T(800, 160, [钙], size: 11pt)
  T(800, 180, [通量], size: 11pt)

  // 箭头/大括号向下到膜
  arrow(95, 210, 95, 300, th: 1.6pt)
  arrow(800, 210, 800, 300, th: 1.6pt)
  // 中间三条汇总到受体
  draw.line(P(300, 210), P(462, 260), stroke: (paint: black, thickness: 1.6pt))
  draw.line(P(450, 210), P(462, 260), stroke: (paint: black, thickness: 1.6pt))
  draw.line(P(620, 210), P(462, 260), stroke: (paint: black, thickness: 1.6pt))
  arrow(462, 260, 462, 310, th: 1.6pt)

  // ================= 上膜 =================
  membrane(300, 340)
  // 受体圆内嵌
  draw.circle(P(462, 320), radius: 32 * u, fill: white, stroke: (paint: rgb("#999999"), thickness: 1.4pt))
  T(462, 306, [受体？], size: 10pt)
  // 膜内小柱（3 个紫色/红色）
  for k in range(3) {
    draw.rect(P(430 + k * 22, 308), P(444 + k * 22, 338), fill: if k == 1 { rgb("#c03050") } else { orange }, stroke: none)
  }

  // ================= 橙色扇面（膜下） =================
  fan(462, 360, 470, 60, 700)
  // 扇面轮廓
  draw.line(P(112, 470), P(350, 430), P(462, 360), P(574, 430), P(812, 470), stroke: (paint: rgb("#555555"), thickness: 2pt))

  // ================= 六个分子圆 =================
  let mols = (
    (95, "p53", "p53"),
    (245, "ROS", "ROS"),
    (405, "Nitric\nOxide", "Nitric"),
    (580, "Cytokines", "Cytokines"),
    (730, "Biogenic\nAmines", "Biogenic"),
    (870, "TGFβ", "TGFβ"),
  )
  let cy = 610
  // p53 圆内双螺旋
  draw.circle(P(95, cy), radius: 48 * u, fill: white, stroke: (paint: rgb("#999999"), thickness: 1.4pt))
  for i in range(7) {
    let xx = 65 + i * 9
    draw.line(P(xx, cy - 20), P(xx + 6, cy - 8), stroke: (paint: purple, thickness: 2pt))
    draw.line(P(xx + 6, cy - 8), P(xx, cy + 4), stroke: (paint: purple, thickness: 2pt))
    draw.line(P(xx, cy + 4), P(xx + 6, cy + 16), stroke: (paint: purple, thickness: 2pt))
  }
  // ROS：4 个红球+黑点
  draw.circle(P(245, cy), radius: 48 * u, fill: white, stroke: (paint: rgb("#999999"), thickness: 1.4pt))
  for (dx, dy) in ((-20, -12), (14, -18), (-12, 18), (20, 14)) {
    draw.circle(P(245 + dx, cy + dy), radius: 10 * u, fill: rgb("#d05040"), stroke: (paint: rgb("#a02020"), thickness: 0.8pt))
  }
  // NO：文字 •N=O
  draw.circle(P(405, cy), radius: 48 * u, fill: white, stroke: (paint: rgb("#999999"), thickness: 1.4pt))
  draw.circle(P(392, cy), radius: 4 * u, fill: black, stroke: none)
  T(412, cy, [N], size: 18pt, weight: "bold")
  draw.line(P(425, cy - 4), P(443, cy - 4), stroke: (paint: red, thickness: 3pt))
  T(455, cy, [O], size: 18pt, weight: "bold")
  // Cytokines：粉红棒状分子
  draw.circle(P(580, cy), radius: 48 * u, fill: white, stroke: (paint: rgb("#999999"), thickness: 1.4pt))
  for k in range(4) {
    draw.line(P(555 + k * 12, cy + 25), P(568 + k * 12, cy - 22), stroke: (paint: rgb("#e09060"), thickness: 6pt))
  }
  // Biogenic amines：化学结构简图（六元环 + 链 + NH2）
  draw.circle(P(730, cy), radius: 48 * u, fill: white, stroke: (paint: rgb("#999999"), thickness: 1.4pt))
  for i in range(6) {
    let a0 = (i * 60) * 1deg
    let a1 = ((i + 1) * 60) * 1deg
    draw.line(P(705 + 16 * calc.cos(a0), cy - 8 + 16 * calc.sin(a0)), P(705 + 16 * calc.cos(a1), cy - 8 + 16 * calc.sin(a1)), stroke: (paint: rgb("#c06050"), thickness: 1.4pt))
  }
  draw.line(P(721, cy - 8), P(750, cy + 12), stroke: (paint: rgb("#c06050"), thickness: 1.4pt))
  T(765, cy + 25, [NH₂], size: 9pt)
  // TGFβ：橙色二聚体
  draw.circle(P(870, cy), radius: 48 * u, fill: white, stroke: (paint: rgb("#999999"), thickness: 1.4pt))
  for k in range(2) {
    draw.line(P(848 + k * 28, cy - 18), P(848 + k * 28, cy + 18), stroke: (paint: rgb("#f0a030"), thickness: 8pt))
  }
  draw.line(P(848, cy - 10), P(876, cy - 10), stroke: (paint: rgb("#d08020"), thickness: 4pt))
  // 标签
  T(95, 700, [p53], size: 13pt)
  T(245, 700, [ROS], size: 13pt)
  T(405, 700, [一氧化氮], size: 13pt)
  T(580, 700, [细胞因子], size: 13pt)
  T(730, 700, [生物胺], size: 13pt)
  T(870, 700, [TGFβ], size: 13pt)

  // ================= 第二层膜 =================
  membrane(800, 840)
  // 向下箭头
  arrow(95, 845, 95, 940, th: 1.6pt)
  arrow(870, 845, 870, 940, th: 1.6pt)

  // ================= PROPAGATION 扇面 =================
  fan(462, 1030, 1150, 60, 700)
  draw.line(P(112, 1150), P(350, 1100), P(462, 1030), P(574, 1100), P(812, 1150), stroke: (paint: rgb("#555555"), thickness: 2pt))
  T(462, 1085, [传播], size: 26pt, weight: "bold")

  // ================= 底部传播图标 =================
  // UV 圆（左）
  draw.circle(P(360, 1190), radius: 40 * u, fill: white, stroke: (paint: rgb("#999999"), thickness: 1.4pt))
  let prev2 = P(328, 1190)
  for i in range(1, 30) {
    let t = i / 29
    let x = 328 + t * 60
    let y = 1190 + 9 * calc.sin(t * 3 * calc.pi) * calc.sin(t * calc.pi)
    draw.line(prev2, P(x, y), stroke: (paint: purple, thickness: 2pt))
    prev2 = P(x, y)
  }
  draw.line(P(388, 1190), P(402, 1190), stroke: (paint: purple, thickness: 2pt))
  draw.line(P(402, 1190), P(396, 1185), stroke: (paint: purple, thickness: 2pt))
  draw.line(P(402, 1190), P(396, 1195), stroke: (paint: purple, thickness: 2pt))
  // Ca 圆（右）
  draw.circle(P(500, 1185), radius: 40 * u, fill: white, stroke: (paint: rgb("#999999"), thickness: 1.4pt))
  for r in (10, 17, 24, 31) {
    draw.circle(P(500, 1185), radius: r * u, fill: none, stroke: (paint: rgb("#666666"), thickness: 1pt))
  }
  draw.circle(P(500, 1185), radius: 7 * u, fill: rgb("#c05050"), stroke: none)
  // 下排三个圆：gap junction, exosome, bystander
  let cy2 = 1255
  // gap
  draw.circle(P(330, cy2), radius: 38 * u, fill: white, stroke: (paint: rgb("#999999"), thickness: 1.4pt))
  for k in range(2) {
    let yy = cy2 - 22 + k * 44
    for i in range(6) {
      let a = i * 60deg
      draw.circle(P(330 + 9 * calc.cos(a), yy + 9 * calc.sin(a)), radius: 6 * u, fill: rgb("#e08080"), stroke: (paint: rgb("#c05050"), thickness: 0.5pt))
    }
  }
  // exosome
  draw.circle(P(462, cy2), radius: 38 * u, fill: white, stroke: (paint: rgb("#999999"), thickness: 1.4pt))
  for i in range(10) {
    let a = i * 137deg
    let rr = 6 + calc.rem(i * 7, 20)
    draw.circle(P(462 + rr * calc.cos(a), cy2 + rr * calc.sin(a)), radius: 7 * u, fill: rgb("#e8a040"), stroke: (paint: rgb("#c08020"), thickness: 0.5pt))
  }
  // bystander
  draw.circle(P(595, cy2), radius: 38 * u, fill: white, stroke: (paint: rgb("#999999"), thickness: 1.4pt))
  draw.rect(P(570, cy2 - 20), P(620, cy2 + 20), fill: none, stroke: (paint: purple, thickness: 1.4pt))
  for k in range(2) {
    for j in range(3) {
      draw.circle(P(580 + j * 17, cy2 - 10 + k * 20), radius: 7 * u, fill: rgb("#c03040"), stroke: (paint: rgb("#801020"), thickness: 0.5pt))
    }
  }
})
