// =====================================================================
// 图 13.23 —— 粗糙—光滑—粗糙三段河床上的均匀流水深（分段水平水面）
// 原图：figures/fig13.23.png（1055×524）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1055
#let H = 524
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")

// 粗糙河床与斜线填充
#let riverbed() = {
  draw.line(P(60, 215), P(800, 270), stroke: st(ink, 1.8pt))
  for x in range(70, 795, step: 20) {
    let yb = 215 + (x - 60) * 55 / 740
    draw.line(P(x, yb), P(x + 8, yb + 26), stroke: st(ink, 1.2pt))
    draw.line(P(x + 10, yb + 2), P(x + 30, yb - 4), stroke: st(ink, 1.2pt))
  }
}

// 水位符号
#let wlevel(cx, cy) = {
  draw.line(P(cx - 12, cy - 16), P(cx, cy + 4), stroke: st(wblue, 1.3pt))
  draw.line(P(cx + 12, cy - 16), P(cx, cy + 4), stroke: st(wblue, 1.3pt))
  draw.line(P(cx - 16, cy - 18), P(cx + 16, cy - 18), stroke: st(wblue, 1.3pt))
  draw.line(P(cx - 10, cy + 10), P(cx + 10, cy + 10), stroke: st(wblue, 1.3pt))
  draw.line(P(cx - 6, cy + 16), P(cx + 6, cy + 16), stroke: st(wblue, 1.2pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 三段分界虚线
  draw.line(P(255, 70), P(255, 230), stroke: st(ink, 1.5pt, dash: (8pt, 6pt)))
  draw.line(P(600, 78), P(600, 245), stroke: st(ink, 1.5pt, dash: (8pt, 6pt)))

  // 正常水深 y_N 与临界水深 y_C 虚线
  draw.line(P(5, 50), P(140, 50), stroke: st(wblue, 1.8pt))
  draw.line(P(360, 105), P(460, 108), stroke: st(wblue, 1.8pt))
  draw.line(P(700, 118), P(800, 122), stroke: st(wblue, 1.8pt))
  draw.line(P(25, 32), P(800, 130), stroke: st(ink, 1.4pt, dash: (8pt, 5pt)))
  wlevel(102, 50)
  wlevel(395, 104)
  wlevel(742, 116)

  // 河床
  riverbed()
  txt(160, 282, [粗糙], size: 15pt)
  txt(440, 292, [光滑], size: 15pt)
  txt(740, 322, [粗糙], size: 15pt)

  // 标注
  txt(35, 42, [$y_N$], size: 14pt)
  txt(32, 100, [$y_C$], size: 14pt)
})
