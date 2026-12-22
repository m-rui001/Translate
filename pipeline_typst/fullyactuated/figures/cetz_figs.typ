// 关键示意图的 CeTZ 重绘（中文标注、中文注释）
#import "@preview/cetz:0.5.0": canvas, draw

#let _ink = rgb("#222222")
#let _blue = rgb("#2f5d8a")
#let _red = rgb("#b23a3a")
#let _lbl(body, size: 7.5pt) = text(size: size, body)

// CeTZ 0.5.3 的 draw.content 不读取顶层 fill/size 等文字样式；包一层 wrap 统一着色。
#let _ct(a, b, fill: _ink, ..rest) = draw.content(a, b, wrap: it => text(fill: fill, it), ..rest)

// 图 1.2 状态空间方法与全驱系统方法示意
#let fig12() = canvas(length: 0.72cm, {
  import draw: *
  let content = _ct
  // 左侧：状态空间方法
  rect((0, 0), (5.6, 4.3), stroke: 0.8pt + _blue, radius: 0.12, fill: rgb("#f4f8fc"))
  content((2.8, 3.85), _lbl(size: 8.2pt)[状态空间方法], fill: _blue)
  // 简笔人像与对话框
  circle((1.3, 2.35), radius: 0.42, stroke: 1.0pt + _ink)
  line((1.3, 1.93), (1.3, 1.05), stroke: 1.0pt + _ink)
  line((0.75, 1.55), (1.85, 1.55), stroke: 1.0pt + _ink)
  line((1.3, 1.05), (0.85, 0.35), stroke: 1.0pt + _ink)
  line((1.3, 1.05), (1.75, 0.35), stroke: 1.0pt + _ink)
  rect((2.15, 2.55), (5.25, 3.45), stroke: 0.8pt + _ink, radius: 0.18, fill: rgb("#fffdf2"))
  content((3.7, 3.0), _lbl(size: 7.2pt)[“我用状态空间模型求解！”], fill: _ink)
  content((2.8, 0.25), _lbl(size: 7.2pt)[状态空间方法先生], fill: _blue)
  // 右侧：全驱系统方法
  rect((6.0, 0), (11.6, 4.3), stroke: 0.8pt + _blue, radius: 0.12, fill: rgb("#f4f8fc"))
  content((8.8, 3.85), _lbl(size: 8.2pt)[全驱系统方法], fill: _blue)
  // 星形提示“控制问题”
  line((8.8, 2.55), (9.25, 2.82), (9.85, 2.7), (9.55, 2.25), (9.95, 1.9), (9.3, 1.92), (8.8, 1.35), (8.35, 1.92), (7.7, 1.9), (8.05, 2.25), (7.75, 2.7), (8.35, 2.82), close: true, fill: rgb("#4a86b8"), stroke: 0.6pt + _blue)
  content((8.8, 2.12), _lbl(size: 7.2pt)[控制问题], fill: white)
  line((8.8, 1.35), (8.8, 0.75), stroke: 0.9pt + _blue, mark: (end: "stealth"))
  content((8.8, 0.42), _lbl(size: 7.4pt)[控制器可直接由模型解出], fill: _blue)
})

// 图 1.3 全局全驱、子全驱与 UC-FAS 的关系
#let fig13() = canvas(length: 0.72cm, {
  import draw: *
  let content = _ct
  circle((4.9, 2.5), radius: 2.35, fill: rgb("#e7f1fb"), stroke: 0.8pt + _blue)
  circle((6.7, 2.5), radius: 1.72, fill: rgb("#f7c58b"), stroke: 0.7pt + rgb("#a8641a"))
  circle((8.75, 2.5), radius: 1.08, fill: rgb("#2e9d8a"), stroke: 0.7pt + rgb("#1b6b5e"))
  content((1.1, 2.5), _lbl(size: 6.8pt)[第三卷\ 单阶/多阶\ UC-FAS], fill: _blue)
  content((5.6, 3.45), _lbl(size: 7.2pt)[第二卷　子全驱系统], fill: rgb("#8a4d0c"))
  content((5.9, 2.25), _lbl(size: 6.2pt)[单阶/多阶子全驱\ 强/弱 UC-FAS\ 严格反馈、非自治\ 平坦与相对阶], fill: rgb("#6b3a06"))
  content((8.75, 2.72), _lbl(size: 6.8pt)[第一卷\ 全局全驱], fill: white)
  content((8.75, 1.95), _lbl(size: 6.0pt)[单阶/多阶\ 全局全驱], fill: white)
})

