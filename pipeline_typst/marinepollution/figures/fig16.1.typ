// =====================================================================
// 图 16.1 —— 世界海洋塑料排放量排名前 20 的河流
// 原图：figures/fig16.1.jpg（1345×808 px，书内英文原图）
// 柱状图：纵轴为河流入海塑料质量输入中点估计值（t/yr，0–350000），
// 横轴 20 条河流，顶部按 2019 年世界银行经济体收入分类分组（UM / LM /
// U/LM / H），底部按国家/地区分组；细红框为分组表格线。
// 全部用 CeTZ 手绘，坐标取原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let px-w = 1345
#let px-h = 838
#let u = W / px-w
#let P(x, y) = (x * u, -y * u)
#let L(v) = v * u * 1cm

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let c-ink = rgb("#1a1a1a")
#let c-blue = rgb("#4a7fbb")
#let c-red = rgb("#df3b3b")
#let c-grid = rgb("#d8d8d8")

// 河流名、柱顶像素 y（按原图逐柱量取；基线 y=477，每 50000 对应 55 px）
#let rivers = (
  ("长江", 102), ("西江", 396), ("黄浦江", 432), ("东江", 457),
  ("珠江", 463), ("韩江", 464), ("布兰塔斯河", 435), ("梭罗河", 442),
  ("塞拉尤河", 459), ("普罗戈河", 464), ("克罗斯河", 434), ("伊莫河", 454),
  ("夸伊博河", 465), ("恒河", 348), ("亚马孙河", 435), ("帕西格河", 435),
  ("伊洛瓦底江", 439), ("湄公河", 453), ("马格达莱纳河", 461), ("淡水河", 462),
)
#let centers = (261, 316, 372, 426, 482, 537, 592, 647, 703, 758, 814, 869, 923, 979, 1034, 1090, 1145, 1200, 1256, 1311)

// 顶部/底部表格的分组文字
#let top-groups = (
  (230, 566, [中上收入（UM）]), (566, 786, [中低收入（LM）]),
  (786, 950, [中低收入]), (950, 1007, [中低 \ 收入]), (1007, 1063, [中上 \ 收入]),
  (1063, 1115, [中低 \ 收入]), (1115, 1170, [中低 \ 收入]), (1170, 1226, [中高 \ 中低]),
  (1226, 1283, [中上 \ 收入]), (1283, 1340, [高 \ 收入]),
)
#let bot-groups = (
  (233, 566, "中国"), (566, 787, "印度尼西亚"), (787, 953, "尼日利亚"),
  (953, 1008, "印度"), (1008, 1065, [南美洲#super[^]]),
  (1065, 1119, "菲律宾"), (1119, 1173, "缅甸"),
  (1173, 1229, [东南亚#super[^#super[^]]]), (1229, 1286, "哥伦比亚"),
  (1286, 1340, "台湾"),
)

#context canvas({
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)

  // ---------- 水平网格线与纵轴 ----------
  // 0–350000，每 50000 一格；基线 y=477，每格 55 px
  for k in range(8) {
    let y = 477 - k * 55
    draw.line(P(233, y), P(1318, y), stroke: (paint: if k == 0 { rgb("#888888") } else { c-grid }, thickness: if k == 0 { 0.9pt } else { 0.5pt }))
    draw.line(P(228, y), P(233, y), stroke: (paint: c-ink, thickness: 0.6pt))
    draw.content(P(222, y), anchor: "east", text(size: 8.2pt, fill: c-ink, str(k * 50000)))
  }
  // 纵轴线（从 350000 到基线）
  draw.line(P(233, 82), P(233, 477), stroke: (paint: c-ink, thickness: 0.9pt))
  // 纵轴标题（两行，旋转 -90°）
  draw.content(P(62, 290), anchor: "center",
    text(size: 9pt, fill: c-ink, rotate(-90deg, reflow: true)[中点质量输入估计\*（吨/年）]))

  // ---------- 20 根柱子 ----------
  for (i, (name, y0)) in rivers.enumerate() {
    let cx = centers.at(i)
    draw.rect(P(cx - 8.5, y0), P(cx + 8.5, 477), fill: c-blue, stroke: none)
  }

  // ---------- 河流名（旋转 -90°，位于基线下方） ----------
  for (i, (name, _)) in rivers.enumerate() {
    let cx = centers.at(i)
    draw.content(P(cx, 528), anchor: "center",
      text(size: 7.4pt, fill: c-ink, rotate(-90deg, reflow: true, name)))
  }

  // ---------- 顶部：表格标题与收入分类 ----------
  draw.content(P(116, 23), anchor: "center",
    text(size: 9.2pt, fill: c-ink, [世界银行经济体]))
  draw.content(P(116, 50), anchor: "center",
    text(size: 9.2pt, fill: c-ink, [分类（2019）]))
  for (x0, x1, lab) in top-groups {
    draw.content(P((x0 + x1) / 2, 41), anchor: "center",
      align(center, text(size: 7.4pt, fill: c-ink, lab)))
  }

  // ---------- 底部：国家/地区分组 ----------
  // 分组名大多旋转 -90°（China / Indonesia / Nigeria 水平放置）
  for (i, (x0, x1, lab)) in bot-groups.enumerate() {
    let cx = (x0 + x1) / 2
    if i <= 2 {
      draw.content(P(cx, 654), anchor: "center", text(size: 8.6pt, fill: c-ink, lab))
    } else {
      draw.content(P(cx, 654), anchor: "center",
        text(size: 7.4pt, fill: c-ink, rotate(-90deg, reflow: true, lab)))
    }
  }

  // ---------- 行标签 ----------
  draw.content(P(18, 537), anchor: "west", text(size: 9.6pt, fill: c-ink)[河流流域])
  draw.content(P(18, 640), anchor: "west", text(size: 9.6pt, fill: c-ink)[国家/地区])

  // ---------- 红色分组表格线（与原图位置一致） ----------
  let rs = (paint: c-red, thickness: 0.9pt)
  // 顶部表头上下横线
  draw.line(P(44, 6), P(1340, 6), stroke: rs)
  draw.line(P(44, 76), P(1340, 76), stroke: rs)
  // 表头内的竖向分隔
  for x in (566, 786, 950, 1007, 1063, 1115, 1170, 1226, 1283, 1340) {
    draw.line(P(x, 6), P(x, 76), stroke: rs)
  }
  // 底部国家行上下横线
  draw.line(P(44, 608), P(1340, 608), stroke: rs)
  draw.line(P(44, 700), P(1340, 700), stroke: rs)
  // 国家行竖向分隔
  for x in (233, 566, 787, 953, 1008, 1065, 1119, 1173, 1229, 1286, 1340) {
    draw.line(P(x, 608), P(x, 700), stroke: rs)
  }
  // 贯穿图表区的分组竖线（分类列与对应河流/国家范围）
  for (x, ytop) in ((233, 477), (566, 76), (786, 76), (950, 76), (1007, 76),
                    (1063, 76), (1115, 76), (1170, 76), (1226, 76), (1283, 76)) {
    draw.line(P(x, ytop), P(x, 608), stroke: rs)
  }
})
