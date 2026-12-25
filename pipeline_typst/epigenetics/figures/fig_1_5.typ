// 图 1.5：组蛋白修饰的组合相互作用（Suvar3-9/HP1/H3K9me3 与 Suvar4-20/H4K20me3）
#set page(width: 12cm, height: (12 * 2019 / 1508) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1508
#let H = 2019
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let yel = rgb("#f5ec4e")
#let org = rgb("#f4794a")
#let blu = rgb("#a5c9ed")
#let pur = rgb("#b9a9c9")
#let grn = rgb("#bfe0b0")

// 圆角斑块（胶囊形圆角矩形，用于蛋白形状示意）
#let blob(x1, y1, x2, y2, fill-col, r: 80) = {
  draw.rect(P(x1, y1), P(x2, y2), radius: r * u, fill: fill-col, stroke: 1.8pt + ink)
}

// HP1 蛋白形状：以 5 段三次贝塞尔拼成闭合梨形
// (cx,cy) 为参考中心，sx/sy 为横纵缩放
#let hp1(cx, cy, sx: 1.0, sy: 1.0) = {
  let Q(px, py) = P(cx + (px - 840) * sx, cy + (py - 385) * sy)
  // 依次给出 起点/终点/控制点1/控制点2（cetz bezier 参数顺序：start, end, ctrl1, ctrl2）
  let seg(a, b, c1, c2) = {
    draw.bezier(Q(..a), Q(..b), Q(..c1), Q(..c2))
  }
  draw.merge-path(fill: rgb("#f2ef7a"), stroke: 1.8pt + ink, close: true, {
    seg((760, 250), (1005, 400), (850, 250), (980, 300))
    seg((1005, 400), (930, 535), (1020, 470), (985, 530))
    seg((930, 535), (770, 500), (880, 545), (820, 515))
    seg((770, 500), (670, 410), (725, 490), (690, 470))
    seg((670, 410), (760, 250), (665, 360), (700, 275))
  })
}

