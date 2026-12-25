// 图 4.6 与矿床地质年代学相关的各种矿物同位素体系近似封闭温度
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 536 / 1229, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1229
#let H = 536
#let u = 15cm / W

#context canvas({
  bg(u, W, H)
  frame(u, 115, 15, 1010, 490, sw: 1.2pt)
  txt(u, 50, 250, [封闭温度 (°C)], size: 12pt, rot: -90deg, weight: "bold")
  for (v, y) in ((800, 45), (700, 99), (600, 153), (500, 207), (400, 261), (300, 315), (200, 369), (100, 423)) {
    ln(u, 105, y, 122, y, w: 1pt); txt(u, 92, y, str(v), size: 11pt, anchor: "east")
  }
  // 温度条：x, 名称, 低温, 高温, 类型
  let bars = (
    (160, "zircon U-Pb", 700, 900, "w"), (225, "monazite U-Pb", 660, 760, "w"), (270, "titanite U-Pb", 560, 700, "w"),
    (330, "hornblende Ar-Ar", 480, 580, "w"), (400, "whole rock Rb-Sr", 450, 540, "w"), (465, "moly-pyrite Re-Os", 490, 540, "b"),
    (490, "rutile U-Pb", 390, 490, "w"), (540, "mica Rb-Sr", 285, 500, "w"), (615, "mica Ar-Ar", 240, 370, "w"),
    (680, "titanite fission track", 270, 340, "w"), (775, "magnetite He", 190, 275, "w"), (825, "zircon fission track", 185, 255, "w"),
    (900, "K-feldspar Ar-Ar", 150, 370, "w"), (1005, "hematite He", 35, 220, "w"), (1070, "apatite fission track", 60, 110, "w"), (1135, "apatite He", 40, 70, "w"),
  )
  for (x, name, lo, hi, typ) in bars {
    let ylo = 45 + (800 - lo) * 0.54
    let yhi = 45 + (800 - hi) * 0.54
    rc(u, x, yhi, 40, ylo - yhi, fill: if typ == "b" { black } else { white }, stroke: black, sw: 7pt)
    txt(u, x + 20, ylo + 18, name, size: 10pt, rot: -90deg)
  }
  // 右侧阶段标注
  lines(u, 1060, 120, ([岩浆], [热液], [折返]), size: 11pt, lh: 150, anchor: "west")
  txt(u, 1200, 110, [岩浆], size: 10pt, rot: -90deg)
  txt(u, 1200, 280, [热液], size: 10pt, rot: -90deg)
  txt(u, 1200, 460, [折返], size: 10pt, rot: -90deg)
})