// 图 1.4 第一卷的结构
#let fig14() = canvas(length: 0.65cm, {
  import draw: *
  let content = _ct
  circle((6.0, 4.2), radius: 1.45, fill: rgb("#3f6fa8"), stroke: 0.8pt + _blue)
  content((6.0, 4.55), _lbl(size: 8pt)[第一部分], fill: white)
  content((6.0, 4.12), _lbl(size: 8.4pt)[基本理论], fill: white)
  content((6.0, 3.65), _lbl(size: 6.8pt)[全局全驱模型\\ 全驱系统控制], fill: white)
  // 分支框
  rect((0.2, 6.2), (4.5, 7.8), radius: 0.1, stroke: 0.7pt + _blue, fill: rgb("#f2f7fc"))
  content((2.35, 7.35), _lbl(size: 7.8pt)[第二部分　不确定全驱系统], fill: _blue)
  content((2.35, 6.75), _lbl(size: 6.8pt)[干扰抑制与解耦\\ 鲁棒与自适应控制], fill: _ink)
  rect((7.5, 6.2), (11.7, 7.8), radius: 0.1, stroke: 0.7pt + _blue, fill: rgb("#f2f7fc"))
  content((9.6, 7.35), _lbl(size: 7.8pt)[第三部分　广义严格反馈系统], fill: _blue)
  content((9.6, 6.70), _lbl(size: 6.6pt)[统一维数/递增维数\\ 非仿射/高阶反步], fill: _ink)
  rect((3.2, 0.1), (8.8, 1.4), radius: 0.1, stroke: 0.7pt + _blue, fill: rgb("#f2f7fc"))
  content((6.0, 1.02), _lbl(size: 7.8pt)[第四部分　输出反馈与 I 型系统], fill: _blue)
  content((6.0, 0.48), _lbl(size: 6.8pt)[基于观测器的控制\\ I 型系统的鲁棒镇定], fill: _ink)
  line((5.1, 5.3), (3.0, 6.2), stroke: 0.8pt + _blue, mark: (end: "stealth"))
  line((6.9, 5.3), (8.8, 6.2), stroke: 0.8pt + _blue, mark: (end: "stealth"))
  line((6.0, 2.75), (6.0, 1.4), stroke: 0.8pt + _blue, mark: (end: "stealth"))
})

// 图 3.1 全局全驱系统方法的一般流程
#let fig31() = canvas(length: 0.65cm, {
  import draw: *
  let content = _ct
  let bx(p, w, h, t, c: _blue) = {
    rect(p, (p.at(0)+w, p.at(1)+h), radius: 0.08, stroke: 0.75pt + c, fill: rgb("#f4f8fc"))
    content((p.at(0)+w/2, p.at(1)+h/2), _lbl(size: 6.8pt)[#t], fill: _ink)
  }
  bx((0.1, 5.2), 2.6, 0.95, [原系统])
  bx((0.1, 3.3), 2.6, 0.95, [闭环系统])
  bx((0.1, 1.4), 2.6, 0.95, [闭环系统响应])
  bx((7.0, 5.2), 3.4, 0.95, [全局全驱模型])
  bx((7.0, 3.3), 3.4, 0.95, [线性闭环系统])
  bx((7.0, 1.4), 3.4, 0.95, [解析系统响应])
  line((2.7, 5.65), (7.0, 5.65), stroke: 0.8pt + _red, mark: (end: "stealth"))
  content((4.85, 6.05), _lbl(size: 6.6pt)[② 同胚/等价变换], fill: _red)
  line((7.0, 3.75), (2.7, 3.75), stroke: 0.8pt + _blue, mark: (end: "stealth"))
  content((4.85, 4.12), _lbl(size: 6.6pt)[③ 控制器设计], fill: _blue)
  line((2.7, 3.55), (2.7, 2.35), stroke: 0.8pt + _ink, mark: (end: "stealth"))
  line((7.0, 3.55), (7.0, 2.35), stroke: 0.8pt + _ink, mark: (end: "stealth"))
  line((8.7, 1.4), (8.7, 0.65), stroke: 0.8pt + _blue, mark: (end: "stealth"))
  content((8.7, 0.3), _lbl(size: 6.6pt)[④ 解析求解], fill: _blue)
  line((2.7, 1.35), (2.7, 0.75), stroke: 0.8pt + _ink, mark: (end: "stealth"))
  line((7.0, 1.35), (2.8, 0.75), stroke: 0.8pt + _blue, mark: (end: "stealth"))
})

