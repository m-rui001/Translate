// ============================================================
// 《音乐的力量：证据探索》插图（CeTZ 重绘，中文标注）
// 原书共 3 幅插图：图 11.1、图 11.2、图 12.1
// ============================================================
#import "template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#let d-ink = rgb("#1d1d1b")
#let d-navy = rgb("#1b2a49")
#let d-fill = rgb("#f7f4ec")
#let d-fill2 = rgb("#eef1f6")
#let d-gold = rgb("#b8892d")
#let d-line = rgb("#33415c")

// 节点：圆角框 + 居中多行文字
#let dbox(x1, y1, x2, y2, title: none, items: (), size: 7.8pt, fill: d-fill, stroke: d-line,
          tsize: 8.2pt, radius: 0.14) = {
  draw.rect((x1, y1), (x2, y2), radius: radius, fill: fill, stroke: (paint: stroke, thickness: 0.75pt))
  let cx = (x1 + x2) / 2
  let cy = (y1 + y2) / 2
  let body = if title == none {
    block(width: ((x2 - x1) * 1cm) - 0.16cm, {
      set par(first-line-indent: 0pt, justify: false, leading: 0.58em, spacing: 0.1em)
      set text(font: ("Noto Sans SC", "Times New Roman"), size: size, fill: d-ink)
      align(center, items.join(linebreak()))
    })
  } else {
    block(width: ((x2 - x1) * 1cm) - 0.16cm, {
      set par(first-line-indent: 0pt, justify: false, leading: 0.62em, spacing: 0.16em)
      set text(font: ("Noto Sans SC", "Times New Roman"), size: size, fill: d-ink)
      align(center)[
        #text(size: tsize, weight: "bold", fill: d-navy)[#title]
        #if items.len() > 0 { linebreak(); v(0.12em); items.join(linebreak()) }
      ]
    })
  }
  draw.content((cx, cy), body, anchor: "center")
}

// 箭头
#let darrow(a, b, both: false, scale: 0.55, stroke: 0.75pt + d-line) = {
  draw.line(a, b, stroke: stroke, mark: if both { (both: "stealth", scale: scale) } else { (end: "stealth", scale: scale) })
}
#let dcurve(pts, both: false, scale: 0.55, stroke: 0.75pt + d-line) = {
  let mk = if both { (both: "stealth", scale: scale) } else { (end: "stealth", scale: scale) }
  if pts.len() == 4 {
    draw.bezier(pts.at(0), pts.at(3), pts.at(1), pts.at(2), stroke: stroke, mark: mk)
  } else if pts.len() == 3 {
    draw.bezier(pts.at(0), pts.at(2), pts.at(1), stroke: stroke, mark: mk)
  }
}

// ------------------------------------------------------------
// 图 11.1（原书第 315 页）
// ------------------------------------------------------------
#let fig-11-1() = figcetz("11.1", [音乐影响效果的结构性、文化性与联想性因素], {
  canvas({
    import draw: *
    // 左侧“音乐”
    dbox(-6.9, -0.62, -5.2, 0.62, title: "音乐", size: 9pt, tsize: 9.5pt, fill: d-fill2)
    // 中间三类因素
    dbox(-2.8, 1.72, 0.9, 2.85, items: ([结构性特征],), fill: d-fill)
    dbox(-2.8, -0.56, 0.9, 0.56, items: ([文化性特征],), fill: d-fill)
    dbox(-2.8, -2.85, 0.9, -1.72, items: ([联想性特征],), fill: d-fill)
    // 右侧“效果”
    dbox(3.2, -0.62, 5.1, 0.62, title: "效果", size: 9pt, tsize: 9.5pt, fill: d-gold.lighten(80%))
    // 音乐 → 三类因素
    darrow((-5.2, 0.42), (-2.8, 2.28))
    darrow((-5.2, 0.0), (-2.8, 0.0))
    darrow((-5.2, -0.42), (-2.8, -2.28))
    // 三类因素 → 效果
    darrow((0.9, 2.28), (3.2, 0.36))
    darrow((0.9, 0.0), (3.2, 0.0))
    darrow((0.9, -2.28), (3.2, -0.36))
  })
}, width: 74%)

