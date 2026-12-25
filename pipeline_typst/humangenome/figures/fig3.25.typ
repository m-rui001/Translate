// 图 3.25 —— 混合种群随时间推移的染色体嵌段：Gen 0 → 1 → 2 → t
// 原图 1568×647 手绘
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1568
#let H = 647
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let blue = rgb("#6a5ae0")
  let red = rgb("#f2806e")
  let hd = ("Segoe Print", "Comic Sans MS")
  // 左上两个圆
  circle(60, 110, 55, fill: blue, stroke: none)
  circle(175, 50, 32, fill: red, stroke: none)
  curve(((175, 82), (160, 130), (190, 165)), stroke: st(o, 5pt), mark: (end: "stealth", scale: 0.8, fill: o))
  curve(((115, 130), (160, 160), (195, 170)), stroke: st(o, 5pt), mark: (end: "stealth", scale: 0.8, fill: o))
  txt(250, 55, "群体", size: 11.2pt, font: hd)
  txt(330, 95, "MIXING", size: 11.2pt, font: hd)
  // 列标题
  for (x, lab) in ((260, "GEN 0"), (620, "1"), (990, "2"), (1360, "t")) {
    txt(x, 210, lab, size: 12.7pt, font: hd)
  }
  // 左侧括号
  ln((150, 270), (150, 430), stroke: st(blue, 5pt)); ln((150, 270), (170, 270), stroke: st(blue, 5pt)); ln((150, 430), (170, 430), stroke: st(blue, 5pt))
  txt(100, 370, "W", size: 12.7pt, font: hd, fill: blue)
  ln((150, 450), (150, 600), stroke: st(red, 5pt)); ln((150, 450), (170, 450), stroke: st(red, 5pt)); ln((150, 600), (170, 600), stroke: st(red, 5pt))
  txt(90, 540, "1−W", size: 12.7pt, font: hd, fill: red)
  // 每个世代 10 条染色体，按段着色
  let chroms(x0, gen) = {
    for j in range(10) {
      let y = 270 + j * 36
      let basec = if j < 6 { blue } else { red }
      // 分段：使用确定性切分
      let nseg = if gen == 0 { 1 } else if gen == 1 { 2 } else if gen == 2 { 5 } else { 22 }
      let maxw = 410
      if gen == 0 {
        ln((x0, y), (x0 + maxw, y), stroke: st(basec, 6pt))
      } else {
        for s in range(nseg) {
          let u1 = calc.rem(s * 73 + j * 41 + gen * 17, 101) / 101.0
          let u2 = calc.rem((s + 1) * 73 + j * 41 + gen * 17, 101) / 101.0
          let a = calc.min(u1, u2) * maxw
          let b = calc.max(u1, u2) * maxw
          if s == 0 { a = 0 }
          if s == nseg - 1 { b = maxw }
          let c = if s < 3 and gen >= 2 { if s == 2 { blue } else { basec } } else { basec }
          ln((x0 + a, y), (x0 + b, y), stroke: st(c, 6pt))
        }
      }
    }
  }
  chroms(220, 0)
  chroms(590, 1)
  chroms(960, 2)
  chroms(1340, 4)
  // 世代间箭头
  for (xa, xb) in ((460, 500), (830, 870), (1210, 1240)) {
    arr((xa, 430), (xb, 430), col: o, t: 6pt, scale: 0.8)
  }
  arr((1250, 430), (1285, 430), col: o, t: 6pt, scale: 0.8)
})