// 弯箭头（三次贝塞尔 + 箭头端；参数顺序 start,end,ctrl1,ctrl2）
#let carrow(p0, p3, p1, p2) = {
  draw.bezier(P(..p0), P(..p3), P(..p1), P(..p2),
    stroke: (paint: ink, thickness: 1.8pt), mark: (end: "stealth", scale: 0.65, fill: ink))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  draw.content(P(755, 33), text(size: 8.8pt, fill: rgb("#1f3d6b"), "组蛋白修饰的组合相互作用"), anchor: "center")

  // ===== 上半部分：Suvar3-9h1/h2 催化 H3K9me3 =====
  draw.content(P(755, 126), text(size: 7.5pt, "组蛋白甲基转移酶 Suvar3-9h1 和 Suvar3-9h2 催化"), anchor: "center")
  draw.content(P(755, 162), text(size: 7.5pt, "着丝粒周围异染色质中组蛋白 H3 第 9 位赖氨酸的三甲基化"), anchor: "center")

  // Suvar3-9 双斑块（h2 在后偏右，h1 在前偏左）
  blob(258, 285, 430, 530, yel, r: 80)
  blob(130, 250, 355, 555, yel, r: 105)
  draw.content(P(232, 385), text(size: 7.1pt, weight: "bold", "Suvar3-9h1"), anchor: "center")
  draw.content(P(398, 385), text(size: 7.5pt, weight: "bold", "h2"), anchor: "center")

  // HP1 蛋白
  hp1(840, 385)
  draw.content(P(884, 366), text(size: 7.5pt, weight: "bold", "HP1"), anchor: "center")
  draw.content(P(884, 398), text(size: 7.5pt, weight: "bold", "蛋白"), anchor: "center")

  // H3K9me3 橙色斑块 + K9 标记 + DNA 线
  blob(690, 500, 808, 600, org, r: 26)
  draw.content(P(748, 548), text(size: 7.5pt, weight: "bold")[(me)#sub[3]], anchor: "center")
  draw.line(P(748, 600), P(700, 626), stroke: 1.2pt + ink)
  draw.content(P(686, 614), text(size: 7.5pt, "K9"), anchor: "center")
  draw.line(P(700, 630), P(700, 672), stroke: 1.8pt + ink)
  draw.line(P(440, 656), P(885, 656), stroke: 2.2pt + ink)

  // 组蛋白 H3 椭球
  draw.circle(P(1195, 656), radius: (300 * u, 160 * u), fill: blu, stroke: 1.8pt + ink)
  draw.content(P(1195, 656), text(size: 8.4pt, weight: "bold", "组蛋白 H3"), anchor: "center")

  // Suvar → K9me3 弯箭头
  carrow((505, 428), (652, 508), (570, 435), (620, 470))

  // 说明段落
  draw.content(P(755, 842), text(size: 7.5pt, "组蛋白 H3 第 9 位赖氨酸的三甲基化是一种招募信号，"), anchor: "center")
  draw.content(P(755, 878), text(size: 7.5pt, "HP1 通过其染色质结构域在着丝粒周围异染色质中被招募"), anchor: "center")

  // ===== 下半部分：Suvar4-20h1/h2 与 HP1 的互作 =====
  draw.content(P(995, 1058), text(size: 7.5pt, "两种不同的组蛋白甲基化酶复合物"), anchor: "center")
  draw.content(P(995, 1092), text(size: 7.5pt, "之间的相互作用"), anchor: "center")

  // HP1 蛋白（下方，略小）
  hp1(660, 1190, sx: 0.86, sy: 0.92)
  draw.content(P(650, 1152), text(size: 7.5pt, weight: "bold", "HP1"), anchor: "center")
  draw.content(P(650, 1184), text(size: 7.5pt, weight: "bold", "蛋白"), anchor: "center")

  // 下方 H3K9me3 橙色斑块
  blob(730, 1252, 852, 1348, org, r: 26)
  draw.content(P(790, 1298), text(size: 7.5pt, weight: "bold")[(me)#sub[3]], anchor: "center")
  draw.line(P(790, 1348), P(740, 1376), stroke: 1.2pt + ink)
  draw.content(P(734, 1364), text(size: 7.5pt, "K9"), anchor: "center")
  draw.line(P(740, 1382), P(740, 1434), stroke: 1.8pt + ink)
  draw.line(P(650, 1420), P(900, 1420), stroke: 2.2pt + ink)

  // 下方组蛋白 H3 椭球
  draw.circle(P(1185, 1420), radius: (300 * u, 155 * u), fill: blu, stroke: 1.8pt + ink)
  draw.content(P(1190, 1424), text(size: 8.4pt, weight: "bold", "组蛋白 H3"), anchor: "center")

  // Suvar4-20 紫斑块（h2 在后，h1 在前）
  blob(465, 1300, 620, 1545, pur, r: 72)
  blob(315, 1245, 520, 1585, pur, r: 100)
  draw.content(P(412, 1335), text(size: 7.1pt, weight: "bold", "Suvar4-20h1"), anchor: "center")
  draw.content(P(582, 1352), text(size: 7.5pt, weight: "bold", "h2"), anchor: "center")

  // 下方 H4K20me3 橙色斑块
  blob(765, 1560, 918, 1668, org, r: 26)
  draw.content(P(840, 1612), text(size: 7.5pt, weight: "bold")[(me)#sub[3]], anchor: "center")
  draw.line(P(840, 1668), P(785, 1692), stroke: 1.2pt + ink)
  draw.content(P(772, 1678), text(size: 7.5pt, "K20"), anchor: "center")
  draw.line(P(785, 1696), P(785, 1750), stroke: 1.8pt + ink)
  draw.line(P(690, 1745), P(1130, 1745), stroke: 2.2pt + ink)

  // Suvar4-20 → K20me3 弯箭头
  carrow((630, 1480), (790, 1555), (690, 1565), (755, 1600))

  // 组蛋白 H4 椭球
  draw.circle(P(412, 1745), radius: (300 * u, 138 * u), fill: grn, stroke: 1.8pt + ink)
  draw.content(P(415, 1748), text(size: 8.4pt, weight: "bold", "组蛋白 H4"), anchor: "center")

  // 底部说明
  draw.content(P(940, 1915), text(size: 7.5pt, "组蛋白甲基转移酶 Suvar4-20h1 和 Suvar4-20h2 被招募"), anchor: "center")
  draw.content(P(940, 1951), text(size: 7.5pt, "并催化组蛋白 H4 第 20 位赖氨酸的三甲基化"), anchor: "center")
})
