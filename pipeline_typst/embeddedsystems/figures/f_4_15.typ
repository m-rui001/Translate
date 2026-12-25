// 图 4.15 uClibc 与 glibc 的大小对比表
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 225 / 1056, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(1056, 225, wcm: 14)
  bg()
  // 表格
  let x0 = 60
  let y0 = 20
  let cw = 220
  let rh = 34
  rect(x0, y0, x0 + cw * 5, y0 + rh * 6, fill: white, stroke: ink, lw: 0.9)
  for i in range(1, 5) {
    ln(x0 + i * cw, y0, x0 + i * cw, y0 + rh * 6, lw: 0.8)
  }
  for j in range(1, 6) {
    ln(x0, y0 + j * rh, x0 + cw * 5, y0 + j * rh, lw: 0.8)
  }
  let rows = (
    ("libc version", "musl", "uClibc", "dietlibc", "glibc"),
    ("Static library size", "420 kB", "300 kB", "120 kB", "2.9 MB"),
    ("Shared library size", "527 kB", "560 kB", "185 kB", "7.9 MB"),
    ("Minimal static C program size", "1.8 kB", "5 kB", "0.2 kB", "662 kB"),
    ("Minimal static \"Hello, World\" size", "15 kB", "70 kB", "6 kB", "662 kB"),
  )
  for j in range(rows.len()) {
    for i in range(5) {
      txt(x0 + i * cw + 12, y0 + j * rh + 17, rows.at(j).at(i), px: 15, anchor: "west")
    }
  }
})
