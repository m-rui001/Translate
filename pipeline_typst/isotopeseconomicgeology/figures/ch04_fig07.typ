// 图 4.7 Boyongan 与 Bayugo 斑岩矿床火成、热液与冷却年龄顺序
#import "iso_lib.typ": *
#set page(width: 14cm, height: 14cm * 585 / 827, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 827
#let H = 585
#let u = 14cm / W

#let tri(x, y, r, fill) = { pg(u, ((x, y - r), (x + r, y + r*0.8), (x - r, y + r*0.8)), fill: fill, stroke: black, sw: 1pt) }
#let sq(x, y, r) = { rc(u, x - r, y - r, 2*r, 2*r, fill: white, stroke: black, sw: 1.2pt) }

#context canvas({
  bg(u, W, H)
  frame(u, 80, 25, 720, 500, sw: 1pt)
  txt(u, 32, 280, [年龄 (Ma)], size: 12pt, rot: -90deg, weight: "bold")
  txt(u, 450, 565, [相对年龄递减 →], size: 12pt)
  for (v, y) in ((1.2, 500), (1.4, 450), (1.6, 395), (1.8, 340), (2.0, 285), (2.2, 230), (2.4, 175), (2.6, 120)) {
    ln(u, 72, y, 88, y, w: 1pt); txt(u, 60, y, [#v], size: 10pt, anchor: "east")
  }
  // 灰色背景
  rc(u, 600, 25, 200, 500, fill: rgb("#dddddd"), stroke: none)
  ln(u, 600, 25, 600, 525, c: black, w: 1pt, dash: "dashed")
  // 顶部阶段箭头
  rc(u, 100, 38, 350, 35, fill: white, stroke: black, sw: 1pt)
  txt(u, 260, 56, [侵入体], size: 11pt)
  pg(u, ((200, 95), (560, 95), (570, 110), (560, 125), (200, 125), (195, 110)), fill: white, stroke: black, sw: 1pt)
  txt(u, 380, 110, [热液活动], size: 11pt)
  pg(u, ((615, 95), (790, 95), (800, 110), (790, 125), (615, 125), (610, 110)), fill: white, stroke: black, sw: 1pt)
  txt(u, 705, 110, [冷却历史], size: 11pt)
  // 数据：侵入体 U-Pb
  for (x, y, lo, hi) in ((125, 180, 145, 230), (160, 200, 165, 235), (215, 200, 150, 245)) {
    ln(u, x, lo, x, hi, c: black, w: 1pt)
    dk(u, x, y, 8, fill: rgb("#888888"), stroke: black, sw: 1pt)
  }
  // 晚期矿化闪长岩
  for (x, y, lo, hi) in ((265, 200, 140, 270),) { ln(u, x, lo, x, hi, c: black, w: 1pt); pg(u, ((x, y - 10), (x + 10, y), (x, y + 10), (x - 10, y)), fill: black, stroke: black, sw: 1pt) }
  // 辉钼矿 Re-Os
  for (x, y) in ((370, 198), (395, 198)) { ln(u, x, y - 3, x, y + 3, c: black, w: 3pt) }
  // 伊利石 K-Ar
  for (x, y, lo, hi) in ((510, 225, 190, 265), (535, 250, 200, 280)) { ln(u, x, lo, x, hi, c: black, w: 1pt); tri(x, y, 9, rgb("#555555")) }
  // 冷却历史磷灰石 (U-Th)/He
  for (x, y, lo, hi) in ((680, 235, 180, 310), (730, 280, 220, 365), (775, 330, 270, 410), (795, 420, 320, 470)) {
    ln(u, x, lo, x, hi, c: black, w: 1pt); sq(x, y, 8)
  }
  // 左下角图例框
  rc(u, 85, 330, 510, 195, fill: white, stroke: black, sw: 0.8pt)
  txt(u, 100, 350, [岩浆活动], size: 11pt, weight: "bold")
  dk(u, 115, 385, 8, fill: rgb("#888888"), stroke: black, sw: 1pt)
  lines(u, 140, 385, ([U–Pb（锆石，采自], [早期闪长岩复合体）]), size: 9pt, lh: 16, anchor: "west")
  pg(u, ((115, 415), (125, 425), (115, 435), (105, 425)), fill: black, stroke: black, sw: 1pt)
  lines(u, 140, 425, ([U–Pb（锆石，采自晚期], [矿化闪长岩）]), size: 9pt, lh: 16, anchor: "west")
  txt(u, 360, 350, [热液活动], size: 11pt, weight: "bold")
  dk(u, 380, 385, 5, fill: black)
  txt(u, 400, 385, [Re–Os（辉钼矿）], size: 9pt, anchor: "west")
  tri(385, 415, 8, rgb("#555555"))
  txt(u, 400, 415, [K–Ar（伊利石）], size: 9pt, anchor: "west")
  txt(u, 100, 465, [低温], size: 10pt, weight: "bold")
  txt(u, 100, 480, [冷却历史], size: 10pt, weight: "bold")
  sq(115, 500, 7)
  txt(u, 140, 500, [(U–Th)/He（磷灰石）], size: 9pt, anchor: "west")
})
