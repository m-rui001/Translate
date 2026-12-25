// =====================================================================
// 图 9.10 —— HIV 的生活史与抗逆转录病毒药物的作用靶点：
//   GP120/GP41 介导吸附与融合(融合抑制剂 enfuvirtide) → 逆转录
//   (逆转录酶抑制剂 AZT、etravirine) → 整合(整合酶抑制剂 raltegravir)
//   → 病毒 RNA/蛋白合成 → 蛋白酶加工(蛋白酶抑制剂 ritonavir) → 出芽
// 原图：9.10.jpg（936×660）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 936
#let H = 660
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, lang: "zh")

#let cellc = rgb("#d8eef4")
#let memc = rgb("#a8d4e4")
#let memd = rgb("#5a9ab0")
#let envc = rgb("#4a9aa8")
#let envd = rgb("#2a6a78")
#let knob = rgb("#8ac04a")
#let knobd = rgb("#4a7a1a")
#let capc = rgb("#e88030")
#let capd = rgb("#a84a10")
#let rnac = rgb("#d84848")
#let rnad = rgb("#9a2020")
#let dnag = rgb("#e8a040")
#let dnao = rgb("#d86020")
#let dnab = rgb("#6aa8c8")
#let dnabd = rgb("#3a7a98")
#let rx = rgb("#c03020")
#let recp = rgb("#d8c060")
#let recpd = rgb("#9a8a20")
#let arrowb = rgb("#7a5a3a")
#let nucl = rgb("#8a5ab0")
#let memcol = rgb("#6aa0b8")

// HIV 病毒颗粒（包膜 + 表面绿色刺突 knobs + 内部橙色衣壳与 RNA）
#let hiv(cx, cy, r: 38, knobs: true) = {
  if knobs {
    for i in range(16) {
      let a = i * 22.5deg
      draw.line(P(cx + r * 0.95 * calc.cos(a), cy + r * 0.95 * calc.sin(a)),
                P(cx + r * 1.22 * calc.cos(a), cy + r * 1.22 * calc.sin(a)), stroke: st(envd, 2.6pt))
      circle(cx + r * 1.24 * calc.cos(a), cy + r * 1.24 * calc.sin(a), r * 0.085, fill: knob, stroke: st(knobd, 1pt))
    }
  }
  circle(cx, cy, r, fill: rgb("#cfe8f0"), stroke: st(envd, 2.6pt))
  circle(cx, cy, r * 0.86, fill: rgb("#e8f4f8"), stroke: none)
  // 衣壳（橙色梯形/圆锥）
  let cp = ((cx - r * 0.34, cy - r * 0.36), (cx + r * 0.34, cy - r * 0.36),
            (cx + r * 0.22, cy + r * 0.38), (cx - r * 0.22, cy + r * 0.38))
  pl(cp, fill: capc, stroke: st(capd, 1.6pt), close: true)
  // 内部 RNA（红色弯曲小线）
  for i in range(3) {
    curve(((cx - r * 0.14 + i * r * 0.06, cy - r * 0.25 + i * r * 0.08),
           (cx + r * 0.05 + i * r * 0.04, cy - r * 0.18 + i * r * 0.08),
           (cx - r * 0.05 + i * r * 0.04, cy - r * 0.05 + i * r * 0.08),
           (cx + r * 0.12 + i * r * 0.03, cy + r * 0.02 + i * r * 0.08)), stroke: st(rnac, 2.2pt))
  }
}

// 跨膜受体（卷曲弹簧状：CD4 / CCR5）
#let receptor(cx, cy, ang: 0deg, s: 1) = {
  // 沿给定方向的 5 圈螺旋（黄色描边）
  let pts = ()
  for i in range(41) {
    let t = i / 40
    let along = (t - 0.5) * 42 * s
    let perp = 6.5 * s * calc.sin(t * 5 * 2 * calc.pi)
    let (x, y) = (along * calc.cos(ang) - perp * calc.sin(ang), along * calc.sin(ang) + perp * calc.cos(ang))
    pts.push((cx + x, cy + y))
  }
  curve(pts, stroke: st(recpd, 5pt))
  curve(pts, stroke: st(recp, 2.8pt))
}

// 红色叉号（药物阻断）
#let redx(cx, cy, s: 1) = {
  draw.line(P(cx - 10 * s, cy - 10 * s), P(cx + 10 * s, cy + 10 * s), stroke: st(rx, 5.5pt * s))
  draw.line(P(cx - 10 * s, cy + 10 * s), P(cx + 10 * s, cy - 10 * s), stroke: st(rx, 5.5pt * s))
}

