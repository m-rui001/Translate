// 第 2 章 CeTZ 图形
#import "@preview/cetz:0.5.3": canvas, draw
#import "circuits.typ": *

#let lbl(x, y, body, size: 8pt, fill: black) = {
  draw.content((x, y), text(size: size, fill: fill, body))
}

// 小圆编号
#let numdot(x, y, n) = {
  draw.circle((x, y), radius: 0.16, fill: white, stroke: 0.6pt + black)
  draw.content((x, y), text(size: 7pt, str(n)))
}

// 图 2.3：三种基本门与组合电路
#let fig23 = canvas({
  import draw: *
  set-style(stroke: (paint: black, thickness: 0.8pt), fill: white)

  // 上排：与门
  and-gate(0.8, 5.35, w: 1.1, h: 0.9)
  wire((0.0, 5.57), (0.8, 5.57)); wire((0.0, 5.13), (0.8, 5.13))
  wire((1.9, 5.35), (2.35, 5.35))
  lbl(-0.18, 5.57, [A], size: 9pt); lbl(-0.18, 5.13, [B], size: 9pt)
  lbl(1.35, 4.55, [与门], size: 8pt, fill: rgb("#0f4c75"))

  // 上排：或门
  or-gate(3.3, 5.35, w: 1.25, h: 0.98)
  wire((2.55, 5.57), (3.35, 5.57)); wire((2.55, 5.13), (3.35, 5.13))
  wire((4.55, 5.35), (5.0, 5.35))
  lbl(3.35, 4.55, [或门], size: 8pt, fill: rgb("#0f4c75"))

  // 上排：非门
  not-gate(6.1, 5.35)
  wire((5.55, 5.35), (6.1, 5.35))
  wire((6.94, 5.35), (7.35, 5.35))
  lbl(6.3, 4.55, [非门], size: 8pt, fill: rgb("#0f4c75"))

  // 下排：计算 (¬A) ∧ (B ∨ ¬(A ∧ C)) 的电路
  // 输入标签
  lbl(-0.15, 3.25, [A], size: 9pt); lbl(-0.15, 2.05, [B], size: 9pt); lbl(-0.15, 0.55, [C], size: 9pt)
  // A 直接进入非门
  wire((0.05, 3.25), (1.05, 3.25))
  not-gate(1.05, 3.25)
  wire((1.75, 3.25), (6.0, 3.25))
  // A 分支向下进入 A∧C 的与门
  junction(0.55, 3.25)
  wire((0.55, 3.25), (0.55, 0.87), (1.55, 0.87))
  // C 进入 A∧C 的与门
  wire((0.05, 0.55), (1.1, 0.55), (1.1, 0.45), (1.55, 0.45))
  and-gate(1.55, 0.66, w: 1.08, h: 0.86)
  // A∧C -> 非门
  wire((2.63, 0.66), (2.85, 0.66))
  not-gate(2.85, 0.66)
  // ¬(A∧C) -> 或门的下输入
  wire((3.55, 0.66), (3.75, 0.66), (3.75, 1.38), (4.1, 1.38))
  // B -> 或门的上输入
  wire((0.05, 2.05), (3.55, 2.05), (3.55, 1.82), (4.1, 1.82))
  or-gate(4.05, 1.60, w: 1.25, h: 0.98)
  // 或门输出 -> 最终与门的下输入
  wire((5.3, 1.60), (5.75, 1.60), (5.75, 2.58), (6.2, 2.58))
  // ¬A -> 最终与门的上输入
  wire((6.0, 3.25), (6.0, 3.02), (6.2, 3.02))
  and-gate(6.2, 2.8, w: 1.1, h: 0.88)
  wire((7.3, 2.8), (7.8, 2.8))
  lbl(8.05, 2.8, [输出], size: 8pt)
}, length: 1cm)

