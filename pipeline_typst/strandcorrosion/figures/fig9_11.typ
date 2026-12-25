// 图 9.11 应变与应力分布：截面、应变三角形与截面应力/内力块
#set page(width: 15.0cm, height: 7.4cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.6pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 7.4)

  // ---------- 截面 ----------
  let cx = 1.9
  let bw = 1.3
  let bh = 4.1
  let yb = 1.55
  let yt = yb + bh
  let yna = yt - 1.35
  let yta = yt - 0.42
  rect((cx - bw / 2, yb), (cx + bw / 2, yt), fill: luma(248), stroke: 0.7pt + ink)
  rect((cx - bw / 2, yna), (cx + bw / 2, yt), fill: rgb("#dfe7f0"), stroke: none)
  rect((cx - bw / 2, yb), (cx + bw / 2, yt), stroke: 0.7pt + ink, fill: none)
  line((cx - bw / 2 - 0.3, yna), (cx + bw / 2 + 0.3, yna), stroke: (paint: ink, thickness: 0.5pt, dash: "dashed"))
  lbl(cx - bw / 2 - 0.42, yna, [$x$], size: 7.0pt, style: "italic")
  dot(cx - 0.3, yt - 0.28, r: 0.055, fill: ink)
  dot(cx + 0.3, yt - 0.28, r: 0.055, fill: ink)
  dot(cx, yb + 0.8, r: 0.08, fill: ink)
  dot(cx - 0.3, yb + 0.32, r: 0.07, fill: ink)
  dot(cx + 0.3, yb + 0.32, r: 0.07, fill: ink)
  lbl(cx, yt + 0.3, [受压区], size: 6.0pt)
  lbl(cx, yb - 0.32, [受拉区], size: 6.0pt)
  let lead(x1, y1, x2, y2, lab) = {
    line((x1, y1), (x2, y2), stroke: 0.4pt + ink)
    content((x2, y2), anchor: "west", text(size: 5.8pt, lab))
  }
  lead(cx + 0.32, yt - 0.28, cx + 1.0, yt + 0.55, [$A'_s$])
  lead(cx + 0.1, yb + 0.8, cx + 1.0, yb + 0.95, [$A_p$])
  lead(cx + 0.35, yb + 0.32, cx + 1.0, yb + 0.1, [$A_s$])

  // ---------- 应变分布 ----------
  let sx = 4.3
  let syt = yt - 0.1
  let syb = yb + 0.1
  let x_na = sx + 0.95
  let x_t = sx + 2.1
  let x_b = sx + 0.05
  poly(((x_na, yna), (x_t, syt), (x_na, syt)), fill: rgb("#dbe8f5"), col: blue, th: 0.6pt, close: true)
  poly(((x_na, yna), (x_b, syb), (x_na, syb)), fill: rgb("#f6dcd6"), col: red, th: 0.6pt, close: true)
  line((sx, yna), (sx + 2.4, yna), stroke: (paint: luma(140), thickness: 0.4pt, dash: "dashed"))
  lbl(x_t + 0.15, syt, [$ε_("ct")$], size: 6.8pt, style: "italic")
  lbl(sx + 0.55, syt - 0.45, [$ε_("ctc")$], size: 6.8pt, style: "italic")
  lbl(sx + 0.1, syb, [$ε_("cb")$], size: 6.8pt, style: "italic")
  lbl(sx + 1.25, syb + 0.2, [$ε_("pe")$], size: 6.8pt, style: "italic")
  lbl(sx + 1.7, syb - 0.45, [$ε_("pd")$], size: 6.8pt, style: "italic")
  lbl(sx + 0.15, syb - 0.55, [$Δ ε_("pc")$], size: 6.8pt, style: "italic")
  content((sx + 1.0, syb - 0.95), anchor: "center", text(size: 6.4pt, style: "italic", [$Δ ε_("pc") = Δ ε_("pe") + ε_("pe")$]))
  lbl(sx + 0.2, syb - 1.38, [$Δ ε_("ped")$], size: 6.8pt, style: "italic")

  // ---------- 应力/内力 ----------
  let tx = 9.6
  // 受压应力块（顶部）
  poly(((tx, yt), (tx + 0.55, yt), (tx + 0.55, yna + 0.1), (tx, yna)), fill: rgb("#e2ecf7"), col: blue, th: 0.55pt, close: true)
  arrow((tx + 0.55, yt - 0.55), (tx + 0.15, yt - 0.55), th: 0.7pt, col: blue)
  lbl(tx + 0.7, yt - 0.4, [$F'_c$], size: 6.6pt, style: "italic")
  lbl(tx + 0.45, yt - 0.95, [$f'_c$], size: 6.4pt, style: "italic")
  // 钢绞线应力块 / 力
  rect((tx + 0.1, yb + 0.6), (tx + 0.7, yb + 0.95), fill: rgb("#f6dcd6"), stroke: 0.5pt + red)
  lbl(tx + 0.95, yb + 0.78, [$F_p$], size: 6.6pt, style: "italic", fill: red)
  // 受拉钢筋力
  arrow((tx + 0.1, yb + 0.3), (tx + 0.8, yb + 0.3), th: 0.7pt, col: red)
  lbl(tx + 0.9, yb + 0.3, [$F_s$], size: 6.6pt, style: "italic", fill: red)
  // 弯矩 M
  let mx = tx + 1.9
  let my = yna
  arc((mx, my), start: 30deg, delta: 300deg, radius: 0.28, stroke: 0.8pt + ink)
  arrow((mx + 0.28 * calc.cos(30deg), my + 0.28 * calc.sin(30deg)), (mx + 0.28 * calc.cos(20deg), my + 0.28 * calc.sin(20deg)), th: 0.7pt)
  lbl(mx + 0.1, my + 0.45, [$M$], size: 7.0pt, style: "italic")
  // 高度标注
  let vdim(x, y1, y2, t) = {
    line((x, y1), (x, y2), stroke: 0.4pt + ink)
    line((x - 0.05, y1), (x + 0.05, y1), stroke: 0.4pt + ink)
    line((x - 0.05, y2), (x + 0.05, y2), stroke: 0.4pt + ink)
    content((x + 0.15, (y1 + y2) / 2), anchor: "west", text(size: 6.2pt, style: "italic", t))
  }
  vdim(tx + 1.5, yb, yt, [$h$])
  vdim(tx + 1.5, yt, yna, [$c$])
  vdim(tx + 1.5, yb, yna, [$h_0$])
  vdim(tx + 1.5, yta, yt, [$h_f$])
})
