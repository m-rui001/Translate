// =====================================================================
// 图 12.9 —— Mg-Ca-Zn 合金中 Zn 原子列的高角环状暗场像与原子结构模型
// 原图:figures/fig_12_9.png(1017×276)
// 左:STEM-HAADF 形貌(10 nm 标尺);中:原子分辨晶格像,标注 0.45 nm、
// 0.52 nm 晶面间距与 Zn 原子层(0001);右(b):Mg 与 Ca/Zn 原子列
// 排布示意(六方网格,[10-10] 与 [11-20] 晶向)。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 1017
#let H = 276
#let wcm = 14.5
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman",), size: 5.0pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // =================== (a) STEM-HAADF 形貌 ===================
  rect(10, 14, 222, 262, fill: rgb("#3e3e3e"), stroke: black + 1.2pt)
  // 亮斑/纹路（原子列高亮）
  for k in range(0, 120) {
    let px = 16 + calc.rem(k * 43, 198)
    let py = 20 + calc.rem(k * 71, 234)
    let dx = 5 + calc.rem(k * 5, 8)
    let dy = 4 + calc.rem(k * 3, 7)
    draw.line(P(px, py), P(px + dx, py + dy), stroke: rgb("#d8d8d8") + 1.2pt)
  }
  // 中部宽亮带（晶界/孪晶）
  draw.line(P(30, 250), P(210, 30), stroke: rgb("#8a8a8a") + 10pt)
  draw.line(P(30, 250), P(210, 30), stroke: rgb("#d0d0d0") + 4pt)
  for k in range(0, 40) {
    let px = 34 + calc.rem(k * 29, 160)
    let py = 250 - (px - 30) * 220 / 180 + 14
    if py > 30 and py < 250 {
      draw.line(P(px, py), P(px + 7, py + 6), stroke: white + 1.3pt)
    }
  }
  txt(24, 30, [(a)], size: 8.2pt, fill: white)
  txt(200, 252, [10nm], size: 4.1pt, fill: white)
  draw.line(P(168, 246), P(214, 246), stroke: white + 1.5pt)

  // =================== 中：原子分辨晶格像 ===================
  rect(228, 14, 380, 262, fill: rgb("#d4d4d4"), stroke: black + 1.2pt)
  // 水平晶格条纹（0.52 nm 基面）
  for j in range(0, 30) {
    let y = 22 + j * 8.2
    for i in range(0, 18) {
      let x = 234 + i * 8.2 + (if calc.rem(j, 2) == 1 { 4.1 } else { 0 })
      let v = 150 + 55 * calc.sin(i * 0.8 + j * 0.5)
      circ(x, y, 2.5, fill: rgb(int(v), int(v), int(v)), stroke: rgb("#b0b0b0") + 0.4pt)
    }
  }
  // 中央 Zn 富集亮原子层（白色虚线/亮点）
  for i in range(0, 14) {
    let x = 238 + i * 10
    circ(x, 136 + (if calc.rem(i, 2) == 0 { 1.5 } else { -1.5 }), 3.1, fill: white, stroke: rgb("#777777") + 0.6pt)
  }
  draw.line(P(240, 136), P(366, 136), stroke: black + 0.8pt, dash: (2pt, 2pt))
  // 间距标注 0.45nm
  draw.line(P(280, 126), P(280, 146), stroke: black + 1.1pt)
  ln(((280, 126), (276, 133), (284, 133)), fill: black, stroke: none)
  ln(((280, 146), (276, 139), (284, 139)), fill: black, stroke: none)
  txt(280, 104, [0.45nm], size: 4.7pt, rot: 90deg)
  // 间距标注 0.52nm（右侧垂直）
  draw.line(P(356, 60), P(356, 96), stroke: black + 1.1pt)
  ln(((356, 60), (352, 67), (360, 67)), fill: black, stroke: none)
  ln(((356, 96), (352, 89), (360, 89)), fill: black, stroke: none)
  txt(340, 78, [0.52nm], size: 4.7pt, rot: 90deg)
  // Zn 箭头
  draw.line(P(320, 178), P(300, 144), stroke: black + 1.4pt)
  ln(((300, 144), (309, 148), (303, 154)), fill: black, stroke: none)
  txt(322, 184, [Zn], size: 6.1pt)
  // (0001)
  txt(292, 230, [(0001)], size: 6.3pt)
  draw.line(P(262, 246), P(322, 246), stroke: black + 1.4pt)

  // =================== (b) 原子结构模型 ===================
  txt(398, 26, [(b)], size: 7.7pt)
  let ox = 428
  let oy = 34
  let dx = 40
  let dy = 32
  // 六方网格：蓝(Ca/Zn) 替代 Mg 列，位置呈周期分布
  let blue-set = (
    (1, 0), (3, 1), (5, 1), (8, 0), (10, 1), (0, 2), (3, 2), (4, 3), (6, 3), (8, 3),
    (9, 4), (2, 4), (5, 4), (1, 5), (4, 5), (7, 5), (10, 5),
  )
  // 先画键（相邻网格点连线）
  for j in range(0, 6) {
    for i in range(0, 11) {
      let x = ox + i * dx + (if calc.rem(j, 2) == 1 { dx / 2 } else { 0 })
      let y = oy + j * dy
      if i < 10 {
        draw.line(P(x, y), P(x + dx, y), stroke: rgb("#555555") + 1.0pt)
      }
      if j < 5 {
        let x2 = ox + i * dx + (if calc.rem(j + 1, 2) == 1 { dx / 2 } else { 0 })
        draw.line(P(x, y), P(x2, y + dy), stroke: rgb("#555555") + 1.0pt)
        if calc.rem(j, 2) == 0 {
          draw.line(P(x, y), P(ox + (i - 1) * dx + dx / 2, y + dy), stroke: rgb("#555555") + 1.0pt)
        } else {
          draw.line(P(x, y), P(ox + (i + 1) * dx - dx / 2, y + dy), stroke: rgb("#555555") + 1.0pt)
        }
      }
    }
  }
  // 再画原子
  for j in range(0, 6) {
    for i in range(0, 11) {
      let x = ox + i * dx + (if calc.rem(j, 2) == 1 { dx / 2 } else { 0 })
      let y = oy + j * dy
      let is-blue = blue-set.any(q => q.at(0) == i and q.at(1) == j)
      if is-blue {
        circ(x, y, 7.4, fill: rgb("#3f5fc0"), stroke: rgb("#2a4290") + 1.0pt)
      } else {
        circ(x, y, 7.4, fill: white, stroke: rgb("#444444") + 1.0pt)
      }
    }
  }
  // 晶向轴
  draw.line(P(442, 252), P(442, 200), stroke: black + 1.6pt)
  ln(((442, 194), (437, 204), (447, 204)), fill: black, stroke: none)
  txt(464, 214, [$[10 overline(1) 0]$], size: 6.6pt, rot: 90deg)
  draw.line(P(446, 250), P(552, 250), stroke: black + 1.6pt)
  ln(((560, 250), (550, 245), (550, 255)), fill: black, stroke: none)
  txt(518, 268, [$[11 overline(2) 0]$], size: 6.6pt)
  // 图例
  circ(878, 54, 13, fill: white, stroke: rgb("#444444") + 1.1pt)
  txt(896, 54, [Mg], size: 7.2pt, anchor: "west")
  circ(878, 104, 13, fill: rgb("#3f5fc0"), stroke: rgb("#2a4290") + 1.1pt)
  txt(896, 104, [Ca/Zn], size: 7.2pt, anchor: "west")
})
