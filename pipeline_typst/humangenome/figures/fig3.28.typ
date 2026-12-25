// 图 3.28 —— 混合模型示意（两幅相同）：P_admix = w P1 + (1-w) P2
// 原图 1568×1011 手绘
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1568
#let H = 1011
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let w = 14pt
  let hd = ("Segoe Print", "Comic Sans MS")
  let one(cy) = {
    // 左椭圆 P1
    let oval(cx, cy2, rx, ry, lab, sz, rot) = {
      let pts = ()
      for i in range(0, 41) {
        let t = i / 40 * 6.283
        pts.push((cx + rx * calc.cos(t), cy2 + ry * calc.sin(t) * (1 + 0.04 * calc.sin(t * 3))))
      }
      pl(pts, stroke: st(o, w), close: true)
      txt(cx, cy2, lab, size: sz, font: hd, angle: rot)
    }
    oval(200, cy, 115, 100, "P1", 54pt, 0deg)
    oval(620, cy - 20, 100, 95, "P2", 52pt, 0deg)
    oval(370, cy + 130, 135, 65, "P", 44pt, 0deg)
    txt(360, cy + 134, "admix", size: 6pt, font: hd)
    // 箭头
    curve(((290, cy + 10), (330, cy + 10), (350, cy + 40), (370, cy + 65)), stroke: st(o, w), mark: (end: "stealth", scale: 0.8, fill: o))
    curve(((560, cy), (520, cy), (460, cy + 30), (410, cy + 65)), stroke: st(o, w), mark: (end: "stealth", scale: 0.8, fill: o))
    txt(300, cy + 55, "w", size: 7.9pt, font: hd)
    txt(430, cy + 45, "1−w", size: 7.9pt, font: hd)
    // 公式
    txt(850, cy + 20, "P", size: 12.7pt, font: hd)
    txt(975, cy + 40, "admix", size: 7.1pt, font: hd)
    txt(1060, cy + 20, "= w P", size: 11.5pt, font: hd)
    txt(1190, cy + 45, "1", size: 6.7pt, font: hd)
    txt(1260, cy + 20, "+ (1−w) P", size: 11.5pt, font: hd)
    txt(1470, cy + 45, "2", size: 6.7pt, font: hd)
  }
  one(140)
  one(700)
})
