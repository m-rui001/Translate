// 图 9.14 Iheya North 黑烟囱矿区位置、地质剖面与钻孔 δ34S 分布
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 1001 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 1001
#let u = 15cm / W

#let star(x, y, r, fill) = {
  let pts = range(10).map(i => {
    let a = -calc.pi / 2 + i * calc.pi / 5
    let rr = if calc.rem(i, 2) == 0 { r } else { r * 0.42 }
    (x + rr * calc.cos(a), y + rr * calc.sin(a))
  })
  pg(u, pts, fill: fill, stroke: black, sw: 0.8pt)
}
#let tri(x, y, r, fill) = { pg(u, ((x, y - r), (x + r, y + r*0.8), (x - r, y + r*0.8)), fill: fill, stroke: black, sw: 0.7pt) }

#context canvas({
  bg(u, W, H)
  // (a) 地图
  frame(u, 55, 45, 585, 515, sw: 1.2pt)
  txt(u, 60, 30, [(a)], size: 18pt, weight: "bold")
  // 海洋底色与陆块
  rc(u, 55, 45, 585, 515, fill: rgb("#cfe0ee"), stroke: none)
  pg(u, ((55, 45), (200, 45), (210, 150), (180, 230), (150, 330), (120, 390), (55, 420)), fill: rgb("#e8e060"), stroke: black, sw: 1pt)
  pg(u, ((380, 45), (640, 45), (640, 220), (540, 210), (480, 170), (410, 130), (390, 90)), fill: rgb("#e8e060"), stroke: black, sw: 1pt)
  pg(u, ((55, 390), (110, 420), (140, 500), (110, 560), (55, 560)), fill: rgb("#e8e060"), stroke: black, sw: 1pt)
  txt(u, 120, 120, [中国], size: 16pt); txt(u, 520, 80, [日本], size: 16pt); txt(u, 125, 548, [台湾], size: 15pt)
  txt(u, 270, 180, [欧亚板块], size: 13pt)
  // 琉球海沟
  let trench = ((95, 555), (250, 470), (330, 430), (390, 380), (450, 310), (510, 230), (560, 170))
  for i in range(trench.len()-1) { ln(u, trench.at(i).at(0), trench.at(i).at(1), trench.at(i+1).at(0), trench.at(i+1).at(1), c: rgb("#1f3fa0"), w: 5pt) }
  for (x, y) in ((260, 470), (340, 425), (450, 315), (540, 190)) { tri(x, y - 16, 9, rgb("#1f3fa0")) }
  txt(u, 430, 445, [琉球海沟], size: 14pt, c: rgb("#1f3fa0"), rot: -45deg)
  // 火山
  for (x, y) in ((505, 155), (515, 180), (520, 205), (525, 230), (400, 305), (300, 280), (200, 360), (185, 385), (260, 450)) { tri(x, y, 10, rgb("#d43a3a")) }
  txt(u, 430, 350, [菲律宾海板块], size: 13pt)
  // 黑烟囱
  star(382, 285, 15, rgb("#2a2a8b")); star(412, 320, 15, rgb("#2a2a8b")); star(355, 300, 14, rgb("#1f5f2a"))
  txt(u, 350, 260, [Iheya North], size: 13pt, anchor: "east")
  txt(u, 310, 320, [Clam], size: 12pt); txt(u, 430, 330, [Jade], size: 12pt)
  // 图例
  tri(480, 450, 9, rgb("#d43a3a")); lines(u, 500, 440, ([晚上新世至], [第四纪火山]), size: 12pt, lh: 18, anchor: "west")
  star(486, 500, 14, rgb("#2a2a8b")); txt(u, 510, 500, [黑烟囱矿床], size: 12pt, anchor: "west")
  txt(u, 55, 585, [120°E], size: 11pt); txt(u, 250, 585, [125°E], size: 11pt); txt(u, 470, 585, [130°E], size: 11pt)
  txt(u, 35, 180, [30°N], size: 11pt, rot: -90deg); txt(u, 35, 350, [25°N], size: 11pt, rot: -90deg)
  // (b) 剖面
  frame(u, 670, 45, 775, 515, sw: 1.2pt)
  txt(u, 680, 30, [(b)], size: 18pt, weight: "bold")
  // 海底面与地层
  let sea = ((670, 120), (745, 115), (820, 130), (900, 165), (980, 180), (1060, 185), (1150, 170), (1230, 160), (1320, 150), (1445, 160))
  for i in range(sea.len()-1) { ln(u, sea.at(i).at(0), sea.at(i).at(1), sea.at(i+1).at(0), sea.at(i+1).at(1), c: black, w: 1.2pt) }
  // 未蚀变/黏土/绿泥石带
  pg(u, ((745, 115), (820, 130), (900, 165), (980, 180), (1060, 185), (1150, 170), (1230, 160), (1320, 150), (1445, 160), (1445, 230), (1320, 230), (1150, 260), (1060, 275), (980, 280), (900, 300), (820, 290), (745, 210)), fill: rgb("#f0c8a8"), stroke: none, sw: 0pt)
  pg(u, ((745, 210), (820, 290), (900, 300), (980, 280), (1060, 275), (1150, 260), (1320, 230), (1445, 230), (1445, 465), (1320, 450), (1150, 410), (1060, 390), (980, 355), (900, 330), (820, 330), (745, 300)), fill: rgb("#8fc0a0"), stroke: none, sw: 0pt)
  pg(u, ((1320, 150), (1445, 160), (1445, 200), (1320, 195)), fill: rgb("#9b5a20"), stroke: none, sw: 0pt)
  // 黑烟囱
  el(u, 725, 115, 12, 38, fill: gray, stroke: black, sw: 1pt)
  pg(u, ((690, 145), (720, 115), (755, 130), (750, 160), (700, 160)), fill: rgb("#3a5fa8"), stroke: black, sw: 1pt)
  txt(u, 800, 95, [黑烟囱], size: 15pt); txt(u, 800, 112, [烟囱], size: 15pt)
  // 钻孔线
  for (x, lab, y0) in ((760, "C0016", 115), (1045, "C0013", 185), (1390, "C0014", 160)) {
    ln(u, x, y0, x, y0 + 240, c: black, w: 2.5pt)
    txt(u, x + 15, y0 + 25, lab, size: 16pt)
  }
  txt(u, 1040, 112, [C0013], size: 16pt); txt(u, 1390, 130, [C0014], size: 16pt)
  // 比例尺
  ln(u, 930, 75, 1010, 75, w: 2pt); txt(u, 970, 65, [100 m], size: 12pt)
  // 图例
  for (i, (name, col)) in (("Unaltered sediment", rgb("#9b5a20")), ("Clay zone", rgb("#f0c8a8")), ("Chlorite zone", rgb("#8fc0a0"))).enumerate() {
    let y = 70 + i * 32
    rc(u, 1260, y, 28, 22, fill: col, stroke: black, sw: 0.8pt); txt(u, 1300, y + 11, name, size: 11pt, anchor: "west")
  }
  // 底部直方图 (c)(d)(e)
  let hist(x, y, w, h, lab, vals) = {
    frame(u, x, y, w, h, sw: 1pt)
    txt(u, x + 25, y + 28, [(#lab)], size: 18pt, weight: "bold")
    let mx = 40
    for i in range(vals.len()) {
      let hh = vals.at(i) / mx * (h - 30)
      rc(u, x + 80 + i * 26, y + h - hh, 20, hh, fill: black, stroke: none)
    }
    rc(u, x + w - 28, y + 5, 18, h - 10, fill: gray, stroke: none)
    txt(u, x + w - 150, y + 25, [喷口流体], size: 13pt, anchor: "east")
    txt(u, x + w/2, y + h + 38, [$δ^(34)"S"$ (‰)], size: 14pt)
  }
  hist(80, 700, 430, 270, "c", (0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 2, 0, 17, 0))
  hist(560, 700, 430, 270, "d", (0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 7, 0, 22, 5))
  hist(1040, 700, 430, 270, "e", (0, 1, 0, 0, 0, 1, 1, 0, 1, 3, 6, 9, 10, 5))
  txt(u, 55, 740, [计数], size: 13pt, rot: -90deg)
  for (i, v) in (0, 10, 20, 30, 40).enumerate() { txt(u, 70, 965 - i * 57, str(v), size: 10pt, anchor: "east") }
  for (x, lab) in ((80, "C0016"), (560, "C0013"), (1040, "C0014")) {
    for (i, v) in (-20, -10, 0, 10).enumerate() { let xx = x + 100 + (v + 20) / 30 * 380; ln(u, xx, 970, xx, 960, w: 0.7pt); txt(u, xx, 992, str(v), size: 10pt) }
  }
})
