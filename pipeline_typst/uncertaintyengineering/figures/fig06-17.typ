// =====================================================================
// 图 6.17 —— 成形设备/工艺的“自由度—灵活性”分类矩阵（连续/非连续成形过程）
// 原图：figures/fig06-17.png（901×733）
// 说明：2 行 × 3 列分类框，机械原理图标为简化矢量示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 901
#let H = 733
#let wcm = 14.5
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt, paint: black) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint))
#let arrow2(a, b, t: 1.2pt, paint: black) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint),
  mark: (start: "stealth", end: "stealth", fill: paint, scale: 0.42),
)
// 弧形旋转箭头
#let rot-arrow(cx, cy, r, a0, a1, paint: black) = {
  let pts = ()
  for i in range(11) {
    let a = a0 + (a1 - a0) * i / 10
    pts.push(P(cx + r * calc.cos(a * 1deg), cy + r * calc.sin(a * 1deg)))
  }
  draw.line(..pts, stroke: st(1.2pt, paint), mark: (end: "stealth", fill: paint, scale: 0.45))
}
// 阴影斜板（固定模具）
#let hatched-bar(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#e6e6e6"), stroke: st(0.7pt, black))
  let h = y1 - y0
  let d = -h
  while d < (x1 - x0) {
    let xs = calc.max(0, d)
    let ys = xs - d
    ln((x0 + xs, y0 + ys), (x0 + calc.min(x1 - x0, d + h), y0 + calc.min(h, calc.min(x1 - x0, d + h) - d)), t: 0.4pt, paint: rgb("#555555"))
    d += 10
  }
}
// 分类框：header 灰、body 白、图标回调、底部说明
#let cell(x0, y0, x1, y1, header, icon, bottom, hdr-fill: rgb("#d8d8d8")) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: st(1pt, black))
  let hy = y0 + 44
  draw.rect(P(x0, y0), P(x1, hy), fill: hdr-fill, stroke: st(1pt, black))
  txt((x0 + x1) / 2, y0 + 22, header, size: 11pt, fill: black)
  icon((x0 + x1) / 2, y0 + (if y0 > 400 { 108 } else { 122 }))
  let n = bottom.len()
  let lh = 24
  for (i, s) in bottom.enumerate() {
    txt((x0 + x1) / 2, y1 - 24 - (n - 1 - i) * lh, s, size: 10.5pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 顶部黑色横幅（带燕尾/箭头尾） ----------
  draw.line(P(0, 0), P(890, 0), P(880, 36), P(860, 72), P(10, 72), P(0, 36), close: true, fill: rgb("#111111"), stroke: none)
  txt(455, 36, [设备、产品与工艺灵活性], size: 15pt, fill: white)
  // 第一行灰色带
  draw.rect(P(0, 80), P(900, 132), fill: rgb("#e4e4e4"), stroke: none)
  txt(450, 106, [连续成形过程], size: 11.5pt, fill: black)

  // ============ 第一行（连续） ============
  // 1 自由度：旋转
  cell(2, 140, 250, 382, [1 自由度], (cx, cy) => {
    txt(cx, cy - 80, [旋转], size: 10.5pt)
    // 上下两滚轮
    for sy in (-34, 34) {
      draw.circle(P(cx, cy + sy), radius: 22 * u, fill: rgb("#e8e8e8"), stroke: st(0.9pt, black))
      draw.circle(P(cx, cy + sy), radius: 4 * u, fill: black, stroke: none)
      rot-arrow(cx, cy + sy, 30, 20, 150)
    }
    // 中间带斜线板材
    hatched-bar(cx - 50, cy - 5, cx + 50, cy + 5)
    // 中心虚线
    draw.line(P(cx, cy - 70), P(cx, cy + 70), stroke: (paint: black, thickness: 0.5pt, dash: (6pt, 3pt, 1pt, 3pt)))
  }, ([例如轧制],))

  // 2 自由度：旋转+平移
  cell(318, 140, 566, 382, [2 自由度], (cx, cy) => {
    txt(cx, cy - 80, [旋转+平移], size: 10.5pt)
    for sy in (-34, 34) {
      draw.circle(P(cx, cy + sy), radius: 22 * u, fill: rgb("#e8e8e8"), stroke: st(0.9pt, black))
      draw.circle(P(cx, cy + sy), radius: 4 * u, fill: black, stroke: none)
      arrow2((cx, cy + sy - 18), (cx, cy + sy + 18), t: 1pt)
    }
    hatched-bar(cx - 50, cy - 5, cx + 50, cy + 5)
    draw.line(P(cx, cy - 70), P(cx, cy + 70), stroke: (paint: black, thickness: 0.5pt, dash: (6pt, 3pt, 1pt, 3pt)))
  }, ([例如柔性轧制],))

  // 3 自由度：2 旋转 + 1 平移
  cell(634, 140, 896, 382, [3 自由度], (cx, cy) => {
    txt(cx, cy - 80, [2 旋转+1 平移], size: 10.5pt)
    // 球面（椭圆）+ 三轴箭头 + 弯曲板
    draw.circle(P(cx + 4, cy + 4), radius: (26 * u, 42 * u), fill: rgb("#dcdcdc"), stroke: st(0.9pt, black))
    arrow2((cx - 22, cy + 2), (cx + 24, cy + 2), t: 1pt)
    arrow2((cx + 2, cy - 30), (cx + 2, cy + 40), t: 1pt)
    rot-arrow(cx + 4, cy + 4, 46, -150, -30)
    // 弯曲薄板
    draw.line(P(cx - 20, cy + 52), P(cx + 10, cy + 40), P(cx + 50, cy + 44), stroke: st(1.2pt, black))
    draw.line(P(cx - 20, cy + 60), P(cx + 10, cy + 48), P(cx + 50, cy + 52), stroke: st(1.2pt, black))
  }, ([例如柔性辊弯成形],))

  // ---------- 中部灰带（非连续） ----------
  draw.rect(P(0, 402), P(900, 456), fill: rgb("#a0a0a0"), stroke: none)
  txt(450, 428, [非连续成形过程], size: 11.5pt, fill: black)

  // ============ 第二行（非连续） ============
  // 1 自由度：平移（拉深）
  cell(2, 464, 268, 648, [1 自由度], (cx, cy) => {
    txt(cx, cy - 64, [平移], size: 10.5pt)
    // U 形模具（左右灰块）+ 压头向下箭头
    draw.rect(P(cx - 58, cy - 20), P(cx - 40, cy + 42), fill: rgb("#8a8a8a"), stroke: none)
    draw.rect(P(cx + 40, cy - 20), P(cx + 58, cy + 42), fill: rgb("#8a8a8a"), stroke: none)
    draw.rect(P(cx - 58, cy + 34), P(cx + 58, cy + 46), fill: rgb("#777777"), stroke: none)
    draw.rect(P(cx - 24, cy - 26), P(cx + 24, cy + 14), fill: rgb("#bcbcbc"), stroke: st(0.8pt, black))
    draw.line(P(cx, cy - 40), P(cx, cy + 30), stroke: st(2pt, white), mark: (end: "stealth", fill: white, scale: 0.5))
  }, ([例如拉深],), hdr-fill: rgb("#b8b8b8"))

  // 2 自由度：旋转+平移（摆动辊压）
  cell(304, 464, 604, 648, [2 自由度], (cx, cy) => {
    txt(cx, cy - 64, [旋转+平移], size: 10.5pt)
    // 倾斜灰块 + 双向弯箭头 + 底座弧形
    draw.line(P(cx - 26, cy - 34), P(cx + 20, cy - 22), P(cx + 12, cy + 10), P(cx - 34, cy - 2), close: true, fill: rgb("#9a9a9a"), stroke: st(0.8pt, black))
    rot-arrow(cx - 4, cy - 10, 20, -70, 70)
    arrow2((cx - 8, cy - 22), (cx + 10, cy + 6), t: 1pt)
    draw.line(P(cx - 36, cy + 20), P(cx + 44, cy + 20), stroke: st(1.2pt, black))
    draw.line(P(cx - 30, cy + 20), P(cx - 26, cy + 34), P(cx + 38, cy + 34), P(cx + 44, cy + 20), stroke: st(0.9pt, black))
  }, ([例如摆动辊压],), hdr-fill: rgb("#c8c8c8"))

  // 3 自由度：3 个平移（单点渐进成形）
  cell(608, 464, 896, 648, [3 自由度], (cx, cy) => {
    txt(cx, cy - 64, [3 个平移], size: 10.5pt)
    draw.line(P(cx + 8, cy + 20), P(cx + 8, cy - 26), P(cx + 18, cy - 36), P(cx + 34, cy - 36), P(cx + 44, cy - 26), P(cx + 44, cy + 20), stroke: st(1.1pt, black))
    arrow2((cx - 10, cy - 12), (cx + 38, cy - 12), t: 1pt)
    arrow2((cx + 14, cy - 26), (cx + 14, cy + 18), t: 1pt)
    arrow2((cx - 34, cy + 2), (cx - 6, cy + 2), t: 1pt)
    for d in (-1, 1) {
      draw.line(P(cx - 40, cy + 2 + d * 8), P(cx - 30, cy + 2), stroke: st(1pt, black))
    }
  }, ([例如单点渐进成形],), hdr-fill: rgb("#9a9a9a"))

  // ---------- 底部黑色燕尾横幅 ----------
  draw.line(P(0, 660), P(880, 660), P(901, 700), P(860, 700), P(901, 733), P(0, 733), close: true, fill: rgb("#111111"), stroke: none)
  txt(455, 700, [需求灵活性], size: 15pt, fill: white)
})
