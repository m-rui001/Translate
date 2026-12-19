// 插图与表格内容：关键示意图用 CeTZ 重绘，其余保留原书图片（中文图注）
#import "@preview/cetz:0.5.3" as cetz
#let draw = cetz.draw

// ---------- CeTZ 绘图辅助 ----------
// 带边框文字框
#let bbox(x, y, w, h, body, fill: white, stroke: 0.9pt + black, sz: 9pt) = {
  draw.rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2), radius: 0.06, fill: fill, stroke: stroke)
  draw.content((x, y), text(size: sz, align(center, body)))
}
// 直线箭头
#let arrow(a, b, stroke: 1.1pt + black, both: false) = {
  draw.line(a, b, stroke: stroke, mark: if both { (end: "stealth", start: "stealth") } else { (end: "stealth") })
}
// 步骤编号圆圈
#let num(x, y, n) = {
  draw.circle((x, y), radius: 0.32, stroke: 0.8pt + rgb("#3b4a8f"), fill: white)
  draw.content((x, y), text(fill: rgb("#3b4a8f"), weight: "bold", size: 8.5pt)[#n])
}
// 图上方说明文字
#let cap(x, y, body) = draw.content((x, y), text(size: 8.5pt, align(center, body)))

// ---------- 原书插图（位图） ----------
#let fig-image(id) = {
  let path = "figures/fig" + id.replace(".", "-") + ".png"
  let tall = id in ("2.3", "3.3", "4.1", "10.1")
  if tall {
    image(path, height: 15.2cm)
  } else if id == "2.8" {
    image(path, width: 98%)
  } else if id in ("2.2", "2.7", "4.2", "4.3", "7.1", "8.1") {
    image(path, width: 88%)
  } else {
    image(path, width: 84%)
  }
}

// ---------- 图 5.2：意识理论（c-理论） ----------
#let fig-5-2() = cetz.canvas(length: 1cm, {
  // 左侧：不可见物理世界 → 测量 → p-描述
  cap(-4.6, 7.7, [物理状态的描述])
  bbox(-4.6, 6.8, 3.0, 1.0, [p-描述])
  bbox(-4.6, 4.7, 3.0, 0.95, [测量])
  bbox(-4.6, 2.3, 4.4, 0.95, [不可见的物理世界])
  arrow((-4.6, 2.8), (-4.6, 4.2))
  arrow((-4.6, 5.2), (-4.6, 6.3))
  // 右侧：铂金标准系统 → c-报告 → c-描述
  cap(4.6, 7.7, [意识状态的描述])
  bbox(4.6, 6.8, 3.0, 1.0, [c-描述])
  bbox(4.6, 4.7, 3.0, 0.95, [c-报告])
  bbox(4.6, 2.3, 4.4, 0.95, [铂金标准系统])
  arrow((4.6, 2.8), (4.6, 4.2))
  arrow((4.6, 5.2), (4.6, 6.3))
  // 中央：c-理论连接两类描述
  bbox(0, 6.8, 2.2, 0.95, [c-理论], stroke: 1.1pt + rgb("#8e2a2a"))
  arrow((-1.05, 6.8), (-3.05, 6.8), stroke: 1.2pt + rgb("#8e2a2a"), both: true)
  arrow((1.15, 6.8), (3.05, 6.8), stroke: 1.2pt + rgb("#8e2a2a"), both: true)
})

