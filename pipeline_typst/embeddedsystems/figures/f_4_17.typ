// 图 4.17 闪存中设备树节点的嵌套结构
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 817 / 756, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(756, 817, wcm: 14)
  bg()
  txt(280, 18, [Nodes written in Flash memory], px: 19)
  // 绘制一个节点表格
  let node(x, y, title, rows) = {
    txt(x + 8, y + 14, title, px: 15, anchor: "west")
    let y0 = y + 22
    let rh = 30
    let cw = 170
    rect(x, y0, x + cw * 4, y0 + rh * (rows.len() + 1), fill: white, stroke: ink, lw: 0.8)
    for i in range(1, 4) { ln(x + i * cw, y0, x + i * cw, y0 + rh * (rows.len() + 1), lw: 0.7) }
    for j in range(1, rows.len() + 1) { ln(x, y0 + j * rh, x + cw * 4, y0 + j * rh, lw: 0.7) }
    let heads = ("Version", "Offset", "Length", "Data")
    for i in range(4) { txt(x + i * cw + 80, y0 + 16, heads.at(i), px: 14) }
    for j in range(rows.len()) {
      for i in range(4) {
        txt(x + i * cw + 80, y0 + rh * (j + 1) + 16, rows.at(j).at(i), px: 14)
      }
    }
  }
  node(40, 40, [Directory entry node], (
    ("001", "0x10", "0x0", "Filename: tst"),
  ))
  node(55, 140, [node node], (
    ("001", "0x00", "0x200", "aaaaa..."),
  ))
  node(70, 250, [node node], (
    ("002", "0x200", "0x1000", "bbbbb..."),
  ))
  node(85, 360, [node node], (
    ("003", "0x1200", "0x800", "ccccc..."),
  ))
  node(100, 470, [node node], (
    ("004", "0x100", "0x400", "ccccc..."),
  ))
  // 嵌套括号
  pl(((30, 60), (30, 720), (95, 720)), lw: 0.9)
  pl(((45, 160), (45, 720), (110, 720)), lw: 0.9)
})
