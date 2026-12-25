// =====================================================================
// 图 5.22 —— 后压密阶段（post-compaction stage）相对密度 D 及 E/F/P 对比
// 原图：figures/fig05-22.png（955×510）
// 说明：上部 (a)(b) 为分组柱状图（E 黑、F 灰、P 浅灰），柱高按纵轴量取；
//       下部为 E 与 F、E 与 P 的百分比差异表。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 955
#let H = 510
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.50 * 1cm + 0.39 * 1cm, height: H * u * 1cm + 0.50 * 1cm + 0.39 * 1cm, margin: 0.44cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.8pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 6.8pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black))

#let yb = 342
#let Y(v) = yb - (v - 0.78) / 0.16 * 304
#let black = rgb("#222222")
#let gray = rgb("#9a9a9a")
#let lite = rgb("#c0c0c0")

// 单个柱状图
#let chart(ax, bx, groups) = {
  // 坐标轴
  ln((ax, yb), (bx, yb), t: 0.9pt)
  ln((ax, yb), (ax, 30), t: 0.9pt)
  for v in (0.78, 0.82, 0.86, 0.90, 0.94) {
    let py = Y(v)
    ln((ax, py), (ax - 8, py), t: 0.8pt)
    txt(ax - 28, py - 6, str(v), size: 9pt)
  }
  // 纵轴标题（斜体）与单位
  txt(ax - 80, 190, [相对密度], size: 10pt, rot: 90deg, style: "italic")
  txt(ax - 60, 112, [$D$], size: 10pt, style: "italic")
  // 分组
  let labels = ("1", "2", "3", "4")
  for (gi, g) in groups.enumerate() {
    let cx = (ax + bx) / 2 - 3 * 125 + gi * 125 + 30
    let xs = (cx - 27, cx - 11, cx + 5)
    draw.rect(P(xs.at(0), Y(g.at(0))), P(xs.at(0) + 13, yb), fill: black, stroke: none)
    draw.rect(P(xs.at(1), Y(g.at(1))), P(xs.at(1) + 13, yb), fill: gray, stroke: none)
    draw.rect(P(xs.at(2), Y(g.at(2))), P(xs.at(2) + 13, yb), fill: lite, stroke: none)
    txt(xs.at(0) + 6, Y(g.at(0)) - 9, [$E$], size: 9pt, style: "italic")
    txt(xs.at(1) + 6, Y(g.at(1)) - 9, [$F$], size: 9pt, style: "italic")
    txt(xs.at(2) + 6, Y(g.at(2)) - 9, [$P$], size: 9pt, style: "italic")
    // x 刻度与标签
    ln((cx + 2, yb), (cx + 2, yb + 5), t: 0.8pt)
    txt(cx + 2, yb + 24, labels.at(gi), size: 10pt)
  }
  txt((ax + bx) / 2, 380, [后压实阶段], size: 9.5pt, style: "italic")
}

// 表格
#let table(x0, y0, x1, y1, d1, d2) = {
  let w = (x1 - x0)
  let c0 = x0 + w * 0.44
  let cw = (x1 - c0) / 4
  let r = (y1 - y0) / 3
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: st(0.9pt, black))
  ln((c0, y0), (c0, y1), t: 0.9pt)
  for i in range(1, 4) {
    ln((c0 + i * cw, y0), (c0 + i * cw, y1), t: 0.9pt)
  }
  for j in range(1, 3) {
    ln((x0, y0 + j * r), (x1, y0 + j * r), t: 0.9pt)
  }
  txt(x0 + 8, y0 + r / 2, [压实阶段], size: 9.5pt, anchor: "west", style: "italic")
  for i in range(4) {
    txt(c0 + (i + 0.5) * cw, y0 + r / 2, str(i + 1), size: 9.5pt)
  }
  txt(x0 + 8, y0 + 1.5 * r, [$E$ 与 $F$ 差值（%）], size: 8.5pt, anchor: "west")
  for i in range(4) {
    txt(c0 + (i + 0.5) * cw, y0 + 1.5 * r, d1.at(i), size: 9.5pt)
  }
  txt(x0 + 8, y0 + 2.5 * r, [$E$ 与 $P$ 差值（%）], size: 8.5pt, anchor: "west")
  for i in range(4) {
    txt(c0 + (i + 0.5) * cw, y0 + 2.5 * r, d2.at(i), size: 9.5pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // (a) 左图
  chart(145, 470, (
    (0.828, 0.822, 0.826),
    (0.848, 0.842, 0.850),
    (0.893, 0.866, 0.874),
    (0.925, 0.888, 0.890),
  ))
  // (b) 右图
  chart(565, 900, (
    (0.845, 0.840, 0.837),
    (0.884, 0.860, 0.865),
    (0.890, 0.876, 0.894),
    (0.920, 0.899, 0.925),
  ))

  // 表格
  table(8, 398, 470, 492, ("1.39", "1.82", "2.43", "2.90"), ("0.65", "1.05", "1.78", "2.60"))
  table(488, 398, 918, 492, ("0.72", "0.55", "2.48", "1.87"), ("0.29", "0.06", "0.08", "0.89"))

  txt(232, 505, [(a)], size: 11pt)
  txt(652, 505, [(b)], size: 11pt)
})
