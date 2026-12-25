// 图 8.25 梁截面应变：矩形截面、受拉/受压区、应变协调关系与参考状态
#set page(width: 15.0cm, height: 8.4cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 8.4)

  // ---------- 截面 ----------
  let cx = 3.2
  let bw = 1.55
  let bh = 4.5
  let yb = 1.5
  let yt = yb + bh
  rect((cx - bw / 2, yb), (cx + bw / 2, yt), fill: luma(248), stroke: 0.7pt + ink)
  // 受压区（顶部阴影）
  rect((cx - bw / 2, yt - 1.55), (cx + bw / 2, yt), fill: rgb("#dfe6ee"), stroke: none)
  lbl(cx, yt + 0.35, [受拉区], size: 6.6pt)
  lbl(cx, yb - 0.42, [受压区], size: 6.6pt)
  // 箍筋
  rect((cx - bw / 2 + 0.12, yb + 0.12), (cx + bw / 2 - 0.12, yt - 0.12), fill: none, stroke: 0.45pt + ink)
  // 架立筋（顶部）
  dot(cx - bw / 2 + 0.3, yt - 0.32, r: 0.06, fill: ink)
  dot(cx + bw / 2 - 0.3, yt - 0.32, r: 0.06, fill: ink)
  // 受拉钢筋（底部）
  dot(cx - 0.4, yb + 0.32, r: 0.075, fill: ink)
  dot(cx + 0.4, yb + 0.32, r: 0.075, fill: ink)
  // 钢绞线（中部偏下）
  dot(cx, yb + 0.62, r: 0.09, fill: ink)
  // 引线标注
  let lead(x1, y1, x2, y2, lab, anchor: "west") = {
    line((x1, y1), (x2, y2), stroke: 0.45pt + ink)
    content((x2, y2), anchor: anchor, text(size: 6.6pt, lab))
  }
  lead(cx + 0.45, yt - 0.32, cx + 1.15, yt + 0.65, [架立筋])
  lead(cx + 0.2, yb + 0.62, cx + 1.15, yb + 1.1, [钢绞线])
  lead(cx + 0.5, yb + 0.32, cx + 1.15, yb + 0.05, [受拉钢筋])
  // 截面尺寸 b, h
  line((cx - bw / 2, yb - 0.9), (cx + bw / 2, yb - 0.9), stroke: 0.4pt + ink)
  lbl(cx, yb - 1.15, [$b$], size: 7.6pt, style: "italic")
  line((cx - bw / 2 - 0.35, yb), (cx - bw / 2 - 0.35, yt), stroke: 0.4pt + ink)
  content((cx - bw / 2 - 0.55, (yb + yt) / 2), anchor: "center", text(size: 7.6pt, style: "italic", [$h$]))

  // ---------- 应变分布（三角形） ----------
  let sx = 6.6
  let sy0 = yb + 0.35
  let syt = yt - 0.35
  // 中和轴（略高于受拉钢筋）
  let yna = sy0 + 0.55
  // 应变三角形：顶部压缩 ε_ct / ε_ctc，底部拉伸 ε_pb / ε_pe
  let x_top = sx + 2.1
  let x_bot = sx + 0.1
  let x_na = sx + 0.95
  // 受压侧三角形（浅蓝）与受拉侧（浅红）
  poly(((x_na, yna), (x_top, syt), (x_na, syt)), fill: rgb("#dbe8f5"), col: blue, th: 0.6pt, close: true)
  poly(((x_na, yna), (x_bot, sy0), (x_na, sy0)), fill: rgb("#f6dcd6"), col: red, th: 0.6pt, close: true)
  // 中和轴参考线
  line((sx - 0.2, yna), (sx + 2.6, yna), stroke: (paint: luma(130), thickness: 0.45pt, dash: "dashed"))
  lbl(sx - 0.25, yna, [$e$], size: 6.4pt, style: "italic")
  // 参考状态（虚线竖向）
  line((sx + 0.95, sy0 - 0.5), (sx + 0.95, syt + 0.6), stroke: (paint: gray, thickness: 0.5pt, dash: "dashed"))
  content((sx + 1.2, (yna + syt) / 2), anchor: "west", text(size: 6.4pt, trot([参考状态])))
  // 应变标注
  lbl(x_top + 0.25, syt, [$ε_("ctc")$], size: 7.0pt, style: "italic")
  lbl(x_top - 0.45, syt - 0.45, [$ε_("ct")$], size: 7.0pt, style: "italic")
  lbl(x_bot - 0.35, sy0, [$ε_("pb")$], size: 7.0pt, style: "italic")
  lbl(sx + 1.25, sy0 + 0.1, [$ε_("pe")$], size: 7.0pt, style: "italic")
  lbl(sx + 1.75, yb + 1.1, [$ε_("cb")$], size: 7.0pt, style: "italic")
  // 差值标注
  lbl(sx + 0.65, sy0 - 0.45, [$Δ ε_("pc")$], size: 7.0pt, style: "italic")
  lbl(sx + 1.65, sy0 - 0.85, [$Δ ε_("pc") = Δ ε_("pe") + ε_("pe")$], size: 6.6pt, style: "italic")
  lbl(sx + 1.1, sy0 - 1.25, [$ε_("pbd")$], size: 7.0pt, style: "italic")
  // 高度标注
  let vdim(x, y1, y2, t) = {
    line((x, y1), (x, y2), stroke: 0.4pt + ink)
    line((x - 0.06, y1), (x + 0.06, y1), stroke: 0.4pt + ink)
    line((x - 0.06, y2), (x + 0.06, y2), stroke: 0.4pt + ink)
    content((x + 0.18, (y1 + y2) / 2), anchor: "west", text(size: 6.4pt, style: "italic", t))
  }
  vdim(sx + 3.0, syt, sy0, [$h_0$])
  vdim(sx + 3.0, yna, syt, [$e$])
  vdim(sx + 3.4, sy0, yna, [$h_p$])
})
