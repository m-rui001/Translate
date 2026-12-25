// 图 7.1：再生中成虫盘芽基内的信号传导
// 混合图：a 腿成虫盘显微图像序列（栅格保留，含 C0P–C48P、GFP 标注）；b 信号调控示意图（CeTZ 重绘，中文标注）。
#set page(width: 13cm, height: (13 * 1166 / 927) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 927
#let H = 1166
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)

// ===== 配色 =====
#let bg-green = rgb("#b6cfa3")
#let dark-green = rgb("#0b6e2e")
#let mid-green = rgb("#2f9e6a")
#let red = rgb("#e02f19")
#let ink = rgb("#111111")

// 细绿色箭头
#let garrow(x1, y1, x2, y2, lw: 2.6pt) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: lw + dark-green,
    mark: (end: "stealth", scale: 0.7, fill: dark-green))
}

// 红色抑制线（末端垂直横杠）
#let tbar(x1, y1, x2, y2, lw: 4.0pt, bar: 17) = {
  let dx = x2 - x1
  let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  let px = -dy / len
  let py = dx / len
  draw.line(P(x1, y1), P(x2, y2), stroke: lw + rgb("#c9301c"))
  draw.line(P(x2 + px * bar, y2 + py * bar), P(x2 - px * bar, y2 - py * bar), stroke: lw + rgb("#c9301c"))
}

// 点顶六边形（基因节点）
#let hexagon(cx, cy, hw: 42, hh: 40, lab: "", tsize: 12.5pt) = {
  let pts = (
    P(cx, cy - hh), P(cx + hw, cy - hh / 2), P(cx + hw, cy + hh / 2),
    P(cx, cy + hh), P(cx - hw, cy + hh / 2), P(cx - hw, cy - hh / 2),
  )
  draw.line(..pts, close: true, fill: dark-green, stroke: 1.5pt + rgb("#084f21"))
  draw.content(P(cx, cy), text(size: tsize, fill: white, weight: "bold", lab), anchor: "center")
}

// 圆角矩形 + 居中白字
#let boxlab(x0, y0, x1, y1, fill, lines, tsize: 16pt, lh: 1.15) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: none, radius: 0.03)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2),
    text(size: tsize, fill: white, weight: "bold", align(center, lines.at(0))), anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 面板 b 浅绿底板 =====
  draw.rect(P(12, 491), P(912, 1133), fill: bg-green, stroke: none)
  draw.content(P(32, 520), text(size: 13.5pt, fill: ink, weight: "bold", "b"), anchor: "center")

  // ===== 顶层：JNK 信号 =====
  draw.rect(P(227, 502), P(645, 563), fill: dark-green, stroke: none)
  draw.content(P(436, 532.5), text(size: 22pt, fill: white, weight: "bold", "JNK 信号"), anchor: "center")

  // ===== 三个 PcG 节点 =====
  for (cx, cy) in ((110.5, 665), (368, 673.5), (792, 665)) {
    draw.circle(P(cx, cy), radius: (82 * u, 39 * u), fill: red, stroke: none)
    draw.content(P(cx, cy), text(size: 20pt, fill: white, weight: "bold", "PcG"), anchor: "center")
  }

  // ===== 三个基因节点（六边形） =====
  hexagon(220, 768, lab: "DPP")
  hexagon(550, 768, lab: "UPD")
  hexagon(690, 768, lab: "WG")

  // ===== 三条信号通路 =====
  boxlab(30, 827, 273, 891, mid-green, ("Dpp 信号",))
  boxlab(285, 828, 626, 892, mid-green, ("JAK-STAT 信号",))
  boxlab(642, 828, 897, 892, mid-green, ("Wg 信号",))

  // ===== 下游效应 =====
  boxlab(33, 931, 278, 995, mid-green, ("伤口闭合",), tsize: 15.5pt)
  draw.rect(P(290, 952), P(894, 1015), fill: mid-green, stroke: none, radius: 0.03)
  draw.content(P(592, 969), text(size: 15pt, fill: white, weight: "bold", "再生细胞增殖"), anchor: "center")
  draw.content(P(592, 1000), text(size: 15pt, fill: white, weight: "bold", "芽基形成"), anchor: "center")
  boxlab(459, 1059, 738, 1123, mid-green, ("组织模式化",), tsize: 15.5pt)

  // ===== 红色抑制连接：JNK 信号 ⊣ PcG =====
  tbar(204, 533, 132, 598)        // 左
  tbar(369.5, 570, 369.5, 618)    // 中（垂直）
  tbar(668, 530, 740, 602)        // 右
  // PcG ⊣ DPP / UPD / WG
  tbar(136, 712, 183, 743)
  tbar(455, 702, 506, 739)
  tbar(778, 715, 737, 743)

  // ===== 绿色激活箭头 =====
  garrow(228, 568, 228, 724)      // JNK → DPP
  garrow(548, 568, 548, 724)      // JNK → UPD
  garrow(642, 574, 682, 722)      // JNK → WG
  garrow(220, 806, 220, 826, lw: 2.2pt)   // DPP → Dpp 信号
  garrow(550, 806, 550, 826, lw: 2.2pt)   // UPD → JAK-STAT 信号
  garrow(690, 806, 690, 826, lw: 2.2pt)   // WG → Wg 信号
  garrow(151, 894, 151, 929)      // Dpp 信号 → 伤口闭合
  garrow(455, 895, 455, 950)      // JAK-STAT 信号 → 增殖/芽基
  garrow(759, 895, 759, 950)      // Wg 信号 → 增殖/芽基
  garrow(592, 1018, 592, 1057)    // 增殖/芽基 → 组织模式化
})

// ===== 面板 a：显微图像序列（保留原图，含 C0P–C48P、GFP 标注） =====
#place(top + left, dx: 0cm, dy: 0cm, image("fig_7_1_a.png", width: 13cm))
