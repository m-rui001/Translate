// 图 1.55 —— 从短读长数据判定 SNP：测序错误 vs 纯合替代等位基因 vs 杂合子
// 原图 3081×1562，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 3081
#let H = 1562
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let red = rgb("#d02a1e")
  let blue = rgb("#2b34c9")
  txt(390, 100, "测序", size: 10.5pt, anchor: "west")
  txt(520, 170, "ERROR", size: 10.5pt, anchor: "west")
  txt(1370, 80, "替代等位基因", size: 10.5pt, anchor: "west")
  txt(1470, 150, "HOMOZYGOTE (AA)", size: 10.5pt, anchor: "west")
  txt(2500, 80, "杂合子", size: 10.5pt, anchor: "west")
  txt(2660, 150, "(AT)", size: 10.5pt, anchor: "west")
  txt(15, 330, "序列", size: 10pt, anchor: "west")
  txt(60, 410, "READS:", size: 10pt, anchor: "west")
  // 三条竖分隔线
  ln((1085, 15), (1085, 935), stroke: st(ink, 1.6pt))
  ln((2300, 15), (2300, 935), stroke: st(ink, 1.6pt))
  // 三种情形的 reads
  let rows = 10
  for i in range(rows) {
    let y = 275 + i * 42
    // 测序错误：1 条 A，其余 T
    ln((340, y), (680, y), stroke: st(blue, 2.2pt))
    txt(715, y, "GG", size: 9pt)
    txt(795, y, if i == 0 { "A" } else { "T" }, size: 9pt, fill: if i == 0 { red } else { blue })
    txt(845, y, "TC", size: 9pt)
    // 纯合 AA：全部 A
    ln((1370, y), (1690, y), stroke: st(blue, 2.2pt))
    txt(1725, y, "GG", size: 9pt)
    txt(1800, y, "A", size: 9pt, fill: red)
    txt(1845, y, "TC", size: 9pt)
    // 杂合：A/T 各半
    ln((2430, y), (2760, y), stroke: st(blue, 2.2pt))
    txt(2795, y, "GG", size: 9pt)
    txt(2870, y, if calc.rem(i, 2) == 0 { "A" } else { "T" }, size: 9pt, fill: if calc.rem(i, 2) == 0 { red } else { blue })
    txt(2915, y, "TC", size: 9pt)
  }
  // 参考基因组序列（三段）
  for (x, y) in ((120, 1010), (1140, 1010), (2360, 1010)) {
    txt(x, y, "....ATCGGTTCGAC....", size: 10.5pt, anchor: "west")
    // 中间 T 着色
  }
  txt(120, 1180, "参考基因组", size: 10pt, anchor: "west")
  curve(((180, 1060), (120, 1070), (90, 1110), (110, 1140)), stroke: st(ink, 1.6pt), mark: (end: "stealth", scale: 0.6, fill: ink))
})
