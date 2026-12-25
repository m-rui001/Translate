// 图 12.2 全球各铁矿床铁氧化物氧同位素值（相对 VSMOW）
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 2130 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 2130
#let u = 15cm / W
#let redc = rgb("#d83030")
#let olive = rgb("#6a8a20")
#let greenc = rgb("#40a060")
#let orangec = rgb("#e89020")
#let bluec = rgb("#3a70c0")
#let grayc = rgb("#808080")
#context canvas({
  bg(u, W, H)
  let x0 = 310; let w = 950; let xmin = -10; let xmax = 12
  let fx(v) = x0 + (v - xmin) / (xmax - xmin) * w
  // 主框
  frame(u, x0, 25, w, 2020, sw: 1.5pt)
  // 竖直网格
  for v in range(-10, 13, step: 2) { ln(u, fx(v), 25, fx(v), 2045, c: rgb("#b0b0b0"), w: 0.8pt, dash: "dashed"); txt(u, fx(v), 2075, str(v), size: 15pt) }
  txt(u, x0 + w/2, 2115, [$δ^(18)"O"$ (‰)], size: 20pt)
  // 行分隔线及右侧地名
  let seps = (25, 250, 450, 610, 740, 900, 1020, 1160, 1320, 1450, 1610, 1740, 1880, 2045)
  for i in range(1, seps.len() - 1) { ln(u, x0, seps.at(i), x0 + w, seps.at(i), w: 1.5pt) }
  let labels = (
    ([铁四角], [Hensler 等 (2014)], [Hoefs 等 (1982)]),
    ([卡拉加斯], [Figueiredo 等 (2008)], []),
    ([Tom Price], [Thorne 等 (2009)], [Hagemann 等 (1999)]),
    ([Paraburdoo], [Thorne 等 (2009)], []),
    ([Mt Whaleback], [Oliver 等 (2007)], []),
    ([Noamundi], [Beukes 等 (2008)], []),
    ([Thabazimbi], [Gutzmer 等 (2006)], []),
    ([Sishen], [Gutzmer 等 (2006)], []),
    ([Pic de Fon], [Cope 等 (2008)], []),
    ([Kolomela], [未发表数据], []))
  for (i, (name, r1, r2)) in labels.enumerate() {
    let yy = (seps.at(i) + seps.at(i+1)) / 2
    txt(u, 1490, yy - 15, name, size: 19pt, rot: -90deg)
    txt(u, 1430, yy, r1, size: 13pt, rot: -90deg); txt(u, 1450, yy, r2, size: 13pt, rot: -90deg)
  }
  // 左侧岩性标签
  let rowlab(y, s) = txt(u, 260, y, s, size: 15pt, anchor: "east")
  rowlab(70, [条带状赤铁石英岩]); rowlab(130, [铁矿石]); rowlab(200, [铁矿石])
  rowlab(290, [碧玉铁质岩]); rowlab(370, [铁矿石]); rowlab(430, [铁矿石])
  rowlab(480, [BIF]); rowlab(560, [铁矿石]); rowlab(610, [铁矿石])
  rowlab(660, [BIF]); rowlab(720, [铁矿石])
  rowlab(780, [蚀变 BIF]); rowlab(870, [铁矿石])
  rowlab(930, [BIF（富集）]); rowlab(1000, [铁矿石]); rowlab(1060, [铁矿石])
  rowlab(1120, [铁矿石]); rowlab(1200, [铁矿石]); rowlab(1280, [铁矿石])
  rowlab(1400, [铁矿石]); rowlab(1460, [铁矿石])
  rowlab(1540, [BIF（富集）]); rowlab(1660, [铁矿石]); rowlab(1720, [BIF（富集）])
  rowlab(1800, [铁矿石]); rowlab(1960, [铁矿石脉])
  let miner(y, s) = txt(u, 350, y, s, size: 14pt)
  miner(42, [赤]); miner(100, [菱]); miner(160, [g赤]); miner(220, [mpl]); miner(240, [镜赤])
  miner(275, [磁]); miner(330, [菱]); miner(380, [g赤]); miner(415, [mpl]); miner(440, [镜赤])
  miner(465, [磁]); miner(515, [菱]); miner(550, [菱、p赤]); miner(585, [p赤])
  miner(650, [磁]); miner(685, [菱]); miner(705, [菱、p赤]); miner(735, [p赤])
  miner(765, [赤]); miner(835, [p赤])
  miner(915, [菱]); miner(990, [菱]); miner(1050, [p赤])
  miner(1110, [菱]); miner(1185, [菱、p赤]); miner(1270, [镜赤])
  miner(1380, [p赤]); miner(1440, [镜赤])
  miner(1510, [赤]); miner(1625, [赤]); miner(1710, [p赤]); miner(1790, [p赤]); miner(1940, [镜赤])
  // 灰色方块(区间/单个)
  let sq(x, y, r) = rc(u, fx(x) - r, y - r, 2*r, 2*r, fill: grayc, stroke: rgb("#404040"), sw: 1pt)
  let rect(x1, x2, y, hh) = rc(u, fx(x1), y - hh/2, fx(x2) - fx(x1), hh, fill: grayc, stroke: rgb("#404040"), sw: 1pt)
  sq(6.6, 55, 16); rect(0.8, 3.9, 275, 24)
  let dia(x, y, c) = pg(u, ((fx(x), y - 7),(fx(x)+7, y),(fx(x), y + 7),(fx(x)-7, y)), fill: none, stroke: c, sw: 1.6pt)
  for x in (2.0, 3.0, 4.0, 4.9, 6.6, 7.2) { dia(x, 650, greenc) }
  // 红色与橄榄色/绿色标记
  let dot(x, y, c) = dk(u, fx(x), y, 7, fill: c, stroke: c)
  let triu(x, y, c) = tri(u, fx(x), y, 7, fill: c, stroke: c)
  let trid(x, y, c) = pg(u, ((fx(x), y + 7),(fx(x)+7, y - 6),(fx(x)-7, y - 6)), fill: c, stroke: c)
  for x in (-3.5,-2.7,-2.5,-1.8,-1.5,-0.9,-0.6,0.2,0.9,1.1,1.3,1.6) { dot(x, 105, redc) }
  for x in (-2.7,-2.5,-1.0,-0.8,-0.6,-0.45,-0.3,1.0,1.2) { triu(x, 165, olive) }
  for x in (2.8, 3.2) { dia(x, 225, greenc) }
  for x in (-0.5, 0.6, 1.3, 3.1) { rect(x - 0.08, x + 0.08, 245, 24) }
  for x in (-7.6,-6.7,-5.9,-4.8,-4.4,-3.8,-3.2) { dot(x, 350, redc) }
  for x in (-8.6,-8.2,-7.8,-7.1,-6.6) { triu(x, 385, olive) }
  for x in (-7.2,-6.7,-6.3,-5.8,-5.4,-5.0,-4.4) { dia(x, 415, greenc) }
  for x in (-9.5,-8.4,-7.9,-8.1,-7.6,-6.1,-5.4,-5.0,-2.4,-2.2) { rect(x - 0.08, x + 0.08, 445, 6) }
  sq(2.6, 470, 10); sq(9.0, 480, 9)
  for x in (-5.9,-5.5) { dot(x, 520, redc) }
  for x in (-8.7,-6.9) { trid(x, 550, orangec) }
  for x in (-6.0,-5.2,-4.9,-4.4,-4.1,-3.8,-3.4,-2.8,-2.5) { dia(x, 590, greenc) }
  sq(9.0, 640, 12)
  for x in (-6.2,) { dot(x, 675, redc) }
  for x in (-6.2,-6.0,-5.9,-5.8,-5.6,-5.4) { trid(x, 710, orangec) }
  for x in (-7.6,-6.7) { dia(x, 745, greenc) }
  for x in (-7.3,-6.0,-1.0) { sq(x, 800, 11) }
  for x in (-1.0,-0.5,0.1,0.2,0.7,2.8,3.9,4.1,4.8,5.5) { sq(x, 800, 9) }
  for x in (-9.6,-9.3,-9.0,-8.7,-8.4,-8.0,-7.7) { dia(x, 880, greenc) }
  sq(-5.8, 920, 9); sq(-5.2, 920, 9); sq(-3.8, 920, 9); sq(-3.4, 920, 9); sq(-3.0, 920, 9)
  for x in (-6.6,-6.1,-5.6,-5.1,-4.7,-4.3,-3.8,-3.2,-2.4) { dot(x, 1000, redc) }
  for x in (-2.0,-1.8,-1.6) { dia(x, 1060, greenc) }
  for x in (-6.5,-5.9,-5.7,-5.0,-4.4,-4.1,-3.9,-3.5,-2.7,-0.9,-0.4,0.2) { dot(x, 1120, redc) }
  for x in (-2.7,-2.0) { trid(x, 1200, orangec) }
  for x in (-0.5,-0.2) { rect(x - 0.08, x + 0.08, 1260, 7) }
  for x in (-4.4,) { trid(x, 1400, orangec) }
  for x in (-2.6,-1.8,-1.3) { rect(x - 0.2, x + 0.2, 1450, 9) }
    for x in (1.4, 2.0, 2.4, 2.9, 3.0, 3.4, 3.8) { rect(x - 0.1, x + 0.1, 1450, 7) }
  for x in (-7.0,-6.6,-5.4,-4.6,-4.2,-3.4,-3.0,-2.4,-2.2,-2.0,-1.9,-1.7,-1.4,-0.6,-0.2) { dia(x, 1540, greenc) }
  for x in (-9.6,-9.4,-8.4,-7.4,-6.9,-6.2,-5.4,-5.0) { dia(x, 1600, greenc) }
  for x in (-4.6,-3.8,-3.2,-2.8,-2.6,-2.2,-2.0,-1.8,0.2,1.4) { dia(x, 1615, greenc) }
  for x in (-2.2,-0.9,0.9) { dia(x, 1660, greenc) }
  for x in (-2.2,-0.9,0.9) { dia(x, 1790, greenc) }
  for x in (2.9, 3.1) { rect(x - 0.08, x + 0.08, 1790, 7) }
})
