// =============================================================
// 图 ch02_fig5 —— 分裂细胞在 0°、45°、90° 电场下的电场强度与电流分布
// 原图：ch02_fig5.jpg（1200×883）
// 说明：示意图按原图像素量取，曲线/柱高按原图读数手工近似。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 1200
#let H = 883
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let cols = (rgb("#2b4c9b"), rgb("#4f9dd6"), rgb("#e8e36a"), rgb("#f28e2b"), rgb("#d73027"))
  let clamp = ()
  for (i, cx) in ((0, 205), (1, 600), (2, 1000)) {
    let ang = (0, 45, 90).at(i)
    // 细胞轮廓
    ell(k, cx, 445, 168, 190, fill: rgb("#cfe8f3"), stroke: st(ink, 1.2pt))
    // 中央分裂沟与彩色场强带
    ell(k, cx, 445, 90, 150, fill: rgb("#f4e6a6"), stroke: none)
    ell(k, cx, 445, 40, 120, fill: rgb("#f28e2b"), stroke: none)
    ell(k, cx, 445, 16, 70, fill: rgb("#d73027"), stroke: none)
    // 电流箭头（沿场方向）
    for dy in (-80, 0, 80) {
      let dx = (dy * ang / 90.0) * 0.7
      arr((cx - 130, 445 + dy - dx * 0.4), (cx + 130, 445 + dy + dx * 0.4), col: white, t: 2.2pt, scale: 1.0, both: true)
    }
    txt(cx, 25, str(ang) + "°", size: 22pt)
    txt(cx, 864, "0 V/cm", size: 13pt, anchor: "east")
  }
  // 右侧色条
  rect(1158, 100, 1180, 780, fill: rgb("#f28e2b"), stroke: st(ink, 0.8pt))
  for i in range(9) { rect(1158, 100 + i*75, 1180, 100 + (i+1)*75, fill: (rgb("#2b4c9b"),rgb("#3e6db5"),rgb("#5fa2d1"),rgb("#9ed0e6"),rgb("#f7f7b0"),rgb("#f9c46b"),rgb("#f28e2b"),rgb("#d95f2b"),rgb("#b2182b")).at(i), stroke: none) }
  txt(1135, 100, "0", size: 12pt, anchor: "east"); txt(1135, 780, "1", size: 12pt, anchor: "east")
  txt(1115, 440, "E (V/cm)", size: 14pt, angle: -90deg)
})
