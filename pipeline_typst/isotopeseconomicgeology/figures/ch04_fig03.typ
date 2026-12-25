// 图 4.3 诺里尔斯克块状矿石 Re-Os 分步结晶模型
#import "iso_lib.typ": *
#set page(width: 11cm, height: 11cm * 1635 / 830, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 830
#let H = 1635
#let u = 11cm / W

#context canvas({
  bg(u, W, H)
  for (y0, h) in ((30, 490), (565, 490), (1095, 500)) {
    frame(u, 100, y0, 680, h, sw: 1pt)
    for i in range(5) {
      ln(u, 100, y0 + 70 + i * 95, 780, y0 + 70 + i * 95, c: rgb("#dddddd"), w: 0.5pt)
    }
  }
  txt(u, 30, 280, [$""^(187)"Re"$/$""^(188)"Os"$], size: 11pt, rot: -90deg)
  txt(u, 30, 810, [$""^(187)"Re"$/$""^(188)"Os"$], size: 11pt, rot: -90deg)
  txt(u, 30, 1345, [$""^(187)"Os"$/$""^(188)"Os"$], size: 11pt, rot: -90deg)
  txt(u, 440, 560, [$""^(187)"Re"$/$""^(188)"Os"$], size: 11pt)
  txt(u, 440, 1090, [$""^(187)"Re"$/$""^(188)"Os"$], size: 11pt)
  txt(u, 440, 1625, [$""^(187)"Re"$/$""^(188)"Os"$], size: 11pt)
  // 顶部：Re/Os 分步结晶
  let p1 = ((120, 90), (160, 110), (220, 160), (300, 230), (410, 300), (520, 350), (600, 385), (660, 400), (750, 420))
  let p2 = ((120, 50), (160, 58), (220, 75), (300, 105), (400, 150), (500, 210), (580, 265), (660, 330), (750, 410))
  let p3 = ((120, 490), (220, 470), (340, 430), (470, 380), (590, 330), (680, 280), (750, 230))
  for (i, p) in (p1, p2, p3).enumerate() {
    for j in range(p.len()-1) { ln(u, p.at(j).at(0), p.at(j).at(1), p.at(j+1).at(0), p.at(j+1).at(1), w: 1.2pt, dash: if i == 2 { "dashed" } else { none }) }
  }
  // 符号点
  for (x, y) in ((140, 460), (200, 440), (270, 400), (350, 350), (450, 300), (540, 260), (610, 250), (690, 290)) { dk(u, x, y, 6, fill: white, stroke: black, sw: 1pt); txt(u, x, y, [+], size: 9pt) }
  for (x, y) in ((130, 70), (180, 95), (250, 140), (330, 190), (430, 250), (540, 310), (630, 360), (720, 390)) { dk(u, x, y, 7, fill: white, stroke: black, sw: 1pt) }
  // 中部：模式年龄
  txt(u, 360, 700, [模式年龄], size: 11pt)
  for (i, age) in ("2.55 Ga", "2.50", "2.45", "2.40", "2.35", "2.30").enumerate() {
    let y = 620 + i * 75; ln(u, 100, y, 110, y, w: 0.7pt); txt(u, 88, y, age, size: 8pt, anchor: "east")
  }
  // 曲线：模式年龄随结晶变化
  let q = ((130, 980), (210, 950), (300, 930), (380, 890), (470, 840), (560, 790), (650, 730), (730, 680))
  for j in range(q.len()-1) { ln(u, q.at(j).at(0), q.at(j).at(1), q.at(j+1).at(0), q.at(j+1).at(1), w: 1.2pt) }
  for (x, y) in ((150, 950), (220, 925), (310, 910), (390, 870), (480, 825), (570, 775), (660, 720)) { dk(u, x, y, 6, fill: black) }
  // 底部：187Os/188Os
  let r = ((130, 1500), (210, 1460), (300, 1410), (390, 1360), (480, 1310), (570, 1250), (660, 1180), (740, 1110))
  for j in range(r.len()-1) { ln(u, r.at(j).at(0), r.at(j).at(1), r.at(j+1).at(0), r.at(j+1).at(1), w: 1.2pt) }
  for (x, y) in ((130, 1500), (210, 1460), (300, 1410), (390, 1360), (480, 1310), (570, 1250), (660, 1180)) { dk(u, x, y, 6, fill: black) }
  // 图例
  rc(u, 140, 1520, 310, 95, fill: white, stroke: black, sw: 0.8pt)
  dk(u, 170, 1548, 6, fill: black); txt(u, 195, 1548, [MSS 堆晶 (+)], size: 8pt, anchor: "west")
  dk(u, 170, 1578, 6, fill: white, stroke: black, sw: 1pt); txt(u, 195, 1578, [残余硫化物熔体], size: 8pt, anchor: "west")
  dk(u, 170, 1605, 6, fill: rgb("#888888")); txt(u, 195, 1605, [MSS + 50% 捕获熔体], size: 8pt, anchor: "west")
  // 顶部目标框
  dk(u, 575, 480, 18, fill: black)
})
