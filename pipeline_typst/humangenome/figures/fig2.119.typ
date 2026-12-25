// 图 2.119 —— 基因树上的固定/多态变异：A. 中性+有害 B. 中性+有害+选择性清除
// 原图 1603×668，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1603
#let H = 668
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let bl = rgb("#3a3ad0")
  let rd = rgb("#f06a5a")
  let w = 4pt
  // 标题
  txt(320, 25, "A. 中性", size: 12.7pt, anchor: "west")
  txt(300, 70, "＋ 有害", size: 12.7pt, anchor: "west")
  txt(1000, 25, "B. 中性、有害", size: 12.7pt, anchor: "west")
  txt(1020, 70, "＋ 选择清除", size: 12.7pt, anchor: "west")
  // 左侧括号 FIXED / POLYMORPHIC
  ln((288, 140), (288, 480), stroke: st(o, 4pt))
  ln((288, 140), (300, 140), stroke: st(o, 4pt)); ln((288, 480), (300, 480), stroke: st(o, 4pt))
  ln((288, 500), (288, 650), stroke: st(o, 4pt))
  ln((288, 500), (300, 500), stroke: st(o, 4pt)); ln((288, 650), (300, 650), stroke: st(o, 4pt))
  txt(200, 310, "固定", size: 12.7pt, anchor: "east")
  txt(220, 590, "多态", size: 10.1pt, anchor: "east")
  // 绘制基因树助手：x0 主起点，两物种 x1, x2
  let tree(x0, x1, x2, withSweep) = {
    // 祖先主干
    ln((x0, 120), (x0, 470), stroke: st(o, w))
    ln((x0, 120), (x2, 120), stroke: st(o, w))
    // 物种1 主干
    ln((x0, 470), (x1 - 120, 470), stroke: st(o, w))
    ln((x1 - 120, 470), (x1 - 120, 540), stroke: st(o, w))
    ln((x1 - 120, 540), (x1 - 150, 620), stroke: st(o, w)); ln((x1 - 120, 540), (x1 - 90, 620), stroke: st(o, w))
    ln((x1 - 150, 620), (x1 - 170, 660), stroke: st(o, w)); ln((x1 - 150, 620), (x1 - 130, 660), stroke: st(o, w))
    ln((x1 - 90, 620), (x1 - 110, 660), stroke: st(o, w)); ln((x1 - 90, 620), (x1 - 70, 660), stroke: st(o, w))
    ln((x1 - 150, 540), (x1 - 150, 620), stroke: st(o, 2.5pt))
    // 物种2 主干
    ln((x2, 120), (x2, 470), stroke: st(o, w))
    ln((x2, 470), (x2 - 100, 470), stroke: st(o, w))
    ln((x2 - 100, 470), (x2 - 100, 540), stroke: st(o, w))
    ln((x2 - 100, 540), (x2 - 130, 620), stroke: st(o, w)); ln((x2 - 100, 540), (x2 - 70, 620), stroke: st(o, w))
    ln((x2 - 130, 620), (x2 - 150, 660), stroke: st(o, w)); ln((x2 - 130, 620), (x2 - 110, 660), stroke: st(o, w))
    ln((x2 - 70, 620), (x2 - 90, 660), stroke: st(o, w)); ln((x2 - 70, 620), (x2 - 50, 660), stroke: st(o, w))
    // 底部物种标签
    txt(x1 - 120, 680, "物种 1", size: 9.3pt)
    txt(x2 - 100, 680, "物种 2", size: 9.3pt)
    // 固定变异点
    circle(x0, 180, 10, fill: bl, stroke: none)
    circle(x0, 355, 10, fill: bl, stroke: none); circle(x0, 375, 10, fill: bl, stroke: none)
    circle(x2, 195, 10, fill: bl, stroke: none)
    circle(x2, 330, 10, fill: rd, stroke: none)
    circle(x2, 390, 10, fill: bl, stroke: none)
    circle(x0, 445, 10, fill: rd, stroke: none)
    // 多态变异点
    circle(x1 - 120, 505, 10, fill: bl, stroke: none)
    circle(x1 - 130, 545, 10, fill: rd, stroke: none); circle(x1 - 170, 650, 10, fill: bl, stroke: none)
    circle(x2 - 100, 505, 10, fill: bl, stroke: none)
    circle(x2 - 100, 545, 10, fill: rd, stroke: none); circle(x2 - 70, 640, 10, fill: bl, stroke: none)
    if withSweep {
      // 选择清除星号
      let star(cx, cy, r, col) = {
        circle(cx, cy, r, fill: white, stroke: st(col, 3pt))
        for k in range(4) {
          let a = k * 45deg
          ln((cx - r * calc.cos(a), cy - r * calc.sin(a)), (cx + r * calc.cos(a), cy + r * calc.sin(a)), stroke: st(col, 2.5pt))
        }
      }
      star(x0, 160, 24, rd)
      star(x0, 260, 24, rd)
      star(x2, 160, 24, rd)
      star(x2, 300, 24, rd)
    }
  }
  tree(340, 470, 580, false)
  tree(1040, 1170, 1300, true)
  // 标注
  curve(((570, 200), (700, 170), (790, 180)), stroke: st(bl, 4pt), mark: (end: "stealth", scale: 1.0, fill: bl))
  txt(820, 160, "同义", size: 12.7pt, fill: bl, anchor: "west")
  curve(((700, 370), (760, 360), (810, 330)), stroke: st(rd, 4pt), mark: (end: "stealth", scale: 1.0, fill: rd))
  txt(830, 310, "非同义", size: 12.7pt, fill: rd, anchor: "west")
  curve(((1320, 150), (1380, 170), (1420, 190)), stroke: st(rd, 4pt), mark: (end: "stealth", scale: 1.0, fill: rd))
  txt(1430, 150, "非同义", size: 11.8pt, fill: rd, anchor: "west")
  txt(1430, 200, "清除", size: 11.8pt, fill: rd, anchor: "west")
})
