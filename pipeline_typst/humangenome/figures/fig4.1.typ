// 图 4.1 —— 7 代大家系：ABO 血型基因型共显性遗传（黑=患病/带型，斜线=已故）
// 原图 1755×635
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1755
#let H = 635
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  // 符号助手
  let sym(x, y, male, black, dead, lab, labpos: "below") = {
    let r = 13
    if male { rect(x - r, y - r, x + r, y + r, fill: if black { o } else { white }, stroke: st(o, 1.4pt)) }
    else { circle(x, y, r, fill: if black { o } else { white }, stroke: st(o, 1.4pt)) }
    if dead { ln((x - r - 4, y + r + 4), (x + r + 4, y - r - 4), stroke: st(o, 1.2pt)) }
    if lab != "" {
      let ly = if labpos == "below" { y + r + 14 } else { y - r - 6 }
      txt(x, ly, lab, size: 8pt)
    }
  }
  // 世代标签
  for (i, r) in ("I", "II", "III", "IV", "V", "VI", "VII").enumerate() {
    txt(25, 40 + i * 85, r, size: 12pt, anchor: "west")
  }
  // I
  sym(610, 28, true, true, true, ""); sym(660, 28, false, false, true, "")
  ln((623, 28), (647, 28), stroke: st(o, 1.4pt)); ln((635, 28), (635, 72), stroke: st(o, 1.4pt))
  ln((300, 72), (1130, 72), stroke: st(o, 1.4pt)); ln((300, 72), (300, 112), stroke: st(o, 1.4pt)); ln((1130, 72), (1130, 112), stroke: st(o, 1.4pt))
  // II
  sym(280, 112, false, true, true, ""); sym(330, 112, true, false, true, "")
  sym(1110, 112, false, true, true, ""); sym(1160, 112, true, false, true, "")
  ln((293, 112), (317, 112), stroke: st(o, 1.4pt)); ln((1123, 112), (1147, 112), stroke: st(o, 1.4pt))
  ln((305, 112), (305, 155), stroke: st(o, 1.4pt)); ln((305, 155), (212, 155), stroke: st(o, 1.4pt)); ln((305, 155), (562, 155), stroke: st(o, 1.4pt))
  ln((212, 155), (212, 200), stroke: st(o, 1.4pt)); ln((562, 155), (562, 200), stroke: st(o, 1.4pt))
  ln((1135, 112), (1135, 155), stroke: st(o, 1.4pt)); ln((1135, 155), (1190, 155), stroke: st(o, 1.4pt)); ln((1190, 155), (1190, 200), stroke: st(o, 1.4pt))
  // III
  sym(190, 200, false, true, true, ""); sym(240, 200, true, false, true, "")
  sym(545, 200, false, true, true, ""); sym(600, 200, true, false, true, "")
  sym(1165, 200, true, true, true, ""); sym(1215, 200, false, false, true, "")
  ln((203, 200), (227, 200), stroke: st(o, 1.4pt)); ln((558, 200), (587, 200), stroke: st(o, 1.4pt)); ln((1178, 200), (1202, 200), stroke: st(o, 1.4pt))
  // 家系分支 A（左侧）
  ln((545, 200), (545, 242), stroke: st(o, 1.4pt)); ln((545, 242), (400, 242), stroke: st(o, 1.4pt)); ln((545, 242), (720, 242), stroke: st(o, 1.4pt))
  ln((400, 242), (400, 285), stroke: st(o, 1.4pt)); ln((720, 242), (720, 285), stroke: st(o, 1.4pt))
  // IV 左侧
  sym(380, 285, false, true, true, ""); sym(425, 285, true, false, true, "")
  sym(720, 285, true, true, false, ""); sym(765, 285, false, false, false, "AB")
  ln((393, 285), (412, 285), stroke: st(o, 1.4pt)); ln((733, 285), (752, 285), stroke: st(o, 1.4pt))
  ln((402, 285), (402, 328), stroke: st(o, 1.4pt)); ln((402, 328), (200, 328), stroke: st(o, 1.4pt)); ln((402, 328), (530, 328), stroke: st(o, 1.4pt))
  ln((742, 285), (742, 328), stroke: st(o, 1.4pt)); ln((742, 328), (590, 328), stroke: st(o, 1.4pt)); ln((742, 328), (820, 328), stroke: st(o, 1.4pt))
  // V 左侧
  sym(185, 328, false, false, false, "AA"); sym(245, 328, false, false, false, "AB"); sym(340, 328, false, true, true, "")
  sym(565, 328, false, true, false, ""); sym(620, 328, true, false, false, "AB"); sym(675, 328, true, false, false, "AB")
  ln((198, 328), (232, 328), stroke: st(o, 1.4pt))
  // 右侧分支（III 右）
  ln((1190, 200), (1190, 242), stroke: st(o, 1.4pt)); ln((1190, 242), (860, 242), stroke: st(o, 1.4pt)); ln((1190, 242), (1520, 242), stroke: st(o, 1.4pt))
  ln((860, 242), (860, 285), stroke: st(o, 1.4pt)); ln((1100, 242), (1100, 285), stroke: st(o, 1.4pt))
  ln((1280, 242), (1280, 285), stroke: st(o, 1.4pt)); ln((1520, 242), (1520, 285), stroke: st(o, 1.4pt))
  // IV 右侧
  sym(830, 285, false, true, true, ""); sym(880, 285, true, false, true, "")
  sym(1070, 285, false, true, true, ""); sym(1120, 285, true, false, true, "")
  sym(1270, 285, true, false, false, "AA"); sym(1500, 285, true, true, true, ""); sym(1550, 285, false, false, true, "")
  ln((843, 285), (867, 285), stroke: st(o, 1.4pt)); ln((1083, 285), (1107, 285), stroke: st(o, 1.4pt)); ln((1513, 285), (1537, 285), stroke: st(o, 1.4pt))
  // V 右侧
  ln((880, 285), (880, 328), stroke: st(o, 1.4pt)); ln((880, 328), (760, 328), stroke: st(o, 1.4pt)); ln((880, 328), (990, 328), stroke: st(o, 1.4pt))
  sym(750, 328, false, true, false, "BC"); sym(800, 328, false, false, false, "AB"); sym(855, 328, true, false, false, "AB"); sym(910, 328, false, false, false, "AB"); sym(965, 328, true, false, false, "AB")
  sym(1015, 328, true, false, false, "AB"); sym(1080, 328, false, true, false, "BC"); sym(1140, 328, false, false, false, "AB"); sym(1185, 328, false, false, false, "AB")
  sym(1235, 328, false, false, false, "AB"); sym(1300, 328, true, true, false, "BC"); sym(1350, 328, false, false, false, "BB"); sym(1400, 328, true, true, false, "BC")
  sym(1450, 328, true, true, false, "AC"); sym(1500, 328, false, false, false, "AA"); sym(1550, 328, true, true, false, "BC")
  sym(1600, 328, false, false, false, "CD"); sym(1650, 328, false, false, false, "BB"); sym(1700, 328, true, true, false, "BC")
  // 简化下层（VI、VII）继续为若干行
  ln((750, 328), (750, 380), stroke: st(o, 1.4pt)); ln((750, 380), (620, 380), stroke: st(o, 1.4pt)); ln((750, 380), (880, 380), stroke: st(o, 1.4pt))
  ln((855, 328), (855, 380), stroke: st(o, 1.4pt)); ln((855, 380), (760, 380), stroke: st(o, 1.4pt)); ln((855, 380), (940, 380), stroke: st(o, 1.4pt))
  sym(600, 380, true, true, false, "AC"); sym(650, 380, false, false, false, "AB"); sym(720, 380, true, true, false, "AC"); sym(770, 380, true, true, false, "AC")
  sym(820, 380, false, false, false, "AC"); sym(870, 380, true, true, false, "AC"); sym(930, 380, false, false, false, "AA"); sym(980, 380, true, true, false, "AC")
  sym(1030, 380, true, false, false, "AC"); sym(1080, 380, true, false, false, "BC"); sym(1130, 380, false, false, false, "AA"); sym(1180, 380, true, true, false, "BC"); sym(1230, 380, false, false, false, "AA")
  // 另外两列支系
  ln((1300, 328), (1300, 380), stroke: st(o, 1.4pt)); ln((1300, 380), (1260, 380), stroke: st(o, 1.4pt)); ln((1300, 380), (1360, 380), stroke: st(o, 1.4pt))
  sym(1320, 380, true, true, false, "BC"); sym(1360, 380, true, true, false, "BC")
  ln((1550, 328), (1550, 380), stroke: st(o, 1.4pt)); ln((1550, 380), (1520, 380), stroke: st(o, 1.4pt)); ln((1550, 380), (1600, 380), stroke: st(o, 1.4pt))
  sym(1520, 380, true, true, false, "BC"); sym(1600, 380, true, true, false, "CC")
  // VII 底行
  ln((720, 380), (720, 500), stroke: st(o, 1.4pt)); ln((630, 460), (660, 460), stroke: st(o, 1.4pt)); ln((640, 460), (640, 500), stroke: st(o, 1.4pt)); ln((640, 500), (610, 500), stroke: st(o, 1.4pt)); ln((640, 500), (660, 500), stroke: st(o, 1.4pt))
  sym(605, 520, true, true, false, "AC"); sym(655, 520, true, true, false, "BC")
  ln((1080, 380), (1080, 470), stroke: st(o, 1.4pt)); ln((1080, 470), (1050, 470), stroke: st(o, 1.4pt)); ln((1050, 470), (1050, 510), stroke: st(o, 1.4pt))
  sym(1050, 530, false, true, false, "BC")
  // 图例/说明
  txt(700, 610, "Individuals are shown as circles (female) or squares (male); affected genotypes filled black, slash = deceased.", size: 9pt)
})
