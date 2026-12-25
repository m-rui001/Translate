// 图 8.6：癌症中 PcG（PRC2）活性的改变
// 三栏：EZH2 缺失、EZH2 过表达、UTX 突变，比较 H3K27me3 水平与下游基因表达状态。
#set page(width: 13cm, height: (13 * 493 / 1402) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1402
#let H = 493
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)

// ===== 配色 =====
#let ink = rgb("#111111")
#let grey-fill = rgb("#d9d9d9")
#let grey-line = rgb("#a8a8a8")
#let orange = rgb("#e8771e")
#let eed-fill = rgb("#d3e0f0")
#let eed-ink = rgb("#1a2a44")
#let red = rgb("#d9241b")
#let utx-blue = rgb("#5b9bd5")
#let x-coral = rgb("#f08a70")

// ===== 通用图元 =====
// 椭圆（用 circle + 半径二元组实现）
#let ell(cx, cy, rx, ry, fill, stroke: none, dash: "dashed") = {
  if stroke == none {
    draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: fill, stroke: none)
  } else {
    draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: fill,
      stroke: (paint: stroke, thickness: 0.9pt, dash: dash))
  }
}

// 圆（半径单位为原图像素）
#let dot(cx, cy, r, col) = {
  draw.circle(P(cx, cy), radius: r * u, fill: col, stroke: none)
}

// 斜叉（淡珊瑚色，表示失活）
#let cross(cx, cy, rx, ry, lw: 2.2pt) = {
  draw.line(P(cx - rx, cy - ry), P(cx + rx, cy + ry), stroke: lw + x-coral)
  draw.line(P(cx - rx, cy + ry), P(cx + rx, cy - ry), stroke: lw + x-coral)
}

// 小红色 ×（阻断标记）
#let redx(cx, cy, s: 9, lw: 2.2pt) = {
  draw.line(P(cx - s, cy - s), P(cx + s, cy + s), stroke: lw + red)
  draw.line(P(cx - s, cy + s), P(cx + s, cy - s), stroke: lw + red)
}

// 核小体：灰色组蛋白八聚体 + 缠绕 DNA + 伸出尾巴
#let nuc(cx, cy: 325) = {
  let r = 26
  // 组蛋白尾巴（灰）
  draw.bezier(P(cx - 12, cy - 20), P(cx - 22, cy - 34), P(cx - 30, cy - 30), P(cx - 38, cy - 38),
    stroke: 2.4pt + grey-line)
  draw.bezier(P(cx - 18, cy + 18), P(cx - 28, cy + 30), P(cx - 34, cy + 26), P(cx - 44, cy + 34),
    stroke: 2.4pt + grey-line)
  draw.bezier(P(cx + 18, cy + 18), P(cx + 28, cy + 32), P(cx + 36, cy + 28), P(cx + 44, cy + 36),
    stroke: 2.4pt + grey-line)
  // 核心颗粒
  draw.circle(P(cx, cy), radius: r * u, fill: grey-fill, stroke: 1pt + rgb("#bdbdbd"))
  // DNA 缠绕（两条斜线）
  draw.line(P(cx - 17, cy + 24), P(cx - 2, cy - 26), stroke: 2.2pt + ink)
  draw.line(P(cx - 1, cy + 26), P(cx + 14, cy - 24), stroke: 2.2pt + ink)
}

// 一段染色质：水平连接 DNA + 一排核小体
#let chromatin(xs, cy: 325) = {
  draw.line(P(xs.first() - 42, cy + 14), P(xs.last() + 40, cy + 14), stroke: 2.2pt + ink)
  for x in xs { nuc(x, cy: cy) }
}

// H3K27me3 标记（三个红点立于核小体顶端）
#let me3mark(cx, base-y: 300) = {
  // 主茎从核小体顶部伸出
  draw.line(P(cx, base-y), P(cx, base-y - 14), stroke: 1.8pt + grey-line)
  draw.line(P(cx, base-y - 10), P(cx - 12, base-y - 20), stroke: 1.8pt + grey-line)
  draw.line(P(cx, base-y - 10), P(cx + 12, base-y - 20), stroke: 1.8pt + grey-line)
  dot(cx, base-y - 20, 6.3, red)
  dot(cx - 15, base-y - 26, 6.3, red)
  dot(cx + 15, base-y - 26, 6.3, red)
}