// ---------- 图 9.1：检验关于意识状态的预测 ----------
#let fig-9-1() = cetz.canvas(length: 1cm, {
  // 左侧上方：脑 → 测量 → p-描述 pd1
  cap(-4.5, 8.7, [对大脑物理状态的描述])
  bbox(-4.5, 7.7, 2.8, 0.9, [p-描述：$p d_1$])
  bbox(-4.5, 5.4, 2.8, 0.85, [科学测量])
  bbox(-4.5, 3.4, 2.8, 0.85, [人脑])
  arrow((-4.5, 3.85), (-4.5, 4.9))
  arrow((-4.5, 5.85), (-4.5, 7.2))
  num(-6.2, 4.4, [1]); num(-6.2, 6.4, [2])
  // 中央：c-理论把 pd1 转为 cd1
  bbox(-0.55, 7.7, 2.0, 0.9, [c-理论])
  arrow((-3.05, 7.7), (-1.6, 7.7))
  num(-0.55, 8.75, [3])
  // 右侧：预测的意识状态描述 cd1
  cap(4.5, 8.7, [预测的意识状态的描述])
  bbox(4.5, 7.7, 3.0, 0.9, [c-描述：$c d_1$])
  arrow((0.5, 7.7), (2.95, 7.7))
  // 右下方：人脑 → c-报告 → 测量的意识状态描述 cd2，再与预测 cd1 比较
  bbox(4.5, 1.8, 2.8, 0.85, [人脑])
  bbox(4.5, 3.5, 2.8, 0.85, [c-报告])
  bbox(4.5, 5.2, 3.0, 0.9, [c-描述：$c d_2$])
  arrow((4.5, 2.25), (4.5, 3.05))
  arrow((4.5, 3.95), (4.5, 4.7))
  cap(1.55, 5.2, [测量的意识状态])
  // 比较框（位于预测 cd1 与测量 cd2 之间）
  draw.rect((3.98, 6.18), (5.02, 7.02), radius: 0.05, stroke: 1pt + rgb("#b02a2a"), fill: white)
  draw.content((4.5, 6.6), text(size: 12pt, fill: rgb("#b02a2a"), weight: "bold")[?])
  arrow((4.5, 5.68), (4.5, 6.15), stroke: (paint: rgb("#b02a2a"), thickness: 0.9pt, dash: "dashed"), both: true)
  arrow((4.5, 7.05), (4.5, 7.22), stroke: (paint: rgb("#b02a2a"), thickness: 0.9pt, dash: "dashed"), both: true)
  // 下方说明步骤
  draw.content((2.9, 0.9), text(size: 7.6pt)[4) 生成 c-报告　5) 转换为测量的 c-描述　6) 比较预测与测量结果，不符则修正或放弃 c-理论])
})

// ---------- 图 9.2：检验关于物理状态的预测 ----------
#let fig-9-2() = cetz.canvas(length: 1cm, {
  // 左侧：测量的物理状态 pd3
  cap(-4.5, 8.6, [测量的物理状态的描述])
  bbox(-4.5, 7.6, 3.0, 0.9, [p-描述：$p d_3$])
  bbox(-4.5, 5.4, 2.9, 0.85, [科学测量])
  bbox(-4.5, 3.4, 2.9, 0.85, [人脑])
  arrow((-4.5, 3.85), (-4.5, 4.9))
  arrow((-4.5, 5.85), (-4.5, 7.1))
  num(-6.2, 4.5, [4]); num(-6.2, 6.5, [5])
  // 右侧：人脑 → c-报告 → c-描述 cd3 → c-理论 → p-描述 pd2
  bbox(4.5, 3.5, 2.9, 0.85, [人脑])
  bbox(4.5, 5.2, 2.7, 0.85, [c-报告])
  bbox(4.5, 6.8, 3.0, 0.85, [c-描述：$c d_3$])
  bbox(4.5, 8.5, 2.2, 0.85, [c-理论])
  bbox(4.5, 10.1, 3.0, 0.85, [p-描述：$p d_2$])
  arrow((4.5, 3.95), (4.5, 4.75)); num(5.9, 4.4, [1])
  arrow((4.5, 5.65), (4.5, 6.35)); num(5.9, 6.0, [2])
  arrow((4.5, 7.25), (4.5, 8.05)); num(5.9, 7.8, [3])
  arrow((4.5, 8.95), (4.5, 9.65))
  cap(4.5, 10.85, [预测的物理状态的描述])
  // 顶部比较
  draw.rect((-0.55, 7.25), (0.55, 8.25), radius: 0.05, stroke: 1pt + rgb("#b02a2a"), fill: white)
  draw.content((0, 7.75), text(size: 14pt, fill: rgb("#b02a2a"), weight: "bold")[?])
  arrow((-0.65, 7.6), (-2.95, 7.6), stroke: (paint: rgb("#b02a2a"), thickness: 1pt, dash: "dashed"), both: true)
  arrow((0.65, 7.6), (2.95, 7.6), stroke: (paint: rgb("#b02a2a"), thickness: 1pt, dash: "dashed"), both: true)
  num(0, 8.7, [6])
  cap(0, 6.6, [预测的物理状态与测量的物理状态之间的比较])
})

