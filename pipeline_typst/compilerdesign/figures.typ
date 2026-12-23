// ============================================================
//  CeTZ 重绘示意图（所有图内文字为中文）
// ============================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let ink = rgb("#1a1a1a")
#let boxfill = rgb("#f5f8fb")

// 带边框的文本框节点
#let boxnode(pos, body, width: none, bg: white, st: 0.7pt + ink, textsize: 8.2pt) = {
  import draw: *
  content(pos, block(
    width: if width == none { auto } else { width },
    inset: (x: 4pt, y: 3pt),
    stroke: st,
    fill: bg,
    radius: 1.2pt,
    align(center, {
      set par(justify: false, first-line-indent: 0pt, leading: 0.62em, spacing: 0.25em)
      text(size: textsize, font: ("Noto Sans SC", "Times New Roman"), body)
    }),
  ))
}

#let arrow(a, b, st: 0.7pt + ink, hasmark: true) = {
  import draw: *
  line(a, b, stroke: st, mark: if hasmark { (end: (symbol: ">", fill: ink, scale: 0.45)) } else { none })
}

// ---------- 图 2.1 典型编译器工具链 ----------
#let fig2_1() = canvas(length: 1cm, {
  import draw: *
  // 第一行
  boxnode((1.15, 4.6), [源程序#linebreak() (prog.c)], width: 2.0cm)
  boxnode((3.8, 4.6), [预处理器#linebreak() (cpp)], width: 2.0cm)
  boxnode((6.55, 4.6), [预处理后的#linebreak()源程序], width: 2.1cm)
  boxnode((9.3, 4.6), [编译器#linebreak() (cc1)], width: 2.1cm)
  boxnode((11.95, 4.6), [汇编代码#linebreak() (prog.s)], width: 2.2cm)
  boxnode((14.5, 4.6), [汇编器#linebreak() (as)], width: 2.0cm)
  // 头文件
  boxnode((3.8, 6.35), [头文件#linebreak() (stdio.h)], width: 2.0cm)
  // 第二行
  boxnode((14.5, 2.5), [目标代码#linebreak() (prog.o)], width: 2.2cm)
  boxnode((11.95, 2.5), [静态#linebreak()链接器#linebreak() (ld)], width: 1.9cm)
  boxnode((9.15, 2.5), [可执行程序#linebreak() (prog)], width: 2.1cm)
  boxnode((6.5, 2.5), [动态#linebreak()链接器#linebreak() (ld.so)], width: 1.9cm)
  boxnode((3.8, 2.5), [运行中的#linebreak()进程], width: 2.1cm)
  // 库
  boxnode((11.95, 0.75), [库#linebreak() (libc.a)], width: 1.9cm)
  boxnode((6.5, 0.75), [动态库#linebreak() (libc.so)], width: 2.1cm)
  // 箭头
  arrow((2.3, 4.6), (2.65, 4.6))
  arrow((4.95, 4.6), (5.3, 4.6))
  arrow((7.75, 4.6), (8.1, 4.6))
  arrow((10.5, 4.6), (10.85, 4.6))
  arrow((13.2, 4.6), (13.55, 4.6))
  arrow((3.8, 5.85), (3.8, 5.05))
  arrow((14.5, 3.75), (14.5, 3.1))
  arrow((13.55, 2.5), (12.95, 2.5))
  arrow((10.95, 2.5), (10.25, 2.5))
  arrow((8.05, 2.5), (7.5, 2.5))
  arrow((5.5, 2.5), (4.9, 2.5))
  arrow((11.95, 1.45), (11.95, 2.05))
  arrow((6.5, 1.55), (6.5, 2.05))
})

// ---------- 图 2.2 Unix 编译器的各个阶段 ----------
#let fig2_2() = canvas(length: 1cm, {
  import draw: *
  let y1 = 3.4
  let y2 = 1.4
  // 第一行（从左到右）
  boxnode((1.15, y1), [字符流], width: 1.8cm, bg: boxfill)
  boxnode((3.65, y1), [扫描器], width: 1.9cm)
  boxnode((6.2, y1), [词法#linebreak()单元], width: 1.7cm, bg: boxfill)
  boxnode((8.7, y1), [解析器], width: 1.9cm)
  boxnode((11.4, y1), [抽象#linebreak()语法树], width: 1.9cm, bg: boxfill)
  arrow((2.1, y1), (2.65, y1))
  arrow((4.65, y1), (5.3, y1))
  arrow((7.1, y1), (7.7, y1))
  arrow((9.7, y1), (10.4, y1))
  // 折到第二行
  arrow((11.4, 2.85), (11.4, 2.25))
  arrow((11.4, 2.2), (14.15, 2.2))
  arrow((14.15, 2.2), (14.15, 1.85))
  // 第二行（从右到左）
  boxnode((14.15, y2), [语义#linebreak()例程], width: 1.9cm)
  boxnode((11.5, y2), [中间#linebreak()表示], width: 1.9cm, bg: boxfill)
  boxnode((9.0, y2), [优化器], width: 1.8cm)
  boxnode((6.45, y2), [中间#linebreak()表示], width: 1.9cm, bg: boxfill)
  boxnode((3.85, y2), [代码#linebreak()生成器], width: 1.9cm)
  boxnode((1.15, y2), [汇编#linebreak()代码], width: 1.8cm, bg: boxfill)
  arrow((13.1, y2), (12.5, y2))
  arrow((10.45, y2), (9.95, y2))
  arrow((8.0, y2), (7.45, y2))
  arrow((5.4, y2), (4.85, y2))
  arrow((2.8, y2), (2.1, y2))
})

// ---------- 图 2.3 示例 AST ----------
#let fig2_3() = canvas(length: 1cm, {
  import draw: *
  // 内部节点（方框）与叶子节点
  boxnode((6.0, 5.2), [赋值], width: 1.8cm, bg: boxfill)
  boxnode((2.8, 4.0), [标识符#linebreak()height], width: 2.0cm)
  boxnode((7.6, 4.0), [乘法], width: 1.8cm, bg: boxfill)
  boxnode((5.6, 2.8), [加法], width: 1.8cm, bg: boxfill)
  boxnode((9.6, 2.8), [函数调用], width: 2.0cm, bg: boxfill)
  boxnode((4.2, 1.6), [标识符#linebreak()width], width: 1.9cm)
  boxnode((6.7, 1.6), [整数#linebreak()56], width: 1.5cm)
  boxnode((9.0, 1.6), [标识符#linebreak()factor], width: 1.9cm)
  boxnode((11.1, 1.6), [标识符#linebreak()foo], width: 1.7cm)
  // 连接线
  arrow((5.2, 4.95), (3.2, 4.35))
  arrow((6.8, 4.95), (7.2, 4.35))
  arrow((7.3, 3.75), (6.0, 3.15))
  arrow((7.9, 3.75), (9.2, 3.15))
  arrow((5.6, 2.55), (4.4, 1.95))
  arrow((5.6, 2.55), (6.5, 1.95))
  arrow((9.6, 2.55), (9.0, 1.95))
  arrow((9.6, 2.55), (11.0, 1.95))
})

// ============================================================
//  第三章：有限自动机与 Flex 插图
// ============================================================
#let st(pos, label, acc: false, r: 0.30, ts: 6.6pt) = {
  import draw: *
  if acc { circle(pos, radius: r + 0.07, stroke: 0.65pt + ink) }
  circle(pos, radius: r, fill: white, stroke: 0.65pt + ink)
  content(pos, text(size: ts, font: ("Times New Roman", "Noto Sans SC"), label))
}

// 起点黑点与指向某状态的箭头
#let startarrow(pos, to, r: 0.30) = {
  import draw: *
  circle(pos, radius: 0.05, fill: ink)
  let dx = to.at(0) - pos.at(0)
  let dy = to.at(1) - pos.at(1)
  let d = calc.sqrt(dx * dx + dy * dy)
  line(pos, (to.at(0) - dx / d * r, to.at(1) - dy / d * r), stroke: 0.65pt + ink,
       mark: (end: (symbol: ">", fill: ink, scale: 0.4)))
}

// 直线或弯曲边：bend 为垂直方向的弯曲量（单位坐标）
#let sedge(a, b, label: none, bend: 0, r: 0.30, lshift: 0, lsize: 6.8pt, both: false) = {
  import draw: *
  let ax = a.at(0); let ay = a.at(1)
  let bx = b.at(0); let by = b.at(1)
  let dx = bx - ax; let dy = by - ay
  let d = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / d; let uy = dy / d
  let sa = (ax + ux * r, ay + uy * r)
  let eb = (bx - ux * r, by - uy * r)
  let mk = if both { (start: (symbol: ">", fill: ink, scale: 0.4), end: (symbol: ">", fill: ink, scale: 0.4)) } else { (end: (symbol: ">", fill: ink, scale: 0.4)) }
  if bend == 0 {
    line(sa, eb, stroke: 0.65pt + ink, mark: mk)
  } else {
    let mx = (ax + bx) / 2 - bend * dy / d
    let my = (ay + by) / 2 + bend * dx / d
    let s2 = (ax + ux * r + (bend * dy / d) * 0.0, ay + uy * r)
    bezier(sa, (mx, my), (mx, my), eb, stroke: 0.65pt + ink, mark: mk)
  }
  if label != none {
    let mx = (ax + bx) / 2
    let my = (ay + by) / 2
    if bend != 0 {
      mx = mx - bend * dy / d * 1.25
      my = my + bend * dx / d * 1.25
    }
    content((mx + lshift, my), box(fill: white, inset: 0.8pt, text(size: lsize, font: ("Times New Roman", "Noto Sans SC"), label)))
  }
}

// 自环（位于状态上方）
#let sloop(pos, label: none, r: 0.30, above: 0.55, lsize: 6.8pt) = {
  import draw: *
  let x = pos.at(0); let y = pos.at(1)
  bezier((x - r * 0.38, y + r * 0.92), (x - 0.42, y + r + above), (x + 0.42, y + r + above), (x + r * 0.38, y + r * 0.92),
         stroke: 0.65pt + ink, mark: (end: (symbol: ">", fill: ink, scale: 0.4)))
  if label != none {
    content((x, y + r + above * 0.92), box(fill: white, inset: 0.8pt, text(size: lsize, font: ("Times New Roman", "Noto Sans SC"), label)))
  }
}

// ---------- 图 3.2 RE、NFA、DFA 之间的关系 ----------
#let fig3_2() = canvas(length: 1cm, {
  import draw: *
  boxnode((0.9, 1.6), [正则#linebreak()表达式], width: 1.7cm)
  boxnode((4.5, 1.6), [非确定有限#linebreak()自动机], width: 2.0cm)
  boxnode((8.1, 1.6), [确定有限#linebreak()自动机], width: 1.9cm)
  boxnode((11.5, 1.6), [代码#linebreak() (转移矩阵)], width: 1.9cm)
  arrow((1.85, 1.6), (3.4, 1.6))
  arrow((5.6, 1.6), (7.05, 1.6))
  arrow((9.15, 1.6), (10.45, 1.6))
  content((2.62, 2.35), text(size: 7.2pt, align(center)[汤普森#linebreak()构造]))
  content((6.3, 2.35), text(size: 7.2pt, align(center)[子集#linebreak()构造]))
  content((9.8, 2.35), text(size: 7.2pt, align(center)[转移#linebreak()矩阵]))
})

// ---------- 图 3.4 子集构造：NFA 与 DFA ----------
#let fig3_4() = canvas(length: 1.1cm, {
  import draw: *
  let r = 0.28
  // ===== 上半部分：带编号的 NFA =====
  let n0 = (0.8, 4.0); let n1 = (1.8, 4.0); let n2 = (2.8, 4.0); let n3 = (3.8, 4.0)
  let n8 = (4.9, 5.25); let n9 = (6.0, 5.25); let n10 = (7.1, 5.25); let n11 = (8.2, 5.25)
  let n4 = (4.9, 2.85); let n5 = (6.0, 2.85); let n6 = (7.1, 2.85); let n7 = (8.2, 2.85)
  let n12 = (9.3, 4.0); let n13 = (10.3, 4.0)
  startarrow((0.35, 4.0), n0, r: r)
  sedge(n0, n1, label: [a], r: r); sedge(n1, n2, label: [ε], r: r); sedge(n2, n3, label: [ε], r: r)
  sedge(n3, n8, label: [ε], r: r); sedge(n3, n4, label: [ε], r: r)
  sedge(n8, n9, label: [a], r: r); sedge(n9, n10, label: [t], r: r); sedge(n10, n11, label: [ε], r: r)
  sedge(n4, n5, label: [c], r: r); sedge(n5, n6, label: [o], r: r); sedge(n6, n7, label: [w], r: r)
  sedge(n11, n12, label: [ε], r: r); sedge(n7, n12, label: [ε], r: r, bend: -0.35)
  sedge(n12, n13, label: [ε], r: r)
  for (p, lab, ac) in ((n0, [N0], false), (n1, [N1], false), (n2, [N2], false), (n3, [N3], false),
                       (n8, [N8], false), (n9, [N9], false), (n10, [N10], false), (n11, [N11], false),
                       (n4, [N4], false), (n5, [N5], false), (n6, [N6], false), (n7, [N7], false),
                       (n12, [N12], false), (n13, [N13], true)) {
    st(p, lab, acc: ac, r: r)
  }
  // ===== 下半部分：DFA =====
  let d0 = (1.2, 1.2); let d1 = (3.7, 1.2); let d2 = (6.1, 1.2)
  let d3 = (8.7, 2.25); let d4 = (11.5, 2.25)
  let d5 = (8.7, 0.15); let d6 = (11.5, 0.15)
  startarrow((0.55, 1.2), d0, r: r)
  sedge(d0, d1, label: [a], r: 0.44)
  sedge(d1, d2, label: [c], r: 0.44)
  sedge(d2, d3, label: [o], r: 0.42)
  sedge(d3, d4, label: [w], r: 0.5)
  sedge(d2, d5, label: [a], r: 0.42)
  sedge(d5, d6, label: [t], r: 0.5)
  sedge(d4, d2, label: [c], bend: 0.6, r: 0.5)
  sedge(d6, d2, label: [c], bend: -0.6, r: 0.5)
  st(d0, [D0:#linebreak()N0], r: 0.40, ts: 5.8pt)
  st(d1, [D1:#linebreak()N1, N2,#linebreak()N3, N4,#linebreak()N8, N13], acc: true, r: 0.56, ts: 5.6pt)
  st(d2, [D2:#linebreak()N5, N9], r: 0.44, ts: 5.8pt)
  st(d3, [D3:#linebreak()N6], r: 0.36, ts: 5.8pt)
  st(d4, [D4:#linebreak()N7, N12,#linebreak()N13, N2,#linebreak()N3, N4,#linebreak()N8], acc: true, r: 0.56, ts: 5.4pt)
  st(d5, [D5:#linebreak()N10], r: 0.36, ts: 5.8pt)
  st(d6, [D6:#linebreak()N11, N12,#linebreak()N13, N2,#linebreak()N3, N4,#linebreak()N8], acc: true, r: 0.56, ts: 5.4pt)
})

// ---------- 图 3.6 Flex 文件结构 ----------
#let fig3_6() = canvas(length: 1cm, {
  import draw: *
  boxnode((7.0, 4.35), [%{#linebreak()C 语言前导代码#linebreak()%}], width: 10.5cm, st: 0.7pt + ink)
  boxnode((7.0, 3.15), [字符类], width: 10.5cm)
  boxnode((7.0, 1.95), [%%#linebreak()正则表达式规则], width: 10.5cm)
  boxnode((7.0, 0.75), [%%#linebreak()附加代码], width: 10.5cm)
})

// ---------- 图 3.10 Flex 程序的构建流程 ----------
#let fig3_10() = canvas(length: 1cm, {
  import draw: *
  boxnode((1.2, 4.3), [scanner.flex], width: 2.3cm)
  boxnode((4.25, 4.3), [Flex], width: 1.6cm)
  boxnode((7.2, 4.3), [scanner.c], width: 2.2cm)
  boxnode((4.25, 2.9), [编译器], width: 1.6cm)
  boxnode((7.2, 2.9), [scanner.o], width: 2.1cm)
  boxnode((4.25, 1.5), [编译器], width: 1.6cm)
  boxnode((7.2, 1.5), [main.o], width: 2.0cm)
  boxnode((1.2, 2.9), [main.c], width: 2.1cm)
  boxnode((1.2, 1.5), [token.h], width: 2.1cm)
  boxnode((10.3, 2.2), [链接器], width: 1.8cm)
  boxnode((13.2, 2.2), [scanner.exe], width: 2.3cm)
  arrow((2.4, 4.3), (3.4, 4.3))
  arrow((5.1, 4.3), (6.05, 4.3))
  arrow((7.2, 3.85), (7.2, 3.35))
  arrow((2.3, 2.9), (3.4, 2.9))
  arrow((5.1, 2.9), (6.1, 2.9))
  arrow((2.3, 1.5), (3.4, 1.5))
  arrow((5.1, 1.5), (6.15, 1.5))
  // token.h 被 scanner.flex 与 main.c 包含
  arrow((2.2, 1.95), (1.9, 3.95))
  arrow((2.2, 1.95), (1.9, 2.55))
  arrow((8.3, 2.9), (9.35, 2.45))
  arrow((8.2, 1.5), (9.35, 1.95))
  arrow((11.25, 2.2), (12.0, 2.2))
})

// ---------- 小自动机：关键字 for / 标识符 / 数字 ----------
#let auto_for() = canvas(length: 0.8cm, {
  import draw: *
  let r = 0.32
  let p0 = (0.6, 0.6); let p1 = (1.8, 0.6); let p2 = (3.0, 0.6); let p3 = (4.2, 0.6)
  startarrow((0.1, 0.6), p0, r: r)
  sedge(p0, p1, label: [f], r: r); sedge(p1, p2, label: [o], r: r); sedge(p2, p3, label: [r], r: r)
  st(p0, [0], r: r); st(p1, [1], r: r); st(p2, [2], r: r); st(p3, [3], acc: true, r: r)
})

#let auto_id() = canvas(length: 0.8cm, {
  import draw: *
  let r = 0.32
  let p0 = (0.6, 0.9); let p1 = (2.0, 0.9); let p2 = (3.5, 0.9)
  startarrow((0.1, 0.9), p0, r: r)
  sedge(p0, p1, label: [a-z], r: r); sedge(p1, p2, label: [a-z#linebreak()0-9], r: r)
  sloop(p2, label: [a-z#linebreak()0-9], r: r, above: 0.55)
  st(p0, [0], r: r); st(p1, [1], r: r); st(p2, [2], acc: true, r: r)
})

#let auto_num() = canvas(length: 0.8cm, {
  import draw: *
  let r = 0.32
  let p0 = (0.6, 0.9); let p1 = (2.0, 1.45); let p2 = (3.5, 1.45); let p3 = (2.0, 0.25)
  startarrow((0.1, 0.9), p0, r: r)
  sedge(p0, p1, label: [1-9], r: r); sedge(p1, p2, label: [0-9], r: r); sedge(p0, p3, label: [0], r: r)
  sloop(p2, label: [0-9], r: r, above: 0.55)
  st(p0, [0], r: r); st(p1, [1], r: r); st(p2, [2], acc: true, r: r); st(p3, [3], acc: true, r: r)
})

// ---------- NFA：[a-z]*ing 与 a*(ab|ac) ----------
#let nfa_ing() = canvas(length: 0.8cm, {
  import draw: *
  let r = 0.32
  let p0 = (0.8, 0.7); let p1 = (2.3, 0.7); let p2 = (3.7, 0.7); let p3 = (5.1, 0.7)
  startarrow((0.25, 0.7), p0, r: r)
  sloop(p0, label: [a-z], r: r, above: 0.5)
  sedge(p0, p1, label: [i], r: r); sedge(p1, p2, label: [n], r: r); sedge(p2, p3, label: [g], r: r)
  st(p0, [0], r: r); st(p1, [1], r: r); st(p2, [2], r: r); st(p3, [3], acc: true, r: r)
})

#let nfa_a_ab_ac() = canvas(length: 0.85cm, {
  import draw: *
  let r = 0.30
  let p0 = (1.1, 0.9); let p1 = (2.7, 1.5); let p2 = (4.2, 1.5); let p3 = (5.7, 1.5)
  let p4 = (2.7, 0.3); let p5 = (4.2, 0.3); let p6 = (5.7, 0.3)
  startarrow((0.4, 0.9), p0, r: r)
  sloop(p0, label: [a], r: r, above: 0.5)
  sedge(p0, p1, label: [ε], r: r); sedge(p0, p4, label: [ε], r: r)
  sedge(p1, p2, label: [a], r: r); sedge(p2, p3, label: [b], r: r)
  sedge(p4, p5, label: [a], r: r); sedge(p5, p6, label: [c], r: r)
  st(p0, [0], r: r); st(p1, [1], r: r); st(p2, [2], r: r); st(p3, [3], acc: true, r: r)
  st(p4, [4], r: r); st(p5, [5], r: r); st(p6, [6], acc: true, r: r)
})

// ---------- 汤普森构造：基本情形与三种组合 ----------
#let th_base() = canvas(length: 0.8cm, {
  import draw: *
  let r = 0.30
  let p0 = (1.2, 0.55); let p1 = (2.6, 0.55)
  startarrow((0.45, 0.55), p0, r: r); sedge(p0, p1, label: [a], r: r)
  st(p0, [0], r: r); st(p1, [1], acc: true, r: r)
  let q0 = (4.6, 0.55); let q1 = (6.0, 0.55)
  startarrow((3.85, 0.55), q0, r: r); sedge(q0, q1, label: [ε], r: r)
  st(q0, [0], r: r); st(q1, [1], acc: true, r: r)
})

#let th_concat() = canvas(length: 0.9cm, {
  import draw: *
  let r = 0.28
  let p0 = (1.0, 0.8); let p1 = (2.9, 0.8); let p2 = (3.55, 0.8); let p3 = (5.3, 0.8)
  // 两个矩形表示子自动机 A、B
  rect((1.45, 0.25), (1.85, 1.1), stroke: 0.6pt + luma(120))
  rect((3.75, 0.25), (1.45, 1.1), stroke: 0.6pt + luma(120))
  startarrow((0.35, 0.8), p0, r: r)
  sedge(p0, p1, r: r)
  sedge(p1, p2, label: [ε], r: r)
  sedge(p2, p3, r: r)
  content((1.72, 0.8), text(size: 8pt)[A]); content((4.05, 0.8), text(size: 8pt)[B])
  st(p0, [0], r: r); st(p1, [1], r: r); st(p2, [2], r: r); st(p3, [3], acc: true, r: r)
})

#let th_alt() = canvas(length: 0.8cm, {
  import draw: *
  let r = 0.27
  let p0 = (0.9, 0.8); let p1 = (2.3, 1.5); let p2 = (3.9, 1.5); let p3 = (5.2, 0.8)
  let q1 = (2.3, 0.1); let q2 = (3.9, 0.1)
  startarrow((0.25, 0.8), p0, r: r)
  sedge(p0, p1, label: [ε], r: r); sedge(p1, p2, label: [A], r: r); sedge(p2, p3, label: [ε], r: r)
  sedge(p0, q1, label: [ε], r: r); sedge(q1, q2, label: [B], r: r); sedge(q2, p3, label: [ε], r: r)
  st(p0, [0], r: r); st(p1, [1], r: r); st(p2, [2], r: r); st(p3, [3], acc: true, r: r)
  st(q1, [4], r: r); st(q2, [5], r: r)
})

#let th_star() = canvas(length: 0.8cm, {
  import draw: *
  let r = 0.27
  let p0 = (0.9, 0.7); let p1 = (2.2, 0.7); let p2 = (3.8, 0.7); let p3 = (5.0, 0.7)
  startarrow((0.25, 0.7), p0, r: r)
  sedge(p0, p1, label: [ε], r: r); sedge(p1, p2, label: [A], r: r); sedge(p2, p3, label: [ε], r: r)
  // 新起点到新终点
  sedge(p0, p3, label: [ε], bend: 1.0, r: r)
  // 返回重复
  sedge(p2, p1, label: [ε], bend: -1.7, r: r)
  st(p0, [0], r: r); st(p1, [1], r: r); st(p2, [2], r: r); st(p3, [3], acc: true, r: r)
})

// 图 3.4 之前的逐步示例：a(cat|cow)* 的构造过程
#let th_catcow_branches() = canvas(length: 0.75cm, {
  import draw: *
  let r = 0.26
  // cat
  let a0 = (0.8, 1.4); let a1 = (2.0, 1.4); let a2 = (3.2, 1.4); let a3 = (4.6, 1.4)
  startarrow((0.2, 1.4), a0, r: r)
  sedge(a0, a1, label: [c], r: r); sedge(a1, a2, label: [a], r: r); sedge(a2, a3, label: [t], r: r)
  st(a0, [0], r: r); st(a1, [1], r: r); st(a2, [2], r: r); st(a3, [3], acc: true, r: r)
  // cow
  let b0 = (0.8, 0.35); let b1 = (2.0, 0.35); let b2 = (3.2, 0.35); let b3 = (4.6, 0.35)
  startarrow((0.2, 0.35), b0, r: r)
  sedge(b0, b1, label: [c], r: r); sedge(b1, b2, label: [o], r: r); sedge(b2, b3, label: [w], r: r)
  st(b0, [4], r: r); st(b1, [5], r: r); st(b2, [6], r: r); st(b3, [7], acc: true, r: r)
})

#let th_catcow_alt() = canvas(length: 0.75cm, {
  import draw: *
  let r = 0.26
  let p0 = (0.8, 0.9); let p1 = (5.7, 0.9)
  let a0 = (1.9, 1.45); let a1 = (3.0, 1.45); let a2 = (4.1, 1.45); let a3 = (4.9, 1.45)
  let b0 = (1.9, 0.35); let b1 = (3.0, 0.35); let b2 = (4.1, 0.35); let b3 = (4.9, 0.35)
  startarrow((0.25, 0.9), p0, r: r)
  sedge(p0, a0, label: [ε], r: r); sedge(a0, a1, label: [c], r: r); sedge(a1, a2, label: [a], r: r); sedge(a2, a3, label: [t], r: r); sedge(a3, p1, label: [ε], r: r)
  sedge(p0, b0, label: [ε], r: r); sedge(b0, b1, label: [c], r: r); sedge(b1, b2, label: [o], r: r); sedge(b2, b3, label: [w], r: r); sedge(b3, p1, label: [ε], r: r)
  st(p0, [0], r: r); st(p1, [8], acc: true, r: r)
  st(a0, [1], r: r); st(a1, [2], r: r); st(a2, [3], r: r); st(a3, [4], r: r)
  st(b0, [5], r: r); st(b1, [6], r: r); st(b2, [7], r: r); st(b3, [9], r: r)
})

#let th_catcow_star() = canvas(length: 0.75cm, {
  import draw: *
  let r = 0.24
  let p0 = (0.8, 0.95); let p1 = (6.5, 0.95)
  let a0 = (2.2, 1.5); let a1 = (3.2, 1.5); let a2 = (4.2, 1.5); let a3 = (5.1, 1.5)
  let b0 = (2.2, 0.4); let b1 = (3.2, 0.4); let b2 = (4.2, 0.4); let b3 = (5.1, 0.4)
  let m0 = (1.5, 0.95); let m1 = (5.8, 0.95)
  startarrow((0.25, 0.95), p0, r: r)
  sedge(p0, m0, label: [ε], r: r); sedge(m0, a0, label: [ε], r: r); sedge(m0, b0, label: [ε], r: r)
  sedge(a0, a1, label: [c], r: r); sedge(a1, a2, label: [a], r: r); sedge(a2, a3, label: [t], r: r); sedge(a3, m1, label: [ε], r: r)
  sedge(b0, b1, label: [c], r: r); sedge(b1, b2, label: [o], r: r); sedge(b2, b3, label: [w], r: r); sedge(b3, m1, label: [ε], r: r)
  sedge(m1, p1, label: [ε], r: r)
  sedge(p0, p1, label: [ε], bend: 1.3, r: r)
  sedge(m1, m0, label: [ε], bend: -1.9, r: r)
  st(p0, [0], r: r); st(p1, [10], acc: true, r: r); st(m0, [1], r: r); st(m1, [9], r: r)
  st(a0, [2], r: r); st(a1, [3], r: r); st(a2, [4], r: r); st(a3, [5], r: r)
  st(b0, [6], r: r); st(b1, [7], r: r); st(b2, [8], r: r); st(b3, [11], r: r)
})

#let th_catcow_final() = canvas(length: 0.7cm, {
  import draw: *
  let r = 0.23
  let q = (0.7, 1.15); let p0 = (1.6, 1.15); let p1 = (7.6, 1.15)
  let a0 = (3.2, 1.75); let a1 = (4.1, 1.75); let a2 = (5.0, 1.75); let a3 = (5.9, 1.75)
  let b0 = (3.2, 0.55); let b1 = (4.1, 0.55); let b2 = (5.0, 0.55); let b3 = (5.9, 0.55)
  let m0 = (2.4, 1.15); let m1 = (6.8, 1.15)
  startarrow((0.2, 1.15), q, r: r)
  sedge(q, p0, label: [a], r: r); sedge(p0, m0, label: [ε], r: r); sedge(m0, a0, label: [ε], r: r); sedge(m0, b0, label: [ε], r: r)
  sedge(a0, a1, label: [c], r: r); sedge(a1, a2, label: [a], r: r); sedge(a2, a3, label: [t], r: r); sedge(a3, m1, label: [ε], r: r)
  sedge(b0, b1, label: [c], r: r); sedge(b1, b2, label: [o], r: r); sedge(b2, b3, label: [w], r: r); sedge(b3, m1, label: [ε], r: r)
  sedge(m1, p1, label: [ε], r: r)
  sedge(p0, p1, label: [ε], bend: 1.5, r: r)
  sedge(m1, m0, label: [ε], bend: -2.3, r: r)
  st(q, [0], r: r); st(p0, [1], r: r); st(p1, [12], acc: true, r: r); st(m0, [2], r: r); st(m1, [11], r: r)
  st(a0, [3], r: r); st(a1, [4], r: r); st(a2, [5], r: r); st(a3, [6], r: r)
  st(b0, [7], r: r); st(b1, [8], r: r); st(b2, [9], r: r); st(b3, [10], r: r)
})

// ---------- DFA 最小化示例 ----------
#let min_step0() = canvas(length: 0.85cm, {
  import draw: *
  let r = 0.30
  let p1 = (0.8, 1.1); let p2 = (2.1, 0.9); let p3 = (2.1, 2.0); let p4 = (3.6, 1.1); let p5 = (5.1, 1.1)
  startarrow((0.2, 1.1), p1, r: r)
  sloop(p3, label: [b], r: r, above: 0.45)
  sloop(p2, label: [a], r: r, above: 0.45)
  sedge(p1, p2, label: [a], r: r)
  sedge(p1, p3, label: [b], r: r)
  sedge(p2, p3, label: [b], r: r)
  sedge(p2, p4, label: [a#linebreak()b], r: r)
  sedge(p3, p4, label: [b], r: r)
  sedge(p4, p2, label: [a], r: r, bend: 0.35)
  sedge(p4, p5, label: [b], r: r)
  st(p1, [1], r: r); st(p2, [2], r: r); st(p3, [3], r: r); st(p4, [4], r: r); st(p5, [5], acc: true, r: r)
})

#let min_step1() = canvas(length: 0.85cm, {
  import draw: *
  let r = 0.34
  let p = (1.4, 0.8); let p5 = (3.6, 0.8)
  startarrow((0.55, 0.8), p, r: r)
  sloop(p, label: [a, b], r: r, above: 0.55)
  sedge(p, p5, label: [b], r: r)
  sedge(p, p5, label: [a], bend: 0.6, r: r)
  st(p, [1,2,3,4], r: r); st(p5, [5], acc: true, r: r)
})

#let min_step2() = canvas(length: 0.85cm, {
  import draw: *
  let r = 0.30
  let p = (1.3, 0.8); let p4 = (3.1, 0.8); let p5 = (4.7, 0.8)
  startarrow((0.45, 0.8), p, r: r)
  sloop(p, label: [a], r: r, above: 0.5)
  sloop(p4, label: [b], r: r, above: 0.5)
  sedge(p, p4, label: [b], r: r)
  sedge(p, p4, label: [a], bend: 0.65, r: r)
  sedge(p4, p5, label: [b], r: r)
  sedge(p5, p, label: [a, b], bend: -0.75, r: r)
  st(p, [1,2,3], r: r); st(p4, [4], r: r); st(p5, [5], acc: true, r: r)
})

#let min_step3() = canvas(length: 0.8cm, {
  import draw: *
  let r = 0.30
  let p = (1.0, 0.8); let p2 = (2.6, 0.8); let p4 = (4.2, 0.8); let p5 = (5.8, 0.8)
  startarrow((0.2, 0.8), p, r: r)
  sedge(p, p2, label: [a], r: r)
  sedge(p, p2, label: [b], bend: 0.7, r: r)
  sloop(p2, label: [b], r: r, above: 0.5)
  sedge(p2, p4, label: [b], r: r)
  sedge(p4, p5, label: [b], r: r)
  sedge(p5, p, label: [a, b], bend: -0.8, r: r)
  st(p, [1,3], r: r); st(p2, [2], r: r); st(p4, [4], r: r); st(p5, [5], acc: true, r: r)
})

// ============================================================
//  第四章：解析树与 LR 自动机
// ============================================================
#let sbox(pos, body, width: 3cm, ts: 6.2pt, bg: white) = {
  import draw: *
  content(pos, block(
    width: width,
    inset: (x: 4pt, y: 3pt),
    stroke: 0.65pt + ink,
    fill: bg,
    radius: 1.2pt,
    align(left, {
      set par(justify: false, first-line-indent: 0pt, leading: 0.58em, spacing: 0.25em)
      text(size: ts, font: ("Times New Roman", "Noto Sans SC"), body)
    }),
  ))
}

// 图 4.1 同一句子的两个推导树
#let fig4_1() = canvas(length: 0.9cm, {
  import draw: *
  let r = 0.26
  // 左树：(ident + int) + int
  content((1.2, 3.9), text(size: 9pt, weight: "bold")[最左推导])
  let lp = (1.2, 3.3); let le = (1.2, 2.6)
  let lplus1 = (1.2, 1.9); let lEa = (0.6, 1.2); let lEb = (1.8, 1.2)
  let lid = (0.6, 0.45); let lplus2 = (1.8, 0.45)
  let lint1 = (1.5, -0.25); let lint2 = (2.1, -0.25)
  // 节点
  boxnode(lp, [P], width: 0.7cm); boxnode(le, [E], width: 0.7cm)
  boxnode(lplus1, [+], width: 0.55cm); boxnode(lEa, [E], width: 0.7cm); boxnode(lEb, [E], width: 0.7cm)
  boxnode(lid, [ident], width: 1.1cm); boxnode(lplus2, [+], width: 0.55cm)
  boxnode(lint1, [int], width: 0.85cm); boxnode(lint2, [int], width: 0.85cm)
  arrow(lp, le); arrow(le, lplus1)
  arrow(lplus1, lEa); arrow(lplus1, lEb)
  arrow(lEa, lid)
  arrow(lEb, lplus2); arrow(lplus2, lint1); arrow(lplus2, lint2)
  // 右树：ident + (int + int)
  content((4.6, 3.9), text(size: 9pt, weight: "bold")[最右推导])
  let rp = (4.6, 3.3); let re = (4.6, 2.6)
  let rplus1 = (4.6, 1.9); let rEa = (4.0, 1.2); let rEb = (5.2, 1.2)
  let rplus2 = (4.0, 0.45); let rint2 = (5.2, 0.45)
  let rlid = (3.7, -0.25); let rlint1 = (4.4, -0.25)
  boxnode(rp, [P], width: 0.7cm); boxnode(re, [E], width: 0.7cm)
  boxnode(rplus1, [+], width: 0.55cm); boxnode(rEa, [E], width: 0.7cm); boxnode(rEb, [E], width: 0.7cm)
  boxnode(rplus2, [+], width: 0.55cm); boxnode(rint2, [int], width: 0.85cm)
  boxnode(rlid, [ident], width: 1.1cm); boxnode(rlint1, [int], width: 0.85cm)
  arrow(rp, re); arrow(re, rplus1)
  arrow(rplus1, rEa); arrow(rplus1, rEb)
  arrow(rEa, rplus2); arrow(rplus2, rlid); arrow(rplus2, rlint1)
  arrow(rEb, rint2)
})

// 图 4.3 文法 G10 的 LR(0) 自动机（状态盒与转移）
#let fig4_3() = canvas(length: 1cm, {
  import draw: *
  let S0 = (2.0, 3.6); let S1 = (6.1, 3.6); let S2 = (10.3, 3.6); let S3 = (14.2, 3.6)
  let S4 = (2.2, 0.5); let S5 = (6.3, 0.5); let S6 = (10.3, 0.5); let S7 = (14.2, 0.5)
  let S8 = (2.0, -2.3)
  sbox(S0, [*状态 0*#linebreak()P → . E#linebreak()E → . E + T#linebreak()E → . T#linebreak()T → . id ( E )#linebreak()T → . id], width: 3.4cm)
  sbox(S1, [*状态 1*#linebreak()P → E .#linebreak()E → E . + T], width: 3.0cm)
  sbox(S2, [*状态 2*#linebreak()E → E + . T#linebreak()T → . id ( E )#linebreak()T → . id], width: 3.2cm)
  sbox(S3, [*状态 3*#linebreak()E → E + T .], width: 2.4cm)
  sbox(S4, [*状态 4*#linebreak()T → id . ( E )#linebreak()T → id .], width: 2.9cm)
  sbox(S5, [*状态 5*#linebreak()T → id ( . E )#linebreak()E → . E + T#linebreak()E → . T#linebreak()T → . id ( E )#linebreak()T → . id], width: 3.4cm)
  sbox(S6, [*状态 6*#linebreak()T → id ( E . )#linebreak()E → E . + T], width: 3.0cm)
  sbox(S7, [*状态 7*#linebreak()T → id ( E ) .], width: 2.4cm)
  sbox(S8, [*状态 8*#linebreak()E → T .], width: 1.9cm)
  // start / accept
  line((0.15, 3.6), (0.15 + 0.25, 3.6), stroke: 0.7pt + ink, mark: (end: (symbol: ">", fill: ink, scale: 0.45)))
  content((0.35, 4.1), text(size: 7.2pt)[start])
  // 0 -> 1 (E)
  arrow((3.6, 3.75), (4.7, 3.75)); content((4.15, 3.98), text(size: 7pt)[E])
  // 1 -> 2 (+)
  arrow((7.55, 3.75), (8.7, 3.75)); content((8.15, 3.98), text(size: 7pt)[+])
  // 2 -> 3 (T)
  arrow((12.0, 3.6), (13.1, 3.6)); content((12.55, 3.83), text(size: 7pt)[T])
  // 0 -> 4 (id), 0 -> 8 (T)
  arrow((2.35, 2.35), (2.35, 1.25)); content((2.75, 1.8), text(size: 7pt)[id])
  arrow((1.45, 2.35), (1.45, -1.55)); content((1.08, 0.4), text(size: 7pt)[T])
  // 2 -> 4 (id)
  arrow((9.5, 2.85), (4.1, 0.85)); content((7.2, 2.1), text(size: 7pt)[id])
  // 4 -> 5 (()
  arrow((3.9, 0.5), (4.7, 0.5)); content((4.3, 0.73), text(size: 7pt)[(])
  // 5 -> 4 (id)
  arrow((4.75, 0.28), (3.9, 0.28)); content((4.3, 0.0), text(size: 7pt)[id])
  // 5 -> 8 (T)
  arrow((5.35, -0.05), (2.85, -1.55)); content((4.0, -0.85), text(size: 7pt)[T])
  // 5 -> 6 (E)
  arrow((8.3, 0.5), (9.0, 0.5)); content((8.65, 0.73), text(size: 7pt)[E])
  // 6 -> 7 ())
  arrow((12.0, 0.5), (13.1, 0.5)); content((12.55, 0.73), text(size: 7pt)[)])
  // 6 -> 2 (+)
  arrow((10.6, 1.25), (9.8, 2.75)); content((10.6, 2.3), text(size: 7pt)[+])
  // 1 accept
  arrow((6.1, 4.35), (6.1, 5.25)); content((6.55, 4.9), text(size: 7pt)[*accept*])
})

// 图 4.5 文法 G11 的部分 LR(0) 自动机
#let fig4_5() = canvas(length: 1cm, {
  import draw: *
  let S0 = (2.0, 1.6); let S1 = (6.3, 1.6)
  sbox(S0, [*状态 0*#linebreak()S → . V = E#linebreak()S → . id#linebreak()V → . id#linebreak()V → . id [ E ]], width: 3.4cm)
  sbox(S1, [*状态 1*#linebreak()S → id .#linebreak()V → id .#linebreak()V → id . [ E ]], width: 3.2cm)
  arrow((0.35, 1.6), (2.0 - 1.7, 1.6)); content((0.6, 1.95), text(size: 7pt)[start])
  arrow((3.7, 1.8), (6.3 - 1.6, 1.8)); content((4.6, 2.0), text(size: 7pt)[id])
  arrow((3.8, 1.3), (6.3 - 1.6, 1.3)); content((4.9, 1.05), text(size: 7pt)[V])
  arrow((7.9, 1.4), (9.2, 1.4)); content((8.3, 1.6), text(size: 7pt, "["))
})

// 图 4.6 文法 G10 的 LR(1) 自动机（16 个状态，网格布局）
#let fig4_6() = canvas(length: 0.9cm, {
  import draw: *
  let w = 3.3cm
  let ts = 5.4pt
  let xs = (1.9, 5.8, 9.7, 13.6)
  let ys = (5.6, 3.7, 1.8, -0.1)
  let pos(i) = (xs.at(calc.rem(i, 4)), ys.at(calc.quo(i, 4)))
  let items = (
    [*状态 0*#linebreak()P → . E   {\$}#linebreak()E → . E + T   {\$, +}#linebreak()E → . T   {\$, +}#linebreak()T → . id ( E )   {\$, +}#linebreak()T → . id   {\$, +}],
    [*状态 1*#linebreak()P → E .   {\$}#linebreak()E → E . + T   {\$, +}],
    [*状态 2*#linebreak()E → E + . T   {\$, +}#linebreak()T → . id ( E )   {\$, +}#linebreak()T → . id   {\$, +}],
    [*状态 3*#linebreak()E → E + T .   {\$, +}],
    [*状态 4*#linebreak()T → id . ( E )   {\$, +}#linebreak()T → id .   {\$, +}],
    [*状态 5*#linebreak()T → id ( . E )   {\$, +}#linebreak()E → . E + T   {+, )}#linebreak()E → . T   {+, )}#linebreak()T → . id ( E )   {+, )}#linebreak()T → . id   {+, )}],
    [*状态 6*#linebreak()T → id ( E . )   {\$, +}#linebreak()E → E . + T   {+, )}],
    [*状态 7*#linebreak()T → id ( E ) .   {\$, +}],
    [*状态 8*#linebreak()E → T .   {\$, +}],
    [*状态 9*#linebreak()T → id . ( E )   {+, )}#linebreak()T → id .   {+, )}],
    [*状态 10*#linebreak()E → E + . T   {+, )}#linebreak()T → . id ( E )   {+, )}#linebreak()T → . id   {+, )}],
    [*状态 11*#linebreak()E → E + T .   {+, )}],
    [*状态 12*#linebreak()T → id ( . E )   {+, )}#linebreak()E → . E + T   {+, )}#linebreak()E → . T   {+, )}#linebreak()T → . id ( E )   {+, )}#linebreak()T → . id   {+, )}],
    [*状态 13*#linebreak()T → id ( E . )   {+, )}#linebreak()E → E . + T   {+, )}],
    [*状态 14*#linebreak()T → id ( E ) .   {+, )}],
    [*状态 15*#linebreak()E → T .   {+, )}],
  )
  for (i, it) in items.enumerate() {
    sbox(pos(i), it, width: w, ts: ts)
  }
  let A = pos(0); let B = pos(1)
  // 用状态编号坐标直接标注主要转移（箭头均在各状态盒之间）
  let c(i) = pos(i)
  // 0 -> 1 (E), 0 -> 4 (id), 0 -> 8 (T)
  arrow((c(0).at(0) + 1.65, c(0).at(1)), (c(1).at(0) - 1.65, c(1).at(1))); content((3.85, 5.85), text(size: 6pt)[E])
  arrow((c(0).at(0), c(0).at(1) - 0.85), (c(4).at(0), c(4).at(1) + 0.85)); content((2.35, 4.65), text(size: 6pt)[id])
  arrow((c(0).at(0) - 1.0, c(0).at(1) - 0.9), (c(8).at(0) - 1.0, c(8).at(1) + 0.9)); content((0.7, 3.55), text(size: 6pt)[T])
  // 1 -> 2 (+)
  arrow((c(1).at(0) + 1.65, c(1).at(1)), (c(2).at(0) - 1.65, c(2).at(1))); content((7.85, 5.85), text(size: 6pt)[+])
  // 2 -> 3 (T), 2 -> 9 (id)
  arrow((c(2).at(0) + 1.65, c(2).at(1)), (c(3).at(0) - 1.65, c(3).at(1))); content((11.75, 5.85), text(size: 6pt)[T])
  arrow((c(2).at(0), c(2).at(1) - 0.85), (c(9).at(0), c(9).at(1) + 0.85)); content((10.15, 4.65), text(size: 6pt)[id])
  // 4 -> 5 (()
  arrow((c(4).at(0) + 1.65, c(4).at(1)), (c(5).at(0) - 1.65, c(5).at(1))); content((3.85, 3.95), text(size: 6pt)[(])
  // 5 -> 6 (E), 5 -> 15 (T), 5 -> 9 (id)
  arrow((c(5).at(0) + 1.65, c(5).at(1)), (c(6).at(0) - 1.65, c(6).at(1))); content((7.85, 3.95), text(size: 6pt)[E])
  arrow((c(5).at(0), c(5).at(1) - 0.85), (c(9).at(0), c(9).at(1) + 0.85)); content((7.15, 2.75), text(size: 6pt)[T / id])
  // 6 -> 7 ()), 6 -> 10 (+)
  arrow((c(6).at(0) + 1.65, c(6).at(1)), (c(7).at(0) - 1.65, c(7).at(1))); content((11.75, 3.95), text(size: 6pt)[)])
  arrow((c(6).at(0), c(6).at(1) - 0.85), (c(10).at(0), c(10).at(1) + 0.85)); content((10.35, 2.75), text(size: 6pt)[+])
  // 9 -> 12 (()
  arrow((c(9).at(0) + 1.65, c(9).at(1)), (c(13).at(0) - 1.65, c(13).at(1))); content((11.75, 1.95), text(size: 6pt)[(])
  // 10 -> 11 (T), 10 -> 9 (id)
  arrow((c(10).at(0) + 1.65, c(10).at(1)), (c(11).at(0) - 1.65, c(11).at(1))); content((11.75, 1.95), text(size: 6pt)[T])
  arrow((c(12).at(0) + 1.65, c(12).at(1) + 0.2), (c(13).at(0) - 1.65, c(13).at(1) + 0.2)); content((3.85, -0.35), text(size: 6pt)[E])
  // 7 accept
  content((c(7).at(0), c(7).at(1) - 0.85), text(size: 6pt)[*accept*])
})

// ============================================================
//  第五章：Bison/Flex 构建流程与表达式树
// ============================================================
#let fig5_3() = canvas(length: 1cm, {
  import draw: *
  boxnode((1.2, 4.4), [scanner.flex], width: 2.3cm)
  boxnode((1.2, 3.0), [main.c], width: 2.0cm)
  boxnode((1.2, 1.6), [parser.bison], width: 2.3cm)
  boxnode((4.3, 4.4), [Flex], width: 1.5cm)
  boxnode((4.3, 3.0), [编译器], width: 1.6cm)
  boxnode((4.3, 1.6), [Bison], width: 1.5cm)
  boxnode((7.4, 4.4), [scanner.c], width: 2.1cm)
  boxnode((7.4, 3.0), [main.o], width: 1.9cm)
  boxnode((7.4, 1.6), [parser.c], width: 2.1cm)
  boxnode((10.3, 4.4), [scanner.o], width: 2.1cm)
  boxnode((10.3, 1.6), [parser.o], width: 2.0cm)
  boxnode((7.4, 0.2), [token.h], width: 2.0cm)
  boxnode((11.2, 2.9), [链接器], width: 1.5cm)
  boxnode((13.8, 2.9), [compiler.exe], width: 2.3cm)
  arrow((2.35, 4.4), (3.55, 4.4))
  arrow((2.2, 3.0), (3.5, 3.0))
  arrow((2.35, 1.6), (3.55, 1.6))
  arrow((5.05, 4.4), (6.35, 4.4))
  arrow((5.1, 3.0), (6.4, 3.0))
  arrow((5.05, 1.6), (6.35, 1.6))
  arrow((8.45, 4.4), (9.25, 4.4))
  arrow((8.45, 1.6), (9.3, 1.6))
  arrow((11.35, 4.4), (10.6, 3.4))
  arrow((11.35, 1.6), (10.6, 2.5))
  arrow((11.2, 3.0), (12.65, 2.95))
  // Bison 生成 token.h
  arrow((7.4, 1.05), (7.4, 0.75))
  arrow((8.4, 0.2), (8.4, 2.55))
})

// 简易表达式节点（圆角框）
#let ebox(pos, body, bg: white, width: 1.5cm, ts: 6.8pt) = {
  import draw: *
  content(pos, block(
    width: width,
    inset: (x: 4pt, y: 3pt),
    stroke: 0.65pt + ink,
    fill: bg,
    radius: 2.5pt,
    align(center, {
      set par(justify: false, first-line-indent: 0pt, leading: 0.55em)
      text(size: ts, font: ("Times New Roman", "Noto Sans SC"), body)
    }),
  ))
}

// 图：-20 的分析树与 AST
#let fig5_minus20() = canvas(length: 0.85cm, {
  import draw: *
  content((1.2, 2.6), text(size: 8pt)[*`-20` 的分析树*])
  let a = (1.2, 2.0); let b = (1.2, 1.3); let c = (1.2, 0.6); let d = (1.2, -0.1); let e = (1.2, -0.8)
  ebox(a, [expr], width: 1.1cm); ebox(b, [term], width: 1.1cm); ebox(c, [factor], width: 1.1cm)
  ebox(d, [MINUS], width: 1.3cm); ebox(e, [factor], width: 1.1cm)
  arrow(a, b); arrow(b, c); arrow(c, d); arrow(d, e)
  content((3.7, 2.6), text(size: 8pt)[*`-20` 的 AST*])
  let r = (3.7, 1.9); let z = (2.7, 0.75); let v = (4.7, 0.75)
  ebox(r, [SUB], width: 1.2cm, bg: boxfill); ebox(z, [VALUE: 0], width: 1.6cm); ebox(v, [VALUE: 20], width: 1.7cm)
  arrow(r, z); arrow(r, v)
})

// 图：5+6/7 与 (5+6)/7 的 AST 对比
#let fig5_parens() = canvas(length: 0.85cm, {
  import draw: *
  content((2.0, 2.9), text(size: 8pt)[*`(5+6)/7`*])
  let a = (2.0, 2.25); let b = (1.1, 1.35); let c = (2.9, 1.35)
  let d = (0.5, 0.45); let e = (1.7, 0.45); let f = (2.9, 0.45)
  ebox(a, [DIV], width: 1.2cm, bg: boxfill); ebox(b, [ADD], width: 1.2cm, bg: boxfill); ebox(c, [VALUE: 7], width: 1.6cm)
  ebox(d, [VALUE: 5], width: 1.6cm); ebox(e, [VALUE: 6], width: 1.6cm); ebox(f, [7 的位置], width: 1.2cm)
  arrow(a, b); arrow(a, c); arrow(b, d); arrow(b, e)
  content((6.3, 2.9), text(size: 8pt)[*`5+(6/7)`*])
  let a2 = (6.3, 2.25); let b2 = (5.4, 1.35); let c2 = (7.2, 1.35)
  let d2 = (7.2, 0.45); let e2 = (6.0, 0.45); let f2 = (8.0, 0.45)
  ebox(a2, [ADD], width: 1.2cm, bg: boxfill); ebox(b2, [VALUE: 5], width: 1.6cm); ebox(c2, [DIV], width: 1.2cm, bg: boxfill)
  ebox(d2, [VALUE: 7], width: 1.6cm); ebox(e2, [VALUE: 6], width: 1.6cm)
  arrow(a2, b2); arrow(a2, c2); arrow(c2, e2); arrow(c2, d2)
})

// ============================================================
//  第六章：AST 结构示意图
// ============================================================
#let node(pos, title, fields: (), width: 2.2cm, ts: 6.2pt, bg: white) = {
  import draw: *
  let body = [#text(weight: "bold")[#title]]
  let fields = if type(fields) == str { (fields,) } else { fields }
  if fields.len() > 0 {
    body += linebreak()
    body += fields.map(f => raw(f, lang: "c")).join(linebreak())
  }
  sbox(pos, body, width: width, ts: ts, bg: bg)
}

// 声明链表
#let fig6_decl() = canvas(length: 0.85cm, {
  import draw: *
  let p1 = (1.7, 0.9); let p2 = (5.0, 0.9); let p3 = (8.3, 0.9)
  node(p1, [struct decl], fields: ("name / type / value", "code / next"), width: 3.0cm)
  node(p2, [struct decl], fields: ("name / type / value", "code / next"), width: 3.0cm)
  node(p3, [struct decl], fields: ("name / type / value", "code / next"), width: 3.0cm)
  content((1.7, 0.05), text(size: 7pt)[`b : boolean`])
  content((5.0, -0.45), text(size: 7pt)[`s : string = "hello"`])
  content((8.3, -0.45), text(size: 7pt)[`f : function integer (x: integer) = { return x*x; }`])
  arrow((3.25, 0.9), (3.45, 0.9)); arrow((6.55, 0.9), (6.75, 0.9))
})

// 语句 if-else 与 for 的字段示意
#let fig6_stmt_if() = canvas(length: 0.85cm, {
  import draw: *
  node((2.1, 1.0), [STMT_IF_ELSE], fields: ("decl=null  init_expr=null", "expr=x<y  next_expr=null", "body=print x;  else_body=print y;", "next=null"), width: 5.0cm, ts: 6.2pt, bg: boxfill)
})

#let fig6_stmt_for() = canvas(length: 0.85cm, {
  import draw: *
  node((2.1, 1.0), [STMT_FOR], fields: ("decl=null  init_expr=i=0  expr=i<10", "next_expr=i++  body=print i;", "else_body=null  next=null"), width: 5.0cm, ts: 6.2pt, bg: boxfill)
})

// 表达式节点
#let fig6_expr_not() = canvas(length: 0.85cm, {
  import draw: *
  let p = (1.6, 1.5); let l = (0.85, 0.55); let r = (2.4, 0.55)
  node(p, [EXPR_NOT], fields: ("left / right",), width: 1.9cm, bg: boxfill)
  node(l, [EXPR_NAME], fields: ("x",), width: 1.4cm)
  content((2.4, 0.55), text(size: 7pt)[null])
  arrow(p, l)
})

#let fig6_expr_call() = canvas(length: 0.8cm, {
  import draw: *
  let f = (2.3, 2.35); let a1 = (1.2, 1.35); let a2 = (2.4, 1.35); let a3 = (3.6, 1.35)
  node(f, [EXPR_CALL], fields: ("left / right",), width: 2.0cm, bg: boxfill)
  node((0.55, 0.35), [EXPR_NAME], fields: ("f",), width: 1.3cm)
  node(a1, [EXPR_ARG], fields: ("left / right",), width: 1.75cm, bg: boxfill)
  node((0.35, -0.65), [EXPR_NAME], fields: ("a",), width: 1.3cm)
  node(a2, [EXPR_ARG], fields: ("left / right",), width: 1.75cm, bg: boxfill)
  node((2.05, -0.65), [EXPR_NAME], fields: ("b",), width: 1.3cm)
  node(a3, [EXPR_ARG], fields: ("left / right",), width: 1.75cm, bg: boxfill)
  node((3.75, -0.65), [EXPR_NAME], fields: ("c",), width: 1.3cm)
  arrow(f, a1); arrow(a1, a2); arrow(a2, a3)
  arrow(a1, (0.55, -0.25)); arrow(a2, (2.05, -0.25)); arrow(a3, (3.75, -0.25))
  arrow(f, (0.55, 0.8))
})

#let fig6_expr_subscript() = canvas(length: 0.85cm, {
  import draw: *
  let p = (1.8, 1.3); let l = (0.95, 0.45); let r = (2.65, 0.45)
  node(p, [EXPR_SUBSCRIPT], fields: ("left / right",), width: 2.2cm, bg: boxfill)
  node(l, [EXPR_NAME], fields: ("a",), width: 1.3cm)
  node(r, [EXPR_NAME], fields: ("b",), width: 1.3cm)
  arrow(p, l); arrow(p, r)
})

// 类型结构
#let fig6_types() = canvas(length: 0.8cm, {
  import draw: *
  node((1.4, 1.25), [boolean], fields: ("TYPE_BOOLEAN", "subtype=null", "params=null"), width: 2.4cm)
  node((4.6, 1.25), [integer], fields: ("TYPE_INTEGER", "subtype=null", "params=null"), width: 2.4cm)
  node((1.5, -0.55), [TYPE_ARRAY], fields: ("array [] integer", "subtype -> integer"), width: 3.0cm, bg: boxfill)
  node((4.9, -0.55), [TYPE_INTEGER], fields: ("subtype=null  params=null"), width: 3.0cm)
  arrow((3.05, -0.55), (3.35, -0.55))
})

#let fig6_array2() = canvas(length: 0.8cm, {
  import draw: *
  node((1.4, 1.0), [TYPE_ARRAY], fields: ("subtype ↓",), width: 1.8cm, bg: boxfill)
  node((3.9, 1.0), [TYPE_ARRAY], fields: ("subtype ↓",), width: 1.8cm, bg: boxfill)
  node((6.4, 1.0), [TYPE_INTEGER], fields: ("subtype=null",), width: 2.0cm)
  arrow((2.3, 1.0), (3.0, 1.0)); arrow((4.8, 1.0), (5.4, 1.0))
  content((3.9, 2.0), text(size: 7.5pt)[`array [] array [] integer`])
})

#let fig6_functype() = canvas(length: 0.8cm, {
  import draw: *
  node((2.3, 2.1), [TYPE_FUNCTION], fields: ("return: TYPE_INTEGER", "params ↓"), width: 4.2cm, bg: boxfill)
  node((2.3, 0.35), [param_list], fields: ("name=string  type=TYPE_STRING", "next ↓"), width: 4.8cm)
  node((2.3, -1.45), [param_list], fields: ("name=char  type=TYPE_CHAR", "next=null"), width: 4.8cm)
  arrow((2.3, 1.45), (2.3, 0.95)); arrow((2.3, -0.25), (2.3, -0.8))
})

// 完整 B-Minor 函数的 AST（compute 示例）
#let fig6_full() = canvas(length: 1cm, {
  import draw: *
  node((3.2, 4.95), [DECL], fields: ("name=\"compute\"  type ↓", "value=null  code ↓  next=null"), width: 5.6cm, ts: 5.6pt, bg: boxfill)
  node((11.2, 4.95), [TYPE_FUNCTION], fields: ("return=TYPE_INTEGER", "params=PARAM \"x\":TYPE_INTEGER"), width: 5.6cm, ts: 5.6pt)
  arrow((6.0, 4.95), (8.4, 4.95))
  let s1 = (1.9, 3.2); let s2 = (5.75, 3.2); let s3 = (9.8, 3.2); let s4 = (13.7, 3.2)
  node(s1, [STMT_DECL], fields: ("decl=DECL \"i\":TYPE_INTEGER",), width: 3.6cm, ts: 5.2pt, bg: boxfill)
  node(s2, [STMT_DECL], fields: ("decl=DECL \"total\":", "TYPE_INTEGER=0"), width: 3.7cm, ts: 5.2pt, bg: boxfill)
  node(s3, [STMT_FOR], fields: ("init=i=0  expr=i<10", "next=i++  body ↓"), width: 3.7cm, ts: 5.2pt, bg: boxfill)
  node(s4, [STMT_RETURN], fields: ("expr=EXPR_NAME total",), width: 3.7cm, ts: 5.2pt, bg: boxfill)
  arrow((2.0, 4.35), (1.9, 3.98)); arrow((3.2, 4.35), (5.75, 3.98)); arrow((4.4, 4.35), (9.8, 3.98)); arrow((5.2, 4.35), (13.7, 3.98))
  arrow((3.7, 3.2), (3.9, 3.2)); arrow((7.6, 3.2), (7.95, 3.2)); arrow((11.65, 3.2), (11.85, 3.2))
  node((8.8, 1.15), [STMT_BLOCK], fields: ("body ↓",), width: 2.4cm, ts: 5.2pt, bg: boxfill)
  node((13.0, 1.15), [STMT_EXPR], fields: ("expr=EXPR_ASSIGN", "(total, EXPR_ADD(total, i))"), width: 4.8cm, ts: 5.2pt, bg: boxfill)
  arrow((9.8, 2.35), (8.9, 1.6)); arrow((10.0, 1.15), (10.6, 1.15))
})

// ============================================================
//  第七章：嵌套符号表
// ============================================================
#let hashtable(pos, title, entries, width: 11.5cm, ts: 6.8pt) = {
  import draw: content
  let h = 0.52 * (entries.len() + 1)
  content(pos, block(
    width: width,
    stroke: 0.7pt + ink,
    radius: 1.2pt,
    fill: white,
    inset: 0pt,
    {
      set par(first-line-indent: 0pt, justify: false, leading: 0.6em, spacing: 0em)
      block(width: 100%, fill: luma(238), inset: (x: 6pt, y: 3.5pt), text(size: ts, weight: "bold", title))
      for (k, v) in entries {
        block(width: 100%, inset: (x: 6pt, y: 3pt), stroke: (top: 0.4pt + luma(180)), {
          set par(first-line-indent: 0pt)
          grid(columns: (1fr, 1.4fr), column-gutter: 6pt,
            text(size: ts, font: ("Consolas", "DejaVu Sans Mono"), k),
            text(size: ts, font: ("Times New Roman", "Noto Sans SC"), v),
          )
        })
      }
    },
  ))
}

#let fig7_2() = canvas(length: 1cm, {
  import draw: *
  hashtable((8.4, 5.1), [全局作用域表], (
    ("f", [符号：GLOBAL / FUNCTION]),
    ("main", [符号：GLOBAL / FUNCTION]),
  ))
  hashtable((8.4, 2.5), [函数作用域表], (
    ("x", [符号：PARAM(0) / STRING]),
  ))
  hashtable((8.4, 0.6), [内层作用域表], (
    ("x", [符号：LOCAL(0) / BOOLEAN]),
  ))
  content((14.35, 6.1), text(size: 7.2pt)[栈顶 ↓], anchor: "west")
  content((14.35, 4.8), text(size: 7.5pt, weight: "bold")[栈], anchor: "west")
})

// ============================================================
//  第八章：DAG 与控制流图
// ============================================================
#let fig8_ast() = canvas(length: 0.85cm, {
  import draw: *
  let a = (2.0, 2.2); let b = (1.0, 1.3); let c = (3.0, 1.3)
  ebox(a, [ASSIGN], width: 1.3cm, bg: boxfill)
  ebox(b, [ADD], width: 1.1cm, bg: boxfill)
  ebox(c, [MUL], width: 1.1cm, bg: boxfill)
  ebox((0.35, 0.35), [a], width: 0.8cm)
  ebox((1.65, 0.35), [10], width: 0.8cm)
  ebox((2.4, 0.35), [ADD], width: 1.1cm, bg: boxfill)
  ebox((3.6, 0.35), [a], width: 0.8cm)
  ebox((4.8, 0.35), [10], width: 0.8cm)
  ebox((0.35, -0.6), [a], width: 0.8cm)
  arrow(a, b); arrow(a, c); arrow(b, (0.35, 0.35)); arrow(b, (1.65, 0.35))
  arrow(c, (2.4, 0.35)); arrow(c, (0.35, -0.6))
  arrow((2.4, 0.35), (3.6, 0.35)); arrow((2.4, 0.35), (4.8, 0.35))
})

#let fig8_dag() = canvas(length: 0.85cm, {
  import draw: *
  let a = (1.8, 2.0); let m = (1.8, 1.1); let f = (1.8, 0.2); let it = (0.5, -0.65)
  ebox(a, [ASSIGN], width: 1.3cm, bg: boxfill)
  ebox(m, [FMUL], width: 1.2cm, bg: boxfill)
  ebox(f, [FADD], width: 1.2cm, bg: boxfill)
  ebox((0.2, -1.5), [a], width: 0.8cm); ebox((0.5, -0.65), [ITOF], width: 1.1cm, bg: boxfill)
  ebox((1.15, -1.5), [10], width: 0.8cm)
  arrow(a, m); arrow(m, f); arrow(f, (0.2, -1.5)); arrow(f, it); arrow(it, (1.15, -1.5))
})

#let fig8_array_ast() = canvas(length: 0.85cm, {
  import draw: *
  let a = (1.3, 1.3); let l = (0.8, 0.45)
  ebox(a, [ASSIGN], width: 1.2cm, bg: boxfill)
  ebox(l, [LOOKUP], width: 1.2cm, bg: boxfill)
  ebox((0.5, -0.5), [a], width: 0.8cm); ebox((1.4, -0.5), [i], width: 0.8cm)
  arrow(a, l); arrow(l, (0.5, -0.5)); arrow(l, (1.4, -0.5))
})

#let fig8_array_dag() = canvas(length: 0.85cm, {
  import draw: *
  let a = (2.2, 2.0); let d = (1.4, 1.1); let ad = (2.9, 1.1)
  ebox(a, [ASSIGN], width: 1.2cm, bg: boxfill)
  ebox(d, [DEREF], width: 1.1cm, bg: boxfill)
  ebox(ad, [IADD], width: 1.1cm, bg: boxfill)
  ebox((2.2, 0.2), [IMUL], width: 1.1cm, bg: boxfill)
  ebox((1.4, -0.6), [a], width: 0.8cm); ebox((2.9, -0.6), [i], width: 0.8cm)
  arrow(a, d); arrow(d, ad); arrow(ad, (1.4, -0.6)); arrow(ad, (2.2, 0.2)); arrow((2.2, 0.2), (2.9, -0.6))
})

#let fig8_array_dag_fp() = canvas(length: 0.85cm, {
  import draw: *
  let a = (1.6, 2.5); let d = (1.0, 1.7); let ad = (1.0, 0.9)
  ebox(a, [ASSIGN], width: 1.2cm, bg: boxfill)
  ebox(d, [DEREF], width: 1.1cm, bg: boxfill)
  ebox(ad, [IADD], width: 1.1cm, bg: boxfill)
  ebox((0.4, 0.05), [FP], width: 0.7cm); ebox((1.6, 0.05), [16], width: 0.7cm)
  ebox((1.0, -0.85), [IMUL], width: 1.1cm, bg: boxfill)
  ebox((2.3, -1.65), [IADD], width: 1.1cm, bg: boxfill)
  ebox((3.5, -1.65), [FP], width: 0.7cm)
  ebox((4.7, -1.65), [20], width: 0.7cm)
  ebox((5.9, -2.45), [DEREF], width: 1.1cm, bg: boxfill)
  ebox((3.8, -2.45), [4], width: 0.7cm)
  arrow(a, d); arrow(d, ad); arrow(ad, (0.4, 0.05)); arrow(ad, (1.6, 0.05)); arrow(ad, (1.0, -0.85))
  arrow((1.0, -0.85), (2.3, -1.65)); arrow((2.3, -1.65), (3.5, -1.65)); arrow((2.3, -1.65), (4.7, -1.65))
  arrow((4.7, -1.65), (5.9, -2.45)); arrow((5.9, -2.45), (3.8, -2.45))
})

#let fig8_2() = canvas(length: 0.85cm, {
  import draw: *
  content((1.5, 2.5), text(size: 7.5pt)[折叠前])
  let a1 = (1.5, 1.9); let b1 = (1.5, 1.1); let c1 = (1.5, 0.3)
  ebox(a1, [ASSIGN], width: 1.2cm, bg: boxfill); ebox(b1, [IMUL], width: 1.1cm, bg: boxfill); ebox(c1, [IMUL], width: 1.1cm, bg: boxfill)
  ebox((0.3, -0.6), [secs], width: 0.9cm); ebox((1.5, -0.6), [days], width: 0.9cm)
  ebox((2.5, -0.6), [24], width: 0.7cm); ebox((0.7, -1.5), [60], width: 0.7cm); ebox((2.3, -1.5), [60], width: 0.7cm)
  arrow(a1, b1); arrow(b1, c1); arrow(b1, (0.3, -0.6)); arrow(b1, (1.5, -0.6)); arrow(c1, (2.5, -0.6)); arrow(c1, (0.7, -1.5)); arrow(c1, (2.3, -1.5))
  content((4.8, 2.5), text(size: 7.5pt)[折叠 IMUL(60,60)])
  let a2 = (4.8, 1.9); let b2 = (4.8, 1.1); let c2 = (4.8, 0.3)
  ebox(a2, [ASSIGN], width: 1.2cm, bg: boxfill); ebox(b2, [IMUL], width: 1.1cm, bg: boxfill); ebox(c2, [IMUL], width: 1.1cm, bg: boxfill)
  ebox((3.6, -0.6), [secs], width: 0.9cm); ebox((4.8, -0.6), [days], width: 0.9cm)
  ebox((5.8, -0.6), [24], width: 0.7cm); ebox((4.8, -1.5), [3600], width: 0.9cm)
  arrow(a2, b2); arrow(b2, c2); arrow(b2, (3.6, -0.6)); arrow(b2, (4.8, -0.6)); arrow(c2, (5.8, -0.6)); arrow(c2, (4.8, -1.5))
  content((8.3, 2.5), text(size: 7.5pt)[折叠 IMUL(3600,24)])
  let a3 = (8.3, 1.9); let b3 = (8.3, 1.1); let c3 = (8.3, 0.3)
  ebox(a3, [ASSIGN], width: 1.2cm, bg: boxfill); ebox(b3, [IMUL], width: 1.1cm, bg: boxfill); ebox(c3, [IMUL], width: 1.1cm, bg: boxfill)
  ebox((7.1, -0.6), [secs], width: 0.9cm); ebox((8.3, -0.6), [days], width: 0.9cm); ebox((9.5, -0.6), [86400], width: 0.9cm)
  arrow(a3, b3); arrow(b3, c3); arrow(b3, (7.1, -0.6)); arrow(b3, (8.3, -0.6)); arrow(c3, (9.5, -0.6))
})

#let fig8_3() = canvas(length: 0.8cm, {
  import draw: *
  let w = 4.3cm
  sbox((2.1, 6.2), [i=0;], width: w, ts: 7pt)
  sbox((2.1, 4.9), [#raw("if(i<10)")], width: w, ts: 7pt, bg: boxfill)
  sbox((1.2, 3.5), [#raw("if(i%2==0)")], width: 3.1cm, ts: 7pt, bg: boxfill)
  sbox((0.9, 2.0), [#raw("print \"even\";")], width: w, ts: 7pt)
  sbox((4.1, 2.0), [#raw("print \"odd\";")], width: w, ts: 7pt)
  sbox((2.1, 0.6), [#raw("print \"\\n\";")], width: w, ts: 7pt)
  sbox((5.6, 0.6), [i++;], width: 1.4cm, ts: 7pt)
  sbox((5.6, 3.5), [return;], width: 1.4cm, ts: 7pt)
  arrow((2.1, 5.8), (2.1, 5.2)); content((2.6, 5.5), text(size: 7pt)[真])
  arrow((1.2, 4.6), (0.9, 2.4)); content((0.5, 3.6), text(size: 7pt)[真])
  arrow((2.0, 3.2), (4.1, 2.4)); content((3.2, 2.9), text(size: 7pt)[假])
  arrow((0.9, 1.6), (2.1, 1.0)); arrow((4.1, 1.6), (2.1, 1.0))
  arrow((2.1, 0.2), (5.6, 0.4)); arrow((2.6, 4.6), (5.6, 3.8)); content((4.5, 4.3), text(size: 7pt)[假])
  arrow((5.6, 0.9), (4.4, 4.8))
})

// ============================================================
//  第九章：内存组织
// ============================================================
#let memseg(y, h, label, bg: luma(240), w: 6.0, x: 0.0) = {
  import draw: *
  rect((x, y), (x + w, y + h), fill: bg, stroke: 0.7pt + ink)
  content((x + w / 2, y + h / 2), text(size: 7.5pt, font: ("Noto Sans SC", "Times New Roman"), label))
}

#let fig9_1() = canvas(length: 1cm, {
  import draw: *
  rect((0.5, 0.3), (6.5, 4.6), fill: luma(245), stroke: 0.8pt + ink)
  content((3.75, 2.7), text(size: 9pt, weight: "bold")[程序内存])
  content((0.5, -0.05), text(size: 7.5pt)[0], anchor: "west")
  content((6.65, 4.85), text(size: 7.5pt)[4GB], anchor: "west")
})

#let fig9_2() = canvas(length: 1cm, {
  import draw: *
  memseg(3.7, 1.0, [代码], fill: luma(225))
  memseg(2.7, 1.0, [数据], fill: luma(238))
  memseg(1.6, 1.1, [堆 →], fill: luma(248))
  memseg(0.6, 1.0, [. . .（未使用区域）], fill: white)
  memseg(0.0, 0.6, [← 栈], fill: luma(248))
  // 覆盖标签修正：按原图从上到下重新排列
})

#let fig9_2b() = canvas(length: 1cm, {
  import draw: *
  memseg(3.8, 0.9, [代码], bg: luma(225))
  memseg(2.9, 0.9, [数据], bg: luma(238))
  memseg(2.0, 0.9, [堆 →], bg: luma(248))
  memseg(1.1, 0.9, [. . .], bg: white)
  memseg(0.2, 0.9, [← 栈], bg: luma(248))
  content((6.5, 4.75), text(size: 7.5pt)[4GB])
  content((6.5, 0.05), text(size: 7.5pt)[0])
})

#let procbox(x, y, title, segs) = {
  import draw: *
  content((x + 1.7, y + 4.6), text(size: 8pt, weight: "bold")[#title])
  let yy = y + 3.6
  for (lab, h) in segs {
    memseg(yy, h, lab, w: 3.4, x: x, bg: luma(242))
    yy -= h
  }
}

#let fig9_3() = canvas(length: 1cm, {
  import draw: *
  procbox(0.0, 0.2, [操作系统内核], (("内核代码 / 数据", 1.2),))
  procbox(4.2, 0.2, [进程 1], (("代码", 0.8), ("数据", 0.8), ("堆", 0.8), ("栈", 0.8)))
  procbox(8.4, 0.2, [进程 2], (("代码", 0.8), ("数据", 0.8), ("堆", 0.8), ("栈", 0.8)))
  content((2.0, -0.25), text(size: 7pt)[虚拟地址 → 4GB])
  content((6.2, -0.25), text(size: 7pt)[虚拟地址 → 4GB])
  content((10.4, -0.25), text(size: 7pt)[虚拟地址 → 4GB])
})

// 堆块链表
#let heapchunk(pos, state, label, bg: white, width: 2.2cm) = {
  import draw: *
  content(pos, block(
    width: width,
    stroke: 0.7pt + ink,
    fill: bg,
    inset: (x: 4pt, y: 2.5pt),
    radius: 1pt,
    align(center, {
      set par(justify: false, first-line-indent: 0pt, leading: 0.55em)
      text(size: 6.6pt, font: ("Noto Sans SC", "Times New Roman"), [#state#linebreak()#label])
    }),
  ))
}

#let fig9_heap1() = canvas(length: 0.85cm, {
  import draw: *
  heapchunk((1.6, 1.0), [FREE], [data], bg: luma(238), width: 2.6cm)
  content((1.6, 1.8), text(size: 7pt)[prev = null, next = null])
})

#let fig9_heap2() = canvas(length: 0.85cm, {
  import draw: *
  heapchunk((1.5, 1.0), [USED], [data（100 字节）], bg: rgb("#eef3f8"), width: 2.5cm)
  heapchunk((5.2, 1.0), [FREE], [data（剩余部分）], bg: luma(238), width: 2.7cm)
  arrow((2.8, 1.0), (3.85, 1.0)); arrow((3.85, 1.0), (2.8, 1.0))
  content((3.8, 1.6), text(size: 6.5pt)[next / prev])
})

// 栈帧示意
#let frame(pos, title, rows, width: 5.2cm) = {
  import draw: *
  content(pos, block(
    width: width,
    stroke: 0.7pt + ink,
    fill: white,
    inset: 0pt,
    {
      set par(first-line-indent: 0pt, justify: false, leading: 0.55em, spacing: 0pt)
      block(width: 100%, fill: luma(235), inset: (x: 5pt, y: 3pt), text(size: 6.8pt, weight: "bold", font: ("Noto Sans SC", "Times New Roman"), title))
      for r in rows {
        block(width: 100%, inset: (x: 5pt, y: 2.8pt), stroke: (top: 0.4pt + luma(180)), text(size: 6.4pt, font: ("Noto Sans SC", "Times New Roman"), r))
      }
    },
  ))
}

#let fig9_frames() = canvas(length: 0.85cm, {
  import draw: *
  frame((2.4, 4.0), [main：栈帧], ("main 的参数", "旧的帧指针", "局部变量", "返回地址"))
  frame((2.4, 2.0), [f：栈帧], ("f 的参数", "旧的帧指针", "局部变量", "返回地址"))
  frame((2.4, 0.0), [g：栈帧], ("g 的参数", "旧的帧指针", "← 帧指针", "局部变量", "← 栈指针"))
  content((5.6, 1.2), text(size: 7pt)[↓ 栈向下增长 ↓])
})

#let fig9_stackcall() = canvas(length: 0.85cm, {
  import draw: *
  frame((2.4, 1.0), [f(10,20) 的栈帧（栈调用约定）], ("第 2 个参数 (20)", "第 1 个参数 (10)", "返回地址", "旧的帧指针（← 帧指针）", "局部变量（← 栈指针）"))
})

#let fig9_regcall() = canvas(length: 0.85cm, {
  import draw: *
  frame((2.4, 1.0), [f(10,20) 的栈帧（寄存器调用约定）], ("返回地址", "旧的帧指针（← 帧指针）", "第 1 个参数 (10)", "第 2 个参数 (20)", "局部变量（← 栈指针）"))
})

// ============================================================
//  第十章：寄存器结构与栈帧
// ============================================================
#let rbar(y, label, sub, w, x: 1.0, bg: luma(240), subx: none) = {
  import draw: *
  rect((x, y), (x + w, y + 0.55), fill: bg, stroke: 0.7pt + ink)
  content((x + w / 2, y + 0.275), text(size: 7.2pt, font: ("Noto Sans SC", "Times New Roman"), label))
  if sub != [] {
    content((if subx == none { x - 0.12 } else { subx }, y + 0.275), text(size: 7pt)[#sub], anchor: "east")
  }
}

#let fig10_1() = canvas(length: 1cm, {
  import draw: *
  rbar(2.7, [ah], [8 位：], 0.9, x: 2.5, bg: luma(225), subx: 1.48)
  rbar(2.7, [al], [], 0.9, x: 1.6)
  rbar(1.7, [ax（低 16 位）], [16 位：], 2.2, x: 1.6)
  rbar(0.7, [eax（低 32 位）], [32 位：], 3.7, x: 1.6)
  rbar(-0.35, [rax（64 位）], [64 位：], 5.3, x: 1.6)
})

#let fig10_2() = canvas(length: 1cm, {
  import draw: *
  rbar(1.7, [r8b], [8 位：], 1.3, x: 2.0)
  rbar(0.7, [r8w], [16 位：], 2.4, x: 2.0)
  rbar(-0.35, [r8d], [32 位：], 3.4, x: 2.0)
  rbar(-1.4, [r8], [64 位：], 4.4, x: 2.0)
})

#let fig10_5() = canvas(length: 0.9cm, {
  import draw: *
  let rows = (
    ("old %rip 寄存器", "8(%rbp)"),
    ("old %rbp 寄存器", "(%rbp)  ← %rbp 指向此处"),
    ("参数 0", "-8(%rbp)"),
    ("参数 1", "-16(%rbp)"),
    ("参数 2", "-24(%rbp)"),
    ("局部变量 0", "-32(%rbp)"),
    ("局部变量 1", "-40(%rbp)"),
    ("保存的寄存器 %rbx", "-48(%rbp)"),
    ("保存的寄存器 %r12", "-56(%rbp)"),
    ("保存的寄存器 %r13", "-64(%rbp)"),
    ("保存的寄存器 %r14", "-72(%rbp)"),
    ("保存的寄存器 %r15", "-80(%rbp)  ← %rsp 指向此处"),
  )
  let n = rows.len()
  let yy = 4.5
  let rh = 0.46
  for (lab, addr) in rows {
    rect((1.3, yy), (10.2, yy + rh), stroke: 0.5pt + luma(120), fill: white)
    content((1.42, yy + rh / 2), text(size: 6.4pt, font: ("Noto Sans SC", "Times New Roman"), lab), anchor: "west")
    content((5.4, yy + rh / 2), text(size: 6.4pt, font: ("Times New Roman", "Consolas"), addr), anchor: "west")
    yy -= rh
  }
})

#let fig10_11() = canvas(length: 0.9cm, {
  import draw: *
  let rows = (
    ("保存的 r12", "[fp, #8]"),
    ("旧的 LR", "[fp, #4]"),
    ("旧的帧指针", "[fp]  ← fp 指向此处"),
    ("参数 2", "[fp, #-4]"),
    ("参数 1", "[fp, #-8]"),
    ("参数 0", "[fp, #-12]"),
    ("局部变量 1", "[fp, #-16]"),
    ("局部变量 0", "[fp, #-20]"),
    ("保存的 r10", "[fp, #-24]"),
    ("保存的 r9", "[fp, #-28]"),
    ("保存的 r8", "[fp, #-32]"),
    ("保存的 r7", "[fp, #-36]"),
    ("保存的 r6", "[fp, #-40]"),
    ("保存的 r5", "[fp, #-44]"),
    ("保存的 r4", "[fp, #-48]  ← sp 指向此处"),
  )
  let yy = 5.1
  let rh = 0.44
  for (lab, addr) in rows {
    rect((1.3, yy), (10.2, yy + rh), stroke: 0.5pt + luma(120), fill: white)
    content((1.42, yy + rh / 2), text(size: 6.4pt, font: ("Noto Sans SC", "Times New Roman"), lab), anchor: "west")
    content((5.4, yy + rh / 2), text(size: 6.4pt, font: ("Times New Roman", "Consolas"), addr), anchor: "west")
    yy -= rh
  }
})

// ============================================================
//  第十一章：代码生成
// ============================================================
#let fig11_1() = canvas(length: 1cm, {
  import draw: *
  boxnode((2.2, 3.3), [decl_codegen], width: 2.2cm, bg: boxfill)
  boxnode((2.2, 1.9), [stmt_codegen], width: 2.2cm, bg: boxfill)
  boxnode((2.2, 0.5), [expr_codegen], width: 2.2cm, bg: boxfill)
  boxnode((6.4, 2.6), [symbol_codegen], width: 2.4cm)
  boxnode((6.4, 1.4), [scratch_alloc / scratch_free], width: 3.2cm)
  boxnode((6.4, 0.2), [label_create / label_name], width: 3.2cm)
  arrow((2.2, 2.8), (2.2, 2.4)); arrow((2.2, 1.4), (2.2, 1.0))
  arrow((3.3, 0.5), (4.8, 1.2)); arrow((3.3, 0.5), (4.8, 2.4)); arrow((3.3, 0.5), (4.8, 0.5))
})

#let fig11_2dag() = canvas(length: 0.85cm, {
  import draw: *
  let a = (1.5, 2.2); let ad = (1.5, 1.3); let sub = (1.5, 0.4)
  ebox(a, [ASSIGN], width: 1.3cm, bg: boxfill)
  ebox(ad, [ISUB], width: 1.1cm, bg: boxfill)
  ebox(sub, [IADD], width: 1.1cm, bg: boxfill)
  ebox((0.4, -0.5), [b], width: 0.8cm); ebox((1.3, -0.5), [a], width: 0.8cm); ebox((2.3, -0.5), [3], width: 0.8cm)
  arrow(a, ad); arrow(ad, sub); arrow(sub, (0.4, -0.5)); arrow(sub, (1.3, -0.5)); arrow(ad, (2.3, -0.5))
})

#let fig11_4dag() = canvas(length: 0.85cm, {
  import draw: *
  let a = (1.6, 2.6); let call = (1.6, 1.7); let arg1 = (0.7, 0.85); let arg2 = (2.5, 0.85)
  ebox(a, [ASSIGN], width: 1.3cm, bg: boxfill)
  ebox(call, [CALL], width: 1.1cm, bg: boxfill)
  ebox(arg1, [ARG], width: 1.1cm, bg: boxfill)
  ebox(arg2, [ARG], width: 1.1cm, bg: boxfill)
  ebox((0.3, 0.0), [f], width: 0.8cm); ebox((0.2, -0.85), [10], width: 0.8cm); ebox((1.6, -0.85), [IADD], width: 1.1cm, bg: boxfill)
  ebox((1.2, -1.7), [b], width: 0.8cm); ebox((2.1, -1.7), [c], width: 0.8cm)
  arrow(a, call); arrow(call, arg1); arrow(call, arg2); arrow(arg1, (0.3, 0.0)); arrow(arg1, (0.2, -0.85))
  arrow(arg2, (1.6, -0.85)); arrow(arg2, (2.5, 0.85)); arrow((1.6, -0.85), (1.2, -1.7)); arrow((1.6, -0.85), (2.1, -1.7))
})

// ============================================================
//  第十二章：活跃范围、冲突图与控制流图
// ============================================================
#let gnode(pos, label, bg: white) = {
  import draw: *
  circle(pos, radius: 0.32, fill: bg, stroke: 0.7pt + ink)
  content(pos, text(size: 7.5pt, font: ("Times New Roman", "Noto Sans SC"), label))
}

#let fig12_5graph() = canvas(length: 0.85cm, {
  import draw: *
  let x = (1.2, 1.4); let y = (2.8, 2.4); let a = (4.6, 2.2); let b = (5.0, 0.6); let z = (2.9, 0.2)
  line(x, y, stroke: 0.65pt + ink); line(x, a, stroke: 0.65pt + ink); line(x, b, stroke: 0.65pt + ink); line(x, z, stroke: 0.65pt + ink)
  line(y, a, stroke: 0.65pt + ink); line(y, b, stroke: 0.65pt + ink); line(a, b, stroke: 0.65pt + ink)
  gnode(x, [x], bg: boxfill); gnode(y, [y]); gnode(a, [a]); gnode(b, [b]); gnode(z, [z])
})

#let fig12_6cfg() = canvas(length: 0.85cm, {
  import draw: *
  let a = (1.6, 3.4); let b = (1.6, 2.1); let c = (1.6, 0.9); let d = (1.6, -0.4)
  sbox(a, [*块 A*#linebreak()i=0#linebreak()a=10], width: 2.6cm, ts: 6.8pt, bg: boxfill)
  sbox(b, [*块 B*#linebreak()#raw("i<10 ?")], width: 2.6cm, ts: 6.8pt, bg: boxfill)
  sbox(c, [*块 C*#linebreak()i++#linebreak()a=a*3], width: 2.6cm, ts: 6.8pt, bg: boxfill)
  sbox(d, [*块 D*#linebreak()x=a*2#linebreak()print x#linebreak()print a], width: 2.6cm, ts: 6.8pt, bg: boxfill)
  arrow((1.6, 2.95), (1.6, 2.45)); content((2.05, 2.7), text(size: 6.5pt)[T])
  arrow((1.6, 1.65), (1.6, 1.35)); content((2.05, 1.5), text(size: 6.5pt)[T])
  // 循环回边：从块 C 左侧绕行回到块 B，避免穿过基本块
  line((0.10, 0.9), (-0.35, 0.9), (-0.35, 2.1), (0.08, 2.1), stroke: 0.7pt + ink, mark: (end: (symbol: ">", fill: ink, scale: 0.45)))
  content((-0.78, 1.5), text(size: 6.5pt)[循环])
  // F 分支：从块 B 右侧绕行到块 D
  line((3.10, 2.1), (3.55, 2.1), (3.55, -0.4), (3.11, -0.4), stroke: 0.7pt + ink, mark: (end: (symbol: ">", fill: ink, scale: 0.45)))
  content((3.78, 0.85), text(size: 6.5pt)[F])
})

#let fig12_6conflict() = canvas(length: 0.85cm, {
  import draw: *
  let x = (0.9, 1.5); let y = (2.6, 2.6); let a = (4.9, 2.1); let b = (4.9, 0.1); let z = (2.6, 0.2)
  content((2.2, 3.3), text(size: 7.5pt)[冲突图])
  line(x, z, stroke: 0.65pt + ink); line(y, z, stroke: 0.65pt + ink); line(a, b, stroke: 0.65pt + ink)
  line(x, a, stroke: 0.65pt + ink); line(x, y, stroke: 0.65pt + ink); line(y, b, stroke: 0.65pt + ink); line(a, y, stroke: 0.65pt + ink)
  let enode(pos, label, bg: white) = {
    circle(pos, radius: (0.95, 0.32), fill: bg, stroke: 0.7pt + ink)
    content(pos, text(size: 7.2pt, font: ("Times New Roman", "Noto Sans SC"), label))
  }
  enode(x, [a `{ABC}`], bg: boxfill); enode(y, [i `{ABC}`]); enode(a, [x `{ABCD}`]); enode(b, [z `{D}`]); enode(z, [y `{ABCD}`])
})

// 死代码检测用的 CFG
#let fig12_deadcfg() = canvas(length: 0.85cm, {
  import draw: *
  sbox((1.6, 2.4), [#raw("x<y ?")], width: 2.0cm, ts: 7pt, bg: boxfill)
  sbox((0.4, 1.0), [return 10;], width: 2.2cm, ts: 7pt)
  sbox((2.9, 1.0), [return 20;], width: 2.2cm, ts: 7pt)
  arrow((1.1, 2.0), (0.5, 1.45)); content((0.6, 1.85), text(size: 6.5pt)[T])
  arrow((2.1, 2.0), (2.9, 1.45)); content((2.6, 1.85), text(size: 6.5pt)[F])
})
