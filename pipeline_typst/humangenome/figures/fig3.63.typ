// 图 3.63 —— 二倍体基因组的杂合位点、各区块合并时间与拟合的 Ne 模型
// 原图 1568×638 手绘
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1568
#let H = 638
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let blue = rgb("#2a2ab8")
  let red = rgb("#e0503a")
  let grn = rgb("#6ac04a")
  let cyan = rgb("#4ac0d8")
  let hd = ("Segoe Print", "Comic Sans MS")
  // A 标题
  txt(10, 30, "A. HETEROZYGOUS SITES", size: 9.5pt, anchor: "west", font: hd)
  txt(25, 75, "IN A DIPLOID GENOME", size: 9.5pt, anchor: "west", font: hd)
  // 两条染色体波浪线
  let wave(y0, seed) = {
    let pts = ()
    for i in range(0, 201) {
      let x = 40 + i * 4.3
      let y = y0 + 22 * calc.sin(i / 200 * 9 + seed) + 10 * calc.sin(i / 200 * 17 + seed * 2)
      pts.push((x, y))
    }
    curve(pts, stroke: st(o, 2.5pt))
  }
  wave(140, 0.2)
  wave(230, 1.4)
  // 杂合位点标记
  let marks = (
    (0, (90, red, blue), (60, blue)),
    (1, (200, blue), (180, blue)),
    (2, (430, red, blue), (430, red, blue)),
    (3, (610, red), (600, red)),
    (4, (780, blue), (780, blue)),
    (5, (940, red), (950, red)),
    (6, (1060, red, blue), (1060, red, blue)),
    (7, (1190, blue), (1190, blue)),
    (8, (1310, red), (1310, red)),
  )
  let posx(xi) = 40 + xi * 4.3
  for (x, cols) in ((90, (red, blue)), (170, (blue,)), (240, (blue,)), (300, (blue,)), (370, (red,)), (430, (red, blue)), (470, (blue,)), (520, (red,)), (610, (red,)), (690, (blue,)), (760, (blue,)), (820, (blue,)), (900, (red,)), (950, (red,)), (1010, (red, blue)), (1070, (red, blue)), (1120, (red,)), (1180, (blue,)), (1220, (blue,)), (1300, (red,))) {
    let yy = 140 + 22 * calc.sin((x - 40) / 860 * 9 + 0.2) + 10 * calc.sin((x - 40) / 860 * 17 + 0.4)
    for (j, c) in cols.enumerate() {
      circle(x + (j - 0.5) * 12, yy - 4, 8, fill: c, stroke: none)
    }
    let yy2 = 230 + 22 * calc.sin((x - 40) / 860 * 9 + 1.4) + 10 * calc.sin((x - 40) / 860 * 17 + 2.8)
    circle(x, yy2 - 4, 8, fill: if cols.at(0) == red { blue } else { red }, stroke: none)
  }
  // 重组开关绿色竖线
  for x in (420, 590, 870, 1060) { ln((x, 50), (x, 630), stroke: st(grn, 12pt)) }
  // 弯曲箭头 + 标注
  curve(((650, 250), (690, 310), (720, 340)), stroke: st(o, 3pt), mark: (end: "stealth", scale: 0.7, fill: o))
  txt(720, 360, "重组", size: 7pt, font: hd); txt(750, 400, "SWITCHES", size: 7pt, font: hd)
  // B 标题
  txt(10, 350, "B. COALESCENCE TIMES", size: 9.5pt, anchor: "west", font: hd)
  txt(10, 395, "IN EACH BLOCK", size: 9.5pt, anchor: "west", font: hd)
  // 时间箭头
  ln((140, 430), (140, 600), stroke: st(o, 3pt)); arr((140, 600), (140, 625), col: o, t: 3pt, scale: 0.7)
  txt(90, 500, "时间", size: 7pt, font: hd)
  // 每个区块的小合并树
  let treeblock(x, hgt) = {
    // 两个叶
    curve(((x, 590), (x + 5, 590 - hgt * 0.4), (x, 590 - hgt * 0.7), (x, 590 - hgt)), stroke: st(o, 3pt))
    curve(((x + 40, 590), (x + 35, 590 - hgt * 0.3), (x + 40, 590 - hgt * 0.6), (x + 40, 590 - hgt)), stroke: st(o, 3pt))
    ln((x, 590 - hgt), (x + 40, 590 - hgt), stroke: st(o, 3pt))
    circle(x + 4, 560, 6, fill: red, stroke: none)
    circle(x + 36, 565, 6, fill: red, stroke: none)
    circle(x + 20, 590 - hgt * 0.65, 6, fill: red, stroke: none)
    circle(x + 22, 590 - hgt * 0.35, 6, fill: red, stroke: none)
  }
  treeblock(500, 120)
  treeblock(740, 280)
  treeblock(1000, 480)
  treeblock(1200, 170)
  // C 模型
  txt(1140, 260, "C. FITTED MODEL", size: 9.5pt, anchor: "west", font: hd)
  txt(1160, 305, "FOR Ne", size: 9.5pt, anchor: "west", font: hd)
  txt(1300, 340, "N", size: 12.7pt, font: hd); txt(1345, 355, "e", size: 8.2pt, font: hd)
  // 阶梯柱状模型
  let step = (1320, 350, 1450, 620, 6)
  // 阴影线
  for i in range(28) {
    let y = 355 + i * 9
    ln((1295, y), (1315, y - 8), stroke: st(o, 2pt))
    ln((1320, y), (1340, y - 8), stroke: st(o, 2pt))
    ln((1400, y), (1420, y - 8), stroke: st(o, 2pt))
    ln((1425, y), (1445, y - 8), stroke: st(o, 2pt))
  }
  ln((1295, 360), (1295, 520), stroke: st(o, 6pt)); ln((1295, 520), (1345, 520), stroke: st(o, 6pt))
  ln((1295, 560), (1295, 360), stroke: st(o, 6pt))
  ln((1450, 360), (1450, 520), stroke: st(o, 6pt)); ln((1400, 520), (1450, 520), stroke: st(o, 6pt))
  ln((1450, 560), (1450, 360), stroke: st(o, 6pt))
  ln((1345, 520), (1345, 560), stroke: st(o, 6pt)); ln((1345, 560), (1400, 560), stroke: st(o, 6pt)); ln((1400, 560), (1400, 520), stroke: st(o, 6pt))
  ln((1345, 520), (1320, 520), stroke: st(o, 6pt))
  // 青色箭头
  arr((880, 380), (1270, 380), col: cyan, t: 12pt, scale: 1.0)
  arr((990, 560), (1270, 560), col: cyan, t: 12pt, scale: 1.0)
  // 右侧时间
  ln((1480, 420), (1480, 590), stroke: st(o, 3pt)); arr((1480, 590), (1480, 620), col: o, t: 3pt, scale: 0.7)
  txt(1495, 500, "时间", size: 7.6pt, font: hd)
})