// 红色病毒 RNA 波浪线
#let rna(x, y, s: 1) = {
  curve(((x - 28 * s, y + 4 * s), (x - 20 * s, y - 14 * s), (x - 8 * s, y - 6 * s), (x, y - 12 * s),
         (x + 10 * s, y - 6 * s), (x + 18 * s, y - 16 * s), (x + 28 * s, y - 2 * s)),
        stroke: st(rnac, 4.5pt * s))
}

// 双螺旋（沿给定方向）
#let helix(cx, cy, len, ang: 0deg, s: 1, col1: dnag, col2: dnao) = {
  let pts1 = ()
  let pts2 = ()
  let n = 36
  for i in range(n + 1) {
    let t = i / n
    let along = (t - 0.5) * len
    let perp = 9 * s * calc.sin(t * 3 * 2 * calc.pi)
    let (x, y) = (along * calc.cos(ang) - perp * calc.sin(ang), along * calc.sin(ang) + perp * calc.cos(ang))
    let (x2, y2) = (along * calc.cos(ang) + perp * calc.sin(ang), along * calc.sin(ang) - perp * calc.cos(ang))
    pts1.push((cx + x, cy + y))
    pts2.push((cx + x2, cy + y2))
  }
  curve(pts1, stroke: st(col1, 3.6pt * s))
  curve(pts2, stroke: st(col2, 3.6pt * s))
}

