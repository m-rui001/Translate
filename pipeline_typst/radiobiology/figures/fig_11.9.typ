// =====================================================================
// 图 11.9 —— 维生素的放射防护作用（RADIOPROTECTION BY VITAMINS）：
// 顶部六种维生素名称（上方金黄色弧线）及维生素 E 的亚型括号；
// 中部为富含这些维生素的食物（灰度照片 → 矢量剪影示意近似）；
// 两条紫色渐变横幅；下部紫色双横线与 7 条作用要点。
// 原图：fig_11.9.png（1248×799 px）
// 纯 CeTZ：弧线、食物剪影、色带、横线与全部文字。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 799
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.4pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 7.4pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

#let purple = rgb("#5a2a70")
#let gold = rgb("#e0a020")
#let ink = rgb("#1a1a1a")

#let fpg(..pts, fill: none, stroke: none, th: 1pt) = draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
#let L(x1, y1, x2, y2, fill: ink, th: 1pt) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: fill, thickness: th))

// 顶部金色弧线：以 (cx, cy) 为圆心、半径 r，取 30°..150°（屏幕上拱）
#let arc_up(cx, cy, r, fill: gold, th: 2pt) = {
  let prev = P(cx + r * calc.cos(30deg), cy - r * calc.sin(30deg))
  for i in range(1, 31) {
    let a = (30 + i * 4) * 1deg
    let pt = P(cx + r * calc.cos(a), cy - r * calc.sin(a))
    draw.line(prev, pt, stroke: (paint: fill, thickness: th))
    prev = pt
  }
}