// ---------- 图 9.3：推论蝙蝠的意识状态 ----------
#let fig-9-3() = cetz.canvas(length: 1cm, {
  cap(-4.6, 7.7, [蝙蝠大脑物理状态的描述])
  bbox(-4.6, 6.7, 2.9, 0.9, [p-描述：$p d_5$])
  bbox(-4.6, 4.7, 2.9, 0.85, [科学测量])
  bbox(-4.6, 2.9, 2.2, 0.85, [蝙蝠大脑])
  arrow((-4.6, 3.35), (-4.6, 4.2))
  arrow((-4.6, 5.15), (-4.6, 6.2))
  num(-6.2, 3.9, [1]); num(-6.2, 5.7, [2])
  bbox(-0.3, 6.7, 2.0, 0.9, [c-理论])
  arrow((-3.15, 6.7), (-1.35, 6.7))
  num(-0.3, 7.75, [3])
  cap(4.6, 7.7, [推论出的蝙蝠意识状态的描述])
  bbox(4.6, 6.7, 3.1, 0.9, [c-描述：$c d_5$])
  arrow((0.75, 6.7), (3.0, 6.7))
  cap(-0.3, 5.75, [可靠的意识数学理论])
})

// ---------- 图 10.2：实现期望的意识状态 ----------
#let fig-10-2() = cetz.canvas(length: 1cm, {
  // 左下：由 p-描述经技术改造实现脑状态 b2（自上而下）
  bbox(-4.5, 1.4, 2.6, 0.85, [人脑])
  bbox(-4.5, 3.4, 2.8, 0.85, [脑状态：$b_2$])
  bbox(-4.5, 5.3, 3.2, 0.85, [大脑改造技术])
  arrow((-4.5, 4.85), (-4.5, 4.05))
  arrow((-4.5, 3.15), (-4.5, 2.0)); num(-6.0, 2.5, [3])
  // 顶部：p-描述 pd6 ↔ c-理论 ↔ c-描述 cd6
  cap(-4.5, 8.2, [与期望意识状态相关联的物理状态的描述])
  bbox(-4.5, 7.2, 2.9, 0.9, [p-描述：$p d_6$])
  bbox(0, 7.2, 2.0, 0.9, [c-理论])
  arrow((-3.05, 7.2), (-1.05, 7.2), both: true)
  arrow((1.05, 7.2), (3.05, 7.2), both: true)
  cap(4.5, 8.2, [期望意识状态的描述])
  bbox(4.5, 7.2, 3.0, 0.9, [c-描述：$c d_6$])
  num(0, 8.4, [2])
  // p-描述 → 技术 → 脑状态
  arrow((-4.5, 6.7), (-4.5, 5.75)); num(-6.1, 6.1, [1])
  // 改造后的人脑关联到期望状态
  draw.content((4.5, 4.5), text(size: 8.5pt, align(center)[改造后的人脑#linebreak()与期望意识状态相关联]))
})

// ---------- 图 11.1：构建 MC4 机器 ----------
#let fig-11-1() = cetz.canvas(length: 1cm, {
  // 顶部：p-描述 pd7 ↔ c-理论 ↔ c-描述 cd7
  cap(-4.6, 8.0, [MC4 机器物理状态的描述])
  bbox(-4.6, 7.0, 2.9, 0.9, [p-描述：$p d_7$])
  bbox(0, 7.0, 2.0, 0.9, [c-理论])
  arrow((-3.15, 7.0), (-1.05, 7.0), both: true)
  cap(4.6, 8.0, [期望的 MC4 机器意识状态的描述])
  bbox(4.6, 7.0, 3.0, 0.9, [c-描述：$c d_7$])
  arrow((1.05, 7.0), (3.15, 7.0), both: true)
  num(0, 8.2, [3])
  // 左下：人工系统 → 构建
  bbox(-4.6, 1.4, 2.9, 0.85, [人工系统])
  bbox(-4.6, 3.5, 2.9, 0.85, [构建])
  bbox(-4.6, 5.0, 3.0, 0.85, [产生 $p d_7$ 的技术])
  arrow((-4.6, 1.85), (-4.6, 3.05)); num(-6.2, 2.5, [1])
  arrow((-4.6, 3.95), (-4.6, 4.55)); num(-6.2, 4.3, [2])
  arrow((-4.6, 5.45), (-4.6, 6.5))
  // 右下：改造后的 MC4 机器
  draw.content((4.6, 3.4), text(size: 8.5pt, align(center)[具有期望意识状态的#linebreak()MC4 机器]))
})

// ---------- 图 11.2：推论人工系统的意识 ----------
#let fig-11-2() = cetz.canvas(length: 1cm, {
  cap(-4.6, 7.7, [人工系统物理状态的描述])
  bbox(-4.6, 6.7, 2.9, 0.9, [p-描述：$p d_8$])
  bbox(-4.6, 4.7, 2.9, 0.85, [科学测量])
  bbox(-4.6, 2.9, 2.4, 0.85, [人工系统])
  arrow((-4.6, 3.35), (-4.6, 4.2)); num(-6.2, 3.9, [1])
  arrow((-4.6, 5.15), (-4.6, 6.2)); num(-6.2, 5.7, [2])
  bbox(-0.3, 6.7, 2.0, 0.9, [c-理论])
  arrow((-3.15, 6.7), (-1.35, 6.7))
  num(-0.3, 7.75, [3])
  cap(4.6, 7.7, [人工系统意识状态的描述])
  bbox(4.6, 6.7, 3.0, 0.9, [c-描述：$c d_8$])
  arrow((0.75, 6.7), (3.0, 6.7))
  cap(-0.3, 5.75, [可靠的意识数学理论])
})

