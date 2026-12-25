// ============================================================
// 图 12.3：潮汐、波浪与海上风电的 LCOE（2019$/MWh）
// 原图 677×713 px；三类技术散点图，圆点大小相同、颜色半透明
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 16.85cm, margin: 0pt)
#set text(font: font, size: 10pt)
#let W = 677
#let H = 713

#canvas(length: 16cm / 677, {
  rect(0, 0, W, H, fill: white)
  // 坐标：y 0→638px，1200→16px
  let y0 = 638.0
  let y1 = 16.0
  let ky = (y0 - y1) / 1200.0
  seg(96, y0, 670, y0, col: ink, w: 1.6pt)
  seg(96, 12, 96, y0, col: ink, w: 1.4pt)
  // y 轴刻度 0–1200，每 200
  for i in range(0, 7) {
    let y = y0 - i * 200 * ky
    seg(92, y, 96, y, col: ink, w: 1.2pt)
    let s = (if i == 6 { "1,200" } else if i == 5 { "1,000" } else { str(i * 200) })
    txt(84, y, s, size: 10.5pt, fill: ink, anchor: "east")
  }
  rtxt(28, 330, "2019年美元/兆瓦时", size: 11pt, fill: ink)

  // 三组类别名称与刻度
  let cats = ((250, "潮汐能", "发电"), (417, "波浪能", "发电"), (578, "海上", "风能"))
  for (x, l1, l2) in cats {
    seg(x, y0, x, y0 + 10, col: ink, w: 1.4pt)
    txt(x, y0 + 42, l1, size: 10.5pt, fill: ink)
    txt(x, y0 + 68, l2, size: 10.5pt, fill: ink)
  }

  // 散点（按原图位置量取）
  let dotcol = rgb("#f3a17e")
  let dotcol2 = rgb("#ef8a5e")
  let tidal = (95, 280, 615)
  for v in tidal { circ(250, y0 - v * ky, 10.5, fill: rgb("#f4b08f")) }
  let wave = (165, 340, 455, 462, 470, 480, 495, 860, 1055)
  for v in wave { circ(417, y0 - v * ky, 10.5, fill: dotcol) }
  let off = (130, 185, 225, 280, 298, 310, 355, 670)
  for v in off { circ(578, y0 - v * ky, 10.5, fill: rgb("#f2a07e")) }
})
