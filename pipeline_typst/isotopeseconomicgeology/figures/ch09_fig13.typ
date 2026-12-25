// 图 9.13 现代洋中脊/弧后盆地与寒武纪塔斯马尼亚矿床的 δ34S 对比
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 1183 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 1183
#let u = 15cm / W

#context canvas({
  bg(u, W, H)
  frame(u, 70, 30, 1390, 1080, sw: 1.2pt)
  txt(u, 780, 1145, [$δ^(34)"S"$ (‰)], size: 16pt, weight: "bold")
  for (v, x) in ((-20, 370), (0, 580), (20, 790), (40, 1000), (60, 1160)) {
    ln(u, x, 1110, x, 1095, w: 0.8pt); txt(u, x, 1125, str(v), size: 11pt)
    ln(u, x, 30, x, 1110, c: rgb("#cccccc"), w: 0.4pt)
  }
  // 垂直参考带
  rc(u, 565, 30, 12, 1080, fill: gray, stroke: none)
  rc(u, 755, 30, 14, 1080, fill: gray, stroke: none)
  txt(u, 590, 45, [岩浆硫], size: 11pt, style: "italic")
  ln(u, 580, 55, 590, 55, w: 0.7pt)
  txt(u, 805, 45, [现代海水硫酸盐], size: 11pt, style: "italic")
  ln(u, 770, 55, 800, 55, w: 0.7pt)
  // 行：标签、黑色范围、灰色范围、其他小条
  let rows = (
    ([Guaymas Basin], 2, 5, 18, 24, ()),
    ([Escanaba Trough], 0, 11, 21, 23, ()),
    ([Middle Valley], -6, -4, 3, 13, ()),
    ([Axial Seamount], 2, 7, 17, 22, ()),
    ([Galapagos Rift], 2, 6, (), (), ()),
    ([Juan de Fuca Ridge], 3, 7, 16, 22, ()),
    ([EPR 11°N], 3, 5, (), (), ()),
    ([EPR 13°N], 3, 5, (), (), ()),
    ([EPR 21°N], 4, 8, (), (), ()),
    ([EPR South], 2, 7, (), (), ()),
    ([Snakepit], 2, 3, (), (), ()),
    ([Broken Spur], -2, 0, (), (), ()),
    ([TAG], 1, 7, 20, 23, ()),
    ([Okinawa Trough - Jade], 4, 11, (), (), ()),
    ([Okinawa Trough - Iheya North], 7, 12, (), (), ()),
    ([Lau Basin - White Church], 3, 8, 19, 23, ()),
    ([Lau Basin - Vai Lili], 6, 10, 22, 24, ()),
    ([Lau Basin - Hine Hina], -6, -1, 15, 16, ()),
    ([Manus Basin - Vienna Woods], 3, 7, (), (), ()),
    ([Manus Basin - DESMOS], (), (), (), (), ((17, 18),)),
    ([Manus Basin - Susu Knolls], -5, -1, 17, 19, ()),
    ([Manus Basin - PACMANUS], 2, 6, 16, 23, ()),
    ([Mariana Arc], 4, 5, (), (), ()),
    ([North Fiji Basin - White Lady], -1, 2, (), (), ()),
    ([Izu-Ogasawara Arc - Sunrise], 7, 9, (), (), ()),
    ([Kermadec Arc - Brothers], -2, 4, (), (), ()),
    ([Conical Seamount], -17, 2, 6, 8, ()),
    ([Zn-Pb-rich - Rosebery], 8, 27, 32, 41, ()),
    ([Zn-Pb-rich - Hercules], 13, 18, 43, 44, ()),
    ([Zn-Pb-rich - Hellyer], 7, 27, 41, 49, ()),
    ([Zn-Pb-rich - Que River], 7, 14, 44, 45, ()),
    ([Cu-Au-rich - Mt Lyell disseminated], 0, 10, 20, 28, ()),
    ([Cu-Au-rich - Mt Lyell bornite-pyrite], -10, 4, 22, 26, ()),
    ([Cu-Au-rich - Mt Lyell massive], 6, 8, 36, 41, ()),
    ([Au-rich - Henty], 6, 7, (), (), ()),
  )
  let y0 = 115
  for (i, (name, x1, x2, g1, g2, extra)) in rows.enumerate() {
    let y = y0 + i * 28
    txt(u, 80, y, name, size: 9pt, anchor: "west")
    ln(u, 70, y + 13, 1470, y + 13, c: rgb("#dddddd"), w: 0.4pt)
    if x1 != () {
      ln(u, 580 + x1 * 10.5, y, 580 + x2 * 10.5, y, c: black, w: 9pt)
    }
    if g1 != () {
      ln(u, 580 + g1 * 10.5, y, 580 + g2 * 10.5, y, c: rgb("#555555"), w: 9pt)
    }
    for (a, b) in extra { ln(u, 580 + a * 10.5, y, 580 + b * 10.5, y, c: black, w: 3pt) }
  }
  // 组标题
  let heads = ((45, [现代矿床]), (68, [沉积脊矿床]), (167, [洋中脊矿床]),
    (324, [弧后盆地和岛弧矿床]), (863, [寒武纪西塔斯马尼亚矿床]))
  for (y, t) in heads { txt(u, 80, y, t, size: 14pt, weight: "bold", anchor: "west") }
  // Cambrian 海水硫酸盐参考
  rc(u, 940, 875, 12, 125, fill: gray, stroke: none)
  txt(u, 960, 880, [寒武纪海水硫酸盐], size: 11pt, style: "italic")
})
