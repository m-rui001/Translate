// 图 1.70 —— STR 突变的复制滑移模型：模板链成环导致重复缺失，新链成环导致重复获得
// 原图 2759×1165，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 2759
#let H = 1165
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let blue = rgb("#2b34c9")
  let red = rgb("#d02a1e")
  let m = 14pt
  // A. 正常复制
  txt(20, 60, "A. DNA 复制", size: 11.5pt, anchor: "west")
  txt(230, 130, "（CA 重复序列）", size: 11.5pt, anchor: "west")
  txt(740, 100, "3′", size: 12pt, fill: blue)
  txt(1915, 95, "5′", size: 12pt, fill: blue)
  txt(740, 185, "5′", size: 12pt, fill: red)
  txt(1925, 185, "5′", size: 12pt, fill: red)
  txt(830, 105, "CACACACACACACA", size: m, fill: blue, anchor: "west")
  txt(830, 185, "GTGTGTGTGT", size: m, fill: red, anchor: "west")
  ln((800, 140), (825, 140), stroke: st(blue, 2pt))
  ln((790, 120), (820, 120), stroke: st(blue, 2pt))
  ln((1915, 140), (1960, 140), stroke: st(blue, 2pt))
  ln((760, 205), (820, 205), stroke: st(red, 2pt))
  ln((810, 225), (860, 225), stroke: st(red, 2pt))
  arr((1600, 205), (1830, 205), col: red, t: 2.6pt, scale: 0.7)
  txt(1710, 265, "DNA", size: 9pt, fill: red)
  txt(1740, 330, "合成", size: 9pt, fill: red)
  // B. 模板链成环
  txt(20, 430, "B. DNA 环形成于", size: 11.5pt, anchor: "west")
  txt(160, 505, "模板链", size: 11.5pt, anchor: "west")
  txt(740, 470, "3′", size: 12pt, fill: blue)
  txt(1915, 465, "5′", size: 12pt, fill: blue)
  txt(740, 555, "5′", size: 12pt, fill: red)
  txt(830, 475, "CACA", size: m, fill: blue, anchor: "west")
  txt(1120, 475, "CACACA", size: m, fill: blue, anchor: "west")
  ln((800, 510), (825, 510), stroke: st(blue, 2pt))
  ln((1915, 510), (1960, 510), stroke: st(blue, 2pt))
  // 环
  curve(((1010, 440), (1035, 360), (1105, 350), (1150, 410), (1120, 465)), stroke: st(blue, 2.4pt))
  txt(1035, 340, "CA", size: m, fill: blue)
  txt(1090, 330, "CA", size: m, fill: blue)
  txt(830, 555, "GTGTGTGT", size: m, fill: red, anchor: "west")
  ln((760, 575), (820, 575), stroke: st(red, 2pt))
  arr((1600, 575), (1830, 575), col: red, t: 2.6pt, scale: 0.7)
  // C. 新链成环
  txt(20, 790, "C. DNA 环形成于", size: 11.5pt, anchor: "west")
  txt(160, 865, "新链", size: 11.5pt, anchor: "west")
  txt(740, 830, "3′", size: 12pt, fill: blue)
  txt(1915, 825, "5′", size: 12pt, fill: blue)
  txt(740, 935, "5′", size: 12pt, fill: red)
  txt(830, 835, "CACACACACACACA", size: m, fill: blue, anchor: "west")
  txt(830, 935, "GTGT", size: m, fill: red, anchor: "west")
  txt(1120, 935, "TGTGT", size: m, fill: red, anchor: "west")
  ln((800, 870), (825, 870), stroke: st(blue, 2pt))
  ln((1915, 870), (1960, 870), stroke: st(blue, 2pt))
  ln((760, 955), (820, 955), stroke: st(red, 2pt))
  arr((1600, 955), (1830, 955), col: red, t: 2.6pt, scale: 0.7)
  // 新链环
  let lp = ()
  for i in range(16) {
    let t = i / 15
    lp.push((1040 + 90 * t, 1005 + 40 * calc.sin(t * 9)))
  }
  curve(lp, stroke: st(red, 2.4pt))
  txt(1040, 1040, "GTG", size: m, fill: red)
})
