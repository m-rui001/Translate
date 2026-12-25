// 图 6.5 试件详图（梁长 2000 mm，箍筋、变形钢筋与钢绞线布置及截面）
#set page(width: 15cm, height: 2.46cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.6pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 2.46)

  // ---------- 梁立面 ----------
  let X = 0.65
  let W = 11.6
  let Y = 0.95
  let H = 1.15
  rect((X, Y), (X + W, Y + H), fill: luma(248), stroke: 0.7pt + ink)
  // 顶/底纵向变形钢筋
  line((X + 0.08, Y + H - 0.16), (X + W - 0.08, Y + H - 0.16), stroke: 0.9pt + ink)
  line((X + 0.08, Y + 0.16), (X + W - 0.08, Y + 0.16), stroke: 0.9pt + ink)
  // 箍筋
  for i in range(17) {
    let xx = X + 0.3 + i * (W - 0.6) / 16
    line((xx, Y + 0.08), (xx, Y + H - 0.08), stroke: 0.5pt + ink)
  }
  // 中心钢绞线
  line((X - 0.3, Y + H * 0.42), (X + W, Y + H * 0.42), stroke: 0.9pt + ink, dash: "dashed")
  // 引线
  line((X + 2.0, Y + H - 0.16), (X + 1.75, Y + H + 0.42), stroke: 0.4pt + ink)
  lbl(X + 1.15, Y + H + 0.58, [变形钢筋], size: 6.2pt)
  line((X + 4.4, Y + 0.5), (X + 4.0, Y - 0.22), stroke: 0.4pt + ink)
  lbl(X + 2.85, Y - 0.38, [箍筋], size: 6.2pt)
  line((X + 7.4, Y + H * 0.42), (X + 7.0, Y - 0.22), stroke: 0.4pt + ink)
  lbl(X + 5.6, Y - 0.38, [钢绞线], size: 6.2pt)
  // 梁长标注
  line((X, Y - 0.72), (X + W, Y - 0.72), stroke: 0.45pt + ink)
  line((X, Y - 0.8), (X, Y - 0.64), stroke: 0.45pt + ink)
  line((X + W, Y - 0.8), (X + W, Y - 0.64), stroke: 0.45pt + ink)
  lbl(X + W / 2, Y - 0.9, [2000], size: 6.4pt)

  // ---------- 截面 ----------
  let cx = 13.15
  let cy = 1.0
  let sw = 0.95
  let sh = 1.25
  rect((cx - sw / 2, cy), (cx + sw / 2, cy + sh), fill: luma(248), stroke: 0.7pt + ink)
  rect((cx - sw / 2 + 0.1, cy + 0.1), (cx + sw / 2 - 0.1, cy + sh - 0.1), fill: none, stroke: 0.55pt + ink)
  // 顶 4 根变形筋、底 6 根变形筋 + 中心钢绞线
  for xx in (-0.26, -0.09, 0.09, 0.26) { dot(cx + xx, cy + sh - 0.25, r: 0.045, fill: ink) }
  for xx in (-0.32, -0.19, -0.06, 0.06, 0.19, 0.32) { dot(cx + xx, cy + 0.25, r: 0.045, fill: ink) }
  dot(cx, cy + 0.58, r: 0.06, fill: ink)
  // 截面尺寸
  line((cx - sw / 2 - 0.28, cy), (cx - sw / 2 - 0.28, cy + sh), stroke: 0.45pt + ink)
  content((cx - sw / 2 - 0.42, cy + sh / 2), anchor: "center", text(size: 5.8pt, trot([130])))
  line((cx - sw / 2, cy + sh + 0.12), (cx + sw / 2, cy + sh + 0.12), stroke: 0.45pt + ink)
  lbl(cx, cy + sh + 0.32, [160], size: 5.8pt)
  // 右侧配筋文字
  let rx = 13.9
  content((rx, 1.95), anchor: "west", text(size: 5.8pt)[$φ$6 箍筋])
  content((rx, 1.68), anchor: "west", text(size: 5.8pt)[4$φ$6 变形钢筋])
  content((rx, 1.38), anchor: "west", text(size: 5.8pt)[6$φ$6 变形钢筋])
  content((rx, 1.08), anchor: "west", text(size: 5.8pt)[$φ$15.2 钢绞线])
})
