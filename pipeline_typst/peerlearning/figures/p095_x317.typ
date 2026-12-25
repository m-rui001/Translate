// 原图 p095_x317.jpeg：同伴评价练习界面（比较两份作业并给出反馈）
#set page(width: 15cm, height: 15 * 694 / 680 * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.6pt, fill: luma(35))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 680
#let H = 694
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)

// 单个文件查看器（含工具栏、作业纸与底部判定按钮）
#let viewer(x0, y0, x1, y1, side, answer, label) = {
  // 外框与顶部工具栏
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.8pt + luma(110))
  draw.rect(P(x0, y0), P(x1, y0 + 24), fill: rgb("#4a4a4a"), stroke: none)
  // 工具图标
  for i in range(0, 6) {
    draw.rect(P(x0 + 10 + i * 16, y0 + 8), P(x0 + 20 + i * 16, y0 + 16), fill: luma(200), stroke: none)
  }
  draw.rect(P(x0 + 122, y0 + 4), P(x0 + 240, y0 + 20), fill: white, stroke: none)
  draw.content(P(x0 + 181, y0 + 12), text(size: 5.2pt, fill: luma(40), "自动缩放"), anchor: "center")
  // 作业纸
  draw.rect(P(x0 + 16, y0 + 36), P(x1 - 16, y0 + 166), fill: rgb("#fdfdfb"), stroke: 0.4pt + luma(200))
  draw.content(P(x0 + 24, y0 + 46), text(size: 5.4pt, weight: "bold", fill: luma(25), "以 13.8 m/s 的平均速度"), anchor: "west")
  draw.content(P(x0 + 24, y0 + 56), text(size: 5.4pt, weight: "bold", fill: luma(25), "走完 5.25 km 需要多长时间？"), anchor: "west")
  let sol = (
    "已知：5.25 km = 525 m        v = 13.8 m/s",
    "求：  Δt",
    "解：  Δt = Δx / v = 525 / 13.8 = " + answer,
    "",
    "答：  所用时间为 " + answer + " s",
  )
  for (i, ln) in sol.enumerate() {
    draw.content(P(x0 + 24, y0 + 82 + i * 15), text(size: 5.8pt, fill: luma(25), ln), anchor: "west")
  }
  // 底部判定按钮
  draw.rect(P((x0 + x1) / 2 - 78, y1 - 20), P((x0 + x1) / 2 + 78, y1 - 3), fill: rgb("#2f7fd4"), stroke: none)
  draw.content(P((x0 + x1) / 2, y1 - 11.5), text(size: 5.8pt, fill: white, if side == "B" { "B 更好" } else { "A 更好" }), anchor: "center")
  draw.content(P((x0 + x1) / 2, y1 + 12), text(size: 5.8pt, weight: "bold", fill: luma(25), label), anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#f2f2f2"), stroke: none)

  // 顶部标题栏
  draw.rect(P(0, 0), P(W, 34), fill: white, stroke: 0.5pt + luma(200))
  draw.content(P(16, 17), text(size: 7pt, fill: rgb("#2f7fd4"), "✓"), anchor: "center")
  draw.content(P(28, 13), text(size: 8pt, weight: "bold", fill: luma(25), "比较作品"), anchor: "west")
  draw.content(P(28, 24), text(size: 6pt, fill: luma(40), "比较两份作业"), anchor: "west")
  draw.content(P(330, 13), text(size: 5.8pt, fill: luma(35), "第 1 / 10 组比较"), anchor: "center")
  draw.content(P(330, 24), text(size: 5.8pt, fill: luma(35), "第 1 组（共 10 组）"), anchor: "center")
  for (i, (t, c)) in (("水平", white), ("暂停", rgb("#f6d55c")), ("全屏", white)).enumerate() {
    let x = 470 + i * 66
    draw.rect(P(x, 8), P(x + 60, 26), fill: c, stroke: 0.5pt + luma(170))
    draw.content(P(x + 30, 17), text(size: 5.6pt, fill: luma(35), t), anchor: "center")
  }
  draw.content(P(666, 17), text(size: 7pt, fill: luma(50), "×"), anchor: "center")

  // 第一组并排比较
  viewer(16, 42, 330, 236, "A", "38,0", "A 更好")
  viewer(350, 42, 664, 236, "B", "380", "B 更好")

  // 第二组并排比较（较高，含反馈区）
  draw.rect(P(0, 252), P(W, 286), fill: white, stroke: 0.5pt + luma(200))
  draw.content(P(16, 269), text(size: 7pt, fill: rgb("#2f7fd4"), "✓"), anchor: "center")
  draw.content(P(28, 265), text(size: 8pt, weight: "bold", fill: luma(25), "比较作品"), anchor: "west")
  draw.content(P(28, 276), text(size: 6pt, fill: luma(40), "比较两份作业"), anchor: "west")
  draw.content(P(330, 265), text(size: 5.8pt, fill: luma(35), "第 3 / 10 组比较"), anchor: "center")
  draw.content(P(330, 276), text(size: 5.8pt, fill: luma(35), "第 3 组（共 10 组）"), anchor: "center")
  for (i, (t, c)) in (("水平", white), ("暂停", rgb("#f6d55c")), ("全屏", white)).enumerate() {
    let x = 470 + i * 66
    draw.rect(P(x, 260), P(x + 60, 278), fill: c, stroke: 0.5pt + luma(170))
    draw.content(P(x + 30, 269), text(size: 5.6pt, fill: luma(35), t), anchor: "center")
  }
  draw.content(P(666, 269), text(size: 7pt, fill: luma(50), "×"), anchor: "center")

  // 第二组查看器（下缘含 A / B 圆形标记）
  viewer(16, 292, 330, 496, "A", "38,0", "")
  viewer(350, 292, 664, 496, "B", "380", "")
  // 左下 A 蓝圆、右下 B 绿圆
  draw.circle(P(52, 496), radius: 12 * u, fill: rgb("#2f7fd4"), stroke: none)
  draw.content(P(52, 496), text(size: 7pt, fill: white, weight: "bold", "A"), anchor: "center")
  draw.circle(P(628, 496), radius: 12 * u, fill: rgb("#2fa84f"), stroke: none)
  draw.content(P(628, 496), text(size: 7pt, fill: white, weight: "bold", "B"), anchor: "center")

  // 反馈区标题与按钮
  draw.content(P(340, 522), text(size: 8pt, weight: "bold", fill: luma(25), "提供反馈"), anchor: "center")
  draw.content(P(340, 533), text(size: 6pt, fill: luma(35), "请给出反馈"), anchor: "center")
  draw.rect(P(302, 542), P(388, 562), fill: rgb("#2f7fd4"), stroke: none)
  draw.content(P(345, 552), text(size: 6.4pt, fill: white, "▸ 继续"), anchor: "center")
  draw.rect(P(280, 570), P(410, 590), fill: white, stroke: 0.7pt + rgb("#2f7fd4"))
  draw.content(P(345, 580), text(size: 6pt, fill: rgb("#2f7fd4"), "单文件视图"), anchor: "center")

  // 左侧 Strength / Weakness of A
  draw.rect(P(14, 538), P(268, 560), fill: white, stroke: 0.5pt + luma(190))
  draw.circle(P(26, 549), radius: 5 * u, fill: rgb("#2fa84f"), stroke: none)
  draw.content(P(40, 549), text(size: 6pt, fill: luma(35), "A 的优点"), anchor: "west")
  draw.rect(P(14, 566), P(268, 588), fill: white, stroke: 0.5pt + luma(190))
  draw.circle(P(26, 577), radius: 5 * u, fill: rgb("#e74c3c"), stroke: none)
  draw.content(P(40, 577), text(size: 6pt, fill: luma(35), "A 的不足"), anchor: "west")
  // 右侧 Strength / Weakness of B
  draw.rect(P(412, 538), P(666, 560), fill: white, stroke: 0.5pt + luma(190))
  draw.circle(P(424, 549), radius: 5 * u, fill: rgb("#2fa84f"), stroke: none)
  draw.content(P(438, 549), text(size: 6pt, fill: luma(35), "B 的优点"), anchor: "west")
  draw.rect(P(412, 566), P(666, 588), fill: white, stroke: 0.5pt + luma(190))
  draw.circle(P(424, 577), radius: 5 * u, fill: rgb("#e74c3c"), stroke: none)
  draw.content(P(438, 577), text(size: 6pt, fill: luma(35), "B 的不足"), anchor: "west")

  // 底部两列评价条目
  for (side, x0) in (("A", 14), ("B", 350)) {
    draw.rect(P(x0, 600), P(x0 + 120, 630), fill: white, stroke: 0.4pt + luma(200))
    draw.content(P(x0 + 6, 610), text(size: 5.6pt, fill: luma(35), "满意度"), anchor: "west")
    draw.content(P(x0 + 6, 623), text(size: 6pt, fill: luma(30), "添加"), anchor: "west")
    draw.circle(P(x0 + 130, 618), radius: 3 * u, fill: rgb("#2fa84f"), stroke: none)
    draw.rect(P(x0 + 150, 600), P(x0 + 290, 630), fill: white, stroke: 0.4pt + luma(200))
    draw.content(P(x0 + 156, 610), text(size: 5.6pt, fill: luma(35), "满意度"), anchor: "west")
    draw.content(P(x0 + 156, 623), text(size: 6pt, fill: luma(30), "添加"), anchor: "west")
    draw.circle(P(x0 + 295, 618), radius: 3 * u, fill: rgb("#e74c3c"), stroke: none)
  }
})
