// ============================================================
//  插图（CeTZ 重绘，中文标注）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "template.typ": accent, accent2, accent3, ink-soft

#let flabel(txt, size: 8pt, fill: luma(25)) = text(size: size, font: ("Times New Roman", "Noto Sans SC"), fill: fill, txt)

#let server(x, y, w: 1.25, h: 1.7, label: none, sub: none) = {
  // 机箱立体示意
  draw.rect((x, y), (x + w, y + h), fill: luma(226), stroke: 0.6pt + luma(100), radius: 0.03)
  draw.rect((x + w, y), (x + w + 0.28, y + 0.28), fill: luma(205), stroke: 0.6pt + luma(100))
  draw.line((x, y + h), (x + w, y + h), (x + w + 0.28, y + h + 0.28), (x + 0.28, y + h + 0.28), close: true, fill: luma(238), stroke: 0.6pt + luma(100))
  draw.rect((x + 0.22, y + h - 0.62), (x + w - 0.22, y + h - 0.36), fill: luma(245), stroke: 0.5pt + luma(130))
  draw.line((x + 0.34, y + h - 0.49), (x + w - 0.34, y + h - 0.49), stroke: 0.4pt + luma(130))
  if label != none {
    draw.content((x + w / 2, y - 0.28), flabel(label))
  }
  if sub != none {
    draw.content((x + w / 2, y - 0.58), flabel(sub, size: 7.2pt, fill: luma(90)))
  }
}

#let hostfile(x, y, items, title: "主机文件", label: "hostfile") = {
  draw.rect((x, y), (x + 1.05, y + 2.05), fill: rgb("#c68a4e"), stroke: 0.7pt + luma(90), radius: 0.04)
  let n = items.len()
  for (i, it) in items.enumerate() {
    let yy = y + 2.0 - i * 0.36
    draw.line((x + 0.07, yy - 0.28), (x + 0.98, yy - 0.28), stroke: 0.45pt + luma(70))
    draw.content((x + 0.52, yy - 0.15), flabel(it, size: 7.4pt))
  }
  draw.content((x + 0.52, y - 0.3), flabel(title))
  draw.content((x + 0.52, y - 0.62), flabel(label, size: 7pt, fill: luma(95)))
}

// 图 1.1 交互式 MPI 使用方式
#let fig-interactive() = canvas(length: 1cm, {
  import draw: *
  // 用户
  circle((-5.35, 1.15), radius: 0.26, fill: rgb("#d9b48f"), stroke: 0.5pt + luma(90))
  line((-5.75, 0.82), (-5.35, 0.9), (-4.95, 0.82), (-4.95, 0.35), (-5.75, 0.35), close: true, fill: rgb("#4d6d8a"), stroke: none)
  rect((-5.85, 0.05), (-4.85, 0.38), fill: luma(225), stroke: 0.5pt + luma(110))
  content((-5.35, -0.2), flabel("用户终端", size: 7.4pt))
  // 箭头到交互主机
  line((-4.75, 1.0), (-3.45, 1.0), stroke: (paint: rgb("#7aa7d6"), thickness: 3.2pt), mark: (end: "stealth", fill: rgb("#7aa7d6"), scale: 0.7))
  // 主机文件（上方）
  rect((-1.95, 3.55), (-0.9, 5.55), fill: rgb("#c68a4e"), stroke: 0.7pt + luma(90), radius: 0.04)
  for (i, it) in ("host1", "host2", "host3").enumerate() {
    let yy = 5.45 - i * 0.36
    line((-1.88, yy - 0.27), (-0.97, yy - 0.27), stroke: 0.45pt + luma(70))
    content((-1.42, yy - 0.14), flabel(it, size: 7.4pt))
  }
  content((-1.42, 3.22), flabel("主机文件"))
  // 交互主机
  server(-2.75, 0.25, w: 1.4, h: 1.9, label: "交互主机", sub: "interactive host")
  // 绿色箭头到计算主机
  line((-0.9, 1.65), (0.75, 2.25), stroke: (paint: rgb("#3a9b4a"), thickness: 3pt), mark: (end: "stealth", fill: rgb("#3a9b4a"), scale: 0.7))
  // 三台主机及双向通信
  server(1.0, 1.45, label: "主机 1", sub: "host1")
  server(3.25, 1.45, label: "主机 2", sub: "host2")
  server(5.5, 1.45, label: "主机 3", sub: "host3")
  for (x1, x2) in ((2.55, 3.2), (4.8, 5.45)) {
    line((x1, 2.45), (x2, 2.45), stroke: (paint: rgb("#2d5fa3"), thickness: 2.4pt), mark: (start: "stealth", end: "stealth", fill: rgb("#2d5fa3"), scale: 0.55))
  }
})

