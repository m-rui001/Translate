// CeTZ 重绘：简洁、带中文注释的示意图
#import "@preview/cetz:0.5.3": canvas, draw

// 图 1.1：通信拓扑为一条路径（对应原文 PIntroTopo）
#let cetz-path() = align(center, canvas({
  import draw: *
  // 六个节点水平等距排列
  let pts = range(6).map(i => (i * 0.9, 0))
  // 相邻节点之间连边
  for i in range(pts.len() - 1) {
    line(pts.at(i), pts.at(i + 1), stroke: 1pt)
  }
  // 节点画成空心圆
  for p in pts {
    circle(p, radius: 0.14, fill: white, stroke: 1pt)
  }
}))

// 辅助：画一个端口栈（每个端口一格）
#let port-box(x, y, label, ports) = {
  import draw: *
  let w = 1.25
  let h = 0.55
  for (i, p) in ports.enumerate() {
    let top = y - i * h
    // 端口单元格
    rect((x, top), (x + w, top - h), stroke: 0.8pt, fill: white)
    content((x + w / 2, top - h / 2), text(size: 10pt, $#label, #p$))
  }
}

// 图 3.1：端口编号网络 N（对应原文 PPnnA）
#let cetz-pnn() = align(center, canvas({
  import draw: *
  // 左侧与中间的端口栈，以及右侧的 d 节点
  port-box(0, 2.8, "b", (1, 2))
  port-box(0, 1.1, "c", (1, 2))
  port-box(2.2, 1.9, "a", (1, 2, 3))
  port-box(4.4, 1.3, "d", (1,))
  let arrow = (start: "stealth", end: "stealth")
  // (b,1) 与 (a,1) 相连
  line((1.25, 2.525), (2.2, 1.625), mark: arrow, stroke: 0.8pt)
  // (c,1) 与 (a,2) 相连
  line((1.25, 0.825), (2.2, 1.075), mark: arrow, stroke: 0.8pt)
  // (b,2) 与 (c,2) 相连（绕到左侧）
  line((0, 1.975), (-0.35, 1.975), (-0.35, 0.275), (0, 0.275), mark: arrow, stroke: 0.8pt)
  // (a,3) 与 (d,1) 相连
  line((3.45, 0.525), (4.4, 1.025), mark: arrow, stroke: 0.8pt)
}))
