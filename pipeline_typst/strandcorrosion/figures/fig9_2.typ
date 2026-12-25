// 图 9.2 应力—应变分布：矩形截面、受压区、中和轴、钢绞线与受拉/受压钢筋应变协调
#set page(width: 11.0cm, height: 7.4cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(11.0, 7.4)

  // ---------- 截面 ----------
  let cx = 2.4
  let bw = 1.35
  let bh = 4.3
  let yb = 1.55
  let yt = yb + bh
  rect((cx - bw / 2, yb), (cx + bw / 2, yt), fill: luma(248), stroke: 0.7pt + ink)
  // 受压区阴影
  rect((cx - bw / 2, yt - 1.3), (cx + bw / 2, yt), fill: rgb("#dfe7f0"), stroke: none)
  rect((cx - bw / 2, yb), (cx + bw / 2, yt), stroke: 0.7pt + ink, fill: none)
  // 中和轴
  let yna = yt - 1.3
  line((cx - bw / 2 - 0.35, yna), (cx + bw / 2 + 0.35, yna), stroke: (paint: ink, thickness: 0.55pt, dash: "dashed"))
  lbl(cx - bw / 2 - 0.45, yna, [$x$], size: 7.4pt, style: "italic")
  // 钢筋/钢绞线
  dot(cx - 0.32, yt - 0.28, r: 0.055, fill: ink)
  dot(cx + 0.32, yt - 0.28, r: 0.055, fill: ink)
  dot(cx, yb + 0.75, r: 0.085, fill: ink)
  dot(cx - 0.3, yb + 0.33, r: 0.07, fill: ink)
  dot(cx + 0.3, yb + 0.33, r: 0.07, fill: ink)
  lbl(cx + 0.55, yt - 0.25, [$A'_s$], size: 6.6pt, style: "italic")
  lbl(cx + 0.45, yb + 0.78, [$A_p$], size: 6.6pt, style: "italic")
  lbl(cx + 0.5, yb + 0.3, [$A_s$], size: 6.6pt, style: "italic")
  lbl(cx, yt + 0.35, [受压区], size: 6.8pt)
  lbl(cx, yb - 0.38, [受拉区], size: 6.8pt)

  // ---------- 应变分布 ----------
  let sx = 4.6
  let syt = yt - 0.1
  let syb = yb + 0.1
  let x_na = sx + 0.9
  let x_t = sx + 2.0
  let x_b = sx + 0.05
  // 受压侧
  poly(((x_na, yna), (x_t, syt), (x_na, syt)), fill: rgb("#dbe8f5"), col: blue, th: 0.6pt, close: true)
  // 受拉侧
  poly(((x_na, yna), (x_b, syb), (x_na, syb)), fill: rgb("#f6dcd6"), col: red, th: 0.6pt, close: true)
  line((sx - 0.1, yna), (sx + 2.3, yna), stroke: (paint: luma(140), thickness: 0.45pt, dash: "dashed"))
  lbl(x_t + 0.15, syt, [$ε_("ct")$], size: 7.0pt, style: "italic")
  lbl(sx + 0.55, syt - 0.5, [$ε_("ctc")$], size: 7.0pt, style: "italic")
  lbl(sx + 0.1, syb, [$ε_("cb")$], size: 7.0pt, style: "italic")
  lbl(sx + 1.2, syb + 0.15, [$ε_("cp")$], size: 7.0pt, style: "italic")
  lbl(sx + 1.85, syb + 0.55, [$ε_("pe")$], size: 7.0pt, style: "italic")
  lbl(sx + 1.3, syb - 0.4, [$ε_("pd")$], size: 7.0pt, style: "italic")

  // ---------- 内力与应力块 ----------
  let tx = 8.0
  // 受压应力块
  poly(((tx, yt), (tx + 0.55, yt), (tx + 0.55, yna + 0.12), (tx, yna)), fill: rgb("#e2ecf7"), col: blue, th: 0.6pt, close: true)
  lbl(tx + 0.28, (yt + yna) / 2, [$f'_c$], size: 6.8pt, style: "italic")
  arrow((tx + 0.86, yt - 0.35), (tx + 0.6, yt - 0.35), th: 0.6pt, col: blue)
  lbl(tx + 0.96, yt - 0.35, [$F'_s$], size: 6.6pt, style: "italic", anchor: "west")
  // 钢绞线力
  arrow((tx + 0.1, yb + 0.78), (tx + 1.0, yb + 0.78), th: 0.7pt, col: red)
  lbl(tx + 1.05, yb + 0.78, [$F_p$], size: 6.6pt, style: "italic", fill: red)
  // 受拉钢筋力
  arrow((tx + 0.1, yb + 0.32), (tx + 0.85, yb + 0.32), th: 0.7pt, col: red)
  lbl(tx + 0.9, yb + 0.32, [$F_s$], size: 6.6pt, style: "italic", fill: red)
  // 高度标注
  let vdim(x, y1, y2, t) = {
    line((x, y1), (x, y2), stroke: 0.4pt + ink)
    line((x - 0.05, y1), (x + 0.05, y1), stroke: 0.4pt + ink)
    line((x - 0.05, y2), (x + 0.05, y2), stroke: 0.4pt + ink)
    content((x + 0.15, (y1 + y2) / 2), anchor: "west", text(size: 6.4pt, style: "italic", t))
  }
  vdim(tx + 1.65, yb, yt, [$h$])
  vdim(tx + 1.65, yt, yna, [$x$])
  vdim(tx + 1.65, yb, yna, [$h_0$])
})