// 图 1.2 批处理 MPI 使用方式
#let fig-batch() = canvas(length: 1cm, {
  import draw: *
  // 用户与笔记本
  circle((-5.4, 1.15), radius: 0.24, fill: rgb("#d9b48f"), stroke: 0.5pt + luma(90))
  line((-5.8, 0.85), (-5.4, 0.93), (-5.0, 0.85), (-5.0, 0.4), (-5.8, 0.4), close: true, fill: rgb("#38506e"), stroke: none)
  rect((-5.75, 0.32), (-5.05, 0.5), fill: luma(70), stroke: 0.5pt + luma(50))
  content((-5.4, -0.2), flabel("用户终端", size: 7.4pt))
  // 箭头到批处理队列
  line((-4.85, 1.0), (-3.75, 1.0), stroke: (paint: rgb("#7aa7d6"), thickness: 3.2pt), mark: (end: "stealth", fill: rgb("#7aa7d6"), scale: 0.7))
  // 批处理队列
  rect((-3.55, 0.15), (-2.35, 3.55), fill: rgb("#f3dca5"), stroke: 0.7pt + luma(95), radius: 0.04)
  for (i, it) in ("job1", "job2", "job3", "myjob").enumerate() {
    let yy = 3.3 - i * 0.42
    line((-3.48, yy), (-2.42, yy), stroke: 0.45pt + luma(110))
    content((-2.95, yy - 0.2), flabel(it, size: 7.2pt, fill: if i == 3 { accent3 } else { luma(25) }))
  }
  content((-2.95, -0.18), flabel("批处理队列"))
  // 绿色箭头
  line((-2.1, 1.75), (-0.65, 2.35), stroke: (paint: rgb("#3a9b4a"), thickness: 3pt), mark: (end: "stealth", fill: rgb("#3a9b4a"), scale: 0.7))
  // 三台主机
  server(0.25, 1.65, label: "主机 1", sub: "host1")
  server(2.75, 1.65, label: "主机 2", sub: "host2")
  server(5.25, 1.65, label: "主机 3", sub: "host3")
  for (x1, x2) in ((1.8, 2.7), (4.3, 5.2)) {
    line((x1, 2.6), (x2, 2.6), stroke: (paint: rgb("#2d5fa3"), thickness: 2.4pt), mark: (start: "stealth", end: "stealth", fill: rgb("#2d5fa3"), scale: 0.55))
  }
  // 下方主机文件
  hostfile(1.75, -1.75, ("host1", "host2", "host3"))
})

// ============ 第 2 章：进程、节点与 SPMD ============
#let proc-circle(x, y, r: 0.28, col: rgb("#6f8fd8"), label: none, size: 7.2pt) = {
  draw.circle((x, y), radius: r, fill: col.lighten(35%), stroke: 0.7pt + col)
  draw.circle((x, y - r * 0.18), radius: r * 0.78, fill: col.lighten(10%), stroke: none)
  if label != none { draw.content((x, y - r - 0.22), flabel(label, size: size)) }
}

#let chip(x, y, w: 1.15, h: 1.15) = {
  draw.rect((x, y), (x + w, y + h), fill: rgb("#3d8b74"), stroke: 0.8pt + rgb("#245d4c"), radius: 0.04)
  draw.rect((x + 0.2, y + 0.2), (x + w - 0.2, y + h - 0.2), fill: luma(225), stroke: 0.6pt + luma(120), radius: 0.03)
  draw.content((x + w / 2, y + h / 2), flabel("CPU", size: 9pt, fill: accent))
}

#let core-grid(x, y, label: true) = {
  // 6 核：左右各 3 核，共享 L3
  for half in (0, 1) {
    let bx = x + half * 2.45
    draw.rect((bx, y), (bx + 2.3, y + 1.55), fill: rgb("#eef4ea"), stroke: 0.6pt + luma(110))
    for j in range(3) {
      let cx = bx + 0.08 + j * 0.74
      draw.rect((cx, y + 0.82), (cx + 0.66, y + 1.47), fill: if j < 2 { rgb("#cdb7dc") } else { rgb("#b7d3c0") }, stroke: 0.45pt + luma(100))
      draw.content((cx + 0.33, y + 1.14), flabel("核" + str(half * 3 + j + 1), size: 6.3pt))
    }
    draw.rect((bx + 0.08, y + 0.08), (bx + 2.22, y + 0.68), fill: rgb("#e7c7a8"), stroke: 0.45pt + luma(100))
    draw.content((bx + 1.15, y + 0.38), flabel("共享 L3 缓存", size: 6.6pt))
  }
}

#let cluster-fig(kind) = canvas(length: 1cm, {
  import draw: *
  // kind: "old" | "hybrid" | "pure"
  let nodes = if kind == "old" { ((-3.6, 1.0),) } else { ((-3.6, 2.2), (-3.6, -1.9)) }
  for (nx, ny) in nodes {
    server(nx, ny, w: 1.35, h: 1.75, label: "节点", sub: "node")
  }
  let row_ys = if kind == "old" { (0.7,) } else { (1.2, -2.9) }
  for (ri, ry) in row_ys.enumerate() {
    if kind != "old" {
      // 节点到插槽
      line((-1.75, ry + 1.5), (-1.0, ry + 1.5), stroke: (paint: rgb("#3b6fc4"), thickness: 2.6pt), mark: (start: "stealth", end: "stealth", fill: rgb("#3b6fc4"), scale: 0.55))
      // 两个插槽
      for s in (0, 1) {
        let cy = ry + 1.55 - s * 1.55
        chip(0.0, cy, w: 1.05, h: 1.05)
      }
      content((0.52, ry + 2.85), flabel("2 个插槽", size: 7pt))
    } else {
      line((-1.75, ry + 0.85), (-1.0, ry + 0.85), stroke: (paint: rgb("#3b6fc4"), thickness: 2.6pt), mark: (start: "stealth", end: "stealth", fill: rgb("#3b6fc4"), scale: 0.55))
      chip(0.0, ry + 0.3, w: 1.05, h: 1.05)
    }
    // 核心网格
    if kind == "old" {
      line((1.45, ry + 0.85), (2.2, ry + 0.85), stroke: (paint: rgb("#3b6fc4"), thickness: 2.6pt), mark: (start: "stealth", end: "stealth", fill: rgb("#3b6fc4"), scale: 0.55))
      proc-circle(3.35, ry + 0.85, label: "进程")
    } else {
      for s in (0, 1) {
        let cy = ry + 0.15 - s * 1.55
        line((1.45, cy + 0.45), (2.2, cy + 0.45), stroke: (paint: rgb("#3b6fc4"), thickness: 2.4pt), mark: (start: "stealth", end: "stealth", fill: rgb("#3b6fc4"), scale: 0.55))
        core-grid(2.35, cy - 0.35)
      }
      if kind == "pure" {
        // 每核一个进程，放在右侧
        for s in (0, 1) {
          let cy = ry + 0.15 - s * 1.55
          proc-circle(7.25, cy + 0.85, r: 0.2, label: none)
          proc-circle(7.25, cy + 0.2, r: 0.2, label: none)
          content((7.95, cy + 0.52), flabel("进程", size: 6.5pt))
        }
      } else {
        // 混合：每节点一个 MPI 进程 + 多线程
        proc-circle(7.45, ry + 1.3, r: 0.22, label: "进程")
        for k in range(3) {
          proc-circle(8.25 + k * 0.55, ry + 0.55, r: 0.16, col: rgb("#e2a36b"))
        }
        content((8.75, ry + 0.05), flabel("线程", size: 6.5pt))
      }
    }
  }
  if kind != "old" {
    content((4.7, 4.2), flabel("12 个核心", size: 7pt))
  }
})

