// 图 1.41 —— 克氏综合征（47,XXY）男孩核型：22 对常染色体 + XX + Y
// 原图 2051×1590（显微核型图，重绘为带纹染色体示意）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 2051
#let H = 1590
#let wcm = 13.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 染色体形状：弯曲长条 + 深浅带纹
  let chrom(x, y, w, h, bands, bend: 0) = {
    // 深灰轮廓条（用多段带纹模拟）
    let n = bands.len()
    for i in range(n) {
      let y0 = y + h * i / n
      let y1 = y + h * (i + 1) / n
      let off = bend * calc.sin(i / n * 3.14)
      let col = if bands.at(i) == "d" { rgb("#5a5a5a") } else if bands.at(i) == "m" { rgb("#9a9a9a") } else { rgb("#e8e8e8") }
      let ww = w * (0.85 + 0.15 * calc.sin(i * 1.2))
      pl(((x - ww / 2 + off, y0), (x + ww / 2 + off, y0), (x + ww / 2 + off, y1), (x - ww / 2 + off, y1)), fill: col, stroke: st(rgb("#666666"), 0.3pt), close: true)
    }
  }
  let bands_long = ("m", "d", "l", "m", "d", "l", "m", "d", "l", "m", "d", "m")
  let bands_mid = ("d", "m", "l", "d", "m", "l", "d", "m")
  let bands_short = ("d", "m", "l", "m", "d")
  // 布局：4 行
  let rows = (
    ((1, 2, 3, 4, 5), 65, 300, 55),
    ((6, 7, 8, 9, 10, 11, 12), 390, 260, 45),
    ((13, 14, 15, 16, 17, 18), 700, 210, 38),
    ((19, 20, 21, 22, "X", "Y"), 1000, 165, 32),
  )
  for (nums, y, h, w) in rows {
    for (j, n) in nums.enumerate() {
      let cx = 120 + j * 300
      let isxy = n == "X" or n == "Y"
      let bh = if isxy { h * 0.85 } else if n <= 5 { h } else if n <= 12 { h * 0.8 } else if n <= 18 { h * 0.62 } else { h * 0.48 }
      let bw = w * (if isxy { 0.8 } else if n == 21 or n == 22 { 0.55 } else { 1 })
      let bandset = if bh > h * 0.7 { bands_long } else if bh > h * 0.4 { bands_mid } else { bands_short }
      let cnt = if n == "Y" { 1 } else { 2 }
      for c in range(cnt) {
        let x = cx + (c - (cnt - 1) / 2) * (bw + 10)
        let bend = if c == 0 { 12 } else { -12 }
        chrom(x, y, bw, bh, bandset, bend: bend)
      }
      txt(cx, y + h + 24, str(n), size: 11pt)
    }
  }
  // 底部文字
  txt(20, 1540, "核型：47,XXY", size: 12pt, anchor: "west")
  txt(1800, 1540, "Cell No.: 003", size: 12pt, anchor: "west")
})
