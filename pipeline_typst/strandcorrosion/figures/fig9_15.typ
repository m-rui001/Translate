// 图 9.15 梁构造详图（单位：mm）：梁立面 1800、截面 A-A 与编号 1~5 钢筋
#set page(width: 15.8cm, height: 4.2cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 5.8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15.8, 4.2)

  // ---------- 梁立面 ----------
  let X = 1.7
  let W = 10.6
  let Y = 1.7
  let H = 1.05
  rect((X, Y), (X + W, Y + H), fill: luma(248), stroke: 0.7pt + ink)
  // 顶部 2φ12 deformed bars
  line((X + 0.08, Y + H - 0.15), (X + W - 0.08, Y + H - 0.15), stroke: 0.85pt + ink)
  // 箍筋 φ8@90
  for i in range(20) {
    let xx = X + 0.2 + i * (W - 0.4) / 19
    line((xx, Y + 0.08), (xx, Y + H - 0.08), stroke: 0.4pt + ink)
  }
  // 波纹管 φ32 与钢绞线 φ15.2 1×7
  line((X - 0.3, Y + H * 0.42), (X + W + 0.3, Y + H * 0.42), stroke: 2.2pt + luma(185))
  line((X - 0.2, Y + H * 0.42), (X + W + 0.2, Y + H * 0.42), stroke: 0.75pt + ink)
  for i in range(38) { line((X - 0.1 + i * 0.28, Y + H * 0.42 - 0.05), (X + i * 0.28, Y + H * 0.42 + 0.05), stroke: 0.32pt + ink) }
  // 底部 2φ8 plain bars
  line((X + 0.08, Y + 0.13), (X + W - 0.08, Y + 0.13), stroke: 0.6pt + ink, dash: "dashed")
  // 端部锚具
  for xx in (X - 0.38, X + W + 0.2) {
    rect((xx, Y + H * 0.42 - 0.13), (xx + 0.18, Y + H * 0.42 + 0.13), fill: luma(190), stroke: 0.45pt + ink)
  }
  // 剖面 A-A
  line((X + 2.0, Y - 0.15), (X + 2.0, Y + H + 0.3), stroke: (paint: ink, thickness: 0.5pt, dash: "dash-dotted"))
  lbl(X + 1.7, Y + H + 0.42, [A], size: 5.4pt)
  line((X + 5.2, Y - 0.15), (X + 5.2, Y + H + 0.3), stroke: (paint: ink, thickness: 0.5pt, dash: "dash-dotted"))
  lbl(X + 5.35, Y + H + 0.42, [A], size: 5.4pt)
  // 编号引线
  let callout(x1, y1, x2, y2, n, lab) = {
    line((x1, y1), (x2, y2), stroke: 0.4pt + ink)
    circle((x2, y2), radius: 0.12, fill: white, stroke: 0.45pt + ink)
    lbl(x2, y2, [#n], size: 5.2pt)
    content((x2 + 0.18, y2), anchor: "west", text(size: 5.6pt, lab))
  }
  callout(X + 1.0, Y + H - 0.15, X + 1.0, Y + H + 0.72, 1, [2φ12 变形钢筋])
  callout(X + 3.6, Y + H - 0.3, X + 3.6, Y + H + 0.72, 2, [φ8\@90 箍筋])
  callout(X + 6.8, Y + H * 0.42, X + 6.8, Y + H + 0.72, 3, [φ15.2 1×7 钢绞线])
  callout(X + 1.9, Y + H * 0.35, X + 1.4, Y - 0.45, 4, [φ32 孔道])
  callout(X + 5.4, Y + 0.13, X + 5.4, Y - 0.45, 5, [2φ8 光圆钢筋])
  // 尺寸：30 | 70 | 1800 | 70 | 30
  let dim(x1, x2, y, txt) = {
    line((x1, y), (x2, y), stroke: 0.4pt + ink)
    line((x1, y - 0.06), (x1, y + 0.06), stroke: 0.4pt + ink)
    line((x2, y - 0.06), (x2, y + 0.06), stroke: 0.4pt + ink)
    lbl((x1 + x2) / 2, y + 0.11, txt, size: 5.2pt)
  }
  dim(X - 0.35, X + 0.3, 0.8, [30])
  dim(X + 0.3, X + 1.15, 0.8, [70])
  dim(X + 1.15, X + W - 0.4, 0.8, [1800])
  dim(X + W - 0.4, X + W + 0.3, 0.8, [70])
  lbl(X + W / 2 + 1.5, Y - 0.4, [20×90], size: 5.4pt)

  // ---------- 截面 A-A ----------
  let cx = 14.2
  let cy = 2.25
  let sw = 0.72
  let sh = 1.25
  rect((cx - sw / 2, cy - sh / 2), (cx + sw / 2, cy + sh / 2), fill: luma(248), stroke: 0.6pt + ink)
  rect((cx - sw / 2 + 0.11, cy - sh / 2 + 0.11), (cx + sw / 2 - 0.11, cy + sh / 2 - 0.11), fill: none, stroke: 0.5pt + ink)
  dot(cx - 0.19, cy + sh / 2 - 0.22, r: 0.045, fill: ink)
  dot(cx + 0.19, cy + sh / 2 - 0.22, r: 0.045, fill: ink)
  dot(cx - 0.19, cy - sh / 2 + 0.2, r: 0.035, fill: ink)
  dot(cx + 0.19, cy - sh / 2 + 0.2, r: 0.035, fill: ink)
  circle((cx, cy - 0.18), radius: 0.15, fill: white, stroke: 0.5pt + ink)
  dot(cx, cy - 0.18, r: 0.045, fill: ink)
  lbl(cx, cy + sh / 2 + 0.3, [130], size: 5.4pt)
  content((cx - sw / 2 - 0.3, cy), anchor: "center", text(size: 5.2pt, trot([180])))
  content((cx + sw / 2 + 0.32, cy + 0.1), anchor: "center", text(size: 5.0pt, trot([130])))
  content((cx + sw / 2 + 0.32, cy - 0.4), anchor: "center", text(size: 5.0pt, trot([50])))
  for (n, yy) in ((1, cy + 0.45), (2, cy + 0.15), (3, cy - 0.15), (4, cy - 0.45)) {
    circle((cx + sw / 2 + 0.78, yy), radius: 0.09, fill: white, stroke: 0.4pt + ink)
    lbl(cx + sw / 2 + 0.78, yy, [#n], size: 5.0pt)
  }
  lbl(cx, cy - sh / 2 - 0.3, [A-A], size: 5.8pt)
})
