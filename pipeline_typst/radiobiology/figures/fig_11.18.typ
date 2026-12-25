// =====================================================================
// 图 11.18 —— 分子氢（Molecular Hydrogen, H₂）的给药途径与靶器官：
// 中央双环内为人体轮廓（上方辐射三叶标志），四周淡粉放射扇区指向
// 肺、皮肤、肠、眼、心血管、骨髓；周围 5 条蓝色渐变给药途径条
// （Inhalation、Bath、Drinking、Eye drops、Injection）及对应器械图标。
// 原图：fig_11.18.png（1248×512 px）
// 纯 CeTZ：扇区排线、圆环、人体/器官/器械为简化矢量示意，文字重现。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 512
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.2pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 6.2pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

#let ink = rgb("#1a1a1a")
#let blue = rgb("#1a4a9a")
#let steel = rgb("#5a7aa8")
#let gray = rgb("#b8b8b8")

#let fpg(..pts, fill: none, stroke: none, th: 1pt) = draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
#let L(x1, y1, x2, y2, fill: ink, th: 1pt, dash: none) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: fill, thickness: th, dash: dash))
#let disc(cx, cy, r, fill: none, stroke: none, th: 1pt) = draw.circle(P(cx, cy), radius: r * u, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
#let ell(cx, cy, rx, ry, fill: none, stroke: none, th: 1pt) = {
  let pts = ()
  for i in range(32) {
    let a = i / 32 * 2 * calc.pi
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
}
// 蓝色渐变横幅（三层）+ 文字
#let banner(x1, y1, x2, y2, s, fill: white) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: rgb("#c8d8ec"), stroke: none)
  let dx = (x2 - x1) * 0.22
  draw.rect(P(x1 + dx, y1), P(x2 - dx, y2), fill: rgb("#7a9ac8"), stroke: none)
  draw.rect(P(x1 + dx * 2, y1), P(x2 - dx * 2, y2), fill: rgb("#1a4a9a"), stroke: none)
  T((x1 + x2) / 2, (y1 + y2) / 2, s, size: 6.6pt, fill: fill, weight: "bold")
}
// 放射扇区（中心 c，a0..a1 屏幕角，r0..r1，粉色填充 + 径向排线）
#let sector(cx, cy, a0, a1, r0: 168, r1: 335) = {
  let pts = ()
  let n = 10
  for i in range(0, n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    pts.push(P(cx + r1 * calc.cos(a), cy - r1 * calc.sin(a)))
  }
  for i in range(0, n + 1) {
    let a = (a1 + (a0 - a1) * i / n) * 1deg
    pts.push(P(cx + r0 * calc.cos(a), cy - r0 * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: rgb("#f4e4ee"), stroke: none)
  // 径向排线
  let m = int((a1 - a0) / 1.6)
  for i in range(0, m + 1) {
    let a = (a0 + (a1 - a0) * i / m) * 1deg
    draw.line(P(cx + (r0 + 4) * calc.cos(a), cy - (r0 + 4) * calc.sin(a)), P(cx + (r1 - 4) * calc.cos(a), cy - (r1 - 4) * calc.sin(a)), stroke: (paint: rgb("#e4c8dc"), thickness: 0.7pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 淡粉放射扇区（背景） =================
  sector(658, 222, 122, 162)    // 左上：肺
  sector(658, 222, 166, 202)    // 正左：皮肤
  sector(658, 222, 206, 236)    // 左下：肠
  sector(658, 222, 14, 46)      // 右上：眼
  sector(658, 222, -16, 12)     // 正右：心血管
  sector(658, 222, -56, -30)    // 右下：骨髓

  // ================= 顶部辐射三叶标志 =================
  disc(638, 68, 34, fill: white, stroke: rgb("#d8a020"), th: 3pt)
  disc(638, 68, 6, fill: rgb("#d8a020"))
  for i in range(3) {
    let a = (i * 120 - 90) * 1deg
    let a1 = a - 22deg
    let a2 = a + 22deg
    fpg(P(638 + 26 * calc.cos(a1), 68 - 26 * calc.sin(a1)), P(638 + 26 * calc.cos(a), 68 - 26 * calc.sin(a)), P(638 + 26 * calc.cos(a2), 68 - 26 * calc.sin(a2)), P(638 + 13 * calc.cos(a2), 68 - 13 * calc.sin(a2)), P(638 + 13 * calc.cos(a), 68 - 13 * calc.sin(a)), P(638 + 13 * calc.cos(a1), 68 - 13 * calc.sin(a1)), fill: rgb("#d8a020"))
  }

  // ================= 中央双圆环 =================
  disc(658, 222, 152, fill: rgb("#f8f8fc"), stroke: none)
  disc(658, 222, 152, fill: none, stroke: steel, th: 7pt)
  disc(658, 222, 136, fill: none, stroke: rgb("#8aa4c8"), th: 4pt)
  // 环上的小箭头（左上来向、右下离去）
  for (cx, cy, ang) in ((512, 175, 40deg), (790, 345, 40deg)) {
    L(cx - 14 * calc.cos(ang), cy + 14 * calc.sin(ang), cx + 14 * calc.cos(ang), cy - 14 * calc.sin(ang), fill: ink, th: 5pt)
    L(cx + 14 * calc.cos(ang), cy - 14 * calc.sin(ang), cx + 4 * calc.cos(ang) - 8 * calc.sin(ang), cy - 4 * calc.sin(ang) - 8 * calc.cos(ang), fill: ink, th: 4pt)
    L(cx + 14 * calc.cos(ang), cy - 14 * calc.sin(ang), cx + 8 * calc.cos(ang) - 8 * calc.sin(ang), cy - 8 * calc.sin(ang) + 4 * calc.cos(ang), fill: ink, th: 4pt)
  }

  // ================= 人体轮廓（淡灰，半透明示意） =================
  let body = rgb("#d8d8dc")
  let bodyd = rgb("#a8a8b0")
  disc(645, 162, 16, fill: body, stroke: bodyd, th: 1pt)
  fpg(P(630, 180), P(664, 180), P(676, 210), P(678, 255), P(672, 300), P(664, 380), P(630, 380), P(620, 300), P(610, 255), P(612, 210), fill: body, stroke: bodyd, th: 1pt)
  // 双臂
  L(612, 205, 590, 270, fill: body, th: 6pt)
  L(676, 205, 702, 268, fill: body, th: 6pt)
  disc(588, 274, 6, fill: body)
  disc(704, 272, 6, fill: body)
  // 双腿
  L(634, 380, 630, 462, fill: body, th: 7pt)
  L(662, 380, 668, 462, fill: body, th: 7pt)
  // 脚
  disc(628, 466, 8, fill: body)
  disc(670, 466, 8, fill: body)
  // 体内淡淡的器官示意（灰色）
  ell(645, 215, 18, 22, fill: rgb("#c8c8d0"))
  ell(645, 262, 24, 26, fill: rgb("#ccccd8"))
  ell(645, 310, 22, 28, fill: rgb("#d0d0d8"))

  // 中央标题（白底遮住环上文字区）
  draw.rect(P(505, 238), P(812, 272), fill: white, stroke: none)
  T(658, 255, [分子氢（H#sub[2]）], size: 8.8pt, weight: "bold")

  // ================= 左侧三个器官 =================
  // 肺（灰）
  L(482, 42, 482, 75, fill: rgb("#c8c8c8"), th: 5pt)
  for (sx, yy) in ((-1, 0), (1, 0)) {
    let x0 = 482 + sx * 4
    fpg(P(x0, 80), P(x0 + sx * 30, 60), P(x0 + sx * 40, 80), P(x0 + sx * 38, 115), P(x0 + sx * 20, 132), P(x0 + sx * 6, 120), fill: rgb("#d8d8d8"), stroke: rgb("#b8b8b8"), th: 1pt)
  }
  T(344, 84, [肺], size: 6.8pt, weight: "bold")
  // 皮肤（立方体组织块 + 毛干）
  fpg(P(330, 205), P(360, 192), P(405, 200), P(405, 230), P(390, 235), P(330, 228), fill: rgb("#e4d8d0"), stroke: rgb("#b8a89a"), th: 1pt)
  draw.rect(P(335, 225), P(398, 288), fill: rgb("#e8ddd4"), stroke: (paint: rgb("#b8a89a"), thickness: 1pt))
  for i in range(4) {
    L(350 + i * 12, 288, 352 + i * 12, 245, fill: rgb("#8a7a6a"), th: 2pt)
    disc(352 + i * 12, 243, 3, fill: rgb("#6a5a4a"))
  }
  T(300, 264, [皮肤], size: 6.8pt, weight: "bold")
  // 肠（结肠框 + 小肠）
  fpg(P(408, 345), P(474, 340), P(480, 365), P(474, 410), P(452, 418), P(430, 408), P(460, 398), P(464, 368), P(420, 366), fill: rgb("#d8c8d0"), stroke: rgb("#a898a0"), th: 1pt)
  for x in range(415, 465, step: 8) {
    L(x, 350, x, 410, fill: rgb("#b8a8b0"), th: 0.8pt)
  }
  T(280, 390, [肠], size: 6.8pt, weight: "bold")

  // ================= 右侧三个器官 =================
  // 眼
  fpg(P(768, 132), P(795, 112), P(825, 112), P(852, 132), P(825, 152), P(795, 152), fill: rgb("#f0f0f0"), stroke: rgb("#8a7a6a"), th: 2pt)
  disc(812, 132, 20, fill: rgb("#a8a8a8"), stroke: rgb("#6a6a6a"), th: 1.5pt)
  disc(812, 132, 9, fill: rgb("#2a2a2a"))
  disc(806, 126, 3, fill: white)
  // 睫毛
  for i in range(5) {
    L(780 + i * 12, 114 - (if i == 0 or i == 4 { 6 } else { 10 }), 778 + i * 12, 104, fill: rgb("#5a5a5a"), th: 1.4pt)
  }
  T(910, 106, [眼], size: 6.8pt, weight: "bold")
  // 心血管（心脏）
  fpg(P(820, 215), P(850, 205), P(870, 225), P(870, 260), P(845, 290), P(820, 265), P(805, 240), fill: rgb("#d8d8d8"), stroke: rgb("#a8a8a8"), th: 1pt)
  L(835, 215, 835, 195, fill: rgb("#c8c8c8"), th: 6pt)
  L(848, 215, 855, 192, fill: rgb("#c8c8c8"), th: 5pt)
  T(1040, 243, [心血管系统], size: 6.8pt, weight: "bold")
  // 骨髓（股骨近端，带斑点）
  fpg(P(775, 345), P(800, 330), P(825, 335), P(840, 355), P(860, 400), P(845, 415), P(820, 380), P(810, 345), P(785, 360), fill: rgb("#d8d0d8"), stroke: rgb("#a8a0a8"), th: 1pt)
  for (dx, dy) in ((790, 350), (800, 342), (810, 345), (800, 358), (818, 360), (828, 372), (838, 392), (822, 350), (835, 380)) {
    disc(dx, dy, 3, fill: rgb("#9a8a9a"))
  }
  T(940, 447, [骨髓], size: 6.8pt, weight: "bold")

  // ================= 五条给药途径横幅与器械 =================
  // 吸入：Inhalation
  banner(95, 30, 330, 55, [吸入])
  // 吸入器图标（斜置）
  draw.line(P(275, 25), P(315, 12), fill: rgb("#8ab0d8"), th: 14pt)
  draw.line(P(300, 18), P(328, 40), fill: rgb("#ffffff"), th: 8pt)
  draw.line(P(300, 18), P(328, 40), fill: rgb("#c0d0e0"), th: 4pt)
  // 淋浴：Bath
  banner(85, 255, 235, 280, [沐浴])
  L(175, 205, 255, 205, fill: rgb("#8a8a8a"), th: 4pt)
  L(180, 205, 180, 225, fill: rgb("#8a8a8a"), th: 3pt)
  L(250, 205, 250, 225, fill: rgb("#8a8a8a"), th: 3pt)
  for i in range(5) {
    let x = 176 + i * 18
    for j in range(3) {
      disc(x + j * 2, 232 + j * 12, 2.2, fill: rgb("#a8c8e8"))
    }
  }
  // 饮用：Drinking
  banner(85, 420, 235, 445, [饮用])
  fpg(P(222, 380), P(268, 380), P(262, 455), P(228, 455), fill: rgb("#d0e8f8"), stroke: rgb("#8ab0d0"), th: 1.4pt)
  fpg(P(222, 412), P(268, 412), P(262, 455), P(228, 455), fill: rgb("#a8d0ec"), stroke: none)
  // 滴眼：Eye drops
  banner(940, 20, 1130, 45, [滴眼])
  draw.line(P(955, 55), P(985, 20), fill: rgb("#b0d0e8"), th: 16pt)
  draw.line(P(975, 42), P(1000, 68), fill: rgb("#ffffff"), th: 6pt)
  // 注射：Injection（先画注射器，再画横幅以免遮字）
  draw.line(P(1005, 305), P(1085, 360), fill: rgb("#e0e8f0"), th: 12pt)
  draw.line(P(1005, 305), P(1085, 360), fill: rgb("#b0c0d0"), th: 3pt)
  draw.line(P(1075, 353), P(1100, 368), fill: rgb("#8a8a8a"), th: 3pt)
  draw.line(P(1088, 360), P(1065, 325), fill: rgb("#5a6a8a"), th: 4pt)
  banner(1050, 340, 1210, 365, [注射])
  // 虚线括号（心血管/骨髓）
  L(955, 258, 955, 410, fill: ink, th: 1.2pt, dash: (array: (2pt, 2pt), phase: 0pt))
  L(955, 258, 975, 258, fill: ink, th: 1.2pt, dash: (array: (2pt, 2pt), phase: 0pt))
  L(955, 410, 975, 410, fill: ink, th: 1.2pt, dash: (array: (2pt, 2pt), phase: 0pt))
})