// 图 2.4：分阶段构造电路
#let fig24-stage1 = canvas({
  import draw: *
  set-style(stroke: (paint: black, thickness: 0.75pt), fill: none)
  and-gate(1.2, 0.45, w: 1.0, h: 0.8)
  wire((0.0, 0.65), (1.2, 0.65)); wire((0.0, 0.25), (1.2, 0.25))
  wire((2.2, 0.45), (2.65, 0.45))
  lbl(-1.55, 0.65, [$A or B$], size: 8pt)
  lbl(-1.55, 0.25, [$not (A and B)$], size: 8pt)
}, length: 1cm)

#let fig24-stage2 = canvas({
  import draw: *
  set-style(stroke: (paint: black, thickness: 0.75pt), fill: none)
  or-gate(0.2, 0.7, w: 1.15, h: 0.86)
  wire((0.0, 0.92), (0.35, 0.92)); wire((0.0, 0.48), (0.35, 0.48))
  lbl(-0.18, 0.92, [A], size: 8pt); lbl(-0.18, 0.48, [B], size: 8pt)
  wire((1.35, 0.7), (2.2, 0.7), (2.2, 0.56), (2.55, 0.56))
  lbl(1.65, 0.95, [$A or B$], size: 8pt)
  not-gate(0.25, -0.35)
  wire((0.0, -0.35), (0.25, -0.35))
  lbl(-1.1, -0.35, [$A and B$], size: 8pt)
  wire((0.95, -0.35), (2.05, -0.35), (2.05, 0.30), (2.55, 0.30))
  lbl(1.55, -0.65, [$not (A and B)$], size: 8pt)
  and-gate(2.55, 0.43, w: 0.95, h: 0.76)
  wire((3.5, 0.43), (3.9, 0.43))
}, length: 1cm)

#let fig24-stage3 = canvas({
  import draw: *
  set-style(stroke: (paint: black, thickness: 0.75pt), fill: none)
  // 输入 A、B
  lbl(-0.18, 1.55, [A], size: 8pt); lbl(-0.18, 1.15, [B], size: 8pt)
  wire((0.05, 1.55), (3.0, 1.55), (3.0, 1.45), (3.35, 1.45))
  wire((0.05, 1.15), (3.0, 1.15), (3.0, 1.05), (3.35, 1.05))
  // 上方：A、B -> 或门
  or-gate(3.3, 1.25, w: 1.2, h: 0.92)
  wire((4.5, 1.25), (4.75, 1.25), (4.75, 1.37), (5.1, 1.37))
  lbl(4.05, 1.82, [$A or B$], size: 8pt)
  // 下方：A、B -> 与门 -> 非门
  junction(0.45, 1.55)
  wire((0.45, 1.55), (0.45, 0.47), (1.15, 0.47))
  junction(0.75, 1.15)
  wire((0.75, 1.15), (0.75, 0.03), (1.15, 0.03))
  and-gate(1.15, 0.25, w: 1.05, h: 0.86)
  wire((2.2, 0.25), (2.55, 0.25))
  not-gate(2.55, 0.25)
  wire((3.25, 0.25), (4.45, 0.25), (4.45, 0.93), (5.1, 0.93))
  lbl(2.95, -0.28, [$not (A and B)$], size: 8pt)
  // 最终与门
  and-gate(5.1, 1.15, w: 1.05, h: 0.86)
  wire((6.15, 1.15), (6.6, 1.15))
}, length: 1cm)

// 图 2.5：含反馈环的电路
#let fig25 = canvas({
  import draw: *
  set-style(stroke: (paint: black, thickness: 0.75pt), fill: none)
  // 输入 A 到或门，输入 B 到与门
  lbl(-0.18, 2.15, [A], size: 9pt); lbl(-0.18, 0.05, [B], size: 9pt)
  wire((0.05, 2.15), (3.3, 2.15), (3.3, 1.82), (3.75, 1.82))
  wire((0.05, 0.05), (1.05, 0.05))
  and-gate(1.05, 0.25, w: 1.0, h: 0.8)
  // 与门输出 -> 或门下输入
  wire((2.05, 0.25), (2.65, 0.25), (2.65, 1.08), (3.75, 1.08))
  // 或门
  or-gate(3.7, 1.45, w: 1.25, h: 0.96)
  wire((4.95, 1.45), (5.45, 1.45))
  content((5.95, 1.45), text(size: 8pt)[输出])
  // 反馈：输出回到与门上输入
  junction(5.15, 1.45)
  wire((5.15, 1.45), (5.15, -0.55), (0.25, -0.55), (0.25, 0.45), (1.05, 0.45))
}, length: 1cm)