#let fig-node-old() = cluster-fig("old")
#let fig-node-hybrid() = cluster-fig("hybrid")
#let fig-node-pure() = cluster-fig("pure")

// 图 2.4 / 2.5：同一源码启动多个进程、打印进程号
#let proc-tree(kind: "hello") = canvas(length: 1cm, {
  import draw: *
  // 源码框
  rect((-6.05, 3.0), (-2.25, 4.95), fill: luma(250), stroke: 1.1pt + luma(25), radius: 0.03)
  let lines = if kind == "hello" {
    ("int main() {", "  ...", "  printf(\"Hello world!\\n\");", "  ...", "}")
  } else {
    ("int main() {", "  ...", "  MPI_Comm_rank(comm,&rank);", "  printf(\"%d\\n\",rank);", "  ...", "}")
  }
  for (i, t) in lines.enumerate() {
    content((-5.90, 4.7 - i * 0.36), anchor: "west", flabel(t, size: 7.1pt))
  }
  content((-4.15, 5.15), flabel("同一份源代码", size: 7.2pt, fill: luma(85)))
  // 可执行文件
  rect((-0.6, 3.95), (1.0, 4.5), fill: white, stroke: 1pt + luma(25))
  content((0.2, 4.22), flabel("a.out", size: 8pt))
  line((-2.25, 4.22), (-0.6, 4.22), stroke: (paint: luma(25), thickness: 1.2pt), mark: (end: "stealth", fill: luma(25), scale: 0.6))
  // 分叉线（置于源码框下方，避免穿过源码框）
  line((0.2, 3.95), (0.2, 2.55), stroke: 1.1pt + luma(25))
  line((-4.45, 2.55), (4.85, 2.55), stroke: 1.1pt + luma(25))
  let xs = (-4.45, -1.35, 1.75, 4.85)
  for (i, x) in xs.enumerate() {
    line((x, 2.55), (x, 2.23), stroke: (paint: luma(25), thickness: 1.1pt), mark: (end: "stealth", fill: luma(25), scale: 0.55))
    server(x - 0.55, 0.4, w: 1.1, h: 1.55, label: "进程 " + str(i), sub: "proc" + str(i))
    // 每个进程代码框
    rect((x - 0.95, -2.15), (x + 0.95, -0.35), fill: luma(250), stroke: 0.7pt + luma(35))
    let cl = if kind == "hello" { ("int main() {", " ...", " printf(\"Hello", "   world!\\n\");", "}") } else { ("int main() {", " ...", " MPI_Comm_rank", "  (comm,&rank);", " printf(\"%d\\n\",rank);") }
    for (j, t) in cl.enumerate() {
      content((x - 0.82, -0.6 - j * 0.3), anchor: "west", flabel(t, size: 6.1pt))
    }
    if kind == "rank" {
      content((x, -2.45), flabel("输出：" + str(i), size: 7pt))
    }
    line((x, -2.15), (x, -2.85), stroke: 0.7pt + luma(60))
  }
  // 汇总到输出终端
  line((-4.45, -2.85), (4.85, -2.85), stroke: 1.1pt + luma(25))
  line((4.85, -2.85), (5.9, -2.85), stroke: (paint: luma(25), thickness: 1.1pt), mark: (end: "stealth", fill: luma(25), scale: 0.6))
  rect((5.9, -3.65), (8.1, -2.05), fill: rgb("#202a33"), stroke: 0.8pt + luma(25), radius: 0.04)
  rect((6.02, -3.52), (7.98, -2.18), fill: rgb("#11171c"), stroke: none)
  content((7.0, -2.75), flabel(if kind == "hello" { "Hello world!  ×4" } else { "0  1  2  3" }, size: 8pt, fill: rgb("#7fe08a")))
  content((7.0, -3.98), flabel("输出终端", size: 7pt))
})

#let fig-hello-parallel() = proc-tree(kind: "hello")
#let fig-rank-parallel() = proc-tree(kind: "rank")

