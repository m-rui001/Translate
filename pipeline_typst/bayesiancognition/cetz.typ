// CeTZ 重绘的关键示意图（中文标签，代码简洁，中文注释）
#import "@preview/cetz:0.5.3" as cetz

#let cetz-fig(num) = {
  if num == "2.1" {
    // 图 2.1 图灵机：无限纸带、读写头与控制器
    cetz.canvas(length: 1cm, {
      import cetz.draw: *
      let ink = rgb("#17365d")
      let x0 = 0.8; let cw = 1.32; let y0 = 2.25; let h = 0.78
      // 纸带：连续格子
      rect((x0, y0), (x0 + 9 * cw, y0 + h), stroke: 1pt + ink)
      for i in range(1, 9) {
        line((x0 + i * cw, y0), (x0 + i * cw, y0 + h), stroke: 0.7pt + ink)
      }
      let syms = ([…], [B], $X_1$, $X_2$, [⋯], $X_2$, $X_2$, [B], […])
      for (i, s) in syms.enumerate() {
        content((x0 + (i + 0.5) * cw, y0 + h / 2), s, fill: none)
      }
      // 上方说明文字与括线
      line((x0 + 1.6 * cw, y0 + h + 0.05), (x0 + 7.4 * cw, y0 + h + 0.05), stroke: 0.7pt + ink)
      line((x0 + 1.6 * cw, y0 + h + 0.05), (x0 + 1.6 * cw, y0 + h + 0.18), stroke: 0.7pt + ink)
      line((x0 + 7.4 * cw, y0 + h + 0.05), (x0 + 7.4 * cw, y0 + h + 0.18), stroke: 0.7pt + ink)
      content((x0 + 4.5 * cw, y0 + h + 0.35), [无限长纸带上不断变化但有限的符号串], anchor: "south")
      // 读写头（指向第 5 格）
      let hx = x0 + 4.5 * cw
      line((hx - 0.38, y0 - 0.10), (hx + 0.38, y0 - 0.10), (hx, y0 - 0.52), close: true, stroke: 1pt + ink, fill: rgb("#dce8f5"))
      content((hx + 0.5, y0 - 0.28), [读写头], anchor: "west")
      // 控制器
      rect((hx - 1.35, 0.25), (hx + 1.35, 1.03), stroke: 1pt + ink, fill: rgb("#f4f7fa"))
      content((hx, 0.64), [控制器])
      line((hx, 1.03), (hx, y0 - 0.55), stroke: 1pt + ink, mark: (end: ">"))
      // 左下角符号说明
      content((x0, 0.60), anchor: "west")[
        #set text(size: 8.6pt)
        纸带符号：B = 空白，$X_i$ = 符号
      ]
      line((x0 + 2.5, 0.8), (x0 + 1.5 * cw, y0 - 0.08), stroke: 0.6pt + ink, mark: (end: ">"))
    })
  } else if num == "4.4" {
    // 图 4.4 两个简单贝叶斯推断问题的有向图模型
    cetz.canvas(length: 1cm, {
      import cetz.draw: *
      let ink = rgb("#17365d")
      let node(pos, lab) = {
        circle(pos, radius: 0.25, stroke: 1pt + ink, fill: white)
        content(pos, lab)
      }
      let arrow(a, b) = line(a, b, stroke: 0.85pt + ink, mark: (end: ">"))
      // (a) 估计硬币偏置 θ 的比例
      content((0.65, 4.15), [(a)], anchor: "west")
      node((2.1, 3.95), $alpha$)
      node((3.9, 3.95), $beta$)
      node((3.0, 2.85), $theta$)
      arrow((2.1, 3.95), (3.0, 2.85))
      arrow((3.9, 3.95), (3.0, 2.85))
      let xs-a = ((1.4, 1.15), (2.45, 1.15), (3.5, 1.15), (4.55, 1.15))
      for (i, p) in xs-a.enumerate() {
        node(p, $x_#(i + 1)$)
        arrow((3.0, 2.85), p)
      }
      // (b) 估计高斯分布的均值 μ 与标准差 σ
      content((7.55, 4.15), [(b)], anchor: "west")
      node((9.15, 3.95), $mu_0$)
      node((11.0, 3.95), $sigma_0$)
      node((10.1, 2.85), $mu$)
      node((12.55, 2.45), $sigma$)
      arrow((9.15, 3.95), (10.1, 2.85))
      arrow((11.0, 3.95), (10.1, 2.85))
      let xs-b = ((8.3, 1.15), (9.4, 1.15), (10.5, 1.15), (11.6, 1.15))
      for (i, p) in xs-b.enumerate() {
        node(p, $x_#(i + 1)$)
        arrow((10.1, 2.85), p)
        arrow((12.55, 2.45), p)
      }
    })
  } else if num == "14.4" {
    // 图 14.4 序贯决策示意图：(a) MDP，(b) POMDP
    cetz.canvas(length: 1cm, {
      import cetz.draw: *
      let ink = rgb("#17365d")
      let box(pos, w, lab) = {
        rect((pos.at(0) - w / 2, pos.at(1) - 0.29), (pos.at(0) + w / 2, pos.at(1) + 0.29), radius: 0.16, stroke: 1pt + ink, fill: rgb("#eef3f8"))
        content(pos, lab)
      }
      let arr(a, b) = line(a, b, stroke: 0.95pt + ink, mark: (end: ">"))
      // (a) 马尔可夫决策过程
      content((0.55, 4.1), [(a)], anchor: "west")
      box((2.15, 3.55), 1.9, [状态 $S_t$])
      box((2.15, 2.35), 1.9, [行动 $A_t$])
      box((2.15, 1.15), 1.9, [奖励 $R_t$])
      arr((2.15, 3.26), (2.15, 2.64))
      arr((2.15, 2.06), (2.15, 1.44))
      // 反馈箭头：奖励/下一状态回到上方
      line((3.1, 1.15), (3.62, 1.15), (3.62, 3.55), (3.1, 3.55), stroke: 0.9pt + ink, mark: (end: ">"))
      line((1.2, 2.35), (0.62, 2.35), (0.62, 3.55), (1.2, 3.55), stroke: 0.9pt + ink, mark: (end: ">"))
      // (b) 部分可观测马尔可夫决策过程
      content((4.6, 4.1), [(b)], anchor: "west")
      let bx = 8.15
      box((bx, 3.65), 2.1, [状态 $S_t$])
      box((bx, 2.50), 2.1, [观测 $O_t$])
      box((bx, 1.35), 2.1, [行动 $A_t$])
      box((bx, 0.20), 2.1, [奖励 $R_t$])
      arr((bx, 3.36), (bx, 2.79))
      arr((bx, 2.21), (bx, 1.64))
      arr((bx, 1.06), (bx, 0.49))
      line((bx + 1.05, 0.20), (bx + 1.55, 0.20), (bx + 1.55, 3.65), (bx + 1.05, 3.65), stroke: 0.9pt + ink, mark: (end: ">"))
    })
  } else if num == "16.1" {
    // 图 16.1 语言理解与生成中的多层表征
    cetz.canvas(length: 1cm, {
      import cetz.draw: *
      let ink = rgb("#444444")
      // 四层水平带
      for (i, lab) in ([话语层（Discourse）], [词／语块层（Words/Chunks）], [音系层（Phonology）]).enumerate() {
        let y = 4.55 - i * 1.02
        line((1.4, y), (11.4, y), stroke: 4.2pt + rgb("#6b7280"), mark: (end: ">"))
        content((11.65, y), lab, anchor: "west")
      }
      content((11.65, 1.55), [声学层（Acoustics）], anchor: "west")
      // 声学波形（示意折线）
      let ys = (1.55, 1.42, 1.66, 1.48, 1.72, 1.45, 1.64, 1.50, 1.70, 1.43, 1.61, 1.47, 1.68, 1.52, 1.60, 1.44, 1.65, 1.50, 1.58, 1.46, 1.62)
      let pts = range(0, 21).map(i => (1.4 + i * 0.47, ys.at(i)))
      line(..pts, stroke: 0.9pt + rgb("#555555"))
      // 理解：自下而上的粗箭头
      line((2.85, 1.5), (2.85, 5.15), stroke: 3.2pt + rgb("#9aa5b1"), mark: (end: ">"))
      content((2.85, 5.42), [理解（自下而上）], anchor: "south")
      // 生成规划/预测：自上而下的粗箭头
      line((7.65, 5.15), (7.65, 1.5), stroke: 3.2pt + rgb("#9aa5b1"), mark: (end: ">"))
      content((7.65, 5.42), [生成规划／预测（自上而下）], anchor: "south")
      // 时间轴
      line((1.4, 0.72), (11.4, 0.72), stroke: 1pt + ink, mark: (end: ">"))
      content((11.65, 0.72), [时间], anchor: "west")
    })
  } else if num == "21.3" {
    // 图 21.3 相似性作为变换：交换、创建、替换
    cetz.canvas(length: 1cm, {
      import cetz.draw: *
      let ink = rgb("#17365d")
      let box(x, y, w, txt) = {
        rect((x, y), (x + w, y + 0.62), stroke: 0.8pt + rgb("#555555"), fill: rgb("#fafafa"))
        content((x + w / 2, y + 0.31), text(size: 7.4pt, txt))
      }
      let sq(c, s: 0.34) = rect((c.at(0) - s, c.at(1) - s), (c.at(0) + s, c.at(1) + s), stroke: 1pt + ink)
      let tri(c, s: 0.38) = line((c.at(0) - s, c.at(1) - s), (c.at(0) + s, c.at(1) - s), (c.at(0), c.at(1) + s), close: true, stroke: 1pt + ink)
      let cir(c, s: 0.34) = circle(c, radius: s, stroke: 1pt + ink)
      // 顶部待比较项目
      box(0.25, 4.75, 3.75, [待比较相似性的项目])
      rect((4.35, 3.95), (8.85, 5.50), stroke: 0.6pt + rgb("#888888"))
      sq((5.35, 4.75)); tri((6.55, 4.72))
      rect((9.15, 3.95), (12.70, 5.50), stroke: 0.6pt + rgb("#888888"))
      tri((9.95, 4.72)); cir((11.35, 4.72))
      // 第 1 步：交换三角形与正方形
      box(0.25, 2.95, 3.75, [第 1 步：交换三角形与正方形的位置])
      tri((5.55, 3.25)); sq((6.75, 3.25))
      line((6.55, 3.85), (6.55, 3.55), stroke: 0.8pt + ink, mark: (end: ">"))
      // 第 2 步：创建新对象（圆形）
      box(0.25, 1.55, 3.75, [第 2 步：创建新对象（圆形）])
      cir((6.75, 1.90))
      tri((5.55, 1.90)); sq((6.75, 1.15))
      line((6.55, 2.85), (6.55, 2.30), stroke: 0.8pt + ink, mark: (end: ">"))
      line((6.40, 1.80), (6.62, 1.55), stroke: 0.8pt + ink, mark: (end: ">"))
      // 第 3 步：用圆形替换正方形
      box(0.25, 0.15, 3.75, [第 3 步：用圆形替换正方形])
      tri((5.55, 0.50)); cir((6.55, 0.50))
      line((6.55, 1.15), (6.55, 0.90), stroke: 0.8pt + ink, mark: (end: ">"))
    })
  } else {
    place([])
  }
}
