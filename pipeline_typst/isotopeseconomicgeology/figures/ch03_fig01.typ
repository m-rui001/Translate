// 图 3.1 铀衰变链与长期平衡/不平衡示意
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 819 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 819
#let u = 15cm / W

#let box(x, y, name, half, col: white) = {
  rc(u, x, y, 100, 30, fill: col, stroke: black, sw: 0.8pt)
  txt(u, x + 50, y + 8, name, size: 7pt, weight: "bold")
  txt(u, x + 50, y + 21, half, size: 6.5pt)
}

#context canvas({
  bg(u, W, H)
  txt(u, 25, 30, [a], size: 14pt, weight: "bold")
  // 顶部标题
  txt(u, 600, 24, [$""^(238)"U"$ decay chain], size: 10pt, weight: "bold")
  txt(u, 1180, 24, [$""^(235)"U"$ decay chain], size: 10pt, weight: "bold")
  // 238U 链
  let c238 = ((70, 55, "238U", "4.468 Ga"), (190, 85, "234Th", "24.1 d"), (310, 55, "234Pa", "1.17 min"),
    (430, 85, "234U", "245.5 ka"), (560, 115, "230Th", "75.4 ka"), (690, 85, "226Ra", "1600 a"),
    (810, 115, "222Rn", "3.823 d"), (930, 145, "218Po", "3.10 min"), (1040, 115, "214Pb", "26.8 min"),
    (1040, 70, "214Bi", "19.9 min"), (1040, 25, "214Po", "164 µs"), (1170, 25, "210Pb", "22.3 a"),
    (1310, 55, "210Bi", "5.01 d"), (1400, 25, "210Po", "138.4 d"))
  for (x, y, n, h) in c238 { box(x, y, n, h, col: if n in ("238U", "234U") { rgb("#e6d7a8") } else { white }) }
  for i in range(c238.len() - 1) {
    let a = c238.at(i); let b = c238.at(i + 1)
    ar(u, a.at(0) + 100, a.at(1) + 15, b.at(0), b.at(1) + 15, w: 0.9pt)
  }
  // 206Pb 终态
  box(1430, 55, "206Pb", "stable", col: rgb("#c8c8c8"))
  ar(u, 1400, 40, 1430, 62, w: 0.9pt)
  // 235U 链
  let c235 = ((70, 300, "235U", "703.8 Ma"), (190, 330, "231Th", "25.5 h"), (310, 300, "231Pa", "32.8 ka"),
    (430, 330, "227Ac", "21.8 a"), (560, 360, "227Th", "18.7 d"), (690, 330, "223Ra", "11.4 d"),
    (810, 360, "219Rn", "3.96 s"), (930, 390, "215Po", "1.78 ms"), (1040, 360, "211Pb", "36.1 min"),
    (1040, 315, "211Bi", "2.14 min"), (1170, 300, "207Tl", "4.77 min"), (1310, 330, "211Po", "0.516 s"))
  for (x, y, n, h) in c235 { box(x, y, n, h, col: if n == "235U" { rgb("#e6d7a8") } else { white }) }
  for i in range(c235.len() - 1) {
    let a = c235.at(i); let b = c235.at(i + 1)
    ar(u, a.at(0) + 100, a.at(1) + 15, b.at(0), b.at(1) + 15, w: 0.9pt)
  }
  box(1430, 330, "207Pb", "stable", col: rgb("#c8c8c8"))
  ar(u, 1410, 340, 1430, 345, w: 0.9pt)
  // 图例：α 与 β 箭头
  txt(u, 70, 470, [衰变方式：], size: 8pt, anchor: "west")
  ar(u, 210, 478, 270, 478, w: 0.9pt); txt(u, 280, 478, [β^-], size: 7pt, anchor: "west")
  ar(u, 360, 478, 320, 500, w: 0.9pt); txt(u, 370, 500, [α], size: 7pt, anchor: "west")
  // b 部分：长期平衡 vs 不平衡
  txt(u, 25, 545, [b], size: 14pt, weight: "bold")
  txt(u, 180, 560, [长期平衡], size: 9pt, weight: "bold")
  txt(u, 560, 560, [不平衡], size: 9pt, weight: "bold")
  // 阶梯方框：平衡链
  for i in range(8) {
    let x = 70 + i * 78; let h = 80
    rc(u, x, 650 - h, 60, h, fill: rgb("#bdbdbd"), stroke: black, sw: 0.6pt)
  }
  ln(u, 70, 660, 700, 660, w: 1pt)
  txt(u, 160, 610, [活度 = λN], size: 8pt)
  // 不平衡链：父体与子体高度不同
  for (i, h) in (160, 95, 70, 50, 40, 30, 25, 20).enumerate() {
    let x = 800 + i * 78
    rc(u, x, 650 - h, 60, h, fill: rgb("#bdbdbd"), stroke: black, sw: 0.6pt)
  }
  ln(u, 800, 660, 1450, 660, w: 1pt)
  txt(u, 1080, 610, [子体活度随时间增长], size: 8pt)
  // 两图纵轴
  txt(u, 40, 660, [活度], size: 8pt, rot: -90deg)
  txt(u, 770, 660, [活度], size: 8pt, rot: -90deg)
})
