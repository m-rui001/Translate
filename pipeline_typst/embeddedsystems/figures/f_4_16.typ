// 图 4.16 设备树节点头与具体内容布局
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 192 / 1023, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(1023, 192, wcm: 14)
  bg()
  // 上方分组括线
  pl(((40, 40), (40, 26), (360, 26), (360, 40)), lw: 0.9)
  txt(200, 16, [Common Node Header], px: 20)
  pl(((370, 40), (370, 26), (960, 26), (960, 40)), lw: 0.9)
  txt(665, 16, [Specific Node Content], px: 20)
  // 表格
  let x0 = 40
  let y0 = 48
  let cols = (160, 160, 180, 180, 220)
  let total = 0
  for c in cols { total += c }
  rect(x0, y0, x0 + total, y0 + 104, fill: white, stroke: ink, lw: 0.9)
  let xs = (x0,)
  for c in cols { xs.push(xs.at(-1) + c) }
  for i in range(1, 5) { ln(xs.at(i), y0, xs.at(i), y0 + 104, lw: 0.8) }
  ln(x0, y0 + 44, x0 + total, y0 + 44, lw: 0.8)
  ln(x0, y0 + 72, x0 + total, y0 + 72, lw: 0.8)
  let heads = ("Bitmask", "Node Type", "Total Node Length", "Node Header CRC", "Node/Dentry")
  for i in range(5) {
    txt((xs.at(i) + xs.at(i + 1)) / 2, y0 + 22, heads.at(i), px: 16)
  }
  txt(xs.at(0) + 100, y0 + 58, "0x1985", px: 17)
  txt(xs.at(1) + 80, y0 + 58, "", px: 17)
  txt(xs.at(4) + 110, y0 + 86, "Node/Dentry", px: 16)
})
