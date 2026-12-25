// ============================================================
// 图 43.1 —— 实验设计（Experimental design）总体结构：
// 总体 → 抽样 → 参与者 → 分组/条件 → 结果测量，以及自变量/因变量
// 与干扰因素（Nuisance factors）的位置
// 原图：figures/fig_43_1.png（1520×764 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1520
#let H = 764
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1c1c1c")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en", size: 10.2pt)

// 直箭头
#let arr(x1, y1, x2, y2, t: 2pt) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: ink, thickness: t),
    mark: (end: "stealth", size: 3.6pt))
}
// 火柴人
#let stick(cx, cy, s: 1) = {
  draw.circle(P(cx, cy - 34 * s), radius: 27 * s * u, fill: white, stroke: (paint: ink, thickness: 2.6pt))
  draw.line(P(cx, cy - 7 * s), P(cx, cy + 62 * s), stroke: (paint: ink, thickness: 2.6pt))
  draw.line(P(cx - 40 * s, cy + 30 * s), P(cx + 40 * s, cy + 26 * s), stroke: (paint: ink, thickness: 2.6pt))
  draw.line(P(cx, cy + 62 * s), P(cx - 26 * s, cy + 118 * s), stroke: (paint: ink, thickness: 2.6pt))
  draw.line(P(cx, cy + 62 * s), P(cx + 26 * s, cy + 118 * s), stroke: (paint: ink, thickness: 2.6pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部：Experimental design 与说明 =================
  draw.content(P(1132, 28), anchor: "center", text(size: 10.2pt)[实验设计])
  draw.line(P(556, 52), P(1495, 52), stroke: (paint: ink, thickness: 1.8pt))
  draw.line(P(556, 42), P(556, 62), stroke: (paint: ink, thickness: 1.8pt))
  draw.line(P(1495, 42), P(1495, 62), stroke: (paint: ink, thickness: 1.8pt))

  let two(x, y1, y2, l1, l2) = {
    draw.content(P(x, y1), anchor: "center", text(size: 10.2pt)[#l1])
    draw.content(P(x, y2), anchor: "center", text(size: 10.2pt)[#l2])
  }
  two(662, 104, 134, [分配至], [组/条件])
  arr(674, 152, 674, 214)
  two(886, 104, 134, [自变量], [变量])
  arr(902, 152, 902, 214)
  two(1338, 104, 134, [因变量], [变量])
  arr(1350, 152, 1350, 214)

  // ================= Population 框 =================
  draw.rect(P(10, 228), P(238, 655), radius: 6 * u, fill: white, stroke: (paint: ink, thickness: 1.8pt))
  draw.content(P(126, 254), anchor: "center", text(size: 10.2pt)[总体])
  // 坐标轴与钟形曲线
  draw.line(P(50, 352), P(50, 498), P(200, 498), stroke: (paint: ink, thickness: 4pt))
  let bell = ((58, 492), (86, 476), (104, 448), (116, 410), (124, 390), (132, 410),
    (144, 448), (162, 476), (192, 492))
  // 二次插值样条近似
  let bpts = ()
  for i in range(bell.len() - 1) {
    let a = bell.at(i)
    let b = bell.at(i + 1)
    for k in range(8) {
      let t = k / 8
      let tt = t * t
      let x = a.at(0) + (b.at(0) - a.at(0)) * t
      // 线性插值 + 轻微平滑
      let y = a.at(1) + (b.at(1) - a.at(1)) * (tt * (3 - 2 * t))
      bpts.push(P(x, y))
    }
  }
  bpts.push(P(192, 492))
  draw.line(..bpts, stroke: (paint: ink, thickness: 3.6pt, join: "round"))
  draw.line(P(124, 390), P(124, 496), stroke: (paint: ink, thickness: 1.8pt, dash: "dashed"))

  // ================= Sampling 箭头 =================
  draw.content(P(316, 408), anchor: "center", text(size: 10.2pt)[抽样])
  arr(242, 436, 392, 436, t: 2.2pt)

  // ================= Participants 框 =================
  draw.rect(P(400, 228), P(624, 655), radius: 4 * u, fill: white, stroke: (paint: ink, thickness: 1.8pt))
  draw.content(P(512, 254), anchor: "center", text(size: 10.2pt)[参与者])
  stick(432, 408)
  stick(546, 344, s: 0.98)
  stick(553, 478)
  stick(440, 536, s: 0.95)

  // ================= 右侧大框 =================
  draw.rect(P(738, 228), P(1506, 655), fill: white, stroke: (paint: ink, thickness: 1.8pt))
  // 分组框
  draw.rect(P(776, 266), P(1008, 392), radius: 6 * u, fill: white, stroke: (paint: ink, thickness: 1.8pt))
  draw.content(P(892, 318), anchor: "center", text(size: 10.2pt)[组/])
  draw.content(P(892, 352), anchor: "center", text(size: 10.2pt)[条件 1])
  draw.content(P(882, 436), anchor: "center", text(size: 11.5pt)[...])
  draw.rect(P(776, 478), P(1008, 604), radius: 6 * u, fill: white, stroke: (paint: ink, thickness: 1.8pt))
  draw.content(P(892, 530), anchor: "center", text(size: 10.2pt)[组/])
  draw.content(P(892, 564), anchor: "center", text(size: 10.2pt)[条件 n])

  // 结果框与测量
  draw.content(P(1352, 334), anchor: "center", text(size: 10.2pt)[结果])
  draw.rect(P(1250, 366), P(1476, 490), radius: 6 * u, fill: white, stroke: (paint: ink, thickness: 1.8pt))
  draw.content(P(1363, 430), anchor: "center", text(size: 10.2pt)[测量])

  // 连线箭头
  arr(604, 346, 770, 346)
  arr(602, 546, 770, 548)
  arr(1010, 344, 1246, 400)
  arr(1010, 535, 1246, 456)

  // 底部说明与干扰因素
  draw.content(P(1150, 634), anchor: "center", text(size: 10.2pt)[实验任务与情境])
  draw.content(P(1150, 748), anchor: "center", text(size: 10.2pt)[干扰因素])
  arr(1186, 718, 1186, 662)
}, length: 1cm)
