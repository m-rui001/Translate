// 图 2.6 —— 跨多代的 Wright-Fisher 抽样（p0→p1→p2→p3）
// 原图 833×409（含上下正文的截图）；正文已译为中文并分行避免裁切。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 833
#let H = 409
#let wcm = 10.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.7pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let blue = rgb("#2b34c9")
  let red = rgb("#d02a1e")
  txt(2, 18, "如下所示：", size: 9.2pt, anchor: "west")
  txt(50, 70, "频率", size: 6.5pt, anchor: "west", font: ("Segoe Print", "Arial"))
  txt(95, 98, "= p₀", size: 6.5pt, anchor: "west")
  // 四个烧瓶
  let flasks = ((160, 230, "p₀"), (400, 340, "p₁"), (640, 520, "p₂"), (860, 640, "p₃"))
  let counts = (("A","A","G","A","G","A","G","A","G","A","G","G","A"), ("G","A","G","A","G","A","G","A","G","A","G","A","G"), ("G","G","A","G","A","G","A","G","A","G","G","A","G"), ("G","G","G","G","G","G","A","G","A","G","G","G","G"))
  for (i, (xc, cw, lab)) in flasks.enumerate() {
    curve(((xc - 12, 120), (xc - 12, 170), (xc - cw / 2, 200), (xc - cw / 2, 250), (xc - cw / 3, 290), (xc, 300), (xc + cw / 3, 290), (xc + cw / 2, 250), (xc + cw / 2, 200), (xc + 12, 170), (xc + 12, 120)), stroke: st(rgb("#555555"), 1.2pt))
    txt(xc, 100, lab, size: 6.1pt)
    let L = counts.at(i)
    for (j, ch) in L.enumerate() {
      let x = xc + 70 * calc.cos(j * 2.4 + i)
      let y = 220 + 55 * calc.sin(j * 1.9 + i)
      txt(x, y, ch, size: 6pt, fill: if ch == "G" { blue } else { red })
    }
    if i < 3 {
      curve(((xc + cw / 2, 230), (xc + cw / 2 + 30, 200), (xc + 150, 200), (xc + 175, 225)), stroke: st(rgb("#555555"), 1.2pt), mark: (end: "stealth", scale: 0.45, fill: rgb("#555555")))
    }
  }
  let body = "遗传漂变在较大群体中同样发生，但由于二项随机波动更小，\n其速率更慢。下面展示该过程在不同大小群体中的模拟。"
  txt(3, 332, body, size: 8.2pt, anchor: "north-west")
})
