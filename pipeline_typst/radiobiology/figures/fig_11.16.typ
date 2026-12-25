// =====================================================================
// 图 11.16 —— 益生菌、益生元与粪菌移植（Probiotics, prebiotics and
// Fecal Microbiota Transplantation）对肠道各层的放射防护作用：
// 肠腔（Gut microbiome）→ 黏液层（Mucus layer）→ 肠上皮（Intestinal
// Epithelium，含干细胞与杯状细胞）→ 固有层（Lamina Propria）。
// 原图：fig_11.16.png（1248×604 px）
// 纯 CeTZ：肠道分层、细菌/细胞/免疫细胞为简化矢量示意，
// 各色框与文字逐项重现。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 604
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.76pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 5.76pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

#let ink = rgb("#1a1a1a")
#let blue = rgb("#1a4a9a")
#let red = rgb("#c03030")
#let green = rgb("#4a9a4a")
#let brown = rgb("#8a6a2a")
#let purple = rgb("#5a2a7a")

#let fpg(..pts, fill: none, stroke: none, th: 1pt) = draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
#let L(x1, y1, x2, y2, fill: ink, th: 1pt, dash: none) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: fill, thickness: th, dash: dash))
#let disc(cx, cy, r, fill: none, stroke: none, th: 1pt) = draw.circle(P(cx, cy), radius: r * u, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
// 圆角文字框
#let bbox(x1, y1, x2, y2, rows, col, size: 5.85pt, fill: white) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: (paint: col, thickness: 1.6pt), radius: 4 * u)
  let n = rows.len()
  let lh = 21
  for i in range(n) {
    T((x1 + x2) / 2, (y1 + y2) / 2 + (i - (n - 1) / 2) * lh, rows.at(i), size: size)
  }
}
// 短杆菌（胶囊形）
#let rod(x, y, len: 16, ang: 0deg, fill: rgb("#8a8a8a")) = {
  let dx = calc.cos(ang) * len / 2
  let dy = calc.sin(ang) * len / 2
  draw.line(P(x - dx, y - dy), P(x + dx, y + dy), stroke: (paint: fill, thickness: 5pt))
  disc(x - dx, y - dy, 2.5, fill: fill)
  disc(x + dx, y + dy, 2.5, fill: fill)
}
// 带鞭毛的杆菌（弧线尾）
#let flag(x, y, len: 18, fill: rgb("#7a7a9a")) = {
  rod(x, y, len: len, ang: 20deg, fill: fill)
  let prev = P(x + len / 2 * calc.cos(20deg), y + len / 2 * calc.sin(20deg))
  for i in range(1, 9) {
    let t = i / 8
    let px = x + len / 2 * calc.cos(20deg) + t * 16
    let py = y + len / 2 * calc.sin(20deg) - t * 6 + 4 * calc.sin(t * 3 * calc.pi)
    draw.line(prev, P(px, py), stroke: (paint: fill, thickness: 1pt))
    prev = P(px, py)
  }
}
// 星形巨噬细胞（伪足）
#let macrophage(cx, cy, r, fill: rgb("#c8b8dc")) = {
  for i in range(7) {
    let a = (i * 51 + 10) * 1deg
    let ax = cx + r * 1.7 * calc.cos(a)
    let ay = cy + r * 1.7 * calc.sin(a)
    draw.line(P(cx, cy), P(ax, ay), stroke: (paint: fill, thickness: 4pt))
    disc(ax, ay, 3.5, fill: fill)
  }
  disc(cx, cy, r, fill: fill)
  disc(cx, cy, r * 0.5, fill: rgb("#8a6a9a"))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 外框 =================
  draw.rect(P(295, 10), P(1235, 590), fill: none, stroke: (paint: rgb("#8a8a8a"), thickness: 1.2pt))

  // ================= 左侧说明与肠道图标 =================
  T(165, 214, [益生菌、益生元], size: 6.84pt, fill: purple, weight: "bold", style: "italic")
  T(165, 238, [与], size: 6.84pt, fill: purple, weight: "bold", style: "italic")
  T(165, 264, [粪菌移植], size: 6.84pt, fill: purple, weight: "bold", style: "italic")
  // 肠道示意（粉色肠管）
  let gut = rgb("#e8a8a8")
  let gutd = rgb("#c07a7a")
  // 大肠框（倒 U）
  L(112, 330, 112, 410, fill: gut, th: 12pt)
  L(112, 330, 210, 330, fill: gut, th: 12pt)
  L(210, 330, 210, 410, fill: gut, th: 12pt)
  L(112, 410, 210, 410, fill: gut, th: 8pt)
  // 小肠盘曲（多条波浪线）
  for k in range(4) {
    let prev = P(130 + k * 14, 340 + k * 14)
    for i in range(1, 13) {
      let t = i / 12
      let px = 130 + k * 14 + t * 60
      let py = 340 + k * 14 + 8 * calc.sin(t * 3 * calc.pi)
      draw.line(prev, P(px, py), stroke: (paint: gutd, thickness: 5pt))
      prev = P(px, py)
    }
  }
  // 盲肠/阑尾小突起
  L(112, 408, 102, 428, fill: gutd, th: 5pt)

  // ================= 肠腔：细菌群（Gut microbiome） =================
  // 分散的细菌（位置固定，颜色/形态对应原图示意）
  let rods = (
    (452, 132, 15, -20deg, rgb("#7a7a7a")), (490, 148, 14, 30deg, rgb("#8a7a9a")),
    (520, 168, 16, 50deg, rgb("#9a9a9a")), (545, 150, 14, -30deg, rgb("#b07a5a")),
    (560, 118, 13, 10deg, rgb("#8a8a8a")), (585, 140, 15, 70deg, rgb("#7a8a9a")),
    (612, 160, 16, -50deg, rgb("#9a8a9a")), (640, 125, 14, 20deg, rgb("#8a8a8a")),
    (662, 150, 15, -10deg, rgb("#a07a5a")), (690, 135, 14, 60deg, rgb("#8a8a8a")),
    (720, 165, 16, 30deg, rgb("#8a7a9a")), (748, 140, 14, -40deg, rgb("#9a9a9a")),
    (770, 170, 15, 10deg, rgb("#7a7a8a")), (792, 150, 14, 80deg, rgb("#c07a5a")),
    (820, 130, 16, -20deg, rgb("#7a8a7a")), (852, 160, 14, 40deg, rgb("#8a8a8a")),
    (880, 140, 15, -60deg, rgb("#8a7a9a")), (912, 170, 14, 20deg, rgb("#9a8a8a")),
    (940, 150, 16, 50deg, rgb("#7a7a7a")), (968, 135, 14, -30deg, rgb("#a07a5a")),
    (990, 165, 15, 20deg, rgb("#8a8a8a")), (1030, 172, 14, -50deg, rgb("#7a8a9a")),
    (1060, 155, 15, 10deg, rgb("#9a9a9a")), (1090, 175, 14, 40deg, rgb("#8a7a8a")),
    (1000, 122, 13, 0deg, rgb("#8a8a8a")), (960, 190, 14, 20deg, rgb("#a07a5a")),
  )
  for (x, y, l, a, c) in rods { rod(x, y, len: l, ang: a, fill: c) }
  let flags = ((540, 135), (600, 178), (650, 155), (800, 160), (870, 170), (930, 155), (1040, 160), (1070, 140))
  for (x, y) in flags { flag(x, y, len: 16, fill: rgb("#7a7a8a")) }
  // 球菌（链状/成对）
  for (x, y, c) in ((550, 145, rgb("#7a9a7a")), (558, 152, rgb("#7a9a7a")), (566, 146, rgb("#7a9a7a")),
                    (680, 132, rgb("#8a8a8a")), (688, 140, rgb("#8a8a8a")), (696, 134, rgb("#8a8a8a")),
                    (610, 145, rgb("#c07a5a")), (618, 152, rgb("#c07a5a")),
                    (835, 145, rgb("#8a7a9a")), (843, 151, rgb("#8a7a9a")),
                    (905, 140, rgb("#8a8a8a")), (912, 147, rgb("#8a8a8a")),
                    (1015, 142, rgb("#7a7a8a")), (1022, 149, rgb("#7a7a8a")),
                    (1120, 160, rgb("#9a9a9a")), (1128, 167, rgb("#9a9a9a"))) {
    disc(x, y, 5, fill: c)
  }
  T(1160, 138, [肠道微生物组], size: 6.12pt)

  // ================= 顶部两个提示框与箭头 =================
  bbox(508, 36, 700, 88, ("抑制病原菌定植",), red, size: 6.12pt)
  // 红色向上箭头/抑制线（从细菌区指向框）
  L(635, 132, 635, 92, fill: red, th: 2.2pt)
  L(627, 104, 635, 92, fill: red, th: 2.2pt)
  L(643, 104, 635, 92, fill: red, th: 2.2pt)
  L(700, 128, 708, 128, fill: red, th: 2.6pt)
  // 绿色框与弯曲返回箭头
  bbox(900, 100, 1092, 142, ("恢复微生物组", "正常平衡"), green, size: 6.12pt)
  let prev = P(878, 182)
  for i in range(1, 21) {
    let t = i / 20
    let x = 878 + 88 * t
    let y = 182 - 30 * calc.sin(t * 1.6 * calc.pi) - 20 * t
    draw.line(prev, P(x, y), stroke: (paint: green, thickness: 3.6pt))
    prev = P(x, y)
  }
  // 箭头尖（指向右上进入框）
  L(938, 130, 962, 126, fill: green, th: 4pt)
  L(962, 126, 950, 138, fill: green, th: 4pt)
  L(962, 126, 956, 112, fill: green, th: 4pt)

  // ================= 黏液层（Mucus layer，波浪上缘） =================
  draw.rect(P(330, 228), P(1160, 338), fill: rgb("#d8e4f2"), stroke: none)
  for i in range(0, 28) {
    let x = 342 + i * 30
    disc(x, 228, 22, fill: rgb("#d8e4f2"))
  }
  for i in range(0, 28) {
    let x = 342 + i * 30
    disc(x, 236, 18, fill: rgb("#d8e4f2"))
  }
  T(1175, 272, [黏液层], size: 6.12pt)
  // 黏液层中的少量细菌
  rod(455, 275, len: 14, ang: 20deg, fill: rgb("#8a8a8a"))
  rod(500, 262, len: 14, ang: -30deg, fill: rgb("#9a8a9a"))
  rod(540, 290, len: 14, ang: 60deg, fill: rgb("#8a8a8a"))
  rod(745, 205, len: 14, ang: -20deg, fill: rgb("#7a8a7a"))
  rod(790, 200, len: 14, ang: 30deg, fill: rgb("#8a7a9a"))
  rod(840, 212, len: 14, ang: -40deg, fill: rgb("#a07a5a"))
  disc(470, 255, 5, fill: rgb("#7a9a7a"))
  disc(860, 205, 5, fill: rgb("#c07a5a"))

  // ================= 肠上皮层（Intestinal Epithelium） =================
  // 基底（淡蓝）
  draw.rect(P(330, 336), P(1160, 398), fill: rgb("#b0cce8"), stroke: none)
  // 单层柱状细胞（并列竖长圆角矩形）
  let i = 0
  for x in range(334, 1160, step: 25) {
    let isStem = x >= 742 and x < 900
    let fillc = if isStem { rgb("#f0c8a0") } else { rgb("#a8c4e4") }
    draw.rect(P(x, 336), P(x + 23, 398), fill: fillc, stroke: (paint: rgb("#8aa8c8"), thickness: 0.8pt), radius: 4 * u)
    // 细胞核（基底部圆形）
    disc(x + 11, 384, 6, fill: if isStem { rgb("#d89a70") } else { rgb("#7a9ac8") })
    // 微绒毛（顶端细竖线）
    for j in range(3) {
      L(x + 5 + j * 6, 336, x + 5 + j * 6, 328, fill: rgb("#c8d8e8"), th: 1pt)
    }
    i += 1
  }
  // 杯状细胞（tan，含浅色黏蛋白颗粒）
  for (gx, gy) in ((625, 362), (990, 360)) {
    disc(gx, gy, 17, fill: rgb("#d8b890"), stroke: rgb("#b09868"), th: 1pt)
    for (dx, dy, r) in ((-6, -4, 4), (4, -6, 4), (0, 4, 5), (-8, 6, 3), (8, 4, 3)) {
      disc(gx + dx, gy + dy, r, fill: rgb("#f4ecd8"))
    }
  }
  T(1165, 365, [肠上皮], size: 6.12pt)

  // ================= 固有层（Lamina Propria） =================
  draw.rect(P(300, 398), P(1235, 585), fill: rgb("#f4f4f8"), stroke: none)
  T(1178, 448, [固有层], size: 6.12pt)
  // 免疫细胞（星形巨噬 + 圆形淋巴/树突细胞）
  for (x, y, r) in ((560, 440, 13), (700, 455, 12), (890, 515, 14), (950, 555, 12), (1290, 0, 0)) {
    if r > 0 { macrophage(x, y, r, fill: rgb("#c8b8dc")) }
  }
  for (x, y, r, c) in ((540, 530, 16, rgb("#d8b8d8")), (585, 570, 12, rgb("#c8b8d8")),
                       (640, 520, 14, rgb("#d8b8d8")), (610, 555, 11, rgb("#c0a8d0")),
                       (780, 480, 12, rgb("#d8b8d8")), (820, 510, 10, rgb("#c8b8d8")),
                       (690, 560, 12, rgb("#d0b0d8")), (1060, 470, 12, rgb("#d8b8d8")),
                       (1030, 505, 10, rgb("#c8b8d8")), (1100, 520, 12, rgb("#d8b8d8"))) {
    disc(x, y, r, fill: c)
    disc(x, y, r * 0.45, fill: rgb("#9a7aaa"))
  }
  for (x, y, r) in ((845, 548, 14), (880, 566, 11), (960, 470, 10), (1010, 555, 10)) {
    macrophage(x, y, r * 0.8, fill: rgb("#c8b8dc"))
  }

  // ================= 四个蓝/红/黄/紫作用框 =================
  bbox(322, 245, 700, 292, ("通过增加黏蛋白生成与紧密连接", "蛋白表达，增强黏液层功能"), blue, size: 5.94pt)
  // 蓝色向上箭头（增强）
  L(660, 236, 660, 190, fill: blue, th: 3.4pt)
  L(650, 204, 660, 190, fill: blue, th: 3.4pt)
  L(670, 204, 660, 190, fill: blue, th: 3.4pt)

  bbox(322, 340, 535, 388, ("提高肠隐窝", "存活率"), blue, size: 5.94pt)
  L(492, 396, 492, 330, fill: blue, th: 3.4pt)
  L(482, 344, 492, 330, fill: blue, th: 3.4pt)
  L(502, 344, 492, 330, fill: blue, th: 3.4pt)

  bbox(875, 262, 1062, 312, ("减少上皮细胞", "凋亡"), red, size: 6.12pt)
  // 红色抑制竖线 + T 形横杠
  L(850, 258, 850, 330, fill: red, th: 2.2pt)
  L(840, 330, 862, 330, fill: red, th: 2.6pt)

  bbox(735, 430, 890, 468, ("可释放 SOD", "诱导抗炎效应"), brown, size: 5.76pt, fill: rgb("#f8f4dc"))
  // 棕色点线箭头向左
  for i in range(8) {
    let x = 680 + i * 8
    L(x, 447, x + 4, 447, fill: brown, th: 3pt)
  }
  L(676, 447, 690, 439, fill: brown, th: 2.2pt)
  L(676, 447, 690, 455, fill: brown, th: 2.2pt)

  bbox(360, 505, 690, 548, ("减少结肠炎症细胞因子", "（IL-6、TNF-α 或 NF-κB p65）"), purple, size: 5.94pt)
  // 紫色向下箭头（减少）
  L(662, 505, 662, 560, fill: purple, th: 3pt)
  L(653, 546, 662, 560, fill: purple, th: 3pt)
  L(671, 546, 662, 560, fill: purple, th: 3pt)

  bbox(930, 490, 1165, 535, ("白细胞向结肠黏膜", "募集"), purple, size: 5.94pt)
  // 紫色弯曲虚线箭头（从免疫细胞指向框）
  let prev = P(900, 545)
  for i in range(1, 13) {
    let t = i / 12
    let x = 900 + 25 * t - 12 * calc.sin(t * 2 * calc.pi)
    let y = 545 - 12 * t
    draw.line(prev, P(x, y), stroke: (paint: purple, thickness: 2pt, dash: (array: (3pt, 3pt), phase: 0pt)))
    prev = P(x, y)
  }
  L(912, 517, 928, 508, fill: purple, th: 2.4pt)
  L(912, 517, 922, 531, fill: purple, th: 2.4pt)
})
