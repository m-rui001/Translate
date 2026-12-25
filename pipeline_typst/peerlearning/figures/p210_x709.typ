// 原图 p210_x709.jpeg：合作管理循环与有效利用合作反馈的边界条件（黑底概念图）
#set page(width: 14.5cm, height: 14.5 * 370 / 680 * 1cm, margin: 0pt)
#set text(font: "Arial", size: 5.8pt, fill: luma(235))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 680
#let H = 370
#let u = 14.5 / W
#let P(x, y) = (x * u, -y * u)

#let lc = luma(185)
#let ac = luma(220)

// 方框标题 + 多行斜体说明（手动分行，避免自动换行重叠）
#let stage(x0, y0, x1, y1, title, subs, sub-size: 5.0pt, sub-gap: 10.2) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: black, stroke: 0.9pt + lc)
  let cx = (x0 + x1) / 2
  let ty = if subs.len() == 0 { (y0 + y1) / 2 } else { y0 + 9.5 }
  draw.content(P(cx, ty), text(size: 6.4pt, weight: "bold", fill: white, title), anchor: "center")
  for (i, s) in subs.enumerate() {
    draw.content(P(cx, y0 + 19 + i * sub-gap), text(size: sub-size, style: "italic", fill: luma(220), s), anchor: "center")
  }
}

// 逐行小字（左对齐，带短横线）
#let lines-at(x, y, rows, gap: 9.4, size: 5.6pt) = {
  for (i, r) in rows.enumerate() {
    draw.content(P(x, y + i * gap), text(size: size, fill: luma(225), r), anchor: "west")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: black, stroke: none)

  // 左侧：学习设置与虚线分界
  draw.content(P(80, 11), text(size: 6.6pt, weight: "bold", fill: white, "学习设置"), anchor: "center")
  draw.line(P(80, 25), P(80, 265), stroke: (paint: luma(210), thickness: 0.9pt, dash: (2pt, 2pt)))
  lines-at(8, 101, ("–  信息呈现", "–  教学实施", "–  强制要求"), gap: 9.5)

  // 上方 / 中部阶段方框
  stage(210, 15, 354, 52, [阶段 3a], ("获取当前状态的信息", "（例如由 GAT 辅助）"))
  stage(120, 110, 208, 165, [阶段 1 和 2], ("收集并汇总", "互动数据"))
  stage(240, 110, 320, 146, [协作互动], ())
  stage(348, 108, 472, 146, [阶段 3b], ("将当前互动状态", "与期望目标状态比较"))
  stage(208, 200, 360, 229, [阶段 4], ("实施有效策略", "（例如由自适应提示辅助）"), sub-size: 4.3pt, sub-gap: 8.8)

  // “desired goal state” 椭圆
  let ex = 641; let ey = 126; let erx = 34; let ery = 14
  let ep = range(0, 48).map(i => {
    let t = 2 * calc.pi * i / 48
    P(ex + erx * calc.cos(t), ey + ery * calc.sin(t))
  })
  draw.line(..ep, close: true, fill: black, stroke: 0.9pt + lc)
  draw.content(P(ex, ey), text(size: 5.6pt, fill: white)[期望目标 \ 状态], anchor: "center")

  // 箭头与说明
  draw.bezier(P(165, 110), P(210, 44), P(165, 75), P(190, 52), stroke: 0.9pt + ac, mark: (end: "stealth", scale: 0.45, fill: ac))
  lines-at(120, 60, ("–  对反馈的注意", "–  处理信息的能力", "–  反馈素养"), gap: 9.2, size: 5.6pt)

  draw.bezier(P(354, 36), P(430, 108), P(400, 30), P(432, 65), stroke: 0.9pt + ac, mark: (end: "stealth", scale: 0.45, fill: ac))
  draw.line(P(240, 128), P(208, 128), stroke: 0.9pt + ac, mark: (end: "stealth", scale: 0.45, fill: ac))

  draw.line(P(280, 190), P(280, 146), stroke: 0.9pt + ac, mark: (end: "stealth", scale: 0.45, fill: ac))
  draw.content(P(280, 170), text(size: 5.6pt, fill: luma(230), "实施策略的能力"), anchor: "center")

  draw.bezier(P(428, 146), P(360, 214), P(430, 185), P(395, 212), stroke: 0.9pt + ac, mark: (end: "stealth", scale: 0.45, fill: ac))
  lines-at(436, 172, ("–  自我效能", "–  策略知识"), gap: 9.2, size: 5.5pt)
  draw.content(P(448, 208), text(size: 6.6pt, weight: "bold", fill: white, "前馈"), anchor: "center")

  // Phase 3b 与目标状态之间：双向连线
  draw.line(P(472, 126), P(607, 126), stroke: 0.9pt + ac)
  draw.line(P(480, 120), P(472, 126), P(480, 132), stroke: 0.9pt + ac)
  draw.line(P(600, 120), P(608, 126), P(600, 132), stroke: 0.9pt + ac)
  draw.content(P(540, 112), text(size: 5.9pt, weight: "bold", fill: white, "反馈（共同反思）"), anchor: "center")
  lines-at(486, 133, ("–  对目标状态及（不）期望", "状态的共同理解", "–  协商能力"), gap: 10.0, size: 5.5pt)

  // Feed up
  draw.content(P(605, 62), text(size: 6.6pt, weight: "bold", fill: white, "目标定位"), anchor: "center")
  lines-at(530, 74, ("–  有效目标的知识", "–  标示（不）期望状态", "的阈值"), gap: 9.2, size: 5.5pt)

  // Phases 1 & 2 与 Phase 4 下方的条目
  lines-at(120, 173, ("–  有效/兼容的", "指标", "–  可信的", "来源"), gap: 9.8, size: 5.5pt)
  lines-at(240, 238, ("–  遵从", "–  采纳"), gap: 9.8, size: 5.6pt)

  // 底部“Individual factors”椭圆
  let ix = 328; let iy = 284; let irx = 243; let iry = 13.5
  let ip = range(0, 72).map(i => {
    let t = 2 * calc.pi * i / 72
    P(ix + irx * calc.cos(t), iy + iry * calc.sin(t))
  })
  draw.line(..ip, close: true, fill: luma(110), stroke: (paint: luma(230), thickness: 1pt, dash: (3pt, 2pt)))
  draw.content(P(ix, iy), text(size: 7.2pt, weight: "bold", fill: white, "个体因素"), anchor: "center")
  lines-at(270, 311, ("–  动机", "–  社会元认知专长", "–  对当前状态的解读", "–  感知与信念", "–  学习中的目标"), gap: 10.2, size: 5.7pt)
})