// ---------- 分发：CeTZ 重绘或原图 ----------
#let fig-content(id) = {
  if id == "5.2" { fig-5-2() }
  else if id == "9.1" { fig-9-1() }
  else if id == "9.2" { fig-9-2() }
  else if id == "9.3" { fig-9-3() }
  else if id == "10.2" { fig-10-2() }
  else if id == "11.1" { fig-11-1() }
  else if id == "11.2" { fig-11-2() }
  else { fig-image(id) }
}

#let cetz-fig-ids = ("5.2", "9.1", "9.2", "9.3", "10.2", "11.1", "11.2")

// ---------- 表格 ----------
#let tab-content(id) = {
  if id == "5.1" {
    let rows = (
      ("0","0","0","0","0","0"), ("0","0","0","1","0","0"),
      ("0","0","1","0","0","1"), ("0","0","1","1","0","1"),
      ("0","1","0","0","0","0"), ("0","1","0","1","0","0"),
      ("0","1","1","0","0","1"), ("0","1","1","1","0","1"),
      ("1","0","0","0","0","0"), ("1","0","0","1","0","0"),
      ("1","0","1","0","0","1"), ("1","0","1","1","0","1"),
      ("1","1","0","0","1","0"), ("1","1","0","1","1","0"),
      ("1","1","1","0","1","1"), ("1","1","1","1","1","1"),
    )
    table(
      columns: (2.8em, 2.8em, 2.8em, 2.8em, 3.6em, 3.6em),
      align: center + horizon,
      stroke: 0.45pt + rgb("#999999"),
      inset: 4pt,
      table.header(
        table.cell(colspan: 4, align: center)[*时空结构*],
        table.cell(colspan: 2, align: center)[*意识状态*],
      ),
      table.cell(align: center)[*A*], table.cell(align: center)[*B*],
      table.cell(align: center)[*C*], table.cell(align: center)[*D*],
      table.cell(align: center)[*$c_1$*], table.cell(align: center)[*$c_2$*],
      ..rows.flatten().map(x => [#x]),
    )
  } else if id == "9.1" {
    let rows = (
      ("0","0","0","0","?","0","0"), ("0","0","0","1","0","0","0"),
      ("0","0","1","0","?","0","0"), ("0","0","1","1","0","0","0"),
      ("0","1","0","0","?","0","0"), ("0","1","0","1","0","0","0"),
      ("0","1","1","0","?","1","0"), ("0","1","1","1","1","1","1"),
      ("1","0","0","0","?","0","0"), ("1","0","0","1","0","0","0"),
      ("1","0","1","0","?","0","0"), ("1","0","1","1","0","0","0"),
      ("1","1","0","0","?","0","0"), ("1","1","0","1","0","0","0"),
      ("1","1","1","0","?","1","0"), ("1","1","1","1","1","1","1"),
    )
    table(
      columns: (2.5em, 2.5em, 2.5em, 2.5em, 6.2em, 6.8em, 6.8em),
      align: center + horizon,
      stroke: 0.45pt + rgb("#999999"),
      inset: 3.5pt,
      table.header(
        table.cell(colspan: 4, align: center)[*时空结构*],
        table.cell(colspan: 3, align: center)[*实验结果与对非铂金标准系统的推论*],
      ),
      table.cell(align: center)[*A*], table.cell(align: center)[*B*],
      table.cell(align: center)[*C*], table.cell(align: center)[*D*],
      table.cell(align: center)[*$c_7$（铂金标准实验）*],
      table.cell(align: center)[*$t_1$ 推论（基于 ${B,C}$）*],
      table.cell(align: center)[*$t_2$ 推论（基于 ${B,C,D}$）*],
      ..rows.enumerate().map(((i, r)) => {
        // 阴影行：D 不存在（第 4 列为 0）
        let shade = if r.at(3) == "0" { rgb("#e8e8e8") } else { white }
        r.map(x => table.cell(fill: shade, align: center)[#x])
      }).flatten(),
    )
  }
}
