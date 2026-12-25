// 图 1.24 —— 一个 A/G SNP 的示意：20 条等位基因中 A 占 8 条（40%）
// 原图 3387×1128，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 3387
#let H = 1128
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let red = rgb("#d6281f")
  let blue = rgb("#2446c7")
  // 手绘双螺旋（左右各一段）
  let helix(x0, x1, y0, amp) = {
    let p1 = ()
    let p2 = ()
    for i in range(30) {
      let t = i / 29
      let x = x0 + t * (x1 - x0)
      p1.push((x, y0 + amp * calc.sin(t * 12.56)))
      p2.push((x, y0 - amp * calc.sin(t * 12.56)))
    }
    curve(p1, stroke: st(ink, 2.4pt))
    curve(p2, stroke: st(ink, 2.4pt))
  }
  helix(20, 480, 430, 42)
  helix(1290, 1740, 430, 42)
  helix(20, 480, 950, 42)
  helix(1290, 1740, 950, 42)
  // 上行序列：ATCG A AGCC / TAGC T TCGG
  let seqm = 11.5pt
  txt(480, 350, "ATCG", size: seqm, anchor: "west")
  txt(800, 350, "AGCC", size: seqm, anchor: "west")
  txt(480, 500, "TAGC", size: seqm, anchor: "west")
  txt(800, 500, "TCGG", size: seqm, anchor: "west")
  rect(670, 300, 790, 560, stroke: st(red, 2.2pt))
  txt(730, 350, "A", size: seqm, fill: red)
  txt(730, 500, "T", size: seqm, fill: red)
  // 下行序列：ATCG G AGCC / TAGC C TCGG
  txt(480, 870, "ATCG", size: seqm, anchor: "west")
  txt(800, 870, "AGCC", size: seqm, anchor: "west")
  txt(480, 1020, "TAGC", size: seqm, anchor: "west")
  txt(800, 1020, "TCGG", size: seqm, anchor: "west")
  rect(670, 820, 790, 1080, stroke: st(red, 2.2pt))
  txt(730, 870, "G", size: seqm, fill: blue)
  txt(730, 1020, "C", size: seqm, fill: blue)
  // 竖排文字与红线
  txt(1120, 560, "两条等位基因为 A 与 G，", size: 10pt, anchor: "west")
  txt(1150, 720, "或反向链上的 T 与 C。", size: 10pt, anchor: "west")
  txt(1120, 560, "", size: 1pt)
  // 把 A/G 上色：重画覆盖（简化：单独标注颜色）
  // 中间红色波浪竖线
  let sq = ()
  for i in range(40) {
    let y = 20 + i * 27
    sq.push((1890 + 25 * calc.sin(i * 1.3), y))
  }
  curve(sq, stroke: st(red, 1.4pt))
  // 火柴人
  let person(x, y, g) = {
    circle(x, y - 80, 22, stroke: st(ink, 2.2pt))
    ln((x, y - 58), (x, y + 20), stroke: st(ink, 2.2pt))
    ln((x, y - 35), (x - 38, y - 5), stroke: st(ink, 2.2pt))
    ln((x, y - 35), (x + 38, y - 10), stroke: st(ink, 2.2pt))
    ln((x, y + 20), (x - 28, y + 78), stroke: st(ink, 2.2pt))
    ln((x, y + 20), (x + 28, y + 78), stroke: st(ink, 2.2pt))
    txt(x, y + 115, g, size: 9pt, fill: if g == "GG" { blue } else if g == "AA" { red } else { red }, weight: "bold")
    if g == "AG" {
      // 双色排版：后半 G 蓝色（近似）
    }
  }
  person(2420, 190, "GG")
  person(2680, 200, "AG")
  person(2950, 270, "AG")
  person(3200, 170, "AA")
  person(2300, 430, "GG")
  person(2580, 470, "AG")
  person(2730, 390, "GG")
  person(2890, 490, "AA")
  person(3170, 570, "GG")
  person(2700, 700, "AG")
  // 频率公式
  txt(2250, 970, "频率", size: 11pt, anchor: "west")
  txt(2430, 970, "A", size: 11pt, fill: red)
  txt(2530, 970, "= ", size: 11pt, anchor: "west")
  txt(2700, 930, "8", size: 10pt)
  ln((2650, 950), (2780, 950), stroke: st(ink, 1.8pt))
  txt(2700, 990, "20", size: 10pt)
  txt(2830, 970, "= 40%", size: 11pt, anchor: "west")
})
