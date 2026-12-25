// 图 3.10 保护层裂缝测点布置与试件尺寸（两跨立面 + 跨中截面）
#set page(width: 15cm, height: 5.04cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.2pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 5.04)
  // 梁立面：x 0~1200 mm，截面 150×150
  let X = 0.9
  let W = 11.0
  let Y1 = 2.45
  let H1 = 1.55
  // ---------- 第一跨（带测点编号：受拉面/侧面裂缝观测区） ----------
  rect((X, Y1), (X + W, Y1 + H1), fill: luma(247), stroke: 0.75pt + ink)
  // 顶部均布荷载/支座示意
  poly(((X, Y1 - 0.42), (X + 0.55, Y1 - 0.42), (X + 0.275, Y1)), fill: luma(210), col: ink, th: 0.6pt)
  poly(((X + W - 0.55, Y1 - 0.42), (X + W, Y1 - 0.42), (X + W - 0.275, Y1)), fill: luma(210), col: ink, th: 0.6pt)
  // 支座三角
  for xx in (X + 0.3, X + W - 0.3) {
    // 支座反力
    arrow((xx, Y1 - 0.85), (xx, Y1 - 0.42), th: 0.7pt)
  }
  // 钢绞线
  line((X + 0.05, Y1 + H1 * 0.32), (X + W - 0.05, Y1 + H1 * 0.32), stroke: 0.8pt + ink, dash: "dashed")
  // 纵向普通钢筋
  line((X + 0.05, Y1 + H1 * 0.14), (X + W - 0.02, Y1 + H1 * 0.14), stroke: 0.9pt + ink)
  line((X + 0.05, Y1 + H1 * 0.86), (X + W - 0.05, Y1 + H1 * 0.86), stroke: 0.9pt + ink)
  // 裂缝示意（竖向小折线，编号 D1~D5）
  let cracks = (1.2, 2.2, 3.15, 4.2, 5.1, 6.05, 7.0, 7.95, 8.9, 9.8)
  for (i, cx) in cracks.enumerate() {
    let x = X + cx
    wavy((x, Y1 + H1 * 0.32), (x + 0.05, Y1 + H1 * 0.95), amp: 0.035, n: 8, seed: i, th: 0.6pt)
    if i < 5 { lbl(x, Y1 + H1 + 0.28, [D#(i + 1)], size: 5.8pt) }
  }
  // 左侧/上部尺寸线
  line((X - 0.35, Y1), (X - 0.35, Y1 + H1), stroke: 0.45pt + ink)
  lbl(X - 0.6, Y1 + H1 / 2, [150], size: 6.2pt)
  // 下方跨长标注 1200
  line((X, Y1 - 1.0), (X + W, Y1 - 1.0), stroke: 0.45pt + ink)
  line((X, Y1 - 1.1), (X, Y1 - 0.9), stroke: 0.45pt + ink)
  line((X + W, Y1 - 1.1), (X + W, Y1 - 0.9), stroke: 0.45pt + ink)
  lbl(X + W / 2, Y1 - 0.82, [1200], size: 6.4pt)
  // 截面尺寸（右端）
  line((X + W + 0.45, Y1), (X + W + 0.45, Y1 + H1), stroke: 0.45pt + ink)
  lbl(X + W + 0.68, Y1 + H1 / 2, [150], size: 6.2pt)
  lbl(4.85, 4.65, [(a)], size: 9.5pt)

  // ---------- 第二跨：截面与应变测点 ----------
  let Y2 = 0.2
  let H2 = 1.5
  rect((X, Y2), (X + W, Y2 + H2), fill: luma(247), stroke: 0.75pt + ink)
  line((X + 0.05, Y2 + H2 * 0.32), (X + W - 0.05, Y2 + H2 * 0.32), stroke: 0.8pt + ink, dash: "dashed")
  line((X + 0.05, Y2 + H2 * 0.14), (X + W - 0.02, Y2 + H2 * 0.14), stroke: 0.9pt + ink)
  line((X + 0.05, Y2 + H2 * 0.86), (X + W - 0.05, Y2 + H2 * 0.86), stroke: 0.9pt + ink)
  // 测点（混凝土应变片）沿梁上缘布置
  for i in range(7) {
    let x = X + 0.9 + i * 1.55
    sq(x, Y2 + H2 * 0.86, s: 0.09, fill: ink)
  }
  for i in range(4) {
    let x = X + 1.7 + i * 2.4
    sq(x, Y2 + H2 * 0.32, s: 0.07, fill: ink)
  }
  // 尺寸标注
  let dim(x1, x2, y, txt, off: 0.25) = {
    line((x1, y), (x2, y), stroke: 0.45pt + ink)
    line((x1, y - 0.09), (x1, y + 0.09), stroke: 0.45pt + ink)
    line((x2, y - 0.09), (x2, y + 0.09), stroke: 0.45pt + ink)
    lbl((x1 + x2) / 2, y + off, txt, size: 6pt)
  }
  // 底部尺寸链：100 | 100×4 | 100×4 | 100...
  dim(X, X + W, Y2 - 0.42, [1200])
  line((X - 0.35, Y2), (X - 0.35, Y2 + H2), stroke: 0.45pt + ink)
  lbl(X - 0.6, Y2 + H2 / 2, [150], size: 6.2pt)
  lbl(4.85, -0.15, [(b)], size: 9.5pt)

  // ---------- 右侧跨中截面配筋与测点 ----------
  let cx = 13.4
  let cy = 2.35
  let sw = 1.1
  let sh = 1.35
  rect((cx - sw / 2, cy - sh / 2), (cx + sw / 2, cy + sh / 2), fill: luma(247), stroke: 0.7pt + ink)
  rect((cx - sw / 2 + 0.13, cy - sh / 2 + 0.13), (cx + sw / 2 - 0.13, cy + sh / 2 - 0.13), fill: none, stroke: 0.65pt + ink)
  dot(cx - 0.25, cy + sh / 2 - 0.28, r: 0.055, fill: ink)
  dot(cx + 0.25, cy + sh / 2 - 0.28, r: 0.055, fill: ink)
  dot(cx - 0.25, cy - sh / 2 + 0.28, r: 0.055, fill: ink)
  dot(cx + 0.25, cy - sh / 2 + 0.28, r: 0.055, fill: ink)
  dot(cx, cy - 0.12, r: 0.075, fill: ink)
  // 表面应变片位置
  for yy in (-0.4, 0.4) { sq(cx + sw / 2, cy + yy, s: 0.08, fill: ink) }
  // 尺寸
  line((cx - sw / 2, cy - sh / 2 - 0.35), (cx + sw / 2, cy - sh / 2 - 0.35), stroke: 0.45pt + ink)
  lbl(cx, cy - sh / 2 - 0.58, [150], size: 6.2pt)
  line((cx - sw / 2 - 0.35, cy - sh / 2), (cx - sw / 2 - 0.35, cy + sh / 2), stroke: 0.45pt + ink)
  lbl(cx - sw / 2 - 0.58, cy, [150], size: 6.2pt)
})
