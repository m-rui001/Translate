// 图 5.9：海象潜水发声周期示意图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 641
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 时间轴：水面段与水下段，发声符号与持续时间
  ln(P, ((70, 280), (1060, 280)), paint: ink, thick: 1.2pt)
  ln(P, ((70, 280), (1060, 280)), paint: luma(120), thick: 0.6pt, dash: "dashed")
  tx(P, 600, 300, "水面部分", size: 10pt)
  tx(P, 600, 500, "水下部分或半周期", size: 10pt)
  // 海象（水面浮游与下潜）
  let whale(cx, cy, flip: false) = {
    curve(P, ((cx - 60, cy), (cx - 40, cy - 22), (cx + 10, cy - 26), (cx + 50, cy - 12), (cx + 72, cy + 2), (cx + 50, cy + 12), (cx + 10, cy + 18), (cx - 35, cy + 18)), n: 10, paint: ink, thick: 1.1pt)
    poly(P, ((cx - 60, cy), (cx - 40, cy - 22), (cx + 10, cy - 26), (cx + 50, cy - 12), (cx + 72, cy + 2), (cx + 50, cy + 12), (cx + 10, cy + 18), (cx - 35, cy + 18)), fill: rgb("#b9c6d2"), stroke: ink, sw: 0.8pt)
    // 牙
    ln(P, ((cx + 25, cy + 12), (cx + 28, cy + 32)), paint: ink, thick: 1.6pt)
    ln(P, ((cx + 32, cy + 10), (cx + 35, cy + 30)), paint: ink, thick: 1.6pt)
  }
  for (k, (cx, cy)) in ((270, 250), (390, 250), (520, 250), (640, 250), (760, 250), (870, 250)).enumerate() {
    whale(cx, cy)
    tx(P, cx, cy - 40, "br", size: 8pt)
    tx(P, cx - 10, cy + 45, "2k", size: 7pt)
  }
  // 下潜与水下段
  whale(160, 370)
  tx(P, 130, 420, "dk", size: 7pt)
  tx(P, 180, 420, "2k", size: 7pt)
  for (k, (cx, cy, lab, dur)) in ((320, 520, "br", "13k"), (420, 520, "55t", ""), (560, 540, "st–k–", "310t"), (700, 500, "2k–39t", ""), (790, 500, "bk", ""), (880, 520, "dkb–135t–4t", "")).enumerate() {
    whale(cx, cy)
    tx(P, cx - 15, cy - 40, lab, size: 6pt)
    if dur != "" { tx(P, cx + 35, cy + 30, dur, size: 6pt) }
    tx(P, cx, cy + 55, "2k", size: 6pt)
  }
  whale(1010, 400)
  tx(P, 1040, 360, "dv", size: 7pt)
  tx(P, 1000, 460, "b", size: 7pt)
  tx(P, 1050, 470, "86k", size: 6pt)
  tx(P, 1010, 500, "117k", size: 6pt)
  tx(P, 990, 180, "diving", size: 9pt)
})