// ------------------------------------------------------------
// 图 11.2（原书第 318 页，横置整页图，排版时旋转 90°）
// ------------------------------------------------------------
#let fig-11-2() = figcetz("11.2", [背景音乐对行为和学习影响的模型（改编自 Hallam 与 MacDonald，2016）], {
  canvas({
    import draw: *
    // 个体特征（左上大框）
    dbox(0.8, 8.55, 5.9, 12.25,
      title: "个体特征",
      items: ([年龄], [能力], [人格], [元认知策略], [音乐专长], [对音乐的熟悉程度], [背景音乐的使用频率]),
      fill: d-fill, tsize: 8.4pt, size: 7.7pt)
    // 所播放音乐的性质（左中大框）
    dbox(0.8, 3.1, 5.9, 7.65,
      title: "所播放音乐的性质",
      items: ([类型], [刺激型／放松型], [复杂性], [音量], [熟悉程度], [喜欢／不喜欢], [自主选择], [与生活事件的联想]),
      fill: d-fill, tsize: 8.4pt, size: 7.7pt)
    // 聆听环境（左下）
    dbox(3.0, 0.45, 6.9, 2.75,
      title: "聆听环境",
      items: ([其他干扰], [熟悉程度], [独处／有人陪伴]),
      fill: d-fill, tsize: 8.2pt, size: 7.6pt)
    // 与情绪和唤醒水平相关的当前元认知资源（上方中右）
    dbox(12.3, 10.25, 16.2, 13.05,
      title: "与情绪和唤醒水平相关的当前元认知资源",
      fill: d-fill2, tsize: 8.0pt, size: 7.8pt)
    // 近期生活事件（中上小框）
    dbox(8.15, 6.75, 10.35, 9.85,
      title: "影响情绪和唤醒水平的近期生活事件",
      fill: d-fill2, tsize: 7.9pt, size: 7.6pt)
    // 当前情绪唤醒与心境状态（中央）
    dbox(7.7, 3.55, 11.1, 5.85,
      title: "当前情绪唤醒与心境状态",
      fill: d-fill2, tsize: 8.1pt, size: 7.9pt)
    // 行为、专注度或活动水平
    dbox(12.15, 4.25, 15.65, 6.05,
      title: "行为、专注度或活动水平",
      fill: d-fill2, tsize: 8.0pt, size: 7.8pt)
    // 任务要求
    dbox(16.5, 3.45, 20.25, 6.15,
      title: "任务要求",
      items: ([任务性质], [任务难度]),
      fill: d-fill2, tsize: 8.2pt, size: 7.8pt)
    // 学习结果
    dbox(21.55, 4.2, 23.85, 5.55,
      title: "学习结果",
      fill: d-gold.lighten(82%), tsize: 8.4pt)

    // ---- 箭头 ----
    // 个体特征 ⇄ 元认知资源
    dcurve(((5.9, 11.45), (8.2, 12.2), (10.0, 12.2), (12.3, 12.05)), both: true)
    // 个体特征 → 当前情绪唤醒与心境状态
    dcurve(((5.9, 9.0), (6.6, 7.45), (7.75, 6.35), (8.8, 5.85)))
    // 音乐性质 → 当前情绪唤醒与心境状态
    dcurve(((5.9, 5.25), (6.55, 5.15), (7.1, 5.05), (7.7, 4.98)))
    // 聆听环境 → 当前情绪唤醒与心境状态
    dcurve(((6.9, 2.05), (7.75, 2.85), (8.15, 3.3), (8.5, 3.55)))
    // 近期生活事件 → 当前情绪唤醒与心境状态
    darrow((9.25, 6.75), (9.4, 5.85))
    // 当前情绪唤醒与心境状态 → 行为
    dcurve(((11.1, 4.95), (11.4, 5.25), (11.75, 5.3), (12.15, 5.2)))
    // 行为 ⇄ 任务要求
    darrow((15.65, 5.15), (16.5, 5.05), both: true)
    // 任务要求 → 学习结果
    dcurve(((20.25, 5.1), (20.65, 5.3), (21.0, 5.1), (21.55, 4.95)))
    // 学习结果 → 个体特征（上方长弧线）
    dcurve(((22.65, 5.55), (23.8, 12.6), (14.5, 14.5), (5.9, 12.15)), scale: 0.62)
  })
}, width: 22.4cm, rotated: true)

