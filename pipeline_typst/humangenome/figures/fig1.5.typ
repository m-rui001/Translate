// 图 1.5 —— 从 DNA 到蛋白质的编码：以 ATG 起始、TAG 终止的三联体读码
// 原图 3655×1596，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 3655
#let H = 1596
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let green = rgb("#2a9d2a")
  let red = rgb("#c0392b")
  let m = 7.5pt
  // 标题与说明
  txt(40, 60, "DNA SEQUENCE", size: m, anchor: "west", weight: "bold")
  curve(((180, 150), (260, 230), (360, 250), (520, 260)), stroke: st(ink, 1.6pt), mark: (end: "stealth", scale: 0.7, fill: ink))
  txt(520, 300, "5′–ACC", size: m, anchor: "west")
  // ATG 绿色框
  rect(1330, 215, 1640, 355, stroke: st(green, 2.2pt))
  txt(1345, 300, "ATG", size: m, anchor: "west")
  txt(1690, 300, "ACACAC···ATT", size: m, anchor: "west")
  // TAG 红色框
  rect(2860, 215, 3185, 355, stroke: st(red, 2.2pt))
  txt(2870, 300, "TAG", size: m, anchor: "west")
  txt(3215, 300, "AC–3′", size: m, anchor: "west")
  // 下划线（密码子分组）
  for (x0, x1) in ((1690, 1960), (2010, 2280), (2560, 2850)) {
    ln((x0, 370), (x1, 370), stroke: st(ink, 1.8pt))
  }
  // 注释箭头：ATG → Met (START)
  arr((1470, 365), (1470, 560), col: green, t: 2pt, scale: 0.7)
  txt(1450, 610, "Met", size: m, fill: green, anchor: "west")
  txt(1330, 720, "(START)", size: m, fill: green, anchor: "west")
  // ACA → Thr, CAC → His, ATT → Ile
  for (x, label) in ((1810, "Thr"), (2100, "His"), (2710, "Ile")) {
    arr((x, 365), (x, 560), col: ink, t: 2pt, scale: 0.7)
    txt(x, 610, label, size: m, anchor: "west")
  }
  // 波浪连接线
  txt(2190, 610, "~", size: m)
  txt(2490, 610, "······", size: m)
  txt(2370, 610, "~", size: m)
  // TAG → STOP
  arr((3025, 365), (3025, 560), col: red, t: 2pt, scale: 0.7)
  txt(3025, 625, "STOP", size: m, fill: red)
  // ENCODED PROTEIN 与弯箭头
  txt(350, 780, "ENCODED", size: m, anchor: "west")
  txt(390, 900, "蛋白质", size: m, anchor: "west")
  curve(((980, 760), (1040, 660), (1100, 590), (1300, 570)), stroke: st(ink, 1.6pt), mark: (end: "stealth", scale: 0.7, fill: ink))
})