// 棕色箭头（粗，带 stealth 头）
#let barrow(pts, t: 4pt) = {
  for i in range(pts.len() - 2) {
    draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)), stroke: st(arrowb, t))
  }
  let a = pts.at(pts.len() - 2)
  let b = pts.at(pts.len() - 1)
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(arrowb, t),
            mark: (end: "stealth", fill: arrowb, scale: 1.5))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 宿主细胞（大椭圆双层膜）=================
  let cell = ()
  for i in range(60) {
    let a = i / 60 * 360deg
    cell.push((548 + 330 * calc.cos(a), 366 + 285 * calc.sin(a)))
  }
  curve(cell, fill: cellc, stroke: st(memcol, 2.4pt), close: true)
  // 膜双层（内环）
  let cell2 = ()
  for i in range(60) {
    let a = i / 60 * 360deg
    cell2.push((548 + 314 * calc.cos(a), 366 + 270 * calc.sin(a)))
  }
  curve(cell2, fill: none, stroke: st(memc, 5pt), close: true)

  // ================= 膜受体（CD4 / CCR5 卷曲弹簧）=================
  // 顶部
  receptor(380, 106, ang: 10deg)
  receptor(472, 94, ang: 0deg)
  receptor(600, 96, ang: 0deg)
  receptor(662, 130, ang: 55deg)
  // 左侧（融合位点下方）
  receptor(208, 344, ang: 100deg)
  // 底部
  receptor(360, 566, ang: 80deg)
  receptor(470, 590, ang: 0deg)
  receptor(566, 596, ang: -70deg)
  // 右侧
  receptor(792, 428, ang: 90deg)
  receptor(770, 486, ang: 80deg)
  receptor(726, 548, ang: 100deg)

  // ================= 病毒颗粒 =================
  // 左上：游离 HIV（标注 HIV）
  hiv(78, 76, r: 40)
  txt(70, 162, [HIV], size: 10.4pt, anchor: "west")
  // 顶部：吸附中（GP120/GP41 标注对象）
  hiv(355, 62, r: 32)
  // 左侧：与膜融合的病毒
  hiv(228, 214, r: 38)
  // 右上：出芽中的病毒
  hiv(772, 208, r: 36)
  // 右上角：游离病毒
  hiv(876, 92, r: 38)

  // ================= 融合（左侧膜凹陷 + 包膜蛋白）=================
  // 包膜蛋白 GP120/GP41（融合处绿色小柄）
  draw.line(P(262, 190), P(284, 176), stroke: st(envd, 3pt))
  circle(286, 174, 5, fill: knob, stroke: st(knobd, 1pt))
  // 融合抑制剂阻断叉号
  redx(360, 128, s: 0.9)
  // 融合处释放的衣壳 → RNA
  draw.line(P(256, 232), P(292, 252), stroke: st(arrowb, 3.4pt), mark: (end: "stealth", fill: arrowb, scale: 1.3))
  rna(292, 262, s: 1.0)
  // 逆转录酶阻断叉号
  redx(302, 278, s: 0.95)
  // DNA（橙色双螺旋，斜向）
  helix(338, 330, 86, ang: -38deg, s: 1.0, col1: dnag, col2: dnao)
  // DNA → 入核箭头
  barrow(((372, 350), (408, 380), (432, 412)), t: 3.6pt)
  // 整合酶阻断叉号
  redx(448, 428, s: 0.95)

  // ================= 细胞核（紫色虚线圆）=================
  // 用短线段拼成虚线圆
  for i in range(36) {
    let a0 = i * 10deg
    let a1 = a0 + 5.4deg
    draw.line(P(490 + 112 * calc.cos(a0), 420 + 112 * calc.sin(a0)),
              P(490 + 112 * calc.cos(a1), 420 + 112 * calc.sin(a1)), stroke: st(nucl, 3pt))
  }
  // 宿主 DNA（细胞核内，竖直双螺旋：蓝 + 橙）
  helix(492, 420, 210, ang: -90deg, s: 1.05, col1: dnab, col2: dnao)

  // ================= 病毒 RNA 出核与翻译 =================
  // 自核内 DNA 向外的箭头（向左上→RNA）
  rna(600, 318, s: 1.0)
  rna(690, 362, s: 1.0)
  barrow(((512, 408), (552, 360), (578, 332)), t: 3.6pt)
  // 病毒蛋白（彩色小圆点簇）
  let dots = ((618, 232, rgb("#d84848")), (632, 220, rgb("#8ac04a")), (646, 236, rgb("#b070c8")),
              (630, 248, rgb("#e88030")), (652, 224, rgb("#46a0a8")), (664, 242, rgb("#d84848")),
              (640, 264, rgb("#8ac04a")), (622, 262, rgb("#b070c8")), (658, 208, rgb("#e88030")),
              (676, 226, rgb("#46a0a8")), (614, 246, rgb("#e8a040")), (648, 258, rgb("#46a0a8")))
  for (dx, dy, col) in dots {
    circle(dx, dy, 4.6, fill: col, stroke: st(rgb("#555555"), 0.8pt))
  }
  // 蛋白酶阻断叉号
  redx(636, 264, s: 0.95)
  // RNA → 蛋白颗粒 → 出芽
  barrow(((614, 296), (632, 282), (642, 256)), t: 3.4pt)
  barrow(((656, 236), (690, 228), (730, 220)), t: 3.6pt)
  // RNA → 直接出芽（右侧弯箭头）
  barrow(((704, 384), (760, 366), (770, 306), (772, 258)), t: 3.6pt)

  // ================= 标注与引线 =================
  // GP120 / GP41
  txt(186, 40, [GP120], size: 8.8pt, anchor: "west")
  draw.line(P(214, 46), P(340, 70), stroke: st(ink, 1.3pt))
  txt(186, 74, [GP41], size: 8.8pt, anchor: "west")
  draw.line(P(216, 80), P(344, 86), stroke: st(ink, 1.3pt))
  // fusion inhibitors
  txt(430, 16, [融合抑制剂], size: 8.8pt)
  txt(430, 34, [（恩夫韦肽）], size: 8.8pt)
  draw.line(P(430, 42), P(360, 116), stroke: st(ink, 1.3pt))
  // CCR5 / CD4
  txt(642, 14, [CCR5 共受体], size: 8.8pt)
  draw.line(P(642, 24), P(600, 86), stroke: st(ink, 1.3pt))
  txt(706, 60, [CD4 受体], size: 8.8pt, anchor: "west")
  draw.line(P(700, 66), P(668, 118), stroke: st(ink, 1.3pt))
  // viral RNA
  txt(334, 198, [病毒 RNA], size: 8.8pt, anchor: "west")
  draw.line(P(330, 204), P(300, 248), stroke: st(ink, 1.3pt))
  // reverse-transcriptase inhibitors
  for (i, ln) in ([逆转录酶], [抑制剂（AZT 和], [依曲韦林）]).enumerate() {
    txt(0, 320 + i * 16, ln, size: 8.8pt, anchor: "west")
  }
  draw.line(P(150, 312), P(288, 272), stroke: st(ink, 1.3pt))
  // DNA
  txt(282, 378, [DNA], size: 8.8pt, anchor: "west")
  draw.line(P(310, 372), P(330, 330), stroke: st(ink, 1.3pt))
  // integrase inhibitors
  txt(62, 612, [整合酶抑制剂], size: 8.8pt, anchor: "west")
  txt(62, 630, [（拉替拉韦）], size: 8.8pt, anchor: "west")
  draw.line(P(200, 606), P(434, 432), stroke: st(ink, 1.3pt))
  // protease inhibitors
  txt(812, 328, [蛋白酶], size: 8.8pt, anchor: "west")
  txt(812, 344, [抑制剂], size: 8.8pt, anchor: "west")
  txt(812, 360, [（利托那韦）], size: 8.8pt, anchor: "west")
  draw.line(P(808, 336), P(640, 268), stroke: st(ink, 1.3pt))
})
