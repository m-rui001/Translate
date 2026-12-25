// 图 12.7 玄武岩围岩蚀变带碳酸盐与 Estrela/Cristalino 矿床 δ13C-δ18O
#import "iso_lib.typ": *
#set page(width: 9.5cm, height: 9.5cm * 1748 / 945, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")
#let W = 945
#let H = 1748
#let u = 9.5cm / W
#let redc = rgb("#d84040")
#let bluec = rgb("#4a8ad0")
#let greenc = rgb("#2a7a40")
#let purple = rgb("#6a5ac0")
#let lblue = rgb("#8ab8e0")
#context canvas({
  bg(u, W, H)
  // 两个面板
  for (py, tag, yl) in ((25, [a], [$δ^(13)"C"_("PDB")$ (‰)]), (830, [b], [$δ^(13)"C"_("fluid")$ (‰)])) {
    let x0 = 80; let y0 = py; let w = 830; let h = 700
    frame(u, x0, y0, w, h, sw: 1.5pt)
    let fx(v) = x0 + v / 30 * w
    let fy(v) = y0 + h - (v + 10) / 12 * h
    for v in range(0, 31, step: 5) { ln(u, fx(v), y0 + h, fx(v), y0 + h - 10, w: 1pt); txt(u, fx(v), y0 + h + 25, str(v), size: 8.5pt) }
    for v in range(-10, 3, step: 2) { ln(u, x0, fy(v), x0 + 10, fy(v), w: 1pt); txt(u, x0 - 8, fy(v), str(v), size: 8.5pt, anchor: "east") }
    txt(u, x0 - 42, y0 + h/2, yl, size: 10pt, rot: -90deg)
    txt(u, x0 + w/2, y0 + h + 58, [$δ^(18)"O"_("SMOW")$ (‰)], size: 10pt)
    txt(u, x0 + 25, y0 + 30, tag, size: 11pt)
  }
  let fx1(v) = 80 + v / 30 * 830; let fy1(v) = 725 - (v + 10) / 12 * 700
  let fx2(v) = 80 + v / 30 * 830; let fy2(v) = 1530 - (v + 10) / 12 * 700
  // 面板 a：灰色区 Estrela，黑色框 Cristalino
  rc(u, fx1(9.8), fy1(-3.0), fx1(11.7) - fx1(9.8), fy1(-5.3) - fy1(-3.0), fill: rgb("#808080"), stroke: black, sw: 1.5pt)
  rc(u, fx1(9.4), fy1(-4.5), fx1(10.9) - fx1(9.4), fy1(-6.6) - fy1(-4.5), stroke: black, sw: 1.5pt)
  el(u, fx1(9.4), fy1(-4.0), 72, 190, stroke: black, sw: 2pt)
  txt(u, 130, fy1(-4.0), [Estrela], size: 9pt); txt(u, 130, fy1(-4.55), [IOCG], size: 9pt); txt(u, 130, fy1(-5.1), [矿床], size: 9pt)
  txt(u, 300, fy1(-7.0), [Cristalino], size: 9pt); txt(u, 330, fy1(-7.55), [IOCG 矿床], size: 9pt)
  el(u, fx1(19.3), fy1(-4.2), 198, 82, stroke: black, sw: 2pt)
  txt(u, 690, fy1(-2.8), [“远端”], size: 9pt); txt(u, 830, fy1(-2.8), [“近端”], size: 9pt)
  // 面板 a 数据
  let sqa(x, y) = rc(u, fx1(x) - 8, fy1(y) - 8, 16, 16, fill: white, stroke: black, sw: 1.5pt)
  let sqg(x, y) = rc(u, fx1(x) - 8, fy1(y) - 8, 16, 16, fill: greenc, stroke: black, sw: 1.5pt)
  let dm(x, y, c, fill) = pg(u, ((fx1(x), fy1(y) - 9),(fx1(x) + 9, fy1(y)),(fx1(x), fy1(y) + 9),(fx1(x) - 9, fy1(y))), fill: fill, stroke: c, sw: 1.5pt)
  let trn(x, y, fill) = pg(u, ((fx1(x), fy1(y) - 10),(fx1(x) + 9, fy1(y) + 7),(fx1(x) - 9, fy1(y) + 7)), fill: fill, stroke: black, sw: 1.5pt)
  sqa(9.8, 0.2); sqa(10.9, -0.7)
  sqg(9.9, -3.5); sqg(11.0, -3.2); sqg(11.9, -1.3); sqg(9.5, -4.3)
  dm(9.8, -2.8, purple, purple); dm(10.8, -2.3, purple, purple); dm(9.6, -4.7, purple, purple); dm(10.5, -5.4, purple, purple); dm(11.9, -4.7, lblue, lblue)
  dm(16.0, -4.0, redc, redc); dm(16.3, -4.5, redc, redc); dm(16.8, -4.3, redc, redc); dm(17.5, -4.0, redc, redc); dm(17.7, -4.6, redc, redc); dm(18.7, -4.9, redc, redc); dm(22.5, -4.4, redc, redc); dm(15.8, -4.9, lblue, lblue)
  let trw(x, y) = pg(u, ((fx1(x), fy1(y) - 10),(fx1(x) + 9, fy1(y) + 7),(fx1(x) - 9, fy1(y) + 7)), fill: white, stroke: black, sw: 1.5pt)
  for (x, y) in ((16.3,-4.2),(16.7,-4.3),(17.1,-4.2),(17.8,-3.9),(18.0,-4.0),(18.9,-4.4),(20.0,-3.6),(20.6,-4.5)) { trw(x, y) }
  // 面板 b
  rc(u, fx2(6), fy2(-3.5), fx2(12) - fx2(6), fy2(-7.0) - fy2(-3.5), stroke: black, sw: 2pt)
  txt(u, fx2(9), fy2(-6.2), [岩浆的], size: 10pt)
  let sqb(x, y, fill: white, c: black) = rc(u, fx2(x) - 9, fy2(y) - 9, 18, 18, fill: fill, stroke: c, sw: 1.5pt)
  let dmb(x, y, fill, c) = pg(u, ((fx2(x), fy2(y) - 10),(fx2(x) + 10, fy2(y)),(fx2(x), fy2(y) + 10),(fx2(x) - 10, fy2(y))), fill: fill, stroke: c, sw: 1.5pt)
  let trb(x, y, fill, c) = pg(u, ((fx2(x), fy2(y) - 11),(fx2(x) + 10, fy2(y) + 8),(fx2(x) - 10, fy2(y) + 8)), fill: fill, stroke: c, sw: 1.5pt)
  sqb(2.1, 1.7); sqb(4.0, 1.1)
  for (x, y) in ((2.0,-1.5),(2.2,-2.6),(3.4,-2.3),(3.7,-4.0),(4.3,-7.5),(4.9,-1.9),(5.1,-2.1),(5.7,-1.8),(6.1,-1.0),(8.1,-0.6)) { dmb(x, y, purple, purple) }
  for (x, y) in ((1.8,-2.6),(4.0,-2.3),(5.5,-2.4)) { sqb(x, y, fill: greenc, c: greenc) }
  for (x, y) in ((4.2,-6.4),) { dmb(x, y, lblue, black) }
  for (x, y) in ((5.0,-3.4),(5.4,-3.6),(5.6,-3.8),(6.2,-3.9),(6.5,-3.2),(7.0,-3.3),(7.3,-3.5),(7.6,-4.1),(9.9,-3.5)) { trb(x, y, redc, black) }
  for (x, y) in ((6.4,-3.6),(7.5,-3.6),(8.3,-3.7),(8.9,-3.5),(9.3,-4.0),(9.5,-4.8)) { trb(x, y, white, black) }
  // 图例
  let lx = 420; let ly = 1000
  let lg(y, draw, lines) = { draw(lx + 20, y); lines(y) }
  lg(ly, (x, y) => sqb(10.0, -10.0 + 0), (y) => {})
  // 重画图例在面板 b 右边空白区
  let lx2 = 550
  sqb(0.0, 0.0)
  let leg(y, draw, ..ls) = { draw(lx2, y); for (i, s) in ls.pos().enumerate() { txt(u, lx2 + 36, y - 14 + i * 28, s, size: 7.5pt, anchor: "west") } }
  let lsq(x, y, fill, c) = rc(u, x - 8, y - 8, 16, 16, fill: fill, stroke: c, sw: 1.8pt)
  let ldm(x, y, fill, c) = pg(u, ((x, y - 10),(x + 10, y),(x, y + 10),(x - 10, y)), fill: fill, stroke: c, sw: 1.8pt)
  let ltr(x, y, fill, c) = pg(u, ((x, y - 11),(x + 10, y + 8),(x - 10, y + 8)), fill: fill, stroke: c, sw: 1.8pt)
  leg(1040, (x, y) => lsq(x, y, white, black), [方解石杏仁体], [（热液蚀变], [玄武质围岩）])
  leg(1140, (x, y) => lsq(x, y, greenc, greenc), [方解石脉（热液蚀变], [玄武质围岩）])
  leg(1240, (x, y) => ldm(x, y, purple, purple), [方解石 V1 脉角砾岩（远端], [蚀变带）])
  leg(1340, (x, y) => ldm(x, y, lblue, black), [锰铁白云石 V1 脉角砾岩], [（远端蚀变带）])
  leg(1440, (x, y) => ltr(x, y, redc, black), [锰铁白云石 V4 脉角砾岩], [（近端蚀变带）])
  leg(1540, (x, y) => ltr(x, y, white, black), [白云石 V4 脉角砾岩], [（近端蚀变带）])
})
