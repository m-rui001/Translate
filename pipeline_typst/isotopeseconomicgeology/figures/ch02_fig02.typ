// 图 2.2 各种地质计时器的封闭温度范围
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 614 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 614
#let u = 15cm / W

#context canvas({
  // 温度渐变背景：800 ℃ 橙红，向下变蓝
  let grad = (rgb("#e8a06a"), rgb("#e3a978"), rgb("#d9a986"), rgb("#c9a195"), rgb("#b593a8"), rgb("#9a82b4"),
    rgb("#8c7ab5"), rgb("#9a8cc2"), rgb("#a9a0ce"), rgb("#b8b4d8"), rgb("#b9d9ee"), rgb("#b9d9ee"))
  for i in range(60) {
    let col = grad.at(calc.floor(i / 5))
    rc(u, 145, 22 + i * (520 / 60), 1220, 520 / 60, fill: col, stroke: none)
  }
  // 坐标框
  frame(u, 145, 12, 1220, 540, sw: 1.2pt)
  txt(u, 90, 280, [封闭温度 (°C)], size: 12pt, rot: -90deg, weight: "bold")
  for (v, y) in ((0, 562), (100, 504), (200, 447), (300, 390), (400, 333), (500, 276), (600, 219), (700, 162), (800, 105)) {
    ln(u, 145, y, 160, y, w: 1.1pt)
    txt(u, 128, y, str(v), size: 11pt, anchor: "east")
  }
  // 计时器方框（名称、低、高）
  let bars = (
    ("U-Pb zircon", 720, 838, -50, 10),
    ("U-Pb monazite", 625, 742, 20, 20),
    ("U-Pb tit", 510, 685, 80, 20),
    ("Ar/Ar hbl", 490, 590, 145, 20),
    ("Rb-Sr WR", 440, 540, 210, 20),
    ("Re-Os moly", 505, 550, 275, 20),
    ("U-Pb rutile", 400, 500, 340, 20),
    ("Rb-Sr musc", 285, 500, 405, 20),
    ("Ar/Ar musc", 285, 370, 470, 20),
    ("Rb-Sr bio", 285, 370, 535, 20),
    ("Ar/Ar bio", 250, 330, 600, 20),
    ("FT tit", 250, 330, 665, 20),
    ("U-Th/He magnetite", 190, 280, 730, 25),
    ("FT zircon", 190, 250, 795, 25),
    ("Ar/Ar Kf", 160, 375, 860, 25),
    ("U-Th/He hematite", 25, 230, 925, 25),
    ("FT apatite", 75, 115, 990, 30),
    ("U-Th/He apatite", 25, 75, 1055, 30),
  )
  for (name, lo, hi, x, w) in bars {
    let y1 = 562 - lo * 0.571
    let y2 = 562 - hi * 0.571
    rc(u, x, y2, w, y1 - y2, fill: white, stroke: black, sw: 1pt)
  }
  for (name, lo, hi, x, w) in bars {
    let ymid = 562 - (lo + hi) / 2 * 0.571
    txt(u, x + w / 2, ymid, name, size: 9pt, rot: -90deg)
  }
  // 右侧阶段标注
  txt(u, 1400, 120, [岩浆], size: 11pt, rot: -90deg)
  txt(u, 1400, 150, [阶段], size: 11pt, rot: -90deg)
  txt(u, 1400, 360, [热液], size: 11pt, rot: -90deg)
  txt(u, 1400, 395, [阶段], size: 11pt, rot: -90deg)
  txt(u, 1400, 540, [折返], size: 11pt, rot: -90deg)
  txt(u, 1400, 575, [阶段], size: 11pt, rot: -90deg)
})