// 灰度食物剪影辅助
#let gp(..pts, fill: rgb("#9a9a9a")) = fpg(..pts, fill: fill)
#let gcirc(cx, cy, r, fill: rgb("#9a9a9a")) = draw.circle(P(cx, cy), radius: r * u, fill: fill, stroke: none)
#let gell(cx, cy, rx, ry, fill: rgb("#9a9a9a")) = {
  let pts = ()
  for i in range(28) {
    let a = i / 28 * 2 * calc.pi
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部：六个维生素标签 =================
  let titles = (
    (155, ("β-胡萝卜素/", "维生素 A 原")),
    (355, ("抗坏血酸/", "维生素 C")),
    (535, ("视黄醇", "维生素 A")),
    (695, ("维生素 E", "")),
    (895, ("α-硫辛酸", "")),
    (1095, ("维生素 D", "")),
  )
  for (cx, (l1, l2)) in titles {
    arc_up(cx, 126, 104)
    if l2 == "" {
      T(cx, 62, l1, size: 8pt, fill: purple, weight: "bold")
    } else {
      T(cx, 46, l1, size: 8pt, fill: purple, weight: "bold")
      T(cx, 80, l2, size: 8pt, fill: purple, weight: "bold")
    }
  }
  // 维生素 E 下方的亚型括号（Tocopherols / Tocotrienols）
  L(622, 147, 790, 147, fill: ink, th: 1.2pt)
  L(622, 147, 622, 162, fill: ink, th: 1.2pt)
  L(790, 147, 790, 162, fill: ink, th: 1.2pt)
  L(707, 118, 707, 147, fill: ink, th: 1.2pt)
  T(616, 180, [生育酚], size: 7.4pt)
  T(612, 204, [与], size: 7.4pt)
  T(616, 228, [衍生物], size: 7.4pt)
  T(778, 180, [生育三烯酚], size: 7.4pt)
  T(778, 204, [（δ 与 γ）], size: 7.4pt)

  // ================= 左缘细竖线 =================
  L(47, 6, 47, 490, fill: rgb("#8a8a8a"), th: 0.8pt)

  // ================= 中部：食物剪影带（灰度示意，y 190..335） =================
  let g1 = rgb("#b0b0b0")
  let g2 = rgb("#8a8a8a")
  let g3 = rgb("#c8c8c8")
  // 茴香/胡萝卜（左）
  gp(P(30, 330), P(45, 250), P(60, 210), P(75, 195), P(85, 215), P(70, 260), P(60, 330), fill: g2)
  for i in range(5) {
    gp(P(55, 215), P(70 + i * 4, 180 + i * 3), P(80 + i * 4, 200 + i * 2), P(60, 230), fill: g3)
  }
  // 西兰花/深色绿叶
  gcirc(120, 270, 30, fill: g2)
  gcirc(150, 285, 28, fill: g2)
  gcirc(105, 290, 24, fill: g2)
  gp(P(115, 300), P(130, 330), P(145, 300), fill: rgb("#6a6a6a"))
  // 生菜/卷叶
  gell(200, 295, 34, 26, fill: g3)
  gell(190, 285, 20, 16, fill: rgb("#d8d8d8"))
  // 番茄
  gcirc(255, 290, 30, fill: g2)
  gell(250, 280, 12, 8, fill: g3)
  // 叶片（深灰）
  gp(P(280, 290), P(320, 270), P(350, 285), P(330, 310), P(290, 305), fill: g2)
  gp(P(300, 300), P(340, 300), P(350, 320), P(310, 320), fill: rgb("#7a7a7a"))
  // 牛奶瓶/瓶
  gp(P(390, 330), P(390, 245), P(400, 235), P(400, 200), P(425, 200), P(425, 235), P(435, 245), P(435, 330), fill: g3)
  gp(P(400, 250), P(400, 228), P(425, 228), P(425, 250), fill: rgb("#e0e0e0"))
  // 酪梨剖面（左）
  gell(490, 300, 34, 26, fill: g2)
  gell(490, 300, 22, 17, fill: g3)
  gell(490, 300, 14, 11, fill: rgb("#7a7a7a"))
  // 甜椒
  gp(P(520, 330), P(518, 285), P(535, 265), P(555, 280), P(575, 265), P(590, 290), P(585, 330), fill: g2)
  gp(P(548, 300), P(560, 285), P(572, 300), P(565, 325), P(550, 325), fill: rgb("#7a7a7a"))
  // 麦穗
  L(598, 330, 600, 255, fill: g2, th: 1.6pt)
  for i in range(7) {
    L(600, 265 + i * 9, 584, 256 + i * 9, fill: g2, th: 1.4pt)
    L(600, 265 + i * 9, 616, 256 + i * 9, fill: g2, th: 1.4pt)
  }
  // 坚果/杏仁（中右）
  gell(778, 300, 22, 30, fill: g2)
  gell(800, 310, 18, 26, fill: g3)
  gell(760, 318, 16, 22, fill: rgb("#8a8a8a"))
  // 酪梨（右）
  gell(845, 292, 32, 24, fill: g2)
  gell(845, 292, 20, 15, fill: g3)
  gell(845, 292, 12, 9, fill: rgb("#6a6a6a"))
  // 鱼（横向）
  gp(P(885, 290), P(915, 272), P(955, 275), P(975, 290), P(955, 305), P(915, 308), fill: g3)
  gp(P(975, 290), P(995, 272), P(995, 308), fill: g2)
  gcirc(900, 284, 4, fill: rgb("#4a4a4a"))
  // 柠檬片（圆形放射纹）
  gcirc(1018, 292, 32, fill: g3)
  gcirc(1018, 292, 24, fill: rgb("#e0e0e0"))
  for i in range(8) {
    let a = i * 45deg
    L(1018, 292, 1018 + 22 * calc.cos(a), 292 + 22 * calc.sin(a), fill: rgb("#b0b0b0"), th: 1pt)
  }
  // 苹果/番茄（深）
  gcirc(1075, 292, 32, fill: g3)
  gcirc(1075, 292, 24, fill: rgb("#b8b8b8"))
  // 面包/叶片
  gell(1128, 290, 36, 24, fill: g2)
  gell(1128, 286, 26, 14, fill: g3)
  // 最右植物
  gp(P(1175, 330), P(1180, 260), P(1190, 225), P(1200, 260), P(1195, 330), fill: g2)
  for i in range(4) {
    gp(P(1188, 255), P(1170 + i * 2, 220 + i * 8), P(1182 + i * 3, 225 + i * 8), P(1192, 250), fill: g3)
    gp(P(1192, 255), P(1215 - i * 2, 220 + i * 8), P(1203 - i * 3, 225 + i * 8), P(1192, 250), fill: g3)
  }

  // ================= 两条紫色渐变横幅 =================
  // 上横幅：x 180..1030，y 345..381；外浅内深模拟渐变
  draw.rect(P(180, 345), P(1030, 381), fill: rgb("#c8a8d0"), stroke: none)
  draw.rect(P(240, 345), P(970, 381), fill: rgb("#a868a8"), stroke: none)
  draw.rect(P(330, 345), P(880, 381), fill: rgb("#8a3a8a"), stroke: none)
  T(605, 363, [强效自由基清除剂、单线态氧猝灭剂与脂质抗氧化剂], size: 7.8pt, fill: white, weight: "bold")
  // 下横幅：x 370..850，y 398..432
  draw.rect(P(370, 398), P(850, 432), fill: rgb("#c8a8d0"), stroke: none)
  draw.rect(P(420, 398), P(800, 432), fill: rgb("#a868a8"), stroke: none)
  draw.rect(P(480, 398), P(740, 432), fill: rgb("#8a3a8a"), stroke: none)
  T(610, 415, [强效遗传损伤抑制剂], size: 7.8pt, fill: white, weight: "bold")

  // ================= 紫色双横线 + 标题 =================
  L(25, 452, 1238, 452, fill: purple, th: 2pt)
  L(25, 486, 1238, 486, fill: purple, th: 2pt)
  T(626, 469, [维生素的放射防护作用], size: 9.5pt, fill: purple, weight: "bold")

  // ================= 下部要点（7 条） =================
  let bullets = (
    (525, "中和辐射诱导的自由基与活性氧（ROS）"),
    (568, "保护脂质膜与蛋白质免受氧化应激损伤"),
    (610, "保护线粒体下游免受辐射诱导的凋亡"),
    (652, "诱导特定类型的放射防护性生长因子/细胞因子，如粒细胞集落刺激因子（G-CSF）"),
    (694, "增强 DNA 损伤修复"),
    (736, "调节信号通路以获得照射后的生存优势"),
    (778, "刺激多谱系造血"),
  )
  for (y, s) in bullets {
    draw.circle(P(35, y), radius: 4.5 * u, fill: ink, stroke: none)
    T(48, y, s, size: 7.4pt, anchor: "west")
  }
})