// 图 4.1 粗-精跟踪系统
#let fig41() = canvas(length: 0.62cm, {
  import draw: *
  let content = _ct
  rect((0, 1.2), (11.2, 5.8), radius: 0.1, stroke: 0.6pt + rgb("#888888"), fill: rgb("#fafafa"), dash: "dashed")
  content((5.6, 5.45), _lbl(size: 7.2pt)[粗跟踪子系统], fill: _blue)
  content((1.1, 5.0), _lbl(size: 6.7pt)[$d$ 干扰], fill: _ink)
  line((1.1, 4.75), (1.1, 3.4), stroke: 0.7pt + _ink, mark: (end: "stealth"))
  circle((1.1, 3.25), radius: 0.18, stroke: 0.7pt + _ink)
  line((1.1, 3.05), (1.1, 2.65), stroke: 0.7pt + _ink)
  line((0.3, 2.65), (6.8, 2.65), stroke: 0.7pt + _ink)
  rect((2.0, 3.8), (3.5, 4.45), radius: 0.06, stroke: 0.7pt + _ink, fill: white)
  content((2.75, 4.12), _lbl(size: 6.5pt)[FAS 控制器], fill: _ink)
  rect((4.1, 2.95), (5.6, 3.7), radius: 0.06, stroke: 0.7pt + _ink, fill: white)
  content((4.85, 3.32), _lbl(size: 6.8pt)[$c_1 / (s+a_1)$], fill: _ink)
  rect((6.2, 2.75), (10.8, 3.85), radius: 0.06, stroke: 0.7pt + _blue, fill: white)
  content((8.5, 3.3), _lbl(size: 6.6pt)[粗跟踪对象：$dot.double(theta)_1 + D_1(dot(theta)_1)dot(theta)_1 + K(theta)_1 = tau_1$], fill: _ink)
  line((1.1, 2.65), (4.1, 2.65), stroke: 0.7pt + _ink, mark: (end: "stealth"))
  line((5.6, 3.3), (6.2, 3.3), stroke: 0.7pt + _ink, mark: (end: "stealth"))
  line((8.5, 2.75), (8.5, 2.15), stroke: 0.7pt + _ink, mark: (end: "stealth"))
  content((8.7, 2.0), _lbl(size: 6.7pt)[$theta_1$], fill: _ink)
  // 精跟踪子系统
  rect((3.6, 0.1), (11.2, 1.6), radius: 0.1, stroke: 0.6pt + rgb("#888888"), fill: rgb("#fdfdfd"), dash: "dashed")
  content((7.4, 1.25), _lbl(size: 7.0pt)[精跟踪子系统], fill: _blue)
  content((0.5, 0.95), _lbl(size: 6.7pt)[$u_2$], fill: _ink)
  line((1.0, 0.85), (3.9, 0.85), stroke: 0.7pt + _ink, mark: (end: "stealth"))
  rect((4.0, 0.45), (5.2, 1.05), radius: 0.05, stroke: 0.7pt + _ink, fill: white)
  content((4.6, 0.75), _lbl(size: 6.2pt)[$c_2/(s+a_2)$], fill: _ink)
  rect((5.7, 0.4), (10.6, 1.1), radius: 0.05, stroke: 0.7pt + _ink, fill: white)
  content((8.15, 0.75), _lbl(size: 6.5pt)[$M_2(dot.double(theta)_2)$ 精跟踪对象], fill: _ink)
  line((8.5, 2.0), (8.5, 1.1), stroke: 0.7pt + _ink, mark: (end: "stealth"))
  line((5.2, 0.75), (5.7, 0.75), stroke: 0.7pt + _ink, mark: (end: "stealth"))
})

