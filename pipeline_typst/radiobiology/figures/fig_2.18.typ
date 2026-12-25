// =====================================================================
// 图 2.18 —— 葡萄糖与 [¹⁸F]FDG 经 Glut 转运入细胞后的代谢及 PET 滞留机制
// 原图：fig_2.18.png（611×459 px）
// 纯 CeTZ：细胞膜轮廓、紫色 Glut 转运体、分子结构式（文字/简图）、
// 代谢通路箭头、六边形葡萄糖/FDG-6-P 图标、线粒体与高尔基体示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 611
#let H = 459
#let wcm = 11
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 9pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let purple = rgb("#7a4a8a")
#let redc = rgb("#c0392b")
#let grn = rgb("#3a8a5a")

// 箭头
#let arrow(x1, y1, x2, y2, th: 1.1pt, color: black) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: color, thickness: th))
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x2, y2), P(x2 - ux * 7 - uy * 4, y2 - uy * 7 + ux * 4), stroke: (paint: color, thickness: th))
  draw.line(P(x2, y2), P(x2 - ux * 7 + uy * 4, y2 - uy * 7 - ux * 4), stroke: (paint: color, thickness: th))
}

// 六边形糖环（简化）
#let hex(cx, cy, r, color: purple) = {
  for i in range(6) {
    let a0 = (i * 60 - 30) * 1deg
    let a1 = ((i + 1) * 60 - 30) * 1deg
    draw.line(P(cx + r * calc.cos(a0), cy + r * calc.sin(a0)), P(cx + r * calc.cos(a1), cy + r * calc.sin(a1)), stroke: (paint: color, thickness: 1.1pt))
  }
  T(cx, cy, [O], size: 7pt, fill: color)
  T(cx - r - 2, cy - 12, [OH], size: 6pt, fill: color)
  T(cx + r + 4, cy - 10, [OH], size: 6pt, fill: color)
  T(cx - r * 0.8, cy + r * 0.9, [HO], size: 6pt, fill: color)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 细胞轮廓 =================
  draw.circle(P(375, 232), radius: 205 * u, fill: rgb("#f6f4f8"), stroke: (paint: rgb("#b8b0c0"), thickness: 1.4pt))
  // 细胞核
  draw.circle(P(345, 205), radius: 72 * u, fill: rgb("#e9e0ee"), stroke: (paint: rgb("#c8b8d4"), thickness: 1.2pt))
  // 高尔基体/内质网弧形
  for k in range(4) {
    let r = 95 + k * 16
    for i in range(20) {
      let a0 = (215 + i * 4) * 1deg
      let a1 = (215 + (i + 1) * 4) * 1deg
      if k < 2 {
        draw.line(P(350 + r * calc.cos(a0), 210 + r * calc.sin(a0)), P(350 + r * calc.cos(a1), 210 + r * calc.sin(a1)), stroke: (paint: rgb("#d8d0e0"), thickness: 3pt))
      }
      if k in (2, 3) {
        draw.line(P(360 - (r - 25) * calc.cos(a0), 210 + (r - 25) * calc.sin(a0)), P(360 - (r - 25) * calc.cos(a1), 210 + (r - 25) * calc.sin(a1)), stroke: (paint: rgb("#d8d0e0"), thickness: 3pt))
      }
    }
  }
  // 线粒体（上方和右下）
  for (mx, my, rot) in ((420, 78, 12), (475, 330, -28)) {
    draw.circle(P(mx, my), radius: 24 * u, fill: rgb("#eae2f0"), stroke: (paint: rgb("#c0b0cc"), thickness: 1.2pt))
    for k in range(3) {
      draw.line(P(mx - 14, my - 8 + k * 8), P(mx + 14, my - 8 + k * 8), stroke: (paint: rgb("#c8b8d4"), thickness: 1.8pt))
    }
  }
  // 细胞质内小点
  for (dx, dy) in ((330, 90), (345, 115), (390, 130), (300, 150), (430, 170), (450, 250), (290, 330), (390, 370), (430, 380), (520, 220), (470, 380)) {
    draw.circle(P(dx, dy), radius: 3 * u, fill: rgb("#d8cfe0"), stroke: none)
  }

  // ================= 左侧：葡萄糖通路 =================
  // 葡萄糖结构简图（吡喃环）
  hex(68, 80, 30)
  T(64, 35, [OH], size: 7pt)
  T(80, 118, [OH], size: 7pt)
  T(38, 55, [HO], size: 7pt)
  T(97, 66, [OH], size: 7pt)
  T(55, 143, [葡萄糖], size: 10.5pt)
  // 紫色 Glut 转运体（葡萄糖）
  draw.circle(P(140, 128), radius: 33 * u, fill: purple, stroke: none)
  // 画成不规则双叶
  draw.circle(P(130, 120), radius: 23 * u, fill: purple, stroke: none)
  draw.circle(P(152, 135), radius: 25 * u, fill: purple, stroke: none)
  T(140, 128, [GLUT], size: 9.5pt, weight: "bold", fill: white)
  // 进入细胞
  arrow(110, 95, 172, 152)
  arrow(172, 122, 110, 165)
  // 细胞内通路
  T(230, 190, [葡萄糖], size: 10.5pt)
  arrow(262, 172, 300, 105)
  T(242, 148, [己糖激酶], size: 9.2pt, fill: redc)
  T(300, 88, [葡萄糖-6-磷酸], size: 9.5pt)
  arrow(340, 78, 398, 52)
  T(450, 34, [果糖-6-磷酸], size: 9.5pt)
  T(425, 112, [磷酸葡萄糖], size: 8.6pt, fill: redc)
  T(425, 126, [异构酶], size: 8.6pt, fill: redc)
  // 虚线箭头 -> 丙酮酸
  for i in range(7) {
    let x = 415 + i * 8
    draw.line(P(x, 70), P(x + 5, 70), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  }
  draw.line(P(472, 70), P(464, 66), stroke: 1.2pt)
  draw.line(P(472, 70), P(464, 74), stroke: 1.2pt)
  T(530, 70, [丙酮酸], size: 9.5pt)

  // ================= 左下：[¹⁸F]FDG 通路 =================
  hex(55, 330, 28, color: rgb("#5a4a3a"))
  T(20, 285, [HO], size: 7pt)
  T(55, 270, [OH], size: 7pt)
  T(55, 380, [[¹⁸F]FDG], size: 10pt)
  // 紫色 Glut（FDG）
  draw.circle(P(140, 330), radius: 33 * u, fill: purple, stroke: none)
  draw.circle(P(130, 322), radius: 23 * u, fill: purple, stroke: none)
  draw.circle(P(152, 337), radius: 25 * u, fill: purple, stroke: none)
  T(140, 330, [GLUT], size: 9.5pt, weight: "bold", fill: white)
  arrow(110, 305, 175, 335)
  arrow(175, 350, 110, 365)
  // 胞内 FDG
  T(245, 305, [[¹⁸F]FDG], size: 10pt)
  arrow(278, 315, 295, 345)
  T(332, 340, [己糖激酶], size: 9.2pt, fill: redc)
  T(300, 390, [[¹⁸F]FDG-6-磷酸], size: 9.5pt)
  // 阻断箭头（红叉）
  draw.line(P(330, 412), P(360, 435), stroke: (paint: redc, thickness: 2.4pt))
  draw.line(P(360, 412), P(330, 435), stroke: (paint: redc, thickness: 2.4pt))
  T(430, 405, [磷酸葡萄糖], size: 8.6pt, fill: redc)
  T(430, 419, [异构酶], size: 8.6pt, fill: redc)
  // 小的向下箭头
  arrow(360, 430, 390, 455, th: 1pt)
})
