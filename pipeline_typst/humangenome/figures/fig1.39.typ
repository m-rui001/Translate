// 图 1.39 —— 表达反映拷贝数：等位基因系列 0–4 份拷贝与 mRNA 产量
// 原图 3164×961，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 3164
#let H = 961
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let blue = rgb("#2b34c9")
  let red = rgb("#d02a1e")
  // DNA 与 mRNA 图例
  txt(60, 165, "DNA", size: 11pt, fill: blue, anchor: "west")
  ln((100, 180), (135, 250), stroke: st(blue, 2pt))
  txt(505, 50, "mRNA", size: 11pt, fill: red)
  ln((480, 95), (440, 160), stroke: st(red, 1.6pt))
  txt(440, 180, "~", size: 12pt, fill: red)
  let squig(x, y) = {
    let p = ()
    for i in range(10) { p.push((x + i * 9, y + 8 * calc.sin(i * 1.6))) }
    curve(p, stroke: st(red, 2.2pt))
  }
  let txn(x, y) = {
    arr((x, y), (x + 190, y), col: blue, t: 3pt, scale: 0.7)
    ln((x, y), (x, y + 46), stroke: st(blue, 3pt))
  }
  // 5 种情况
  let cols = (0, 640, 1280, 1920, 2560)
  let labels = (("缺失", "纯合子"), ("缺失", "杂合子"), ("WILDTYPE", ""), ("重复", "杂合子"), ("重复", "纯合子"))
  // 每条染色体上的基因数量
  let copies = (0, 1, 1, 2, 2)
  for i in range(5) {
    let x = cols.at(i)
    let n = copies.at(i)
    // 两条同源染色体
    for row in range(2) {
      let y = 330 + row * 120
      if row == 0 and i == 0 {
        // 第一个：缺失纯合：上、下都缺失（虚线）
        ln((x, y), (x + 520, y), stroke: st(blue, 3pt))
        ln((x + 210, y), (x + 350, y), stroke: st(blue, 3pt, dash: "dotted"))
      } else if (row == 0 and i == 1) or (row == 1 and i == 1) {
        // 杂合缺失：一条完整，一条缺失
        if row == 0 {
          ln((x, y), (x + 520, y), stroke: st(blue, 3pt))
          ln((x + 210, y), (x + 350, y), stroke: st(blue, 3pt, dash: "dotted"))
        } else {
          ln((x, y), (x + 520, y), stroke: st(blue, 3pt))
          txn(x + 200, y)
        }
      } else if i == 2 {
        ln((x, y), (x + 520, y), stroke: st(blue, 3pt))
        txn(x + 200, y)
      } else if i == 3 {
        // 杂合重复：一条两拷贝，一条一拷贝
        ln((x, y), (x + 520, y), stroke: st(blue, 3pt))
        txn(x + 150, y)
        if row == 1 { txn(x + 380, y) }
      } else {
        ln((x, y), (x + 520, y), stroke: st(blue, 3pt))
        txn(x + 100, y)
        txn(x + 380, y)
      }
    }
    // mRNA 数量
    let nm = (0, 2, 3, 6, 8)
    let prefix = (0, 210, 210, 330, 350)
    for j in range(nm.at(i)) {
      let yy = 140 + (calc.rem(j, 3)) * 26 + (if j >= 3 { 20 } else { 0 })
      let xx = x + prefix.at(i) + (if j >= 3 { 110 } else { 0 }) + (calc.rem(j, 2)) * 60
      squig(xx, yy)
    }
    // 底部标签
    txt(x + 20, 760, labels.at(i).at(0), size: 12pt, anchor: "west")
    if labels.at(i).at(1) != "" {
      txt(x + 60, 840, labels.at(i).at(1), size: 12pt, anchor: "west")
    }
  }
})
