// =====================================================================
// 图 2.8 —— 天然与人工辐射源、环境放射性核素迁移及剂量构成饼图
// 原图：fig_2.8.png（933×1127 px）
// 纯 CeTZ 示意：上部环境迁移示意（大气/土壤/水体/食物链）＋图例，
// 下部天然源（80%）与人工源（20%）饼图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 933
#let H = 1127
#let wcm = 13
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let purple = rgb("#7b3f8c")
#let dkpurple = rgb("#5a2d6b")
#let orange = rgb("#d68a2e")
#let water = rgb("#cfe8f5")
#let green = rgb("#3a9d3a")
#let springs = rgb("#7a3f9a")

// 波浪线
#let wavy(x, y, w, amp, color, th: 1.4pt, n: 30) = {
  let prev = P(x, y)
  for i in range(1, n + 1) {
    let t = i / n
    let cur = P(x + t * w, y + amp * calc.sin(t * 4 * calc.pi))
    draw.line(prev, cur, stroke: (paint: color, thickness: th))
    prev = cur
  }
}
// 虚线箭头
#let darrow(x1, y1, x2, y2, color) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: color, thickness: 1.4pt, dash: "dashed"))
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x2, y2), P(x2 - ux * 10 - uy * 5, y2 - uy * 10 + ux * 5), stroke: (paint: color, thickness: 1.4pt))
  draw.line(P(x2, y2), P(x2 - ux * 10 + uy * 5, y2 - uy * 10 - ux * 5), stroke: (paint: color, thickness: 1.4pt))
}
// 饼图扇区（角度为屏幕角度：0=右，顺时针为正）
#let pie(cx, cy, r, start, stop, color) = {
  let pts = ()
  pts.push(P(cx, cy))
  let n = 40
  for i in range(n + 1) {
    let a = (start + (stop - start) * i / n) * 1deg
    pts.push(P(cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  for i in range(pts.len() - 1) {
    draw.line(pts.at(i), pts.at(i + 1), stroke: (paint: color, thickness: 0.5pt))
  }
  // 填充扇形：用三角网格近似
  for i in range(1, pts.len() - 1) {
    draw.line(pts.at(0), pts.at(i), stroke: (paint: color, thickness: 0.5pt))
    draw.line(P(cx, cy), pts.at(i + 1), stroke: (paint: color, thickness: 0.5pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 图例（右上） =================
  wavy(690, 30, 36, 7, springs, th: 1.6pt)
  T(738, 30, [外照射], size: 8pt, anchor: "west")
  darrow(700, 70, 700, 96, purple)
  T(710, 86, [吸入/食入], size: 9pt, anchor: "west", fill: purple, weight: "bold")
  // 橙色小点
  for (dx, dy) in ((0, 0), (8, 6), (4, 12), (12, 14)) {
    draw.circle(P(698 + dx, 128 + dy), radius: 2 * u, fill: orange, stroke: none)
  }
  T(722, 140, [天然放射性], size: 8pt, anchor: "west")
  T(722, 162, [核素], size: 8pt, anchor: "west")

  // ================= 环境示意 =================
  // 宇宙辐射
  T(180, 40, [宇宙辐射], size: 9pt)
  for i in range(4) {
    wavy(150 + i * 35, 55, 20, 6, springs, th: 1.6pt)
  }
  // 大气/地面等高线
  draw.line(P(20, 190), P(200, 160), P(430, 190), P(700, 120), P(910, 150), stroke: (paint: rgb("#8fc99a"), thickness: 1.4pt))
  draw.line(P(20, 360), P(140, 330), P(260, 355), P(420, 360), stroke: (paint: rgb("#8fc99a"), thickness: 1.4pt))
  draw.line(P(600, 350), P(700, 300), P(860, 292), P(930, 330), stroke: (paint: rgb("#8fc99a"), thickness: 1.4pt))

  // 左侧文字与放射性核素
  T(40, 112, [宇生], size: 8pt, anchor: "west")
  T(40, 138, [放射性核素], size: 8pt, anchor: "west")
  T(170, 108, [¹⁴C], size: 8pt)
  T(170, 130, [³H], size: 8pt)
  T(170, 152, [⁷Be], size: 8pt)
  for (xx, yy) in ((120, 150), (140, 172), (95, 190), (170, 165), (110, 210), (55, 300), (65, 340), (80, 380), (40, 405), (80, 430), (120, 440)) {
    draw.circle(P(xx, yy), radius: 2 * u, fill: orange, stroke: none)
  }
  T(55, 250, [吸入], size: 9pt, anchor: "west", fill: purple, weight: "bold")
  darrow(120, 250, 165, 285, purple)
  // 小人
  draw.circle(P(175, 285), radius: 5 * u, fill: black, stroke: none)
  draw.line(P(175, 290), P(175, 312), stroke: 2.2pt)
  draw.line(P(175, 298), P(165, 308), stroke: 1.6pt)
  draw.line(P(175, 298), P(185, 308), stroke: 1.6pt)
  draw.line(P(175, 312), P(168, 328), stroke: 1.6pt)
  draw.line(P(175, 312), P(182, 328), stroke: 1.6pt)

  // 房屋与室内氡
  draw.line(P(285, 245), P(400, 165), P(515, 245), stroke: (paint: rgb("#4a4a4a"), thickness: 2.2pt))
  draw.line(P(285, 245), P(285, 360), stroke: 2.2pt)
  draw.line(P(515, 245), P(515, 360), stroke: 2.2pt)
  T(340, 148, [建筑材料], size: 8pt)
  draw.line(P(340, 158), P(340, 195), stroke: 1pt + rgb("#666666"))
  T(440, 240, [室内氡], size: 8pt)
  for (xx, yy) in ((320, 200), (355, 185), (390, 195), (350, 230)) {
    wavy(xx, yy, 18, 5, springs, th: 1.2pt, n: 16)
  }
  // 房屋内两人
  for (px, py) in ((385, 305), (420, 300)) {
    draw.circle(P(px, py), radius: 6 * u, fill: black, stroke: none)
    draw.line(P(px, py + 6), P(px, py + 34), stroke: 2.4pt)
    draw.line(P(px, py + 34), P(px - 7, py + 56), stroke: 2pt)
    draw.line(P(px, py + 34), P(px + 7, py + 56), stroke: 2pt)
  }
  T(285, 395, [吸入], size: 9pt, anchor: "west", fill: purple, weight: "bold")
  darrow(300, 390, 355, 340, purple)
  darrow(465, 380, 430, 345, purple)
  T(490, 420, [食入], size: 9pt, anchor: "west", fill: purple, weight: "bold")

  // 水体（河流/湖泊）
  draw.line(P(30, 420), P(120, 440), P(250, 460), P(360, 520), P(470, 600), P(620, 640), P(760, 620), P(800, 560), P(700, 500), P(560, 470), P(380, 430), stroke: (paint: rgb("#8ec6e6"), thickness: 1.4pt))
  // 水面
  draw.rect(P(250, 460), P(600, 600), fill: rgb("#d8eef8"), stroke: none)
  T(90, 430, [陆地辐射], size: 8pt)
  for i in range(3) {
    wavy(90 + i * 28, 400, 18, 5, springs, th: 1.4pt, n: 14)
  }
  T(95, 520, [²³²Th、²³⁸U、²³⁵U 系], size: 8pt, anchor: "west")
  T(95, 548, [⁴⁰K 等], size: 8pt, anchor: "west")
  T(95, 578, [陆地放射性核素], size: 8pt, anchor: "west")
  // 饮水
  T(370, 448, [饮用水], size: 8pt)
  // 水杯
  draw.line(P(420, 430), P(428, 462), stroke: 1.6pt)
  draw.line(P(420, 462), P(436, 462), stroke: 1.6pt)
  draw.line(P(436, 462), P(444, 430), stroke: 1.6pt)
  // 水生动物/植物
  draw.rect(P(300, 548), P(400, 602), fill: rgb("#4f9fc4"), stroke: none)
  T(350, 572, [水生], size: 8.5pt, fill: white)
  T(350, 595, [动物], size: 8.5pt, fill: white)
  draw.rect(P(440, 545), P(540, 600), fill: rgb("#4f9fc4"), stroke: none)
  T(490, 567, [水生], size: 8.5pt, fill: white)
  T(490, 590, [植物], size: 8.5pt, fill: white)
  // 鱼/水草简化
  draw.circle(P(270, 530), radius: 12 * u, fill: rgb("#e2a334"), stroke: none)
  draw.line(P(280, 530), P(295, 522), stroke: (paint: rgb("#e2a334"), thickness: 2pt))
  draw.line(P(280, 530), P(295, 538), stroke: (paint: rgb("#e2a334"), thickness: 2pt))
  // 橙色点（水中）
  for (xx, yy) in ((500, 525), (530, 535), (600, 560), (650, 580), (580, 610), (690, 550), (720, 590)) {
    draw.circle(P(xx, yy), radius: 2 * u, fill: orange, stroke: none)
  }
  T(675, 540, [水中的放射性核素], size: 8pt)
  darrow(590, 530, 360, 545, orange)

  // 食物/饮料
  T(595, 214, [食物与饮料], size: 8pt)
  // 盘子
  draw.circle(P(580, 250), radius: 12 * u, fill: rgb("#444444"), stroke: none)
  draw.circle(P(610, 245), radius: 9 * u, fill: white, stroke: (paint: rgb("#444444"), thickness: 1pt))
  draw.line(P(598, 225), P(624, 225), stroke: 1.4pt)
  darrow(560, 250, 450, 320, orange)

  // 动物/农产品
  draw.rect(P(660, 175), P(730, 210), fill: rgb("#8a7564"), stroke: none)
  T(695, 193, [动物], size: 9pt, fill: white)
  // 牛
  draw.circle(P(745, 240), radius: 20 * u, fill: rgb("#9a7d68"), stroke: none)
  draw.circle(P(718, 232), radius: 11 * u, fill: rgb("#9a7d68"), stroke: none)
  // 树
  for (tx, ty) in ((870, 140), (912, 155)) {
    draw.rect(P(tx - 3, ty + 25), P(tx + 3, ty + 55), fill: rgb("#6b4a2b"), stroke: none)
    draw.circle(P(tx, ty), radius: 28 * u, fill: rgb("#4c9a4c"), stroke: none)
  }
  draw.rect(P(770, 270), P(925, 320), fill: rgb("#1f9a3a"), stroke: none)
  T(848, 295, [农业产品], size: 9pt, fill: white)
  darrow(760, 290, 650, 265, orange)
  darrow(770, 330, 770, 310, orange)
  T(818, 342, [根系吸收], size: 8pt)
  // 土壤/岩石
  draw.circle(P(840, 430), radius: 32 * u, fill: rgb("#7a5230"), stroke: none)
  T(660, 398, [土壤/岩石中的], size: 8pt, anchor: "west")
  T(660, 420, [陆地放射性核素], size: 8pt, anchor: "west")
  darrow(780, 465, 600, 580, orange)
  for (xx, yy) in ((800, 400), (840, 380), (880, 405), (830, 450), (900, 450)) {
    draw.circle(P(xx, yy), radius: 2 * u, fill: orange, stroke: none)
  }

  // ================= 下方：条形标题 =================
  draw.rect(P(110, 690), P(350, 720), fill: rgb("#8c3f8c"), stroke: none)
  T(230, 705, [天然源：80%], size: 10pt, fill: white, weight: "bold")
  draw.rect(P(625, 690), P(865, 720), fill: rgb("#1f4e8c"), stroke: none)
  T(745, 705, [人工源：20%], size: 10pt, fill: white, weight: "bold")

  // ================= 左饼图（天然源） =================
  let cx = 250
  let cy = 930
  let r = 170
  // 扇区：从顶部顺时针。角度（屏幕 y 向下）
  // Radon inhalation 42%，External terrestrial 16%，Ingestion 10%，Cosmic 13%，其余（未标注）约19%
  // 按原图：约从 -90 开始顺时针
  let segs = (
    (-90, 60, rgb("#4b1f5e"), "", none),
    (60, 104, rgb("#8c5b9e"), "", none),
    (104, 127, rgb("#a678b8"), "External terrestrial radiation", 16),
    (127, 174, rgb("#8c3f8c"), "Ingestion", 10),
    (174, 221, rgb("#c9a3d4"), "Cosmic radiation", 13),
    (221, 270, rgb("#b9dcf0"), "", none),
  )
  for (a0, a1, col, lab, val) in segs {
    // 用多段线填充扇形：CeTZ 没有直接 fill 多边形，使用 draw.path
    let pts = (P(cx, cy),)
    let n = 24
    for i in range(n + 1) {
      let a = (a0 + (a1 - a0) * i / n) * 1deg
      pts.push(P(cx + r * calc.cos(a), cy + r * calc.sin(a)))
    }
    // 逐三角填充：借助 draw.path 的闭合多边形
    for k in range(0, 100) { let a = (a0 + (a1 - a0) * k / 100) * 1deg; draw.line(P(cx, cy), P(cx + r * calc.cos(a), cy + r * calc.sin(a)), stroke: (paint: col, thickness: 2.4pt)) }
  }
  // 突出的小扇区淡蓝（原图右下的缺口/高亮）
  // 标签
  T(255, 760, [食入], size: 10pt, fill: rgb("#8c3f8c"))
  T(240, 790, [10%], size: 10pt, fill: rgb("#5a2d6b"))
  T(380, 765, [宇宙辐射], size: 10pt, fill: rgb("#a678b8"))
  T(380, 795, [13%], size: 10pt, fill: rgb("#5a2d6b"))
  T(95, 880, [陆地], size: 10pt)
  T(95, 902, [外照射], size: 10pt)
  T(152, 895, [16%], size: 10pt, fill: rgb("#5a2d6b"))
  T(260, 1040, [氡吸入], size: 10pt)
  T(255, 1005, [42%], size: 10pt, fill: white)

  // ================= 右饼图（人工源） =================
  let cx2 = 750
  let cy2 = 915
  let r2 = 115
  // 大扇区蓝色 20%（几乎整个圆，左上有缺口），小橙色 0.6%
  // 画整圆蓝
  draw.circle(P(cx2, cy2), radius: r2 * u, fill: rgb("#1f5a8c"), stroke: none)
  // 小橙色扇区（约 0.6%）
  let pts2 = (P(cx2, cy2),)
  for i in range(13) {
    let a = (60 + i * 2.5) * 1deg
    pts2.push(P(cx2 + r2 * calc.cos(a), cy2 + r2 * calc.sin(a)))
  }
  for k in range(0, 30) { let a = (60 + k * 1.0) * 1deg; draw.line(P(cx2, cy2), P(cx2 + r2 * calc.cos(a), cy2 + r2 * calc.sin(a)), stroke: (paint: rgb("#e08a1e"), thickness: 2.4pt)) }
  T(745, 790, [医学诊断], size: 10pt, fill: rgb("#1f5a8c"))
  T(750, 820, [20%], size: 10pt, fill: white)
  T(926, 1012, [其他人工源], size: 7.5pt, fill: rgb("#d68a2e"), anchor: "east")
  T(865, 990, [0.6%], size: 8pt, fill: rgb("#d68a2e"))
})