// PRC2 复合物（三个亚基椭圆 + 虚线外框）
#let prc2(cx, cy, ezh2-col, label-col: white, fill-outer: rgb("#fbece1")) = {
  // 虚线外框
  ell(cx, cy + 4, 92, 58, fill-outer, stroke: rgb("#333333"), dash: "dashed")
  // SUZ12（橙）
  ell(cx - 38, cy + 4, 44, 30, orange)
  // EED（浅蓝）
  ell(cx + 32, cy - 2, 40, 27, eed-fill)
  // EZH2（灰或红）
  ell(cx - 4, cy + 41, 46, 26, ezh2-col)
  // 亚基名称（最后绘制，避免被相邻椭圆遮挡）
  draw.content(P(cx - 38, cy + 2), text(size: 5.6pt, fill: white, weight: "bold", "SUZ12"), anchor: "center")
  draw.content(P(cx + 32, cy - 3), text(size: 5.8pt, fill: eed-ink, "EED"), anchor: "center")
  draw.content(P(cx - 4, cy + 41), text(size: 5.9pt, fill: label-col, weight: "bold", "EZH2"), anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 第一栏：EZH2 缺失 ============
  draw.content(P(200, 26), text(size: 9.6pt, fill: ink, weight: "bold", "EZH2 缺失"), anchor: "center")
  prc2(120, 133, rgb("#8c8c8c"), fill-outer: rgb("#ececec"))
  cross(120, 140, 96, 68, lw: 2.4pt)
  // 箭头（被红 × 阻断）
  draw.bezier(P(207, 188), P(230, 198), P(232, 222), P(230, 245),
    stroke: 2pt + ink, mark: (end: "stealth", scale: 0.75, fill: ink))
  redx(221, 200, s: 9)
  // 染色质与启动子
  chromatin((91.5, 190.5, 287.5, 379.5))
  draw.line(P(396, 338), P(396, 232), stroke: 2.4pt + ink)
  draw.line(P(396, 232), P(440, 232), stroke: 2.4pt + ink,
    mark: (end: "stealth", scale: 0.8, fill: ink))
  // 底部说明
  draw.content(P(12, 388), text(size: 7.2pt, fill: ink, "H3K27me3 水平降低"), anchor: "west")
  draw.content(P(12, 416), text(size: 7.2pt, fill: ink, "促进细胞生长和侵袭的基因"), anchor: "west")
  draw.content(P(12, 444), text(size: 7.2pt, fill: ink, "解除沉默"), anchor: "west")

  // ============ 第二栏：EZH2 过表达 ============
  draw.content(P(755, 26), text(size: 9.6pt, fill: ink, weight: "bold", "EZH2 过表达"), anchor: "center")
  prc2(647, 133, red)
  prc2(885, 133, red)
  // 箭头指向染色质
  draw.bezier(P(742, 160), P(754, 172), P(756, 186), P(753, 205),
    stroke: 2pt + ink, mark: (end: "stealth", scale: 0.75, fill: ink))
  draw.content(P(755, 228), text(size: 6.6pt, fill: red, "H3K27me3"), anchor: "center")
  // 染色质、甲基化标记与抑制性启动子
  chromatin((623.5, 722.5, 819.5, 911.5))
  me3mark(623.5)
  me3mark(722.5)
  me3mark(819.5)
  draw.line(P(915, 342), P(915, 240), stroke: 2.6pt + orange)
  draw.line(P(915, 240), P(945, 240), stroke: 2.6pt + orange)
  draw.line(P(945, 240), P(945, 258), stroke: 2.6pt + orange)

  // ============ 第三栏：UTX 突变 ============
  draw.content(P(1182, 26), text(size: 9.6pt, fill: ink, weight: "bold", "UTX 突变"), anchor: "center")
  // UTX 椭圆与失活斜叉
  ell(1085, 132, 56, 42, utx-blue)
  cross(1085, 134, 60, 46, lw: 2.4pt)
  draw.content(P(1085, 132), text(size: 8pt, fill: white, weight: "bold", "UTX"), anchor: "center")
  // 去甲基化箭头（被阻断）与游离的红点（甲基）
  draw.bezier(P(1152, 150), P(1170, 196), P(1210, 190), P(1245, 133),
    stroke: 2.2pt + ink, mark: (end: "stealth", scale: 0.75, fill: ink))
  redx(1226, 186, s: 9)
  dot(1297, 127, 6, red)
  dot(1279, 148, 6, red)
  dot(1309, 156, 6, red)
  draw.content(P(1180, 228), text(size: 6.6pt, fill: red, "H3K27me3"), anchor: "center")
  // 染色质、持续的甲基化标记与抑制性启动子
  chromatin((1055.5, 1153.5, 1248.5, 1343.5))
  me3mark(1055.5)
  me3mark(1153.5)
  me3mark(1248.5)
  draw.line(P(1310, 342), P(1310, 240), stroke: 2.6pt + orange)
  draw.line(P(1310, 240), P(1340, 240), stroke: 2.6pt + orange)
  draw.line(P(1340, 240), P(1340, 258), stroke: 2.6pt + orange)
  // 共享的底部说明（第二、三栏）
  draw.content(P(770, 388), text(size: 7.2pt, fill: ink, "H3K27me3 水平升高"), anchor: "west")
  draw.content(P(770, 416), text(size: 7.2pt, fill: ink, "抑癌基因沉默"), anchor: "west")
  draw.content(P(770, 444), text(size: 7.2pt, fill: ink, "发育程序被破坏"), anchor: "west")
})
