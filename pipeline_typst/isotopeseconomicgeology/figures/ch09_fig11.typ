// 图 9.11 不同时代 VHMS 矿床中还原海水硫酸盐的估计贡献
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 963 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 963
#let u = 15cm / W

#let panel(x, y, w, h, lab, maxv, yticks, vals, stats, bw: 25, step: 32) = {
  frame(u, x, y, w, h, sw: 1pt)
  txt(u, x + w - 45, y + 40, lab, size: 16pt, weight: "bold")
  txt(u, x - 50, y + h/2, [频数], size: 13pt, weight: "bold")
  txt(u, x + w/2, y + h + 55, [还原海水硫酸盐比例 (%)], size: 14pt)
  for (i, v) in yticks.enumerate() { txt(u, x - 12, y + h - v / maxv * (h - 20), str(v), size: 11pt, anchor: "east") }
  for (i, v) in (0, 20, 40, 60, 80, 100).enumerate() {
    let xx = x + v / 100 * w
    ln(u, xx, y + h, xx, y + h - 8, w: 0.8pt); txt(u, xx, y + h + 30, str(v), size: 11pt)
  }
  for (i, v) in vals.enumerate() {
    let hh = v / maxv * (h - 20)
    rc(u, x + 25 + i * step, y + h - hh, bw, hh, fill: black, stroke: none)
  }
  lines(u, x + w - 190, y + 80, stats, size: 13pt, lh: 24, anchor: "west")
}

#context canvas({
  bg(u, W, H)
  panel(90, 30, 610, 380, [(a)], 16, (0, 4, 8, 12, 16),
    (15, 8, 5, 11, 9, 11, 5, 5, 4, 4, 3, 3, 1, 1, 0, 0), ([中位数 = 21.8], [均值 = 23.4], [n = 92]))
  panel(810, 30, 610, 380, [(b)], 8, (0, 2, 4, 6, 8),
    (6, 7, 3, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0), ([中位数 = 8.5], [均值 = 8.7], [n = 18]))
  panel(90, 520, 610, 380, [(c)], 6, (0, 2, 4, 6),
    (4, 2, 2, 5, 1, 2, 0, 1, 0, 0, 0, 0, 1), ([中位数 = 16.2], [均值 = 16.7], [n = 18]))
  panel(810, 520, 610, 380, [(d)], 9, (0, 3, 6, 9),
    (8, 8, 2, 1, 0, 0, 0, 1, 0), ([中位数 = 7.2], [均值 = 7.9], [n = 20]))
})
