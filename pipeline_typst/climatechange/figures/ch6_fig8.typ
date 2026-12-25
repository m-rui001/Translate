// =====================================================================
// 图 6-8 —— 大洋岩石圈的形成、老化与消亡（跨地球曲率的剖面）
// 原图：figures/ch6_fig8.png（1200×634）
// 左：洋中脊形成；中：随年龄增厚的老化；右：俯冲带消亡。
// 绿色=地幔，灰色=岩石圈，蓝色=海水，棕色=大陆地壳，橙红=岩浆。
// 弧形层带用粗折线近似，整体为定性示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 634
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl, curve) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.curve)
#let u = kit.u

#set page(width: 15.26cm, height: 8.14cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.6pt, lang: "zh", region: "cn")

#let c-mantle = rgb("#7fbf55")
#let c-lith = rgb("#6f6f6f")
#let c-water = rgb("#2c8fd0")
#let c-brown = rgb("#8a6540")
#let c-magma = rgb("#f05a1a")
#let c-red = rgb("#e03018")

// 顶部与底部边界（像素坐标）
#let top = ((0, 345), (60, 315), (140, 288), (210, 255), (245, 232), (285, 258), (330, 210), (385, 118), (430, 88), (520, 72), (600, 74), (680, 72), (760, 82), (800, 92), (870, 120), (950, 170), (1030, 220), (1100, 258), (1165, 286), (1200, 300))
#let bot = ((0, 560), (110, 578), (230, 590), (385, 585), (440, 594), (600, 598), (760, 594), (800, 598), (880, 624), (980, 612), (1080, 556), (1185, 488))

