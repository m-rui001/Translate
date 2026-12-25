// 图 6.9 加拿大地盾与澳大利亚太古宙克拉通 VHMS 矿床金属赋存量
#import "iso_lib.typ": *
#set page(width: 14cm, height: 14cm * 1167 / 1063, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1063
#let H = 1167
#let u = 14cm / W

#context canvas({
  bg(u, W, H)
  lines(u, 100, 28, ([太古宙], [克拉通地块]), size: 13pt, lh: 24)
  txt(u, 640, 35, [禀赋 (t/km²)], size: 14pt)
  // 顶部横轴 0–300
  ln(u, 290, 108, 1010, 108, w: 1.2pt)
  for (i, v) in (0, 50, 100, 150, 200, 250, 300).enumerate() {
    let x = 290 + i * 120
    ln(u, x, 108, x, 120, w: 1pt)
    txt(u, x, 88, str(v), size: 11pt)
  }
  // 左侧纵轴与克拉通块
  ln(u, 290, 108, 290, 1125, w: 1.2pt)
  ln(u, 1010, 108, 1010, 1125, w: 1.2pt)
  let names = ("East Pilbara", "West Pilbara", "Eastern Goldfields", "Youanmi", "Uchi", "Wabigoon", "Eastern Slave",
    "Western Slave", "Mallina", "Whundo", "Teutonic", "Cue", "Abitibi-Wawa")
  for (i, n) in names.enumerate() {
    let y = 150 + i * 77
    ln(u, 278, y, 290, y, w: 0.8pt)
    txt(u, 270, y, n, size: 11pt, anchor: "east")
  }
  // 四条折线：Pb（红）、Cu（绿）、Zn（蓝）、总（黑）
  let ys = names.enumerate().map(((i, n)) => 150 + i * 77)
  let pb = (8, 4, 6, 8, 5, 3, 4, 5, 12, 4, 6, 38, 22)
  let cu = (18, 8, 9, 6, 36, 52, 54, 55, 42, 70, 68, 110, 90)
  let zn = (20, 12, 13, 15, 40, 47, 48, 49, 60, 112, 85, 220, 130)
  let tot = (25, 14, 16, 19, 53, 56, 67, 65, 115, 185, 155, 295, 210)
  let plot(vals, col, w) = {
    for i in range(vals.len() - 1) {
      ln(u, 290 + vals.at(i) * 2.4, ys.at(i), 290 + vals.at(i + 1) * 2.4, ys.at(i + 1), c: col, w: w)
    }
  }
  plot(pb, rgb("#8b1a1a"), 2.2pt)
  plot(cu, rgb("#1a6b35"), 2.2pt)
  plot(zn, rgb("#2b3a9a"), 2.2pt)
  plot(tot, black, 2.4pt)
  // 演化/幼年分界虚线
  ln(u, 280, 760, 1010, 760, c: black, w: 1.3pt, dash: "dashed")
  txt(u, 820, 730, [同位素演化], size: 14pt, style: "italic")
  txt(u, 820, 795, [同位素初生], size: 14pt, style: "italic")
  // 底部图例
  txt(u, 310, 1120, [Pb], size: 14pt, c: rgb("#8b1a1a"), weight: "bold")
  txt(u, 450, 1120, [Cu], size: 14pt, c: rgb("#1a6b35"), weight: "bold")
  txt(u, 590, 1120, [Zn], size: 14pt, c: rgb("#2b3a9a"), weight: "bold")
  txt(u, 780, 1120, [Pb + Cu + Zn], size: 14pt, weight: "bold")
})
