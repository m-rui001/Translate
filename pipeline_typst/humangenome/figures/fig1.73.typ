// 图 1.73 —— 普拉德–威利/安格曼（15q13.3）位点的复杂重复结构（论文多面板图）
// 原图 3333×2463；重绘为 A–E 面板矢量示意
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 3333
#let H = 2463
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let blue = rgb("#4a6fa5")
  let lblue = rgb("#a8c4e0")
  let grey = rgb("#c8c8c8")
  let dgrey = rgb("#555555")
  let green = rgb("#5a9a6a")
  let lgreen = rgb("#a8d4b8")
  let orange = rgb("#d98a3a")
  let red = rgb("#d9382b")
  // ============ 面板 A（左上） ============
  txt(20, 50, "A", size: 12pt, weight: "bold", anchor: "west")
  // 堆叠柱
  txt(190, 95, "Overlap morbid", size: 6pt)
  txt(190, 110, "CNV", size: 6pt)
  rect(165, 122, 180, 133, fill: grey, stroke: none)
  txt(185, 128, "NO", size: 5pt, anchor: "west")
  rect(165, 135, 180, 146, fill: rgb("#e8d9b0"), stroke: none)
  txt(185, 141, "YES", size: 5pt, anchor: "west")
  let bx = 90
  let by = 420
  let sy = 0.38
  let bars = ((0.86, 0.14), (0.87, 0.13), (0.69, 0.31))
  let xlab = ("Balanced inv", "Cons. single inv", "Cons. recurrent inv")
  for i in range(3) {
    let x = bx + i * 62
    let h = 280
    let stop = (280 * bars.at(i).at(0)) / 1.0
    rect(x, by - stop, x + 50, by, fill: lblue, stroke: st(dgrey, 0.4pt))
    rect(x, by - 280, x + 50, by - stop, fill: rgb("#e8d9b0"), stroke: st(dgrey, 0.4pt))
    txt(x + 25, by - stop / 2, str(bars.at(i).at(0)), size: 6pt)
    txt(x + 25, by - 280 + (280 - stop) / 2, str(bars.at(i).at(1)), size: 6pt)
    txt(x + 20, by + 12, xlab.at(i), size: 6pt, angle: 55deg)
  }
  txt(20, 120, "Fraction of inverted sites", size: 6pt, angle: 90deg)
  ln((bx - 10, by - 280), (bx + 180, by - 280), stroke: st(dgrey, 0.5pt))
  ln((bx - 10, by - 140), (bx + 180, by - 140), stroke: st(dgrey, 0.5pt))
  ln((bx - 10, by), (bx + 180, by), stroke: st(dgrey, 0.5pt))
  ln((bx - 10, by - 280), (bx - 10, by), stroke: st(dgrey, 0.5pt))
  // 箱线图
  let bx0 = 290
  let vals = ((16, 20, 26), (1, 4, 7), (0.4, 2, 4))
  let boxlab = ("Balanced inv", "Cons. single inv", "Cons. recurrent inv")
  for i in range(3) {
    let x = bx0 + i * 65
    let (lo, mid, hi) = vals.at(i)
    rect(x, 420 - hi * 6, x + 42, 420 - lo * 6, fill: if i == 0 { rgb("#e8c4c4") } else if i == 1 { lblue } else { rgb("#d4e8c4") }, stroke: st(dgrey, 0.4pt))
    ln((x, 420 - mid * 6), (x + 42, 420 - mid * 6), stroke: st(dgrey, 0.7pt))
    ln((x + 21, 420 - hi * 6), (x + 21, 420 - hi * 6 - 12), stroke: st(dgrey, 0.5pt))
    ln((x + 21, 420 - lo * 6), (x + 21, 420 - lo * 6 + 12), stroke: st(dgrey, 0.5pt))
    txt(x + 20, 440, boxlab.at(i), size: 6pt, angle: 55deg)
    for j in range(4) {
      circle(x + 10 + j * 8, 420 - hi * 6 - 18 - j * 8, 1.5, fill: dgrey)
    }
  }
  txt(280, 70, "Permuted overlaps (n)", size: 6pt, angle: 90deg)
  txt(348, 378, "2-fold", size: 6pt)
  txt(348, 440, "2-fold", size: 6pt)
  txt(420, 420, "5-fold", size: 6pt)
  txt(290, 470, "D= 0.0029    0.0629    0.0001", size: 5.5pt)
  // ============ 面板 B（右上） ============
  txt(1250, 50, "B", size: 12pt, weight: "bold", anchor: "west")
  txt(1250, 100, "3q29 microdel./dup. syndrome", size: 7pt, weight: "bold")
  txt(2150, 100, "3q29 microdel./dup. syndrome", size: 7pt, weight: "bold")
  // 四个小坐标图
  let mini(ox, oy, w, h, title, lines) = {
    txt(ox + w / 2, oy - 40, title, size: 6pt)
    ln((ox, oy), (ox + w, oy), stroke: st(dgrey, 0.5pt))
    ln((ox, oy), (ox, oy - h), stroke: st(dgrey, 0.5pt))
    ln((ox, oy), (ox + w, oy - h), stroke: st(dgrey, 0.5pt))
    for (yf, col, thick, x0f, x1f) in lines {
      ln((ox, oy - h * yf), (ox + w, oy - h * yf), stroke: st(col, thick))
    }
  }
  mini(1500, 520, 240, 240, "NA19240_h2", ((0.18, rgb("#5a9a6a"), 5pt, 0, 1), (0.30, rgb("#e0b83a"), 5pt, 0, 1)))
  mini(1850, 520, 240, 240, "HG00733_h1", ((0.18, rgb("#5a9a6a"), 5pt, 0, 1), (0.30, rgb("#e0b83a"), 5pt, 0, 1)))
  mini(1500, 1150, 240, 240, "HG00733_h2", ((0.30, rgb("#5a9a6a"), 5pt, 0, 1), (0.42, rgb("#e0b83a"), 5pt, 0, 1)))
  mini(1850, 1150, 240, 240, "HG03125_h1", ((0.30, rgb("#5a9a6a"), 5pt, 0, 1), (0.42, rgb("#e0b83a"), 5pt, 0, 1)))
  txt(1800, 1300, "Relative coordinates to GRCh38; chr3:195,385,412 [Mbp]", size: 7pt)
  txt(1220, 500, "Relative coordinates - assemblies [Mbp]", size: 7pt, angle: 90deg)
  // NAHR 示意
  txt(2380, 200, "Non-allelic homologous recombination (NAHR)", size: 7pt)
  for row in range(2) {
    let y = 280 + row * 80
    let cols = if row == 0 { (red, white, red, white, red) } else { (blue, white, blue, white, blue) }
    for j in range(5) {
      rect(2380 + j * 55, y, 2380 + j * 55 + 45, y + 16, fill: cols.at(j), stroke: st(dgrey, 0.4pt))
    }
    txt(2360, y + 8, if row == 0 { "REF" } else { "INV" }, size: 6pt, anchor: "east")
  }
  // 交叉
  ln((2525, 290), (2525, 360), stroke: st(red, 1.2pt))
  txt(2430, 265, "SD#1   INV   SD#2   SD#3", size: 5pt)
  // SD 拷贝数点图
  txt(2530, 430, "SD #1", size: 6pt)
  txt(2680, 430, "SD #2", size: 6pt)
  txt(2460, 460, "p < 0.046", size: 5pt)
  txt(2620, 460, "p < 1.6x10⁻⁵", size: 5pt)
  for j in range(35) {
    circle(2490 + calc.rem(j * 17, 70), 620 - calc.rem(j * 23, 90), 1.8, fill: red.transparentize(40%))
    circle(2640 + calc.rem(j * 19, 70), 620 - calc.rem(j * 29, 100), 1.8, fill: red.transparentize(40%))
  }
  txt(2460, 660, "REF     INV    REF     INV", size: 5pt)
  txt(2460, 700, "Samples", size: 6pt)
  txt(2440, 730, "Phased assembly source ▲ HPRC ● HGSVC", size: 5pt)
  // ============ 面板 C（中左） ============
  txt(20, 590, "C", size: 12pt, weight: "bold", anchor: "west")
  txt(1010, 600, "chr15q13.3", size: 7pt)
  let gx0 = 500
  let gx1 = 1900
  ln((gx0, 660), (gx1, 660), stroke: st(dgrey, 1pt))
  for (xx, lab) in ((500, "30,000 kbp"), (1200, "31,000 kbp"), (1900, "32,000 kbp")) {
    ln((xx, 650), (xx, 670), stroke: st(dgrey, 0.8pt))
    txt(xx, 640, lab, size: 6pt)
  }
  // 两条倒位范围箭头
  arr((500, 700), (1300, 700), col: dgrey, t: 0.8pt, scale: 0.4, both: true)
  txt(900, 690, "δ inversion", size: 6pt)
  arr((500, 730), (1850, 730), col: dgrey, t: 0.8pt, scale: 0.4, both: true)
  txt(1100, 720, "γ inversion / 15q13.3 deletion", size: 6pt)
  // GOLGA8 核心重复
  txt(20, 780, "GOLGA8 core duplicon", size: 6pt, fill: rgb("#7a3fa0"), anchor: "west")
  let rowsC = ("(I) Reference", "(II) β′ inversion", "(III) β inversion", "(IV) G1-G3 deletion", "(V) δ-Inversion + G3-G5 deletion")
  let rowcols = (
    (rgb("#3a7a3a"), rgb("#3a7a3a"), rgb("#d98a3a"), rgb("#d98a3a"), rgb("#5a9a6a"), rgb("#5a9a6a"), rgb("#5a9a6a"), rgb("#3a7a3a")),
    (rgb("#3a7a3a"), rgb("#3a7a3a"), rgb("#d98a3a"), rgb("#e8c21e"), rgb("#5a9a6a"), rgb("#5a9a6a"), rgb("#5a9a6a"), rgb("#3a7a3a")),
    (rgb("#3a7a3a"), rgb("#3a7a3a"), rgb("#d98a3a"), rgb("#d98a3a"), rgb("#5a9a6a"), rgb("#5a9a6a"), rgb("#5a9a6a"), rgb("#3a7a3a")),
    (rgb("#3a7a3a"), rgb("#3a7a3a"), rgb("#d98a3a"), rgb("#d98a3a"), rgb("#5a9a6a"), rgb("#5a9a6a"), rgb("#3a7a3a")),
    (rgb("#3a7a3a"), rgb("#3a7a3a"), rgb("#d98a3a"), rgb("#d98a3a"), rgb("#5a9a6a"), rgb("#5a9a6a"), rgb("#3a7a3a")),
  )
  for (i, lab) in rowsC.enumerate() {
    let y = 820 + i * 42
    txt(20, y + 8, lab, size: 6.4pt, anchor: "west")
    let x = 330
    for c in rowcols.at(i) {
      // 画三角箭头块
      pl(((x, y), (x + 70, y), (x + 95, y + 12), (x + 70, y + 24), (x, y + 24)), fill: c, stroke: st(rgb("#333333"), 0.3pt), close: true)
      x += 110
    }
  }
  // 青/蓝竖条（CNPγ / CNPβ）
  rect(700, 780, 730, 1020, fill: rgb("#5a9ac8").transparentize(50%), stroke: none)
  rect(1180, 780, 1210, 1020, fill: rgb("#7a5aa8").transparentize(50%), stroke: none)
  txt(715, 800, "CNPγ", size: 5.5pt, angle: 90deg)
  txt(1195, 800, "CNPβ", size: 5.5pt, angle: 90deg)
  // 三个小散点图
  for i in range(3) {
    let ox = 60 + i * 470
    let oy = 1240
    let w = 380
    ln((ox, oy), (ox + w, oy), stroke: st(dgrey, 0.5pt))
    ln((ox, oy), (ox, oy - 220), stroke: st(dgrey, 0.5pt))
    ln((ox, oy), (ox + w, oy - 220), stroke: st(dgrey, 0.5pt))
    txt(ox + 20, oy - 240, if i == 0 { "(I) HG00512_h2" } else if i == 1 { "(II) HG00732_h2" } else { "(III) NA19239_h2 (assembly break)" }, size: 6pt)
    for j in range(14) {
      let px = ox + calc.rem(j * 83, 360)
      let py = oy - 30 - calc.rem(j * 47, 160)
      circle(px, py, 2.6, fill: none, stroke: st(red, 0.8pt))
      ln((px - 4, py - 4), (px + 4, py + 4), stroke: st(red, 0.6pt))
      ln((px - 4, py + 4), (px + 4, py - 4), stroke: st(red, 0.6pt))
    }
    txt(ox + w / 2, oy - 210, "15q13.3 microdel.", size: 6pt)
    txt(ox + 150, oy + 30, "Relative coordinates to GRCh38; chr15:29,314,547 [Mbp]", size: 5.5pt)
  }
  // ============ 面板 D（中右） ============
  txt(2080, 780, "D", size: 12pt, weight: "bold", anchor: "west")
  txt(2320, 800, "chr7:73,113,989-74,799,029", size: 7pt)
  // 轨道
  ln((2180, 850), (3260, 850), stroke: st(dgrey, 1pt))
  for j in range(18) {
    let c = if calc.rem(j, 3) == 0 { orange } else if calc.rem(j, 5) == 0 { red } else { blue }
    rect(2180 + j * 60, 836, 2180 + j * 60 + 45, 850, fill: c, stroke: none)
  }
  txt(2720, 890, "7q11.23 Williams-Beuren syndrome", size: 7pt, weight: "bold")
  ln((2250, 910), (2250, 1220), stroke: st(dgrey, 0.5pt))
  ln((2250, 1220), (3220, 1220), stroke: st(dgrey, 0.5pt))
  let rowsD = ("GM19883_H1", "GM19883_H2", "HG00733_H1", "HG00733_H2", "HG01573_H1", "HG01573_H2", "HG02687_H1", "HG02687_H2", "HG02716_H1", "NA19238_H2", "orangutan_H1", "orangutan_H2")
  for (i, lab) in rowsD.enumerate() {
    let y = 920 + i * 24
    txt(2150, y, lab, size: 5pt, anchor: "east")
    let c = if i < 2 { blue } else if i < 8 { lblue } else { lgreen }
    ln((2250, y), (3050 - (if i > 8 { 800 } else { 0 }), y), stroke: st(c, 3pt))
  }
  txt(2280, 1240, "73,000,000", size: 5pt)
  txt(2700, 1240, "74,000,000", size: 5pt)
  txt(3120, 1240, "75,000,000", size: 5pt)
  // ============ 面板 E（下右） ============
  txt(2080, 1320, "E", size: 12pt, weight: "bold", anchor: "west")
  txt(2320, 1340, "chr2:110,095,177-110,276,210", size: 7pt)
  ln((2180, 1390), (3260, 1390), stroke: st(dgrey, 1pt))
  for j in range(18) {
    let c = if calc.rem(j, 4) == 0 { orange } else if calc.rem(j, 6) == 0 { red } else { blue }
    rect(2180 + j * 60, 1376, 2180 + j * 60 + 45, 1390, fill: c, stroke: none)
  }
  txt(2700, 1420, "2q13 deletion", size: 7pt, weight: "bold")
  let rowsE = ("GM18939_H1", "GM18939_H2", "GM19434_H1", "GM19434_H2", "GM19560A_H1", "GM19560A_H2", "HG02106_H1", "HG02106_H2", "HG03125_H1", "HG03125_H2", "orangutan_H1", "orangutan_H2")
  for (i, lab) in rowsE.enumerate() {
    let y = 1450 + i * 24
    txt(2150, y, lab, size: 5pt, anchor: "east")
    let c = if i < 2 { blue } else if i < 10 { lblue } else { lgreen }
    ln((2250, y), (3060 - (if i > 9 { 900 } else { 0 }), y), stroke: st(c, 3pt))
  }
  txt(2270, 1750, "109,000,000", size: 5pt)
  txt(2600, 1750, "110,000,000", size: 5pt)
  txt(2940, 1750, "111,000,000", size: 5pt)
  txt(3220, 1750, "112,000,000", size: 5pt)
  // 图例
  txt(2100, 1800, "Reference", size: 5pt)
  txt(2220, 1800, "Inversion", size: 5pt)
  txt(2340, 1800, "InvDup/Complex", size: 5pt)
  txt(2500, 1800, "Low mappability", size: 5pt)
  txt(2100, 1830, "SD identity: <95%  95-98%  98-99%  >=99%", size: 5pt)
})