// ============ 第 3 章：集合通信 ============
#let pboxes(xs: (-3.2, -1.07, 1.07, 3.2), y: 0, labels: ("进程 0", "进程 1", "进程 2", "进程 3"), col: rgb("#5b84c4"), w: 1.35, h: 0.72) = {
  for (i, x) in xs.enumerate() {
    draw.rect((x - w/2, y - h/2), (x + w/2, y + h/2), fill: col.lighten(70%), stroke: 0.7pt + col, radius: 0.05)
    draw.content((x, y), flabel(labels.at(i), size: 7pt))
  }
}

// 图 3.1 四种集合通信结构
#let fig-collectives() = canvas(length: 1cm, {
  import draw: *
  let xs = (-2.6, -0.85, 0.85, 2.6)
  let ys = (1.15, -1.45)
  let titles = ("广播", "收集", "归约", "散发")
  // (a) 广播
  content((0, 2.95), flabel("广播：根向所有进程发送同一数据", size: 7.2pt, fill: luma(70)))
  pboxes(xs: xs, y: 1.15, col: rgb("#5b84c4"))
  // 根在左上方，箭头到每个进程
  for x in xs { 
    line((-3.55, 2.05), (x, 1.55), stroke: (paint: rgb("#3b6fc4"), thickness: 1.2pt), mark: (end: "stealth", fill: rgb("#3b6fc4"), scale: 0.45))
  }
  content((-3.55, 2.3), flabel("根", size: 7pt, fill: accent2))
  // (b) 收集
  content((4.9, 2.95), flabel("收集：各进程数据汇到根", size: 7.2pt, fill: luma(70)))
  let xs2 = (3.55, 5.3, 7.0, 8.75)
  pboxes(xs: xs2, y: 1.15, col: rgb("#5b84c4"))
  for x in xs2 {
    line((x, 1.55), (5.95, 2.05), stroke: (paint: rgb("#3b6fc4"), thickness: 1.2pt), mark: (end: "stealth", fill: rgb("#3b6fc4"), scale: 0.45))
  }
  content((5.95, 2.3), flabel("根", size: 7pt, fill: accent2))
  // (c) 归约
  content((0, -0.55), flabel("归约：各进程数据经运算合并", size: 7.2pt, fill: luma(70)))
  pboxes(xs: xs, y: -1.45, col: rgb("#6aa56f"))
  for x in xs {
    line((x, -1.05), (0, -0.75), stroke: (paint: rgb("#4c8a52"), thickness: 1.2pt), mark: (end: "stealth", fill: rgb("#4c8a52"), scale: 0.45))
  }
  circle((0, -0.68), radius: 0.27, fill: rgb("#e8f0e8"), stroke: 0.7pt + rgb("#4c8a52"))
  content((0, -0.68), flabel("⊕", size: 9pt))
  // (d) 散发
  content((4.9, -0.55), flabel("散发：根向各进程发送不同数据", size: 7.2pt, fill: luma(70)))
  pboxes(xs: xs2, y: -1.45, col: rgb("#5b84c4"))
  for (i, x) in xs2.enumerate() {
    line((5.95, -0.75), (x, -1.05), stroke: (paint: rgb("#3b6fc4"), thickness: 1.2pt), mark: (end: "stealth", fill: rgb("#3b6fc4"), scale: 0.45))
  }
  content((5.95, -0.68), flabel("根", size: 7pt, fill: accent2))
})

// 图 3.2 Gauss-Jordan 消元（带主元与缩放）
#let fig-gauss-jordan() = canvas(length: 1cm, {
  import draw: *
  let rows = (
    ("初始", ("2", "2", "13", "|", "17"), ("1", "4", "5", "|", "1", "41")),
  )
  // 用一个 3x3 增广矩阵展示主元消元
  let draw-mat(x, y, m, title, hl: none) = {
    content((x + 2.05, y + 1.85), flabel(title, size: 8pt, fill: accent))
    // 括号
    let bx0 = x; let bx1 = x + 4.1
    line((bx0, y - 0.1), (bx0 - 0.15, y - 0.1), (bx0 - 0.15, y + 1.45), (bx0, y + 1.45), stroke: 0.8pt + luma(40))
    line((bx1, y - 0.1), (bx1 + 0.15, y - 0.1), (bx1 + 0.15, y + 1.45), (bx1, y + 1.45), stroke: 0.8pt + luma(40))
    for (r, row) in m.enumerate() {
      for (c, v) in row.enumerate() {
        if v == "|" {
          line((x + 0.2 + c * 0.62, y + 0.02), (x + 0.2 + c * 0.62, y + 1.32), stroke: 0.5pt + luma(80))
        } else {
          if hl != none and (r, c) == hl {
            rect((x + 0.02 + c * 0.62, y + 1.12 - r * 0.43), (x + 0.58 + c * 0.62, y + 1.42 - r * 0.43), fill: rgb("#f6d9c9"), stroke: none)
          }
          content((x + 0.3 + c * 0.62, y + 1.25 - r * 0.43), flabel(v, size: 8pt))
        }
      }
    }
  }
  let m0 = (("2", "1", "1", "|", "5"), ("4", "-6", "0", "|", "-2"), ("-2", "7", "2", "|", "9"))
  let m1 = (("1", "0.5", "0.5", "|", "2.5"), ("4", "-6", "0", "|", "-2"), ("-2", "7", "2", "|", "9"))
  let m2 = (("1", "0.5", "0.5", "|", "2.5"), ("0", "-8", "-2", "|", "-12"), ("0", "8", "3", "|", "14"))
  let m3 = (("1", "0.5", "0.5", "|", "2.5"), ("0", "1", "0.25", "|", "1.5"), ("0", "0", "1", "|", "2"))
  draw-mat(-4.75, 0.2, m0, "初始")
  draw-mat(0.4, 0.2, m1, "第 1 步：缩放第 1 行", hl: (0, 0))
  draw-mat(5.55, 0.2, m2, "第 2 步：消去第 1 列", hl: (1, 1))
  // 行变换注释
  content((0, -0.35), flabel("对第 k 列：计算缩放因子并广播，各行减去缩放后的主元行。", size: 7.6pt))
})