// 沿边界向下偏移若干像素
#let shift(pts, dy) = pts.map(p => (p.at(0), p.at(1) + dy))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 地幔（绿色填充）
  pl(top.map(p => (p.at(0), p.at(1) + 62)) + bot.rev(), fill: c-mantle, stroke: none, close: true)

  // 三个面板间的白色分隔缝（径向）
  for (x0, y0, x1, y1) in ((388, 100, 372, 585), (800, 78, 794, 598)) {
    draw.line(P(x0, y0), P(x1, y1), stroke: st(white, 8pt))
  }

  // 海水层（蓝色）：左—中—右连续覆盖在洋壳之上
  let water-top = ((0, 338), (60, 308), (140, 281), (210, 248), (245, 225), (285, 251), (330, 203), (385, 111), (430, 81), (520, 65), (600, 67), (680, 65), (760, 75), (800, 85), (870, 113), (950, 163), (1030, 213), (1100, 251), (1165, 279), (1200, 293))
  draw.line(..water-top.map(p => P(p.at(0), p.at(1))), stroke: st(c-water, 8pt))

  // 洋壳/岩石圈（灰色带）
  // 左侧较薄，中部向右逐渐加厚，右侧俯冲带向下弯曲
  let lith-l = ((0, 362), (80, 338), (160, 312), (225, 278), (250, 292), (300, 300), (350, 245), (385, 160))
  draw.line(..lith-l.map(p => P(p.at(0), p.at(1))), stroke: st(c-lith, 26pt))
  let lith-m = ((400, 165), (450, 138), (540, 118), (640, 122), (740, 132), (795, 140))
  draw.line(..lith-m.map(p => P(p.at(0), p.at(1))), stroke: st(c-lith, 34pt))
  // 右面板：较厚岩石圈向右下弯曲俯冲
  let slab = ((800, 152), (870, 180), (930, 225), (975, 300), (1005, 390), (1025, 480), (1040, 560), (1035, 600))
  draw.line(..slab.map(p => P(p.at(0), p.at(1))), stroke: st(c-lith, 46pt))
  // 右面板陆壳（棕色）叠在俯冲带上方
  let cont = ((985, 215), (1050, 262), (1120, 300), (1195, 345), (1195, 470), (1120, 420), (1060, 380), (1010, 320))
  pl(cont, fill: c-brown, stroke: st(rgb("#5a4020"), 1.0pt), close: true)

  // 洋中脊处的岩浆（橙红）
  pl(((232, 250), (247, 215), (262, 255), (285, 330), (300, 360), (280, 358), (255, 310)), fill: c-magma, stroke: none, close: true)
  pl(((240, 330), (270, 340), (310, 332), (290, 356), (250, 352)), fill: c-magma, stroke: none, close: true)
  // 中面板：地幔柱/热点岩浆通道与岛链
  pl(((510, 500), (540, 470), (580, 455), (610, 470), (650, 505), (690, 520), (660, 540), (590, 530), (540, 540)), fill: rgb("#f0a020"), stroke: none, close: true)
  let plume = ((575, 470), (565, 420), (575, 360), (590, 300), (600, 240), (602, 190), (590, 165), (610, 140), (618, 190), (616, 240), (606, 300), (596, 360), (590, 420), (588, 470))
  pl(plume, fill: rgb("#e84020"), stroke: none, close: true)
  // 岛链（顶部灰色火山岛）
  pl(((548, 82), (558, 42), (570, 72), (584, 52), (598, 82)), fill: rgb("#7a7a7a"), stroke: st(ink, 1.0pt), close: true)
  pl(((604, 82), (614, 58), (626, 82)), fill: rgb("#7a7a7a"), stroke: st(ink, 1.0pt), close: true)
  pl(((634, 82), (642, 64), (650, 82)), fill: rgb("#7a7a7a"), stroke: st(ink, 1.0pt), close: true)

  // 右面板俯冲带红/橙色熔融与上升
  pl(((955, 250), (985, 240), (1000, 280), (1040, 300), (1030, 350), (990, 320), (960, 290)), fill: c-red, stroke: none, close: true)
  for i in range(3) {
    ln((1010 + i * 12, 330 - i * 8), (1035 + i * 10, 300 - i * 5), stroke: st(rgb("#e84020"), 3.4pt), mark: (end: "stealth", scale: 0.5, fill: rgb("#e84020")))
  }

  // 白色运动箭头（沿岩石圈流动）
  let wm = rgb("#ffffff")
  // 左侧箭头：指向洋中脊（右）与背离
  ln((38, 385), (110, 355), stroke: st(wm, 5pt), mark: (end: "stealth", scale: 0.8, fill: wm))
  ln((135, 360), (210, 330), stroke: st(wm, 5pt), mark: (end: "stealth", scale: 0.8, fill: wm))
  // 顶部洋脊两侧小箭头
  ln((80, 325), (140, 300), stroke: st(wm, 4pt), mark: (end: "stealth", scale: 0.7, fill: wm))
  // 中部：向右运动
  ln((455, 185), (545, 165), stroke: st(wm, 5pt), mark: (end: "stealth", scale: 0.8, fill: wm))
  ln((660, 172), (740, 166), stroke: st(wm, 5pt), mark: (end: "stealth", scale: 0.8, fill: wm))
  // 左面板内部弯曲小箭头（地幔流动）
  ln((175, 355), (205, 325), stroke: st(wm, 4pt), mark: (end: "stealth", scale: 0.7, fill: wm))
  ln((315, 300), (300, 270), stroke: st(wm, 4pt), mark: (end: "stealth", scale: 0.7, fill: wm))
  // 右侧俯冲板片上的白色箭头
  for (x, y) in ((850, 165), (895, 195), (935, 238), (968, 290), (990, 350), (1005, 410)) {
    let dx = 22
    let dy = if y < 300 { 8 } else { 16 }
    ln((x, y), (x + dx, y + dy), stroke: st(wm, 3.6pt), mark: (end: "stealth", scale: 0.65, fill: wm))
  }
  // 地震震源白色星在俯冲带上方
  for (x, y, r) in ((930, 205, 10), (958, 232, 10), (985, 262, 10)) {
    let pts = ()
    for i in range(10) {
      let a = -calc.pi / 2 + i * calc.pi / 5
      let rr = if calc.rem(i, 2) == 0 { r } else { r * 0.42 }
      pts.push((x + rr * calc.cos(a), y + rr * calc.sin(a)))
    }
    pl(pts, fill: white, stroke: st(ink, 0.5pt), close: true)
  }
  // 左面板白色流线小圆圈（参考点）
  for (x, y) in ((150, 270), (275, 240), (120, 320), (520, 94), (690, 95)) {
    draw.circle(P(x, y), radius: 10 * u, stroke: st(wm, 1.3pt), fill: none)
  }

  // ============ 文字标注 ============
  txt(135, 125, [洋中], size: 9.0pt, angle: 32deg)
  txt(165, 152, [洋中脊], size: 9.0pt, angle: 32deg)
  ln((190, 168), (232, 222), stroke: st(ink, 0.8pt))
  txt(330, 100, [岩石圈], size: 9.0pt, angle: 35deg)
  txt(30, 390, [莫霍面], size: 8.4pt, angle: 30deg)
  txt(14, 408, [地壳], size: 8.4pt, angle: 30deg)
  txt(60, 495, [地幔], size: 8.4pt, angle: 58deg)
  txt(100, 545, [核—幔], size: 7.4pt, angle: 62deg)
  txt(60, 588, [边界], size: 7.4pt, angle: 8deg)
  txt(120, 615, [（2,900 公里）], size: 7.4pt, angle: 8deg)
  txt(565, 22, [大洋岛屿与], size: 9.0pt)
  txt(565, 42, [大火成岩省], size: 9.0pt)
  ln((568, 52), (562, 72), stroke: st(ink, 0.8pt), mark: (end: "stealth", scale: 0.6, fill: ink))
  txt(945, 110, [俯冲带], size: 9.0pt, angle: 26deg)
  txt(408, 520, [形成], size: 14pt, weight: "bold", angle: 10deg)
  txt(592, 484, [老龄化], size: 14pt, weight: "bold")
  txt(848, 516, [破坏], size: 14pt, weight: "bold", angle: -14deg)
  // FORMATION → AGING → DESTRUCTION 粗黑箭头
  ln((438, 486), (505, 492), stroke: st(ink, 7pt), mark: (end: "stealth", scale: 1.0, fill: ink))
  ln((690, 482), (770, 482), stroke: st(ink, 7pt), mark: (end: "stealth", scale: 1.0, fill: ink))
  txt(1040, 610, [不按比例], size: 7.4pt, angle: -35deg)
})
