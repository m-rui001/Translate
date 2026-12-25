// =====================================================================
// 图 33.1 —— 1990—2017 年阿拉伯地区人口与人均 GDP（PPP）增长
// 横轴：人口增长率（0%–450%）；纵轴：人均 GDP（PPP）增长率（-50%–200%）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.5
#let H = 8.2
#let x0 = 1.95
#let y0 = 1.55
#let pw = 11.75
#let ph = 5.9
#let xmax = 470
#let ymin = -55
#let ymax = 205
#let xx(v) = x0 + v / xmax * pw
#let yy(v) = y0 + (v - ymin) / (ymax - ymin) * ph

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let ylab = rotate(-90deg, reflow: true, text(size: 8.4pt)[人均 GDP（PPP）增长率])
#let c-dot = rgb("#c0392b")
#let c-grid = rgb("#d9d9d9")
#let c-axis = rgb("#555555")

#let pts = (
  ("突尼斯", 5, 93),
  ("摩洛哥", 17, 89),
  ("阿尔及利亚", 38, 33),
  ("利比亚", 2, 3),
  ("沙特阿拉伯", 11, 3),
  ("叙利亚", 14, 2),
  ("埃及", 68, 79),
  ("苏丹", 62, 160),
  ("伊拉克", 135, 34),
  ("也门", 130, 23),
  ("科威特", 112, 3),
  ("毛里塔尼亚", 155, 28),
  ("黎巴嫩", 200, 69),
  ("阿曼", 188, 20),
  ("约旦", 222, 31),
  ("巴勒斯坦", 158, 0),
  ("巴林", 345, 22),
  ("卡塔尔", 445, 0),
  ("阿联酋", 430, -43),
)

// 标签位置（cm，画布坐标）与对齐，手动避让
#let labpos = (
  (2.02, 4.58, "center"),
  (2.42, 4.98, "west"),
  (2.88, 3.72, "west"),
  (1.55, 2.48, "west"),
  (2.45, 2.48, "west"),
  (1.55, 2.20, "west"),
  (3.74, 4.56, "west"),
  (3.54, 6.63, "west"),
  (5.26, 3.74, "center"),
  (4.98, 3.20, "east"),
  (4.72, 2.44, "center"),
  (5.92, 3.64, "west"),
  (6.92, 4.56, "center"),
  (6.58, 2.92, "center"),
  (7.56, 3.66, "west"),
  (5.88, 2.44, "center"),
  (10.66, 3.46, "west"),
  (13.03, 3.04, "center"),
  (12.55, 1.80, "east"),
)

#let txt(x, y, s, size: 7.4pt, fill: luma(25), anchor: "center", weight: "regular") = {
  draw.content((x * 1cm, y * 1cm), anchor: anchor, text(size: size, fill: fill, weight: weight)[#s])
}

#context canvas({
  import draw: *
  rect((0, 0), (W * 1cm, H * 1cm), fill: white, stroke: none)

  // 网格与刻度
  for v in (-50, 0, 50, 100, 150, 200) {
    line((x0 * 1cm, yy(v) * 1cm), ((x0 + pw) * 1cm, yy(v) * 1cm), stroke: (paint: c-grid, thickness: 0.55pt))
    txt(x0 - 0.12, yy(v), str(v) + "%", size: 7.6pt, anchor: "east")
  }
  for v in (0, 50, 100, 150, 200, 250, 300, 350, 400, 450) {
    line((xx(v) * 1cm, y0 * 1cm), (xx(v) * 1cm, (y0 + ph) * 1cm), stroke: (paint: c-grid, thickness: 0.55pt))
    txt(xx(v), y0 - 0.13, str(v) + "%", size: 7.6pt, anchor: "north")
  }
  // 坐标轴
  line((x0 * 1cm, y0 * 1cm), (x0 * 1cm, (y0 + ph) * 1cm), stroke: (paint: c-axis, thickness: 0.8pt))
  line((x0 * 1cm, y0 * 1cm), ((x0 + pw) * 1cm, y0 * 1cm), stroke: (paint: c-axis, thickness: 0.8pt))

  // 轴标题
  draw.content((0.72cm, (y0 + ph / 2) * 1cm), anchor: "center", ylab)
  txt(x0 + pw / 2, 0.98, "人口增长率", size: 9pt, anchor: "center")

  // 左下密集点群的引线
  line((1.95cm, 2.78cm), (1.78cm, 2.57cm), stroke: (paint: luma(130), thickness: 0.4pt))
  line((2.18cm, 2.77cm), (2.50cm, 2.57cm), stroke: (paint: luma(130), thickness: 0.4pt))
  line((2.25cm, 2.75cm), (2.08cm, 2.29cm), stroke: (paint: luma(130), thickness: 0.4pt))

  // 数据点与中文标签
  for (p, lp) in pts.zip(labpos) {
    let (name, xv, yv) = p
    let px = xx(xv)
    let py = yy(yv)
    circle((px * 1cm, py * 1cm), radius: 0.075cm, fill: c-dot, stroke: none)
    txt(lp.at(0), lp.at(1), name, size: 7.2pt, anchor: lp.at(2))
  }
})
