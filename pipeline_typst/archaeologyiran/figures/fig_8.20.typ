// =====================================================================
// 图 8.20 —— 铜石并用时代—青铜时代遗址动物群构成（NISP 与 WISP）
// 原图：figures/fig_8.20.jpg（1113×382）
// 说明：左右两个 100% 堆叠柱状图（左 NISP，右 WISP），各含 6 处遗址，
//       每柱按 8 个动物类别自下而上堆叠；右侧为图例。
//       坐标按原图像素量取，y 轴翻转。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1113
#let H = 382
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.6pt, lang: "zh", region: "cn")

// 8 个动物类别（自下而上）及颜色
#let cats = (
  ("绵羊 & 山羊", rgb("#5c80b2")),
  ("牛", rgb("#9d4b45")),
  ("猪", rgb("#8fae53")),
  ("马科动物", rgb("#6d5c90")),
  ("狗", rgb("#5d9ba2")),
  ("野生 ungulates", rgb("#d08c3d")),
  ("野生 carnivores", rgb("#a4b2d0")),
  ("其他 类群", rgb("#d3a2a2")),
)

#let sites = (
  ("泰佩·哈桑卢", "泰佩·哈桑卢"),
  ("库尔泰佩", "库尔泰佩"),
  ("哈夫塔万泰佩", "哈夫塔万泰佩"),
  ("奥夫丘拉尔泰佩", "奥夫丘拉尔泰佩"),
  ("科赫内帕斯加赫", "科赫内帕斯加赫\nTepesi"),
  ("科赫内泰佩", "科赫内泰佩"),
)

// 左图 NISP 各柱分量（%）
#let nisp = (
  (72, 19, 0, 1, 0, 0.5, 0.5, 7),
  (68, 24, 0, 3, 0, 3.5, 0.5, 1),
  (58, 30, 0, 3.5, 0, 8, 0.3, 0.2),
  (77, 21, 0, 0.7, 0, 0.5, 0.3, 0.5),
  (65, 24, 6, 1.5, 1.5, 0.5, 0.5, 0.5),
  (68, 21, 5, 3, 0.5, 2, 0.5, 0),
)
// 右图 WISP 各柱分量（%）
#let wisp = (
  (39, 57, 0, 1, 0.5, 0.5, 0.5, 1.5),
  (39, 36, 0, 12, 0, 13, 0, 0),
  (30, 52, 0, 8, 0, 10, 0, 0),
  (52, 48, 0, 0, 0, 0, 0, 0),
  (41, 51, 5, 0, 0.5, 1, 0.5, 1),
  (42, 45, 5, 0.5, 0.5, 6, 0.5, 0.5),
)

#let ybase = 345
#let ytop = 32
#let yv(v) = ybase - v * (ybase - ytop) / 100

// 绘制一根堆叠柱：cx 为中心 x，vals 为 8 段百分比
#let stackbar(cx, vals) = {
  let acc = 0.0
  for (i, v) in vals.enumerate() {
    if v > 0 {
      let y0 = yv(acc)
      let y1 = yv(acc + v)
      draw.rect(P(cx - 15.5, y1), P(cx + 15.5, y0), fill: cats.at(i).at(1), stroke: (paint: white, thickness: 0.25pt))
    }
    acc += v
  }
}

// 面板坐标
#let panels = (
  (x0: 62, x1: 515, title: "可鉴定标本数", centers: (77, 153, 229, 305, 380.5, 456.5), data: nisp),
  (x0: 580, x1: 1015, title: "WISP", centers: (590.5, 667, 744, 820.5, 897.5, 974), data: wisp),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  for pan in panels {
    // 标题
    draw.content(P((pan.x0 + pan.x1) / 2, 12), text(size: 8.4pt, weight: "bold")[#pan.title], anchor: "center")
    // 纵轴刻度与标签（每 10%）
    for k in range(0, 101, step: 10) {
      let yy = yv(k)
      draw.line(P(pan.x0 - 4, yy), P(pan.x0, yy), stroke: (paint: rgb("#555555"), thickness: 0.5pt))
      draw.content(P(pan.x0 - 7, yy), text(size: 5.8pt)[#k%], anchor: "east")
    }
    // 轴线
    draw.line(P(pan.x0, ytop), P(pan.x0, ybase), stroke: (paint: rgb("#555555"), thickness: 0.5pt))
    draw.line(P(pan.x0, ybase), P(pan.x1, ybase), stroke: (paint: rgb("#555555"), thickness: 0.5pt))
    // 柱与站点标签
    for (i, cx) in pan.centers.enumerate() {
      stackbar(cx, pan.data.at(i))
      let name = sites.at(i).at(1)
      // 标签逐行居中（"Kohneh Pasgah\nTepesi" 分两行）
      let lines = name.split("\n")
      for (li, line) in lines.enumerate() {
        draw.content(P(cx, ybase + 17 + li * 12 - (lines.len() - 1) * 6), text(size: 5.4pt)[#line], anchor: "center")
      }
    }
  }

  // ---------------- 图例 ----------------
  let lx = 1029
  for (i, c) in cats.enumerate() {
    // 原图图例自上而下为 Other taxa → Sheep & goat，此处按倒序排列
    let idx = 7 - i
    let ly = 116 + i * 29
    draw.rect(P(lx, ly), P(lx + 10, ly + 10), fill: cats.at(idx).at(1), stroke: none)
    draw.content(P(lx + 15, ly + 5), text(size: 5.6pt)[#cats.at(idx).at(0)], anchor: "west")
  }
})