// 图 2.6：逐步标注的组合电路
#let fig26 = canvas({
  import draw: *
  set-style(stroke: (paint: black, thickness: 0.75pt), fill: none)
  lbl(-0.15, 2.62, [A], size: 9pt); lbl(-0.15, 1.8, [B], size: 9pt); lbl(-0.15, 0.4, [C], size: 9pt)
  // A,B -> 与门
  wire((0.05, 2.62), (1.15, 2.62))
  wire((0.05, 1.8), (0.72, 1.8))
  junction(0.72, 1.8)
  wire((0.72, 1.8), (0.72, 2.18), (1.15, 2.18))
  // 与门 -> 非门
  and-gate(1.15, 2.4, w: 1.0, h: 0.82)
  wire((2.15, 2.4), (3.0, 2.4))
  lbl(2.55, 2.62, [$A and B$], size: 7.5pt)
  numdot(2.3, 2.95, 1)
  not-gate(3.0, 2.4)
  wire((3.7, 2.4), (4.55, 2.4), (4.55, 1.62), (5.2, 1.62))
  lbl(4.05, 2.62, [$not (A and B)$], size: 7.5pt)
  numdot(4.25, 2.95, 2)
  // B 分支到或门，C -> 非门 -> 或门
  wire((0.72, 1.8), (2.1, 1.8), (2.1, 1.02), (3.0, 1.02))
  wire((0.05, 0.4), (1.35, 0.4))
  not-gate(1.35, 0.4)
  wire((2.05, 0.4), (2.45, 0.4), (2.45, 0.62), (3.0, 0.62))
  lbl(1.7, 0.12, [$not C$], size: 7.5pt)
  numdot(1.7, -0.28, 3)
  // 或门
  or-gate(2.95, 0.82, w: 1.2, h: 0.92)
  wire((4.15, 0.82), (4.8, 0.82), (4.8, 1.34), (5.2, 1.34))
  lbl(3.85, 0.4, [$B or not C$], size: 7.5pt)
  numdot(3.65, 0.0, 4)
  // 最终与门
  and-gate(5.2, 1.48, w: 1.05, h: 0.86)
  wire((6.25, 1.48), (6.85, 1.48))
  lbl(6.0, 2.25, [$not (A and B) and (B or not C)$], size: 7.5pt)
  numdot(6.1, 2.65, 5)
}, length: 1cm)