// 图 3.3 扫描的局部数组
#let fig-scanints() = canvas(length: 1cm, {
  import draw: *
  let vals = (("0", "1", "2"), ("3", "4"), ("5", "6", "7"), ("8",))
  let cols = (rgb("#d8e6f5"), rgb("#e2f0d9"), rgb("#fbe2d5"), rgb("#ece1f3"))
  let x = -4.2
  for (p, arr) in vals.enumerate() {
    let w = arr.len() * 0.72
    rect((x, 0.2), (x + w, 0.95), fill: cols.at(p), stroke: 0.7pt + luma(100))
    for (j, v) in arr.enumerate() {
      content((x + 0.36 + j * 0.72, 0.58), flabel(v, size: 8pt))
    }
    content((x + w/2, -0.05), flabel("进程 " + str(p), size: 7pt))
    content((x + w/2, 1.2), flabel("本地数组", size: 6.6pt, fill: luma(100)))
    x += w
  }
  content((0, -0.7), flabel("各本地数组首尾相接，构成连续区间 0 … N−1", size: 7.6pt))
})

// 图 3.4 收集
#let fig-gather() = canvas(length: 1cm, {
  import draw: *
  let xs = (-3.1, -1.05, 1.05, 3.1)
  pboxes(xs: xs, y: 0.9, labels: ("进程 0（根）", "进程 1", "进程 2", "进程 3"))
  // 大数组在根上
  for i in range(4) {
    rect((-4.0 + i * 0.95, -0.35), (-3.1 + i * 0.95, 0.15), fill: rgb("#dbe8f6"), stroke: 0.6pt + luma(100))
    content((-3.55 + i * 0.95, -0.1), flabel("a" + str(i), size: 7.4pt))
  }
  for (i, x) in xs.enumerate() {
    if i > 0 {
      line((x, 0.5), (-3.55 + i * 0.95, 0.2), stroke: (paint: rgb("#3b6fc4"), thickness: 1.1pt), mark: (end: "stealth", fill: rgb("#3b6fc4"), scale: 0.45))
    }
  }
  content((-2.2, 0.45), flabel("根上的数组", size: 6.8pt, fill: luma(85)))
})

// 图 3.5 散发
#let fig-scatter() = canvas(length: 1cm, {
  import draw: *
  let xs = (-3.1, -1.05, 1.05, 3.1)
  pboxes(xs: xs, y: 0.9, labels: ("进程 0（根）", "进程 1", "进程 2", "进程 3"))
  for i in range(4) {
    rect((-4.0 + i * 0.95, -0.35), (-3.1 + i * 0.95, 0.15), fill: rgb("#dbe8f6"), stroke: 0.6pt + luma(100))
    content((-3.55 + i * 0.95, -0.1), flabel("a" + str(i), size: 7.4pt))
  }
  for (i, x) in xs.enumerate() {
    if i > 0 {
      line((-3.55 + i * 0.95, 0.2), (x, 0.5), stroke: (paint: rgb("#3b6fc4"), thickness: 1.1pt), mark: (end: "stealth", fill: rgb("#3b6fc4"), scale: 0.45))
    }
  }
  content((-2.2, 0.45), flabel("根上的数组", size: 6.8pt, fill: luma(85)))
})

// 图 3.6 把分布式矩阵收集到根
#let fig-allgathermatrix() = canvas(length: 1cm, {
  import draw: *
  let cell = 0.48
  // 四个进程各有一列
  for p in range(4) {
    let x0 = -4.2 + p * 1.05
    content((x0 + 0.6, 1.35), flabel("进程 " + str(p), size: 6.9pt))
    for r in range(3) {
      rect((x0, 0.25 - r * cell), (x0 + 1.0, 0.25 - (r + 1) * cell + 0.06), fill: if calc.rem(p, 2) == 0 { rgb("#c9d9ee") } else { rgb("#dee8f4") }, stroke: 0.45pt + luma(100))
    }
  }
  // 根上的大矩阵
  content((3.65, 1.35), flabel("根（进程 0）", size: 6.9pt))
  for p in range(4) {
    for r in range(3) {
      rect((2.2 + p * cell, 0.25 - r * cell), (2.2 + (p + 1) * cell, 0.25 - (r + 1) * cell + 0.06), fill: if calc.rem(p, 2) == 0 { rgb("#c9d9ee") } else { rgb("#dee8f4") }, stroke: 0.45pt + luma(100))
    }
  }
  line((-0.1, -0.25), (2.05, -0.25), stroke: (paint: rgb("#3b6fc4"), thickness: 1.3pt), mark: (end: "stealth", fill: rgb("#3b6fc4"), scale: 0.5))
  content((0.95, -0.55), flabel("收集", size: 7pt, fill: accent2))
})