// 图 6.1 变换 (6.3) 的示意
#let fig61() = canvas(length: 0.68cm, {
  import draw: *
  let content = _ct
  // 左列：z 及其导数
  content((0.8, 4.95), _lbl(size: 7.5pt)[$z$], fill: _ink)
  content((0.8, 4.05), _lbl(size: 7.5pt)[$dot(z)$], fill: _ink)
  content((0.8, 3.15), _lbl(size: 7.5pt)[$dot.double(z)$], fill: _ink)
  content((0.8, 2.2), _lbl(size: 7.5pt)[$dots.v$], fill: _ink)
  content((0.8, 1.25), _lbl(size: 7.2pt)[$z^((n-1))$], fill: _ink)
  // 右列：x
  content((10.2, 4.95), _lbl(size: 7.5pt)[$x_1$], fill: _ink)
  content((10.2, 4.05), _lbl(size: 7.5pt)[$x_2$], fill: _ink)
  content((10.2, 3.15), _lbl(size: 7.5pt)[$x_3$], fill: _ink)
  content((10.2, 2.2), _lbl(size: 7.5pt)[$dots.v$], fill: _ink)
  content((10.2, 1.25), _lbl(size: 7.2pt)[$x_n$], fill: _ink)
  // 水平箭头
  line((1.55, 4.95), (9.45, 4.95), stroke: 0.8pt + _blue, mark: (end: "stealth"))
  line((1.55, 4.05), (9.45, 4.05), stroke: 0.8pt + _blue, mark: (end: "stealth"))
  line((1.55, 3.15), (9.45, 3.15), stroke: 0.8pt + _blue, mark: (end: "stealth"))
  line((1.55, 1.25), (9.45, 1.25), stroke: 0.8pt + _blue, mark: (end: "stealth"))
  // 竖向派生箭头
  line((1.1, 4.75), (1.1, 4.25), stroke: 0.6pt + _ink, mark: (end: "stealth"))
  line((1.1, 3.85), (1.1, 3.35), stroke: 0.6pt + _ink, mark: (end: "stealth"))
  line((1.1, 2.95), (1.1, 2.35), stroke: 0.6pt + _ink, mark: (end: "stealth"))
  line((5.5, 4.75), (5.5, 2.35), stroke: 0.6pt + _ink, mark: (end: "stealth"))
  content((5.5, 0.65), _lbl(size: 7pt)[逐阶取导：$x_2 = h_1(x_1,zeta,t)$，依次确定 $x_3, dots, x_n$], fill: _blue)
})

// 图 6.2 弹性关节机器人
#let fig62() = canvas(length: 0.62cm, {
  import draw: *
  let content = _ct
  // 基座 J2
  rect((0.2, 0.5), (1.8, 2.4), radius: 0.1, stroke: 0.8pt + _ink, fill: rgb("#dde7f2"))
  content((1.0, 1.4), _lbl(size: 7.5pt)[基座 $J_2$], fill: _ink)
  // 关节与弹性弹簧
  circle((2.3, 1.45), radius: 0.32, stroke: 0.8pt + _ink, fill: rgb("#f6d6a8"))
  content((2.3, 0.68), _lbl(size: 7pt)[$q_2$], fill: _ink)
  line((2.6, 1.45), (4.2, 1.45), stroke: 0.8pt + _ink)
  // 弹簧 k
  for i in range(5) {
    line((4.2 + i*0.36, 1.45), (4.38 + i*0.36, 1.85), stroke: 0.7pt + _red)
    line((4.38 + i*0.36, 1.85), (4.56 + i*0.36, 1.45), stroke: 0.7pt + _red)
  }
  content((5.1, 2.15), _lbl(size: 7pt)[弹簧 $k$], fill: _red)
  circle((6.1, 1.45), radius: 0.3, stroke: 0.8pt + _ink, fill: rgb("#f6d6a8"))
  content((6.1, 0.68), _lbl(size: 7pt)[$q_1$], fill: _ink)
  // 连杆 J1
  line((6.4, 1.3), (10.8, 1.75), (10.8, 2.15), (6.4, 1.65), close: true, stroke: 0.8pt + _ink, fill: rgb("#e7eef6"))
  content((8.9, 2.55), _lbl(size: 7.2pt)[连杆 $J_1$], fill: _ink)
  // 力矩
  arc((1.0, 2.65), radius: 0.55, start: 20deg, stop: 330deg, stroke: 0.8pt + _blue, mark: (end: "stealth"))
  content((1.55, 2.9), _lbl(size: 7pt)[$tau$], fill: _blue)
})

