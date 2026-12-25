// 图 8.1 梁构造详图（单位：mm）：梁立面 2000、截面 150×220 与编号 1~5 钢筋
#set page(width: 15.8cm, height: 3.5cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 5.8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15.8, 3.5)

  // ---------- 梁立面 ----------
  let X = 2.0
  let W = 10.6
  let Y = 1.15
  let H = 1.15
  rect((X, Y), (X + W, Y + H), fill: rgb("#cfe9f7"), stroke: 0.7pt + ink)
  // 骨料
  for i in range(55) {
    dot(X + 0.25 + calc.rem(i, 28) * 0.37, Y + 0.2 + calc.floor(i / 28) * 0.55 + 0.06 * calc.sin(i), r: 0.022, fill: luma(130))
  }
  // 顶部 2φ12
  line((X + 0.08, Y + H - 0.16), (X + W - 0.08, Y + H - 0.16), stroke: 0.9pt + ink)
  // 箍筋 20×90
  for i in range(21) {
    let xx = X + 0.15 + i * (W - 0.3) / 20
    line((xx, Y + 0.1), (xx, Y + H - 0.1), stroke: 0.42pt + ink)
  }
  // 波纹管 + 钢绞线
  line((X - 0.45, Y + H * 0.42), (X + W + 0.45, Y + H * 0.42), stroke: 2.4pt + luma(180))
  line((X - 0.3, Y + H * 0.42), (X + W + 0.3, Y + H * 0.42), stroke: 0.8pt + ink)
  for i in range(40) { line((X - 0.2 + i * 0.28, Y + H * 0.42 - 0.06), (X - 0.1 + i * 0.28, Y + H * 0.42 + 0.06), stroke: 0.35pt + ink) }
  // 底部 2φ8 plain bars
  line((X + 0.08, Y + 0.14), (X + W - 0.08, Y + 0.14), stroke: 0.6pt + ink, dash: "dashed")
  // 端部锚具
  for xx in (X - 0.5, X + W + 0.32) {
    rect((xx, Y + H * 0.42 - 0.16), (xx + 0.18, Y + H * 0.42 + 0.16), fill: luma(190), stroke: 0.45pt + ink)
  }
  // 剖面线 A-A
  line((X + 2.1, Y - 0.18), (X + 2.1, Y + H + 0.35), stroke: (paint: ink, thickness: 0.55pt, dash: "dash-dotted"))
  line((X + 2.1, Y + H + 0.35), (X + 2.45, Y + H + 0.35), stroke: 0.55pt + ink)
  lbl(X + 2.55, Y + H + 0.38, [A], size: 5.6pt)
  line((X + 2.1, Y - 0.18), (X + 2.45, Y - 0.18), stroke: 0.55pt + ink)
  lbl(X + 2.55, Y - 0.2, [A], size: 5.6pt)
  // 编号引线
  let callout(x1, y1, x2, y2, n, lab, anchor: "west") = {
    line((x1, y1), (x2, y2), stroke: 0.45pt + ink)
    circle((x2, y2), radius: 0.12, fill: white, stroke: 0.5pt + ink)
    lbl(x2, y2, [#n], size: 5.4pt)
    if lab != none {
      content((x2 + (if anchor == "west" { 0.18 } else { -0.18 }), y2), anchor: anchor, text(size: 5.8pt, lab))
    }
  }
  callout(X + 1.0, Y + H - 0.16, X + 1.0, Y + H + 0.55, 1, [2φ12 变形钢筋])
  callout(X + 4.2, Y + H - 0.3, X + 4.2, Y + H + 0.55, 2, [φ8\@90 箍筋])
  callout(X + 7.4, Y + H * 0.42, X + 7.4, Y + H + 0.55, 3, [φ15.2 1×7 钢绞线])
  callout(X + 2.3, Y + H * 0.35, X + 1.6, Y - 0.55, 4, [φ32 孔道])
  callout(X + 6.0, Y + 0.14, X + 6.0, Y - 0.55, 5, [2φ8 光圆钢筋])
  // 尺寸：30 | 70 | 2000 | 70 | 30
  let dim(x1, x2, y, txt) = {
    line((x1, y), (x2, y), stroke: 0.42pt + ink)
    line((x1, y - 0.07), (x1, y + 0.07), stroke: 0.42pt + ink)
    line((x2, y - 0.07), (x2, y + 0.07), stroke: 0.42pt + ink)
    lbl((x1 + x2) / 2, y + 0.12, txt, size: 5.6pt)
  }
  dim(X - 0.1, X + 0.35, 0.5, [30])
  dim(X + 0.35, X + 1.4, 0.5, [70])
  dim(X + 1.4, X + W - 0.5, 0.5, [2000])
  dim(X + W - 0.5, X + W + 0.1, 0.5, [70])
  // 另一行：30
  lbl(X + 0.1, 0.14, [30], size: 5.6pt)
  lbl(X + W - 0.2, 0.14, [10], size: 5.4pt)
  // 20×90 标注
  lbl(X + W / 2 + 1.9, Y - 0.75, [20×90], size: 5.6pt)

  // ---------- A-A 截面 ----------
  let cx = 14.25
  let cy = 1.75
  let sw = 0.82
  let sh = 1.3
  rect((cx - sw / 2, cy - sh / 2), (cx + sw / 2, cy + sh / 2), fill: rgb("#cfe9f7"), stroke: 0.65pt + ink)
  // 箍筋
  rect((cx - sw / 2 + 0.12, cy - sh / 2 + 0.12), (cx + sw / 2 - 0.12, cy + sh / 2 - 0.12), fill: none, stroke: 0.55pt + ink)
  // 顶部 2φ12
  dot(cx - 0.22, cy + sh / 2 - 0.24, r: 0.05, fill: ink)
  dot(cx + 0.22, cy + sh / 2 - 0.24, r: 0.05, fill: ink)
  // 底部 2φ8
  dot(cx - 0.22, cy - sh / 2 + 0.22, r: 0.04, fill: ink)
  dot(cx + 0.22, cy - sh / 2 + 0.22, r: 0.04, fill: ink)
  // 中心波纹管 φ32 与钢绞线
  circle((cx, cy - 0.18), radius: 0.18, fill: white, stroke: 0.55pt + ink)
  dot(cx, cy - 0.18, r: 0.055, fill: ink)
  // 截面尺寸 150 / 220 / 160 / 60
  lbl(cx, cy + sh / 2 + 0.28, [150], size: 5.6pt)
  content((cx - sw / 2 - 0.28, cy), anchor: "center", text(size: 5.4pt, trot([220])))
  content((cx + sw / 2 + 0.3, cy + 0.15), anchor: "center", text(size: 5.4pt, trot([160])))
  content((cx + sw / 2 + 0.3, cy - 0.38), anchor: "center", text(size: 5.4pt, trot([60])))
  // 编号 1~5
  let nums = ((1, cy + 0.55), (2, cy + 0.22), (3, cy - 0.1), (4, cy - 0.42), (5, cy - 0.72))
  for (n, yy) in nums {
    circle((cx + sw / 2 + 0.85, yy), radius: 0.1, fill: white, stroke: 0.45pt + ink)
    lbl(cx + sw / 2 + 0.85, yy, [#n], size: 5.2pt)
  }
  line((cx + sw / 2 + 0.45, cy - 0.1), (cx + sw / 2 + 0.75, cy - 0.1), stroke: 0.4pt + ink)
  line((cx + sw / 2 + 0.45, cy - 0.42), (cx + sw / 2 + 0.75, cy - 0.42), stroke: 0.4pt + ink)
  lbl(cx, cy - sh / 2 - 0.32, [A-A], size: 6pt)
})