// ------------------------------------------------------------
// 图 12.1（原书第 324 页，横置整页图，排版时旋转 90°）
// ------------------------------------------------------------
#let fig-12-1() = figcetz("12.1", [动机模型], {
  canvas({
    import draw: *
    // 图题（原书为图内标题）
    draw.content((6.0, 14.35), text(font: ("Noto Sans SC", "Times New Roman"), size: 9.6pt, weight: "bold", fill: d-navy)[
      个体与环境因素在决定动机中的相互作用
    ], anchor: "center")

    // 个体特征（左上）
    dbox(3.15, 10.95, 6.75, 13.45,
      title: "个体特征",
      items: ([气质], [性别], [年龄], [社会文化背景]),
      fill: d-fill, tsize: 8.4pt, size: 7.9pt)
    // 个体认知特征（中上）
    dbox(7.75, 10.9, 11.35, 13.45,
      title: "个体认知特征",
      items: ([元认知技能], [学习信念], [先备知识]),
      fill: d-fill2, tsize: 8.4pt, size: 7.9pt)
    // 可塑的自我方面（左中）
    dbox(3.15, 7.05, 6.75, 9.65,
      title: "可塑的自我方面",
      items: ([认同], [理想自我], [可能自我], [自尊], [自我效能感]),
      fill: d-fill, tsize: 8.4pt, size: 7.9pt)
    // 认知过程（中央）
    dbox(7.75, 4.45, 11.35, 8.45,
      title: "认知过程",
      items: ([对环境输入的解释], [对成功与失败的归因]),
      fill: d-fill2, tsize: 8.6pt, size: 8.0pt)
    // 环境（右中）
    dbox(12.35, 6.25, 15.95, 9.15,
      title: "环境",
      items: ([社会要求], [文化与亚文化], [家庭], [朋友], [教育环境]),
      fill: d-fill, tsize: 8.4pt, size: 7.9pt)
    // 目标与志向（左下）
    dbox(3.15, 3.3, 6.15, 5.35,
      title: "目标与志向",
      items: ([抱负], [子目标]),
      fill: d-fill, tsize: 8.4pt, size: 7.9pt)
    // 特定领域的学习动机（底部）
    dbox(3.15, 0.55, 6.75, 1.85,
      title: "在特定领域的学习动机",
      fill: d-gold.lighten(82%), tsize: 8.4pt)

    // ---- 箭头 ----
    // 个体特征 ⇄ 个体认知特征
    dcurve(((6.75, 12.75), (7.05, 13.1), (7.4, 13.15), (7.75, 12.9)), both: true)
    // 个体特征 ⇄ 认知过程
    dcurve(((6.75, 10.95), (6.95, 9.85), (7.55, 8.9), (8.55, 8.45)), both: true)
    // 个体认知特征 ⇄ 认知过程
    dcurve(((9.55, 10.9), (9.75, 10.2), (9.9, 9.2), (9.65, 8.45)), both: true)
    // 可塑的自我方面 ⇄ 认知过程
    dcurve(((6.75, 7.8), (7.15, 7.55), (7.45, 7.3), (7.75, 7.15)), both: true)
    // 认知过程 ⇄ 环境
    dcurve(((11.35, 6.55), (11.65, 6.85), (12.0, 7.15), (12.35, 7.35)), both: true)
    // 目标与志向 ⇄ 认知过程
    dcurve(((6.15, 4.85), (6.65, 4.7), (7.15, 4.5), (7.75, 4.25)), both: true)
    // 在特定领域的学习动机 → 认知过程
    dcurve(((6.75, 1.55), (8.55, 2.35), (8.75, 3.55), (8.85, 4.45)))
    // 环境 → 在特定领域的学习动机（直接奖惩影响）
    dcurve(((13.6, 6.25), (12.4, 3.05), (9.6, 1.95), (6.75, 1.2)), scale: 0.58)
    draw.content((10.0, 2.55), block(width: 5.5cm, {
      set par(first-line-indent: 0pt, justify: true, leading: 0.58em)
      set text(font: ("Noto Sans SC", "Times New Roman"), size: 7.2pt, fill: rgb("#5d5a54"))
      align(center)[环境奖惩的直接作用]
    }), anchor: "center")
  })
}, width: 22.4cm, rotated: true)