// 图 2.9：塔尔斯基世界
#let fig29 = canvas({
  import draw: *
  let cols = 4
  let rows = 3
  let s = 0.72
  // 网格
  for i in range(cols + 1) {
    line((i * s, 0), (i * s, rows * s), stroke: 0.55pt + luma(150))
  }
  for j in range(rows + 1) {
    line((0, j * s), (cols * s, j * s), stroke: 0.55pt + luma(150))
  }
  rect((0, 0), (cols * s, rows * s), stroke: 0.9pt + luma(100))

  let cx(c) = (c - 0.5) * s
  let cy(r) = (rows - r + 0.5) * s  // r=1 为顶行

  // a：灰色正方形，第 3 行第 1 列
  rect((cx(1) - 0.12, cy(3) - 0.12), (cx(1) + 0.12, cy(3) + 0.12), fill: rgb("#b9b9b9"), stroke: 0.7pt + luma(80))
  content((cx(1), cy(3) - 0.22), text(size: 8pt, {[a]}))

  // b：蓝色三角形，第 3 行第 4 列
  let bx = cx(4); let by = cy(3)
  line((bx, by + 0.15), (bx - 0.14, by - 0.12), (bx + 0.14, by - 0.12), close: true, fill: rgb("#2daee6"), stroke: 0.7pt + luma(60))
  content((bx, by - 0.24), text(size: 8pt, {[b]}))

  // c：蓝色圆形，第 2 行第 3 列
  circle((cx(3), cy(2)), radius: 0.13, fill: rgb("#2daee6"), stroke: 0.7pt + luma(60))
  content((cx(3), cy(2) - 0.23), text(size: 8pt, {[c]}))

  // d：灰色圆形，第 1 行第 4 列
  circle((cx(4), cy(1)), radius: 0.13, fill: rgb("#b9b9b9"), stroke: 0.7pt + luma(80))
  content((cx(4), cy(1) - 0.23), text(size: 8pt, {[d]}))

  // e：红色圆形，第 1 行第 2 列
  circle((cx(2), cy(1)), radius: 0.13, fill: rgb("#e23b3b"), stroke: 0.7pt + luma(60))
  content((cx(2), cy(1) - 0.23), text(size: 8pt, {[e]}))
}, length: 1.8cm)

// 习题 2.3 第 3 题：两个电路
#let ex3a = canvas({
  import draw: *
  set-style(stroke: (paint: black, thickness: 0.75pt), fill: none)
  lbl(-0.15, 1.62, [A], size: 8.5pt); lbl(-0.15, 1.18, [B], size: 8.5pt); lbl(-0.15, 0.22, [C], size: 8.5pt)
  wire((0.05, 1.62), (0.95, 1.62)); wire((0.05, 1.18), (0.95, 1.18))
  and-gate(0.95, 1.4, w: 1.0, h: 0.82)
  wire((1.95, 1.4), (2.45, 1.4), (2.45, 1.18), (2.85, 1.18))
  wire((0.05, 0.22), (0.95, 0.22))
  not-gate(0.95, 0.22)
  wire((1.65, 0.22), (2.2, 0.22), (2.2, 0.78), (2.85, 0.78))
  and-gate(2.85, 0.98, w: 1.0, h: 0.82)
  wire((3.85, 0.98), (4.35, 0.98))
}, length: 1cm)

#let ex3b = canvas({
  import draw: *
  set-style(stroke: (paint: black, thickness: 0.75pt), fill: none)
  lbl(-0.15, 1.95, [A], size: 8.5pt); lbl(-0.15, 1.15, [B], size: 8.5pt); lbl(-0.15, 0.15, [C], size: 8.5pt)
  wire((0.05, 1.95), (1.0, 1.95)); wire((0.05, 1.15), (0.55, 1.15))
  junction(0.55, 1.15)
  wire((0.55, 1.15), (0.55, 1.72), (1.0, 1.72))
  and-gate(1.0, 1.82, w: 1.0, h: 0.82)
  wire((2.0, 1.82), (2.55, 1.82))
  not-gate(2.55, 1.82)
  wire((3.25, 1.82), (4.35, 1.82), (4.35, 1.42), (5.35, 1.42))
  // B -> 非门 -> 或门
  wire((0.55, 1.15), (0.85, 1.15))
  not-gate(0.85, 1.15)
  wire((1.55, 1.15), (1.85, 1.15), (1.85, 0.62), (2.35, 0.62))
  // C -> 或门
  wire((0.05, 0.15), (2.35, 0.15), (2.35, 0.32))
  or-gate(2.3, 0.45, w: 1.15, h: 0.88)
  wire((3.45, 0.45), (4.05, 0.45), (4.05, 0.98), (5.35, 0.98))
  // 最终或门
  or-gate(5.3, 1.2, w: 1.2, h: 0.92)
  wire((6.5, 1.2), (6.95, 1.2))
}, length: 1cm)

