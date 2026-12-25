// =====================================================================
// 图 45.1  多核集群上 MPI/OpenMP 使用的三种模式
// 原图：pipeline_typst/parallelprogramming/figures/mpi-omp-hybrid.png（1179×772 px）
// 三行分别对应：
//   1) Pure MPI: process per core（每核一个 MPI 进程）
//   2) Hybrid: process per node, thread per core（每节点一个进程、每核一个线程）
//   3) Hybrid: process per socket, thread per core（每 socket 一个进程、每核一个线程）
// 每行左右两列代表集群中的两个节点。
// =====================================================================
#import "../figkit.typ": *

#let W = 14
#let u = W / 1179
#let H = 772 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "en")

#let c-node = rgb("#b4c6f0")
#let c-proc = rgb("#c8e6a0")
#let c-thread = rgb("#ffd8a8")
#let c-core = rgb("#eeeeee")
#let c-socket = rgb("#f5cfa0")
#let bg-node = rgb("#fbf3e4")

// 节点标题（圆角蓝框）
#let node-title(x, y) = {
  rc(P(x, y), P(x + 124, y + 34), fill: c-node, stroke: 1.4pt + ink, radius: 6pt)
  tx(P(x + 62, y + 17), "节点", size: 9pt, weight: "bold")
}

// 一列：绘制某一行的节点示意
// mode: 1=纯MPI；2=每节点一进程；3=每socket一进程
#let node-box(dx, y0, mode) = {
  let x0 = 14 + dx
  let x1 = 552 + dx
  if mode == 3 {
    // 每 socket 一个进程：左半浅黄、右半白色，右上方 socket 标签
    rc(P(x0, y0), P(290 + dx, y0 + 165), fill: rgb("#ffffff"), stroke: 1.8pt + ink)
    rc(P(x0, y0), P(x1, y0 + 28), fill: rgb("#fdf0dc"), stroke: none)
    rc(P(x0 + 410, y0), P(x1, y0 + 28), fill: c-socket, stroke: 1.2pt + ink)
    tx(P(x0 + 481, y0 + 14), "插槽", size: 8pt)
    rc(P(x0, y0), P(x1, y0 + 165), fill: none, stroke: 1.8pt + ink)
    ln(P(290 + dx, y0), P(290 + dx, y0 + 165), thick: 1.8pt)
    // 两个 process 框
    for px in (x0 + 24, 290 + dx + 15) {
      rc(P(px, y0 + 10), P(px + 132, y0 + 44), fill: c-proc, stroke: 1.4pt + ink)
      tx(P(px + 66, y0 + 27), "进程", size: 8pt)
    }
  } else {
    rc(P(x0, y0), P(x1, y0 + 113), fill: bg-node, stroke: 1.8pt + ink)
    if mode == 1 {
      // 4 个进程（每核一个）
      for i in range(4) {
        let px = x0 + 24 + i * 123
        rc(P(px, y0 + 14), P(px + 120, y0 + 48), fill: c-proc, stroke: 1.4pt + ink)
        tx(P(px + 60, y0 + 31), "进程", size: 8pt)
      }
    } else {
      // 单进程 + 4 线程
      rc(P(x0 + 24, y0 + 14), P(x0 + 156, y0 + 48), fill: c-proc, stroke: 1.4pt + ink)
      tx(P(x0 + 90, y0 + 31), "进程", size: 8pt)
    }
  }
  let ty = if mode == 3 { y0 + 70 } else { y0 + 62 }
  if mode == 1 {
    // 仅进程，无 thread 行
    for i in range(4) {
      let px = x0 + 24 + i * 123
      rc(P(px, y0 + 62), P(px + 120, y0 + 100), fill: c-core, stroke: 1.1pt + ink)
      tx(P(px + 60, y0 + 81), "core", size: 8pt, fill: rgb("#555555"))
    }
  } else {
    for i in range(4) {
      let px = x0 + 24 + i * 123
      rc(P(px, ty), P(px + 120, ty + 34), fill: c-thread, stroke: 1.1pt + ink)
      tx(P(px + 60, ty + 17), "线程", size: 8pt)
      let cy = if mode == 3 { y0 + 118 } else { ty + 42 }
      rc(P(px, cy), P(px + 120, cy + 34), fill: c-core, stroke: 1.1pt + ink)
      tx(P(px + 60, cy + 17), "core", size: 8pt, fill: rgb("#555555"))
    }
  }
}

// 一行：左右两个节点 + 中间说明文字
#let row(y0, mode, caption-lines) = {
  node-title(32, y0)
  node-title(32 + 603, y0)
  node-box(0, y0 + 55, mode)
  node-box(603, y0 + 55, mode)
  // 两行居中的说明文字
  let cy = y0 - 12
  for (i, s) in caption-lines.enumerate() {
    tx(P(400, cy + i * 22), s, size: 9pt)
  }
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1179, 772), fill: white, stroke: none)

  row(16, 1, ("纯 MPI：", "每核一进程"))
  row(256, 2, ("混合：", "每节点一进程，", "每核一线程"))
  row(540, 3, ("混合：", "每插槽一进程，", "每核一线程"))
})