// 图 6.3 多弹簧-质量系统
#let fig63() = canvas(length: 0.62cm, {
  import draw: *
  let content = _ct
  let mass(x, y, w: 0.75, h: 0.55, label: none) = {
    rect((x, y), (x+w, y+h), stroke: 0.7pt + _ink, fill: rgb("#dde7f2"))
    if label != none { content((x+w/2, y+h/2), _lbl(size: 6.2pt)[#label], fill: _ink) }
  }
  let spring(x1, x2, y) = {
    let n = 5
    let dx = (x2 - x1) / (2*n)
    for i in range(n) {
      line((x1 + 2*i*dx, y), (x1 + (2*i+1)*dx, y+0.0), stroke: 0.6pt + _red)
      line((x1 + (2*i+1)*dx, y), (x1 + (2*i+1.5)*dx, y+0.22), stroke: 0.6pt + _red)
      line((x1 + (2*i+1.5)*dx, y+0.22), (x1 + (2*i+2)*dx, y), stroke: 0.6pt + _red)
    }
  }
  // (a)
  content((0.2, 4.55), _lbl(size: 7pt)[（a）], fill: _ink)
  line((0.8, 4.2), (1.2, 4.2), stroke: 0.7pt + _ink)
  mass(1.2, 3.95, label: [$m_1$])
  spring(1.95, 2.85, 4.2)
  mass(2.85, 3.95, label: [$m_2$])
  line((3.6, 4.2), (4.5, 4.2), stroke: 0.7pt + _ink, mark: (end: "stealth"))
  content((4.8, 4.35), _lbl(size: 6.8pt)[$u$], fill: _blue)
  content((3.0, 5.2), _lbl(size: 7pt)[子系统（a）：单链], fill: _blue)
  // (b)
  content((0.2, 2.65), _lbl(size: 7pt)[（b）], fill: _ink)
  line((0.8, 2.3), (1.1, 2.3), stroke: 0.7pt + _ink)
  mass(1.1, 2.05, label: [$m_11$])
  spring(1.85, 2.55, 2.3)
  mass(2.55, 2.05, label: [$m_12$])
  spring(3.3, 4.0, 2.3)
  mass(4.0, 2.05, label: [$m_1n_1$])
  line((4.0, 2.6), (4.6, 2.6), stroke: 0.7pt + _ink, mark: (end: "stealth"))
  content((4.85, 2.75), _lbl(size: 6.7pt)[$u_1$], fill: _blue)
  content((2.9, 1.45), _lbl(size: 6.6pt)[第 1 组], fill: _blue)
  // group 2
  line((5.7, 2.3), (6.0, 2.3), stroke: 0.7pt + _ink)
  mass(6.0, 2.05, label: [$m_21$])
  spring(6.75, 7.45, 2.3)
  mass(7.45, 2.05, label: [$m_22$])
  spring(8.2, 8.9, 2.3)
  mass(8.9, 2.05, label: [$m_2n_2$])
  line((8.9, 2.6), (9.5, 2.6), stroke: 0.7pt + _ink, mark: (end: "stealth"))
  content((9.75, 2.75), _lbl(size: 6.7pt)[$u_2$], fill: _blue)
  content((7.9, 1.45), _lbl(size: 6.6pt)[第 2 组], fill: _blue)
  // (c)
  content((0.2, 0.55), _lbl(size: 7pt)[（c）], fill: _ink)
  line((0.8, 0.2), (1.1, 0.2), stroke: 0.7pt + _ink)
  mass(1.1, -0.05, label: [$m_1$])
  spring(1.85, 2.55, 0.2)
  mass(2.55, -0.05, label: [$m_2$])
  spring(3.3, 4.0, 0.2)
  mass(4.0, -0.05, label: [$m_n$])
  line((4.0, 0.5), (4.6, 0.5), stroke: 0.7pt + _ink, mark: (end: "stealth"))
  content((4.85, 0.65), _lbl(size: 6.7pt)[$u$], fill: _blue)
})
