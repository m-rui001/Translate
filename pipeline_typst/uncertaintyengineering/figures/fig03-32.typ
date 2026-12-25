// =====================================================================
// 图 3.32 —— 液压膜片执行器：A-A 剖面（左）与圆形横截面（右）
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-32.png（970×726 px）
// 画面：左侧为执行器剖面，标有 液压接头、膜片、滑动衬套、扇形段、活塞杆、
// 波纹气囊、外导向、剖切位置 A—A；
// 右侧为 A-A 圆形横截面（直径 Ø110 mm），4 个扇形段围绕中心活塞杆布置。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 970
#set page(width: 14cm, height: 726 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let g1 = rgb("#c9c9c9")
#let g2 = rgb("#e6e6e6")

// 引出线 + 文字
#let leader(x0, y0, x1, y1, txt) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: 0.8pt + ink)
  draw.content(P(x1, y1 - 14), text(size: 8.5pt)[#txt], anchor: "center")
}

#canvas({
  draw.rect(P(0, 0), P(970, 726), fill: white, stroke: none)

  // ================= 左：A-A 剖面 =================
  // 外导向壳
  draw.line(P(35, 70), P(430, 70), stroke: 1.2pt + ink)
  draw.line(P(35, 70), P(35, 620), stroke: 1.2pt + ink)
  draw.line(P(430, 70), P(430, 620), stroke: 1.2pt + ink)
  draw.line(P(35, 620), P(430, 620), stroke: 1.2pt + ink)
  // 上盖
  draw.rect(P(70, 70), P(390, 160), fill: g1, stroke: 1.2pt + ink)
  // 中央活塞杆
  draw.rect(P(200, 160), P(260, 560), fill: g2, stroke: 1.2pt + ink)
  // 液压接头（顶部斜插）
  draw.line(P(240, 30), P(265, 95), stroke: 1.2pt + ink)
  draw.line(P(265, 95), P(290, 70), stroke: 1.1pt + ink)
  // 膜片与滑动衬套
  draw.rect(P(100, 200), P(380, 230), fill: white, stroke: 1.1pt + ink)
  // 扇形段（左右两个块）
  draw.rect(P(100, 260), P(190, 420), fill: g1, stroke: 1.1pt + ink)
  draw.rect(P(275, 260), P(360, 420), fill: g1, stroke: 1.1pt + ink)
  // 波纹气囊（两侧波浪）
  for side in (0, 1) {
    let x0 = if side == 0 { 80 } else { 390 }
    let pts = ()
    for i in range(0, 25) {
      let t = i / 24
      let yy = 180 + t * 280
      let xx = x0 + 14 * calc.sin(t * 2 * calc.pi * 4)
      pts.push((xx, yy))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.2pt + rgb("#888888"))
  }
  // 底部座
  draw.rect(P(100, 470), P(380, 560), fill: g1, stroke: 1.2pt + ink)
  draw.rect(P(180, 560), P(280, 620), fill: g2, stroke: 1.1pt + ink)
  // 剖切线 A-A
  draw.line(P(55, 260), P(55, 360), stroke: 1.0pt + ink)
  draw.line(P(55, 260), P(65, 275), P(45, 275), close: true, fill: ink, stroke: none)
  draw.content(P(75, 250), text(size: 9pt)[A], anchor: "center")
  draw.line(P(410, 260), P(410, 360), stroke: 1.0pt + ink)
  draw.line(P(410, 360), P(400, 345), P(420, 345), close: true, fill: ink, stroke: none)
  draw.content(P(390, 250), text(size: 9pt)[A], anchor: "center")

  // 标注（中英文）
  leader(265, 65, 540, 95, "液压接头")
  leader(330, 210, 540, 150, "膜片")
  leader(185, 290, 540, 205, "滑动衬套")
  leader(360, 330, 540, 265, "扇形段")
  leader(250, 350, 540, 325, "活塞杆")
  leader(95, 470, 540, 385, "波纹气囊")
  leader(75, 530, 540, 445, "外导向")

  // ================= 右：A-A 横截面 =================
  // 外圆
  let cx = 750
  let cy = 370
  let R = 170
  draw.circle(P(cx, cy), radius: R * u, stroke: 1.2pt + ink)
  draw.circle(P(cx, cy), radius: (R - 18) * u, stroke: 1.0pt + ink)
  // 十字分隔（4 个扇形段）
  draw.line(P(cx - R, cy), P(cx + R, cy), stroke: 1.1pt + ink)
  draw.line(P(cx, cy - R), P(cx, cy + R), stroke: 1.1pt + ink)
  // 中心活塞杆
  draw.circle(P(cx, cy), radius: 38 * u, fill: g2, stroke: 1.2pt + ink)
  draw.circle(P(cx, cy), radius: 16 * u, stroke: 0.9pt + ink)
  // 4 个扇形段内的孔/弹簧
  for (dx, dy) in ((-75, -75), (75, -75), (-75, 75), (75, 75)) {
    draw.rect(P(cx + dx - 22, cy + dy - 22), P(cx + dx + 22, cy + dy + 22), fill: g1, stroke: 1.0pt + ink)
    draw.circle(P(cx + dx, cy + dy), radius: 8 * u, fill: white, stroke: 0.8pt + ink)
  }
  // 直径标注 Ø110 mm
  draw.line(P(cx - R, cy + R + 30), P(cx + R, cy + R + 30), stroke: 0.9pt + ink)
  draw.line(P(cx - R, cy + R + 22), P(cx - R, cy + R + 38), stroke: 0.9pt + ink)
  draw.line(P(cx + R, cy + R + 22), P(cx + R, cy + R + 38), stroke: 0.9pt + ink)
  draw.line(P(cx - R, cy + R + 30), P(cx - R + 12, cy + R + 25), stroke: 0.9pt + ink)
  draw.line(P(cx + R, cy + R + 30), P(cx + R - 12, cy + R + 25), stroke: 0.9pt + ink)
  draw.content(P(cx, cy + R + 58), text(size: 9.5pt)[Ø110 mm], anchor: "center")
  draw.content(P(cx, cy + R + 100), text(size: 10pt)[A-A], anchor: "center")
})
