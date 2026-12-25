// =====================================================================
// 图 13.27 —— 超临界流经过粗糙—光滑—粗糙河床的水面线（y_N 低于 y_C）
// 原图：figures/fig13.27.png（811×1060，仅底部图 13.27，裁去 y<765）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 811
#let Y0 = 765
#let H = 295
#let k = kit(W, H, wcm: 13.5)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 13.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")
#let Q(x, y) = P(x, y - Y0)

#let wlevel(cx, cy) = {
  draw.line(Q(cx - 12, cy - 14), Q(cx, cy + 4), stroke: st(wblue, 1.3pt))
  draw.line(Q(cx + 12, cy - 14), Q(cx, cy + 4), stroke: st(wblue, 1.3pt))
  draw.line(Q(cx - 16, cy - 16), Q(cx + 16, cy - 16), stroke: st(wblue, 1.3pt))
  draw.line(Q(cx - 10, cy + 10), Q(cx + 10, cy + 10), stroke: st(wblue, 1.3pt))
  draw.line(Q(cx - 6, cy + 16), Q(cx + 6, cy + 16), stroke: st(wblue, 1.2pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 分界虚线
  draw.line(Q(265, 785), Q(265, 950), stroke: st(ink, 1.5pt, dash: (8pt, 5pt)))
  draw.line(Q(580, 800), Q(580, 960), stroke: st(ink, 1.5pt, dash: (8pt, 5pt)))

  // 临界水深 y_C 虚线（在上）与正常水深 y_N（在下）
  draw.line(Q(20, 798), Q(800, 875), stroke: st(ink, 1.5pt, dash: (8pt, 5pt)))
  txt(30, 795 - Y0, [$y_C$], size: 15pt)
  txt(30, 845 - Y0, [$y_N$], size: 15pt)

  // 分段水面线（蓝，低于 y_C）
  draw.line(Q(20, 832), Q(115, 834), stroke: st(wblue, 2.0pt))
  draw.line(Q(365, 890), Q(460, 895), stroke: st(wblue, 2.0pt))
  draw.line(Q(700, 910), Q(795, 912), stroke: st(wblue, 2.0pt))
  wlevel(105, 832)
  wlevel(395, 892)
  wlevel(742, 910)

  // 河床与填充
  draw.line(Q(65, 912), Q(795, 970), stroke: st(ink, 1.8pt))
  for x in range(75, 790, step: 22) {
    let yb = 912 + (x - 65) * 58 / 730
    draw.line(Q(x, yb), Q(x + 9, yb + 25), stroke: st(ink, 1.2pt))
    draw.line(Q(x + 11, yb + 2), Q(x + 31, yb - 4), stroke: st(ink, 1.2pt))
  }
  txt(140, 985 - Y0, [粗糙], size: 13pt)
  txt(400, 995 - Y0, [光滑], size: 13pt)
  txt(680, 1010 - Y0, [粗糙], size: 13pt)
})