// 图 3.7 全收集
#let fig-allgather() = canvas(length: 1cm, {
  import draw: *
  let xs = (-3.3, -1.1, 1.1, 3.3)
  for (i, x) in xs.enumerate() {
    rect((x - 0.85, -0.55), (x + 0.85, 0.55), fill: rgb("#e4eef9"), stroke: 0.7pt + rgb("#5b84c4"), radius: 0.04)
    content((x, 0), flabel("进程 " + str(i), size: 7pt))
    // 每个进程下方都得到完整四块
    for j in range(4) {
      rect((x - 0.82 + j * 0.41, -1.35), (x - 0.44 + j * 0.41, -0.9), fill: if calc.rem(j, 2) == 0 { rgb("#dbe8f6") } else { rgb("#c9d9ee") }, stroke: 0.4pt + luma(110))
    }
    line((x, -0.58), (x, -0.88), stroke: 0.7pt + luma(90))
  }
  content((0, 0.95), flabel("每个进程都收齐来自所有进程的数据块", size: 7.4pt))
})

// 图 3.8 全互换
#let fig-alltoall() = canvas(length: 1cm, {
  import draw: *
  let xs = (-3.4, -1.15, 1.15, 3.4)
  for (i, x) in xs.enumerate() {
    rect((x - 0.85, 0.45), (x + 0.85, 1.15), fill: rgb("#dbe8f6"), stroke: 0.7pt + rgb("#5b84c4"), radius: 0.04)
    content((x, 0.8), flabel("进程 " + str(i), size: 7pt))
    for k in range(4) {
      rect((x - 0.84 + k * 0.42, -0.45), (x - 0.46 + k * 0.42, 0.05), fill: if calc.rem(k+i, 2) == 0 { rgb("#c9d9ee") } else { rgb("#e4eef9") }, stroke: 0.4pt + luma(110))
      content((x - 0.65 + k * 0.42, -0.2), flabel(str(calc.rem(i+k, 4)), size: 6.2pt))
    }
  }
  content((0, -1.05), flabel("每行的第 k 块发送给进程 k；转置后每列对应一个进程", size: 7.2pt))
})

// 图 3.9 归约散发
#let fig-reducescatter() = canvas(length: 1cm, {
  import draw: *
  let xs = (-3.4, -1.15, 1.15, 3.4)
  for (i, x) in xs.enumerate() {
    rect((x - 0.85, 0.65), (x + 0.85, 1.3), fill: rgb("#dbe8f6"), stroke: 0.7pt + rgb("#5b84c4"), radius: 0.04)
    content((x, 0.98), flabel("进程 " + str(i), size: 7pt))
    for k in range(4) {
      rect((x - 0.84 + k * 0.42, -0.55), (x - 0.46 + k * 0.42, -0.05), fill: rgb("#e2f0d9"), stroke: 0.4pt + luma(110))
    }
    line((x, -0.58), (x, -0.95), stroke: (paint: rgb("#4c8a52"), thickness: 1pt), mark: (end: "stealth", fill: rgb("#4c8a52"), scale: 0.4))
    rect((x - 0.42, -1.35), (x + 0.42, -0.98), fill: rgb("#c9e0c9"), stroke: 0.5pt + luma(100))
  }
  content((0, 1.65), flabel("归约（逐点）后，每个进程只保留自己那一块", size: 7.4pt))
})

// 图 3.10 五点模板收集
#let fig-stencil-collective() = canvas(length: 1cm, {
  import draw: *
  let cell = 0.55
  for r in range(3) {
    for c in range(3) {
      let x = -2.2 + c * cell; let y = 0.9 - r * cell
      rect((x, y), (x + cell - 0.04, y + cell - 0.04), fill: if r == 1 and c == 1 { rgb("#f3d3c0") } else { rgb("#e4eef9") }, stroke: 0.5pt + luma(100))
    }
  }
  // 中心点及其上下左右
  for (dx, dy) in ((0, 0), (1, 0), (-1, 0), (0, 1), (0, -1)) {
    let cx = -2.2 + 1.5 * cell + dx * cell - 0.02
    let cy = 0.9 - 1.5 * cell + dy * cell
    line((cx, cy), (1.2, 0.35 + dy * 0.22), stroke: (paint: rgb("#c8562b"), thickness: 0.8pt, dash: "dashed"))
  }
  content((2.8, 0.6), flabel("子通信器 = 中心区域 + 4 个邻居", size: 7.2pt))
  content((2.8, 0.1), flabel("各区域执行一次收集（五个点）", size: 7.2pt))
})

// 图 3.11 简单广播
#let fig-bcast-simple() = canvas(length: 1cm, {
  import draw: *
  let xs = (-3.2, -1.07, 1.07, 3.2)
  pboxes(xs: xs, y: 0, labels: ("根（进程 0）", "进程 1", "进程 2", "进程 3"))
  for x in xs.slice(1) {
    line((-3.2, 0.38), (x, 0.38), stroke: (paint: rgb("#3b6fc4"), thickness: 1.2pt), mark: (end: "stealth", fill: rgb("#3b6fc4"), scale: 0.45))
  }
  content((0, 0.9), flabel("根依次向每个其他进程发送完整数据", size: 7.2pt))
})

