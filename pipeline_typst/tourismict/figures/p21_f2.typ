// =====================================================================
// p21_f2 —— 基于领导力的网络图（CeTZ 手工重绘近似）
// 原图：pipeline_typst/tourismict/figures/p21_f2.png（1089×648 px）
// 2×2 面板：High Tatras / Liptov 在 1995 与 2015 年的领导力网络；
// 黑色圆点为关键领导行动者（附标签），蓝色方块为成员组织，
// 灰色有向细线表示领导/协作关系。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1089×648，宽 15.5 cm
#let u = 15.5 / 1089
#set page(width: 15.5cm, height: 648 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let hubc = rgb("#111111")
#let blue = rgb("#8fb3d9")
#let edg = rgb("#9a9a9a")

// 单个面板
#let panel(x0, y0, x1, y1, title, year, hubs, nleaf, seed) = {
  let w = x1 - x0
  let h = y1 - y0
  // 标题（含年份，置于框内顶部）
  draw.content(P((x0 + x1) / 2, y0 + 15), anchor: "center",
    text(size: 9.6pt, weight: "bold", fill: ink, title + " (" + year + ")"))
  // 外框与标题下分隔线
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: 0.8pt + rgb("#9a9a9a"))
  draw.line(P(x0, y0 + 30), P(x1, y0 + 30), stroke: 0.6pt + rgb("#9a9a9a"))
  // 蓝色成员组织（伪随机但确定的网格散布）
  for i in range(nleaf) {
    let px = x0 + 14 + calc.rem(i * 53 + seed * 17, w - 28)
    let py = y0 + 44 + calc.rem(i * 37 + seed * 29, h - 58)
    let hit = calc.rem(i + seed, hubs.len())
    let (hx, hy, _) = hubs.at(hit)
    draw.line(P(px, py), P(hx, hy), stroke: 0.45pt + edg,
      mark: (end: "stealth", fill: edg, scale: 0.45))
    draw.rect(P(px - 3, py - 3), P(px + 3, py + 3), fill: blue, stroke: none)
  }
  // 黑色关键行动者与标签
  for (hx, hy, lab) in hubs {
    draw.circle(P(hx, hy), radius: 5.2 * u, fill: hubc, stroke: none)
    if lab.len() > 0 {
      draw.content(P(hx + 7, hy - 2), anchor: "west", text(size: 4.0pt, fill: rgb("#333333"), lab))
    }
  }
  // 枢纽之间的强连接
  for i in range(hubs.len()) {
    for j in range(i + 1, hubs.len()) {
      if calc.rem(i + j + seed, 2) == 0 {
        let (ax, ay, _) = hubs.at(i)
        let (bx, by, _) = hubs.at(j)
        draw.line(P(ax, ay), P(bx, by), stroke: 0.7pt + rgb("#555555"),
          mark: (end: "stealth", fill: rgb("#555555"), scale: 0.55))
      }
    }
  }
}

// 各面板枢纽：(x, y, 标签)
#let hubs-tl = ((330, 215, "地方旅游协会"), (220, 185, "市镇 1"), (410, 170, "市镇 2"), (300, 262, "市镇 3"))
#let hubs-tr = ((890, 210, "地方旅游协会"), (800, 185, "市镇 1"), (970, 165, "市镇 2"), (870, 268, "市镇 3"), (760, 245, "TMR"))
#let hubs-bl = ((300, 495, "地方旅游协会 3"), (210, 458, "地方旅游协会 2"), (410, 468, "市镇 1"), (340, 552, "市镇 2"), (170, 518, "地方旅游协会 1"))
#let hubs-br = ((860, 495, "地方旅游协会"), (780, 458, "市镇 1"), (960, 468, "TMR"), (890, 552, "DMO"), (720, 518, "市镇 2"))

#context canvas({
  draw.rect(P(0, 0), P(1089, 648), fill: white, stroke: none)
  panel(68, 75, 530, 315, "高塔特拉", "1995", hubs-tl, 58, 1)
  panel(560, 75, 1022, 315, "高塔特拉", "2015", hubs-tr, 62, 4)
  panel(68, 352, 530, 600, "利普托夫", "1995", hubs-bl, 56, 7)
  panel(560, 352, 1022, 600, "利普托夫", "2015", hubs-br, 60, 10)
})
