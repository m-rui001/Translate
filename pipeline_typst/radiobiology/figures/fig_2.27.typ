// =====================================================================
// 图 2.27 —— 随机性效应（线性无阈值模型）与确定性效应（剂量–效应）
// 以及低剂量区（<500 mGy）广义 J 形/适应性反应机制示意图。
// 原图：fig_2.27.png（934×1328 px）
// 纯 CeTZ：上部剂量–效应坐标、右下放大框、下部半圆同心机制带与标注。
// 曲线/色带为示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 934
#let H = 1328
#let wcm = 12
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 9pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let red = rgb("#d02020")
#let orange = rgb("#f07050")
#let darkred = rgb("#a02020")

// 箭头
#let arrow(x1, y1, x2, y2, th: 1.8pt) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: th))
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x2, y2), P(x2 - ux * 14 - uy * 7, y2 - uy * 14 + ux * 7), stroke: (paint: black, thickness: th))
  draw.line(P(x2, y2), P(x2 - ux * 14 + uy * 7, y2 - uy * 14 - ux * 7), stroke: (paint: black, thickness: th))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上部：剂量–效应示意 =================
  // 纵轴（双向箭头）
  arrow(210, 290, 210, 30, th: 2.4pt)
  arrow(210, 440, 210, 300, th: 2.4pt)
  // 横轴
  arrow(210, 380, 830, 380, th: 2.4pt)
  draw.content(P(150, 180), text(size: 12pt, weight: "bold", rotate(-90deg, reflow: true)[随机性效应]), anchor: "center")
  T(570, 412, [有效剂量 (Sv)], size: 12pt, weight: "bold")

  // 红色线性曲线（低剂量起点在原点附近，穿过 1-4 点到 100）
  let pts = ((250, 372), (280, 350), (320, 330), (400, 285), (480, 240), (540, 205), (570, 175), (640, 140), (720, 110))
  for i in range(pts.len() - 1) {
    draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)), stroke: (paint: red, thickness: 2.6pt))
  }
  // 1,2,3,4 红圆
  let dots = ((400, 295, "1"), (480, 248, "2"), (525, 218, "3"), (565, 180, "4"))
  for (x, y, s) in dots {
    draw.circle(P(x, y), radius: 10 * u, fill: red, stroke: none)
    T(x, y, s, size: 8pt, fill: white)
  }
  // 左侧编号说明
  T(265, 95, [1. 无可检测效应], size: 10pt, anchor: "west")
  T(265, 122, [2. 可检测效应], size: 10pt, anchor: "west")
  T(265, 149, [3. 负性效应逐渐加重], size: 10pt, anchor: "west")
  T(265, 176, [4. 致死效应], size: 10pt, anchor: "west")

  // 刻度标签
  T(285, 400, [0.1], size: 9pt)
  T(360, 400, [0.5], size: 9pt)
  T(400, 400, [1.0], size: 9pt)
  T(470, 400, [4.0], size: 9pt)
  T(570, 400, [100], size: 9pt)
  for xx in (285, 400, 570) {
    draw.line(P(xx, 380), P(xx, 387), stroke: 1pt)
  }

  // ================= 低剂量放大框 =================
  draw.rect(P(150, 290), P(405, 405), fill: none, stroke: (paint: black, thickness: 1.6pt))
  // 虚线连接到底部大框
  draw.line(P(150, 405), P(12, 480), stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  draw.line(P(405, 405), P(922, 480), stroke: (paint: black, thickness: 1pt, dash: "dashed"))

  // 框内低剂量外推线（红色虚线）
  let ex1 = ((160, 372), (190, 385), (240, 360), (300, 330), (360, 300), (395, 288))
  let ex2 = ((160, 372), (190, 400), (240, 410), (300, 385), (360, 340), (395, 288))
  let ex3 = ((160, 390), (210, 395), (270, 380), (340, 320), (395, 288))
  for line in (ex1, ex2, ex3) {
    for i in range(line.len() - 1) {
      draw.line(P(line.at(i).at(0), line.at(i).at(1)), P(line.at(i + 1).at(0), line.at(i + 1).at(1)), stroke: (paint: red, thickness: 1.2pt, dash: "dashed"))
    }
  }
  T(275, 418, [低剂量], size: 10pt)
  T(275, 436, [外推], size: 10pt)

  // ================= 确定性效应放大框（右上） =================
  draw.rect(P(505, 155), P(720, 320), fill: white, stroke: (paint: black, thickness: 1.4pt))
  // 两条红色虚线从 4 点发散（指数/线性）
  let d1 = ((510, 300), (560, 250), (620, 210), (680, 180), (720, 170))
  let d2 = ((510, 300), (560, 290), (620, 280), (680, 275), (720, 270))
  let d3 = ((510, 300), (560, 305), (620, 315), (680, 340), (715, 365))
  for line in (d1, d2, d3) {
    for i in range(line.len() - 1) {
      draw.line(P(line.at(i).at(0), line.at(i).at(1)), P(line.at(i + 1).at(0), line.at(i + 1).at(1)), stroke: (paint: red, thickness: 1.3pt, dash: "dashed"))
    }
  }
  // 连接 4 点到框
  draw.line(P(565, 180), P(505, 250), stroke: (paint: red, thickness: 1.3pt))
  T(610, 345, [确定性], size: 10pt)
  T(610, 362, [效应], size: 10pt)

  // ================= 下部大框：低剂量机制 =================
  draw.rect(P(12, 485), P(922, 1315), fill: white, stroke: (paint: black, thickness: 1.8pt))

  // 坐标轴：横轴 Dose (mGy)，纵轴 Adverse Effect
  arrow(250, 865, 830, 865, th: 2.2pt)
  arrow(250, 1020, 250, 630, th: 2.2pt)
  arrow(250, 955, 250, 1040, th: 2.2pt)
  draw.content(P(180, 720), text(size: 12pt, weight: "bold", rotate(-90deg, reflow: true)[不良效应]), anchor: "center")
  T(660, 900, [剂量 (mGy)], size: 16pt, weight: "bold")
  // 刻度
  T(150, 866, [0], size: 10pt)
  T(245, 900, [3], size: 9pt)
  T(460, 900, [500 \*], size: 10pt)
  T(160, 942, [低于本底], size: 10pt, weight: "bold")
  T(160, 962, [剂量], size: 10pt, weight: "bold")

  // 半圆同心带：圆心在 (250, 865)（轴交点），向右
  // 外半径约 300，内半径约 130
  // 用水平/竖直扫描线填充渐变色带（右半圆）
  let cx = 250
  let cy = 865
  let nband = 120
  for i in range(nband) {
    let t = i / (nband - 1)
    // 半径从内 130 到外 300
    let r = 130 + t * 170
    let col = rgb(int(225 - 55 * t), int(205 - 65 * t), int(230 - 25 * t))
    // 半圆：从 -90° 到 90°
    let prev = P(cx, cy - r)
    for k in range(1, 61) {
      let a = (-90 + k * 3) * 1deg
      let cur = P(cx + r * calc.cos(a), cy + r * calc.sin(a))
      draw.line(prev, cur, stroke: (paint: col, thickness: 1.2pt))
      prev = cur
    }
  }
  // 同心弧边界（外、内、中）
  for r in (300, 215, 130) {
    let prev = P(cx, cy - r)
    for k in range(1, 61) {
      let a = (-90 + k * 3) * 1deg
      let cur = P(cx + r * calc.cos(a), cy + r * calc.sin(a))
      draw.line(prev, cur, stroke: (paint: rgb("#555555"), thickness: 1.6pt))
      prev = cur
    }
  }
  // 中心轴上的半圆小扇形（白色/浅色）
  // "Genomic Instability Effects" 文字
  T(305, 800, [基因组], size: 10pt, fill: white, weight: "bold")
  T(305, 818, [不稳定], size: 10pt, fill: white, weight: "bold")
  T(305, 836, [效应], size: 10pt, fill: white, weight: "bold")
  // "Background Adaptive Hormetic Zone"
  T(318, 868, [本底], size: 10pt, fill: white)
  T(318, 886, [适应性], size: 10pt, fill: white)
  T(318, 904, [兴奋], size: 10pt, fill: white)
  T(318, 922, [区], size: 10pt, fill: white)
  // 左下线标注
  T(150, 1080, [不确定区], size: 10pt)
  draw.line(P(170, 1088), P(240, 1050), stroke: 0.8pt)
  T(150, 1125, [过渡区], size: 10pt)
  draw.line(P(180, 1132), P(250, 1060), stroke: 0.8pt)
  T(325, 960, [\* 低剂量机制占优势的界限], size: 9pt)

  // 红色线性剂量效应线（从原点到右上）
  for i in range(0, 20) {
    let x = 250 + i * 24
    let y = 865 - i * 22
    if i < 19 {
      draw.line(P(x, y), P(x + 24, y - 22), stroke: (paint: red, thickness: 1.8pt))
    }
  }
  // 线旁文字
  draw.content(P(530, 630), text(size: 12pt, fill: red, weight: "bold", rotate(-38deg, reflow: true)[线性剂量-效应关系]), anchor: "center")
  // 红色倒三角标记
  let tri = ((755, 640), (740, 660), (770, 660))
  for i in range(3) {
    draw.line(P(tri.at(i).at(0), tri.at(i).at(1)), P(tri.at(calc.rem(i + 1, 3)).at(0), tri.at(calc.rem(i + 1, 3)).at(1)), stroke: (paint: red, thickness: 1.6pt))
  }

  // 六个橙红框标签 + 指向半圆的虚线箭头
  let boxes = (
    (330, 520, "剂量", 340, 660),
    (470, 590, "遗传", 390, 770),
    (545, 710, "生活方式", 435, 830),
    (540, 960, "性别", 410, 945),
    (460, 1080, "年龄", 360, 1000),
    (300, 1105, "其他", 320, 1020),
  )
  for (bx, by, lab, tx, ty) in boxes {
    // 框
    draw.rect(P(bx - 55, by - 22), P(bx + 55, by + 22), fill: orange, stroke: (paint: darkred, thickness: 1.4pt))
    T(bx, by, lab, size: 13pt, fill: white, weight: "bold")
    // 虚线到半圆
    draw.line(P(bx, by), P(tx, ty), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  }
  // Other Stressors 悬于底部
  draw.rect(P(300 - 55, 1105 - 28), P(300 + 55, 1105 + 28), fill: orange, stroke: (paint: darkred, thickness: 1.4pt))
  T(300, 1092, [其他], size: 13pt, fill: white, weight: "bold")
  T(300, 1112, [应激因素], size: 13pt, fill: white, weight: "bold")
})