// 图 3.12 树形广播
#let fig-bcast-tree() = canvas(length: 1cm, {
  import draw: *
  pboxes(xs: (0,), y: 1.35, labels: ("根（进程 0）",))
  pboxes(xs: (-1.6, 1.6), y: 0.15, labels: ("进程 1", "进程 2"))
  pboxes(xs: (-2.4, -0.8, 0.8, 2.4), y: -1.05, labels: ("进程 3", "进程 4", "进程 5", "进程 6"))
  line((0, 1.0), (-1.6, 0.5), stroke: (paint: rgb("#3b6fc4"), thickness: 1.1pt), mark: (end: "stealth", fill: rgb("#3b6fc4"), scale: 0.45))
  line((0, 1.0), (1.6, 0.5), stroke: (paint: rgb("#3b6fc4"), thickness: 1.1pt), mark: (end: "stealth", fill: rgb("#3b6fc4"), scale: 0.45))
  line((-1.6, -0.2), (-2.4, -0.7), stroke: (paint: rgb("#3b6fc4"), thickness: 1.1pt), mark: (end: "stealth", fill: rgb("#3b6fc4"), scale: 0.45))
  line((-1.6, -0.2), (-0.8, -0.7), stroke: (paint: rgb("#3b6fc4"), thickness: 1.1pt), mark: (end: "stealth", fill: rgb("#3b6fc4"), scale: 0.45))
  line((1.6, -0.2), (0.8, -0.7), stroke: (paint: rgb("#3b6fc4"), thickness: 1.1pt), mark: (end: "stealth", fill: rgb("#3b6fc4"), scale: 0.45))
  line((1.6, -0.2), (2.4, -0.7), stroke: (paint: rgb("#3b6fc4"), thickness: 1.1pt), mark: (end: "stealth", fill: rgb("#3b6fc4"), scale: 0.45))
})

// 图 3.13 双节点归约跟踪（时间线）
#let fig-reduce-two-node() = canvas(length: 1cm, {
  import draw: *
  let t0 = -4.4; let t1 = 4.4
  let ys = (2.0, 1.1, 0.2, -0.7, -1.6)
  let names = ("节点 0 · 核 0", "节点 0 · 核 6", "节点 1 · 核 0", "节点 1 · 核 6", "网络")
  for (i, y) in ys.enumerate() {
    line((t0, y), (t1, y), stroke: 0.35pt + luma(175))
    content((t0 - 0.15, y), flabel(names.at(i), size: 6.4pt), anchor: "east")
  }
  // 节点内线性累加块
  rect((t0 + 0.1, 2.2), (t0 + 2.6, 1.8), fill: rgb("#c9d9ee"), stroke: 0.5pt + luma(100))
  rect((t0 + 0.1, 1.3), (t0 + 2.8, 0.9), fill: rgb("#c9d9ee"), stroke: 0.5pt + luma(100))
  rect((t0 + 0.8, -0.5), (t0 + 3.0, -0.9), fill: rgb("#d8e6d8"), stroke: 0.5pt + luma(100))
  rect((t0 + 0.8, -1.4), (t0 + 3.2, -1.8), fill: rgb("#d8e6d8"), stroke: 0.5pt + luma(100))
  // 网络合并
  rect((t0 + 3.4, -0.85), (t0 + 5.0, -1.25), fill: rgb("#f3d3c0"), stroke: 0.5pt + luma(100))
  content((t0 + 4.2, -1.05), flabel("最终累加", size: 6.4pt))
  content((-1.1, 2.55), flabel("节点 0 插槽内线性归约", size: 6.6pt, fill: luma(85)))
  content((2.5, 2.55), flabel("节点 1 等待网络数据", size: 6.6pt, fill: luma(85)))
  // 箭头
  line((-3.6, -1.05), (-2.0, 0.05), stroke: (paint: rgb("#c8562b"), thickness: 0.8pt), mark: (end: "stealth", fill: rgb("#c8562b"), scale: 0.5))
})

// 图 3.14 发送与集合调用的可能顺序
#let fig-backintime() = canvas(length: 1cm, {
  import draw: *
  let ys = (1.6, 0.6, -0.4)
  let names = ("进程 0", "进程 1", "进程 2")
  for (i, y) in ys.enumerate() {
    line((-4.4, y), (4.4, y), stroke: 0.4pt + luma(170))
    content((-4.5, y), flabel(names.at(i), size: 7pt), anchor: "east")
  }
  // 一种执行顺序
  rect((-3.8, 1.8), (-1.4, 1.4), fill: rgb("#c9d9ee"), stroke: 0.5pt + luma(100))
  content((-2.6, 1.6), flabel("广播", size: 6.6pt))
  rect((-1.0, 1.8), (0.8, 1.4), fill: rgb("#e2f0d9"), stroke: 0.5pt + luma(100))
  content((-0.1, 1.6), flabel("发送（0→1）", size: 6.4pt))
  rect((-3.4, 0.8), (-0.2, 0.4), fill: rgb("#e2f0d9"), stroke: 0.5pt + luma(100))
  content((-1.8, 0.6), flabel("接收（来自 0）", size: 6.4pt))
  rect((-0.2, 0.8), (1.2, 0.4), fill: rgb("#c9d9ee"), stroke: 0.5pt + luma(100))
  content((0.5, 0.6), flabel("广播", size: 6.6pt))
  rect((-3.8, -0.2), (-2.0, -0.6), fill: rgb("#e2f0d9"), stroke: 0.5pt + luma(100))
  content((-2.9, -0.4), flabel("发送（2→1）", size: 6.4pt))
  rect((-3.4, -1.0), (-0.2, -1.4), fill: rgb("#c9d9ee"), stroke: 0.5pt + luma(100))
  content((-1.8, -1.2), flabel("广播", size: 6.6pt))
  content((2.4, 1.6), flabel("另一种可能的顺序：接收与广播交错", size: 6.8pt, fill: luma(85)))
})

