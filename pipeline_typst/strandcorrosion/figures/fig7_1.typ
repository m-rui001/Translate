// 图 7.1 试件构造详图（单位：mm）：半梁立面、断裂位置与 A-A / B-B 截面
#set page(width: 15cm, height: 4.7cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.0pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 4.7)

  // ---------- 半梁立面（L/2 = 2000） ----------
  let X = 1.05
  let W = 8.7
  let Y = 2.0
  let H = 1.05
  rect((X, Y), (X + W, Y + H), fill: luma(249), stroke: 0.65pt + ink)
  // 纵筋（顶部 3φ10、底部 3φ16）
  line((X + 0.05, Y + H - 0.12), (X + W, Y + H - 0.12), stroke: 0.7pt + ink)
  line((X + 0.05, Y + 0.14), (X + W, Y + 0.14), stroke: 0.8pt + ink)
  // 波纹管与钢绞线
  line((X - 0.45, Y + H * 0.42), (X + W, Y + H * 0.42), stroke: 2.2pt + luma(170))
  line((X - 0.3, Y + H * 0.42), (X + W, Y + H * 0.42), stroke: 0.8pt + ink)
  // 端部锚具
  rect((X - 0.55, Y + H * 0.42 - 0.14), (X - 0.35, Y + H * 0.42 + 0.14), fill: luma(180), stroke: 0.5pt + ink)
  // 箍筋间距：3×30 + 4×40 + 14×80 + 6×100
  let spans = ()
  for i in range(3) { spans.push(30) }
  for i in range(4) { spans.push(40) }
  for i in range(14) { spans.push(80) }
  for i in range(6) { spans.push(100) }
  let s = 0
  // 总长 = 3*30+4*40+14*80+6*100 = 90+160+1120+600 = 1970, 加端部 30 = 2000
  line((X, Y + 0.02), (X, Y + H - 0.02), stroke: 0.55pt + ink)
  for w in spans {
    s += w
    let xx = X + s / 2000 * W
    line((xx, Y + 0.02), (xx, Y + H - 0.02), stroke: 0.55pt + ink)
  }
  // 断裂位置（960, 1450, 1950，自左端锚固端量起）
  for (pos, idx) in ((960, 1), (1450, 2), (1950, 3)) {
    let xx = X + pos / 2000 * W
    line((xx, Y + H + 0.1), (xx, Y + H + 0.62), stroke: 0.5pt + ink)
    line((xx, Y - 0.12), (xx, Y - 0.42), stroke: 0.5pt + ink)
    lbl(xx, Y - 0.55, [B], size: 6pt)
  }
  // 顶部断裂位置标注
  line((X + 0.25, Y + H + 0.62), (X + 3.2, Y + H + 0.62), stroke: 0.45pt + ink)
  lbl(X + 1.75, Y + H + 0.76, [断裂位置 960、1450、1950], size: 5.8pt)
  // 编号引线 1~5
  for (xx, n, yy) in ((X + 0.45, 1, Y + H + 0.35), (X + 2.0, 2, Y + H + 0.35), (X + 4.0, 3, Y + H + 0.35), (X + 1.6, 4, Y - 0.3), (X + 5.7, 5, Y - 0.3)) {
    lbl(xx, yy, [#n], size: 6pt)
  }
  // 长度尺寸链
  let dim(x1, x2, y, txt, ph: 0.1) = {
    line((x1, y), (x2, y), stroke: 0.42pt + ink)
    line((x1, y - ph), (x1, y + ph), stroke: 0.42pt + ink)
    line((x2, y - ph), (x2, y + ph), stroke: 0.42pt + ink)
    lbl((x1 + x2) / 2, y + ph + 0.05, txt, size: 5.6pt)
  }
  let seg = ((30, 30, Y - 0.85), (30, 120, Y - 0.85), (40, 280, Y - 0.85), (80, 1400, Y - 0.85), (100, 2000, Y - 0.85))
  // 底部标注
  let r1 = ((0, 30, "30"), (30, 120, "3×30"), (120, 280, "4×40"), (280, 1400, "14×80"), (1400, 2000, "6×100"))
  for (a, b, t) in r1 {
    dim(X + a / 2000 * W, X + b / 2000 * W, 1.25, t)
  }
  dim(X, X + W, 0.75, [L/2=4000/2=2000], ph: 0.11)

  // ---------- A-A 截面 ----------
  let sectA = (cx, cy) => {
    rect((cx - 0.72, cy - 0.95), (cx + 0.72, cy + 0.95), fill: luma(249), stroke: 0.6pt + ink)
    rect((cx - 0.55, cy - 0.82), (cx + 0.55, cy + 0.82), fill: none, stroke: 0.45pt + ink)
    // 顶部 3φ10
    for dx in (-0.42, 0, 0.42) { dot(cx + dx, cy + 0.78, r: 0.05, fill: ink) }
    // 底部 3φ16
    for dx in (-0.42, 0, 0.42) { dot(cx + dx, cy - 0.8, r: 0.07, fill: ink) }
    // 波纹管 φ50 与钢绞线
    circle((cx, cy - 0.62), radius: 0.15, fill: white, stroke: 0.5pt + ink)
    dot(cx, cy - 0.62, r: 0.06, fill: ink)
    lbl(cx, cy - 1.22, [A-A], size: 6.2pt)
  }
  sectA(11.05, 2.5)
  // 截面尺寸 200 × 350
  lbl(11.05, 3.75, [200], size: 5.8pt)
  content((10.1, 2.5), anchor: "center", text(size: 5.6pt, trot([350])))
  // 左侧分段尺寸 30 / 70 / 275 / 30
  let vdim(x, y1, y2, t) = {
    line((x, y1), (x, y2), stroke: 0.4pt + ink)
    lbl(x + 0.22, (y1 + y2) / 2, t, size: 5.2pt)
  }
  vdim(10.25, 1.55, 2.0, [30])
  vdim(10.25, 2.0, 2.45, [70])
  vdim(10.25, 2.45, 3.3, [275])
  vdim(10.25, 3.3, 3.45, [30])

  // ---------- B-B 截面（L 形） ----------
  let cx = 13.05
  let cy = 2.5
  let pts = ((cx - 0.62, cy - 0.95), (cx + 0.62, cy - 0.95), (cx + 0.62, cy - 0.45), (cx - 0.08, cy - 0.45), (cx - 0.08, cy + 0.95), (cx - 0.62, cy + 0.95))
  poly(pts, fill: luma(249), col: ink, th: 0.6pt, close: true)
  // 顶部纵筋、底部纵筋与波纹管
  for dx in (-0.4, 0, 0.4) { dot(cx + dx, cy + 0.78, r: 0.05, fill: ink) }
  for dx in (-0.05, 0.35, 0.52) { dot(cx + dx, cy - 0.82, r: 0.065, fill: ink) }
  circle((cx + 0.3, cy - 0.55), radius: 0.14, fill: white, stroke: 0.5pt + ink)
  dot(cx + 0.3, cy - 0.55, r: 0.055, fill: ink)
  lbl(cx, cy - 1.22, [B-B], size: 6.2pt)
  lbl(cx, cy + 1.28, [200], size: 5.8pt)
  content((cx + 1.05, cy), anchor: "center", text(size: 5.6pt, trot([350])))
  lbl(cx + 0.35, cy - 0.28, [125], size: 5.4pt)
  vdim(cx + 0.82, cy - 0.95, cy - 0.2, [70])
  vdim(cx + 0.82, cy - 0.2, cy + 0.95, [275])
  lbl(cx + 0.35, cy - 1.05, [50 70], size: 5.0pt)

  // ---------- 编号说明 ----------
  let notes = ([1  3φ10 变形钢筋], [2  φ8 箍筋], [3  φ15.2 1×7 钢绞线], [4  φ50 孔道], [5  3φ16 变形钢筋])
  for (i, n) in notes.enumerate() {
    content((11.45, 3.55 - i * 0.42), anchor: "west", text(size: 5.8pt, n))
  }
})