// 习题 2.3 第 7 题：三个可化简电路
#let ex7a = canvas({
  import draw: *
  set-style(stroke: (paint: black, thickness: 0.75pt), fill: none)
  lbl(-0.15, 1.5, [A], size: 8.5pt); lbl(-0.15, 1.05, [B], size: 8.5pt); lbl(-0.15, 0.25, [C], size: 8.5pt)
  wire((0.05, 1.5), (0.75, 1.5)); wire((0.05, 1.05), (0.4, 1.05))
  junction(0.4, 1.05)
  wire((0.4, 1.05), (0.4, 1.28), (0.75, 1.28))
  and-gate(0.75, 1.38, w: 0.9, h: 0.74)
  wire((1.65, 1.38), (1.95, 1.38), (1.95, 1.08), (2.35, 1.08))
  wire((0.4, 1.05), (0.4, 0.55), (0.75, 0.55))
  wire((0.05, 0.25), (0.75, 0.25))
  and-gate(0.75, 0.4, w: 0.9, h: 0.74)
  wire((1.65, 0.4), (1.95, 0.4), (1.95, 0.72), (2.35, 0.72))
  or-gate(2.3, 0.9, w: 1.1, h: 0.86)
  wire((3.4, 0.9), (3.85, 0.9))
}, length: 1cm)

#let ex7b = canvas({
  import draw: *
  set-style(stroke: (paint: black, thickness: 0.75pt), fill: none)
  lbl(-0.15, 1.0, [A], size: 8.5pt); lbl(-0.15, 0.3, [B], size: 8.5pt)
  wire((0.05, 1.0), (0.95, 1.0))
  not-gate(0.95, 1.0)
  wire((1.65, 1.0), (2.05, 1.0))
  not-gate(2.05, 1.0)
  wire((2.75, 1.0), (3.55, 1.0), (3.55, 0.78), (4.0, 0.78))
  wire((0.05, 0.3), (4.0, 0.3), (4.0, 0.42))
  and-gate(4.0, 0.6, w: 0.95, h: 0.78)
  wire((4.95, 0.6), (5.4, 0.6))
}, length: 1cm)

#let ex7c = canvas({
  import draw: *
  set-style(stroke: (paint: black, thickness: 0.75pt), fill: none)
  lbl(-0.15, 1.45, [A], size: 8.5pt); lbl(-0.15, 1.05, [B], size: 8.5pt); lbl(-0.15, -0.25, [C], size: 8.5pt)
  // A -> 上方的与门；A 分支 -> 非门 -> 下方与门
  wire((0.05, 1.45), (1.65, 1.45))
  junction(0.45, 1.45)
  wire((0.45, 1.45), (0.45, 0.22), (0.65, 0.22))
  not-gate(0.65, 0.22)
  wire((1.35, 0.22), (1.65, 0.22))
  // B -> 上方与门；B 分支 -> 下方与门
  wire((0.05, 1.05), (1.65, 1.05))
  junction(0.95, 1.05)
  wire((0.95, 1.05), (0.95, 0.55), (1.65, 0.55))
  and-gate(1.65, 1.28, w: 0.95, h: 0.72)
  and-gate(1.65, 0.38, w: 0.95, h: 0.72)
  // 两个与门 -> 或门
  wire((2.6, 1.28), (2.85, 1.28), (2.85, 1.04), (3.1, 1.04))
  wire((2.6, 0.38), (2.85, 0.38), (2.85, 0.64), (3.1, 0.64))
  or-gate(3.05, 0.84, w: 1.05, h: 0.86)
  // 或门输出与 C -> 最终与门
  wire((4.1, 0.84), (4.35, 0.84), (4.35, 0.60), (4.6, 0.60))
  wire((0.05, -0.25), (4.35, -0.25), (4.35, 0.20), (4.6, 0.20))
  and-gate(4.6, 0.42, w: 0.95, h: 0.78)
  wire((5.55, 0.42), (6.0, 0.42))
}, length: 1cm)