// 图 3.15 流水线桶链
#let fig-bucketpipe() = canvas(length: 1cm, {
  import draw: *
  let ys = (1.35, 0.35, -0.65, -1.65)
  for (i, y) in ys.enumerate() {
    line((-4.2, y), (4.2, y), stroke: 0.35pt + luma(175))
    content((-4.3, y), flabel("进程 " + str(i), size: 6.8pt), anchor: "east")
  }
  // 分块消息沿对角线传递
  let cols = (rgb("#c9d9ee"), rgb("#e2f0d9"), rgb("#f3d3c0"), rgb("#e8dff2"))
  for chunk in range(4) {
    for p in range(4 - chunk) {
      let x = -3.4 + (p + chunk) * 1.15
      let y = ys.at(p)
      rect((x, y + 0.18), (x + 0.95, y - 0.18), fill: cols.at(chunk), stroke: 0.45pt + luma(100), radius: 0.03)
      content((x + 0.47, y), flabel("块 " + str(chunk + 1), size: 6.2pt))
    }
  }
  content((0, 2.05), flabel("把一条长消息拆成若干块，各进程收到一块就继续向下一进程传递", size: 7.2pt))
})

// ============ 第 5 章：持久通信与同步 ============
// 图 5.1 阻塞与同步性的四种组合
#let fig-block-sync() = canvas(length: 1cm, {
  import draw: *
  let x0 = -3.2; let x1 = 0.1; let y0 = 0.9; let y1 = -1.1
  for (i, xx) in (x0, x1).enumerate() {
    for (j, yy) in (y0, y1).enumerate() {
      let blocked = i == 0
      let sync = j == 0
      rect((xx, yy), (xx + 2.9, yy - 1.55), fill: if blocked and sync { rgb("#e2f0d9") } else if blocked { rgb("#e9f1e4") } else if sync { rgb("#e4eef9") } else { rgb("#f5f5f5") }, stroke: 0.7pt + luma(110), radius: 0.04)
      content((xx + 1.45, yy - 0.5), flabel(if blocked { "阻塞" } else { "非阻塞" }, size: 9pt))
      content((xx + 1.45, yy - 0.95), flabel(if sync { "同步：等待接收方确认" } else { "异步：写入缓冲区即返回" }, size: 6.8pt, fill: luma(70)))
      // 小示意：两个方框
      circle((xx + 0.35, yy - 0.22), radius: 0.1, fill: rgb("#5b84c4"))
      circle((xx + 2.55, yy - 0.22), radius: 0.1, fill: rgb("#6aa56f"))
      line((xx + 0.48, yy - 0.22), (xx + 2.42, yy - 0.22), stroke: (paint: luma(120), thickness: 0.7pt), mark: (end: "stealth", fill: luma(120), scale: 0.4))
    }
  }
  content((-1.75, 1.35), flabel("同步", size: 8pt, fill: accent2))
  content((1.55, 1.35), flabel("异步", size: 8pt, fill: accent2))
  content((-3.55, -0.1), flabel("阻塞", size: 8pt, fill: accent2), anchor: "east")
  content((-3.55, -1.95), flabel("非阻塞", size: 8pt, fill: accent2), anchor: "east")
})

// 图 5.2 通过附加缓冲区通信
#let fig-bufferattach() = canvas(length: 1cm, {
  import draw: *
  // 发送进程
  rect((-4.2, 0.1), (-2.1, 1.5), fill: rgb("#e4eef9"), stroke: 0.7pt + rgb("#5b84c4"), radius: 0.04)
  content((-3.15, 1.25), flabel("发送进程", size: 7.2pt))
  rect((-3.85, 0.35), (-3.05, 0.85), fill: rgb("#c9d9ee"), stroke: 0.5pt + luma(100))
  content((-3.45, 0.6), flabel("发送缓冲区", size: 5.8pt))
  // 用户附加缓冲区
  rect((-3.85, -1.0), (-2.05, -0.25), fill: rgb("#fbe2d5"), stroke: 0.7pt + rgb("#c8562b"), radius: 0.03)
  content((-2.95, -0.62), flabel("用户附加的缓冲区", size: 6.8pt))
  line((-3.45, 0.33), (-3.45, -0.23), stroke: (paint: rgb("#c8562b"), thickness: 1pt), mark: (end: "stealth", fill: rgb("#c8562b"), scale: 0.45))
  // MPI 库
  rect((-1.35, 0.1), (0.55, 1.5), fill: luma(240), stroke: 0.7pt + luma(110), radius: 0.04)
  content((-0.4, 1.25), flabel("MPI 库", size: 7.2pt))
  content((-0.4, 0.62), flabel("网络缓冲区 / 网卡", size: 6.4pt, fill: luma(75)))
  line((-2.05, 0.6), (-1.42, 0.6), stroke: (paint: rgb("#5b84c4"), thickness: 1.2pt), mark: (end: "stealth", fill: rgb("#5b84c4"), scale: 0.45))
  // 接收进程
  rect((1.4, 0.1), (3.5, 1.5), fill: rgb("#e2f0d9"), stroke: 0.7pt + rgb("#6aa56f"), radius: 0.04)
  content((2.45, 1.25), flabel("接收进程", size: 7.2pt))
  rect((1.75, 0.35), (2.55, 0.85), fill: rgb("#c9e0c9"), stroke: 0.5pt + luma(100))
  content((2.15, 0.6), flabel("接收缓冲区", size: 5.8pt))
  line((0.62, 0.6), (1.32, 0.6), stroke: (paint: rgb("#6aa56f"), thickness: 1.2pt), mark: (end: "stealth", fill: rgb("#6aa56f"), scale: 0.45))
  content((0, -1.45), flabel("MPI_Bsend 先把消息复制到用户附加缓冲区，发送调用即可返回", size: 7pt))
})
