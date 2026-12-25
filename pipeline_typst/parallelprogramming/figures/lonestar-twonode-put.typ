// =====================================================================
// 图 15.3  Lonestar 两节点 Put 基准测试的 TAU 时间线
// 原图：pipeline_typst/parallelprogramming/figures/img/lonestar-twonode-put.png（2130×1023 px）
// 左侧为事件调色板（Topo/Name），中间为 SLOG-2 进程树（0..23），
// 右侧 24 条时间线：红（MPI_Init 段）、蓝、深紫（MPI_Win_fence 等待）、绿（计算段）、
// 黄色 MPI_Put 事件及白色消息连线。
// =====================================================================
#import "../figkit.typ": *

#let W = 16
#let u = W / 1000
#let H = 480 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.71pt, lang: "en")

#let red = rgb("#e04a4a")
#let blue = rgb("#6a8fd8")
#let dpurple = rgb("#3a1f6a")
#let green = rgb("#5a9a2a")
#let yellow = rgb("#ffe000")
#let maroon = rgb("#3a1020")

// 左侧调色板条目
#let entry(y, col, label) = {
  rc(P(4, y), P(30, y + 16), fill: col, stroke: 0.41pt + luma(90))
  tx(P(36, y + 8), label, size: 4.47pt, anchor: "west")
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 480), fill: white, stroke: none)

  // 左侧调色板面板
  rc(P(0, 0), P(142, 480), fill: rgb("#f4f4f4"), stroke: 0.59pt + luma(130))
  rc(P(2, 2), P(140, 18), fill: maroon, stroke: none)
  tx(P(8, 10), "Topo", size: 4.47pt, fill: white, anchor: "west")
  tx(P(56, 10), "Name", size: 4.47pt, fill: white, anchor: "west")
  let items = (
    (rgb("#e6e6e6"), "Preview_State"),
    (yellow, "MPI_Comm_rank("),
    (rgb("#e0e060"), "MPI_Comm_set_e"),
    (rgb("#8a4ac0"), "MPI_Comm_size("),
    (rgb("#a05030"), "MPI_Finalize()"),
    (rgb("#4a8fd8"), "MPI_Init()"),
    (rgb("#f0c020"), "MPI_Put()"),
    (rgb("#e04a4a"), "MPI_Win_create("),
    (dpurple, "MPI_Win_fence()"),
    (green, "MPI_Win_free()"),
    (rgb("#6a9fd0"), "int main(int, char"),
    (rgb("#1a1a2a"), "Preview_Event"),
    (rgb("#3a1a1a"), "PAPI_FP_OPS"),
    (rgb("#1a3a2a"), "PAPI_L2_DCM"),
    (rgb("#3a2a1a"), "TauTraceClockOf"),
  )
  for (i, (c, s)) in items.enumerate() {
    entry(22 + i * 29.5, c, s)
  }

  // 中间 SLOG-2 树面板
  rc(P(142, 0), P(252, 480), fill: rgb("#fafafa"), stroke: 0.59pt + luma(130))
  rc(P(144, 2), P(250, 18), fill: rgb("#e8e8e8"), stroke: 0.35pt + luma(140))
  tx(P(148, 10), "CumulativeExc...", size: 4pt, anchor: "west")
  tx(P(180, 27), "SLOG-2", size: 4.71pt, anchor: "west")
  for r in range(24) {
    let y = 36 + r * 18.2
    // 折叠加号小框
    rc(P(148, y), P(158, y + 13), fill: white, stroke: 0.29pt + luma(130))
    ln(P(151, y + 6.5), P(155, y + 6.5), thick: 0.35pt)
    tx(P(170, y + 6.5), str(r), size: 4.47pt)
    if r < 23 {
      ln(P(160, y + 7), P(166, y + 7), thick: 0.29pt, fill: luma(150))
    }
  }

  // 右侧时间线区域
  rc(P(252, 0), P(1000, 480), fill: white, stroke: 0.59pt + luma(130))
  // 时间刻度
  let ticks = ((262, "8"), (312, "0.001"), (400, "0.005766457"), (520, "0.005374623"), (640, "0.0056726003"), (760, "0.173043"), (880, "0.000000819"))
  for (x, s) in ticks {
    ln(P(x, 12), P(x, 34), thick: 0.35pt, fill: luma(120))
    tx(P(x + 4, 14), s, size: 4.24pt, anchor: "west")
  }
  tx(P(988, 12), "TimeLines", size: 5.3pt, fill: rgb("#1c3fc4"), anchor: "east")
  // 黑色带
  rc(P(254, 38), P(998, 54), fill: rgb("#080808"), stroke: none)

  // 24 条轨道
  let n = 24
  let y0 = 56
  let rh = (472 - y0) / n
  for r in range(n) {
    let y = y0 + r * rh
    // 红段
    rc(P(262, y), P(302, y + rh - 1), fill: red, stroke: none)
    // 蓝段
    rc(P(302, y), P(332, y + rh - 1), fill: blue, stroke: none)
    // 深紫段
    rc(P(332, y), P(850 + calc.rem(r * 5, 12), y + rh - 1), fill: dpurple, stroke: none)
    // 绿段
    rc(P(852 + calc.rem(r * 5, 12), y), P(994, y + rh - 1), fill: green, stroke: none)
    // 黄色 Put 小方块（位于中间偏左，行位置递增）
    let yx = 500 + r * 12
    if r < 12 {
      rc(P(yx, y + 1), P(yx + 10, y + rh - 2), fill: yellow, stroke: 0.29pt + luma(90))
      // 白色消息连线：从本行黄块指向下方某行（跨节点）
      let tr = calc.rem(r * 7 + 11, n)
      let ty = y0 + tr * rh
      let txp = 790 + calc.rem(r * 9, 30)
      draw.line(P(yx + 10, y + rh / 2), P(txp, ty + rh / 2), stroke: (paint: white, thickness: 0.35pt))
      draw.line(P(yx + 10, y + rh / 2), P(txp, ty + rh / 2), stroke: (paint: luma(100), thickness: 0.21pt))
    }
    if r == 0 {
      rc(P(500, y + 1), P(522, y + rh - 2), fill: yellow, stroke: 0.29pt + luma(90))
    }
    // 轨道分隔线
    ln(P(262, y + rh - 0.5), P(994, y + rh - 0.5), thick: 0.24pt, fill: luma(200))
  }
  // 第 23 行（最底）特殊：红更宽、蓝更长
  rc(P(262, y0 + 23 * rh), P(352, 472), fill: red, stroke: none)
  rc(P(352, y0 + 23 * rh), P(850, 472), fill: blue, stroke: none)
  rc(P(852, y0 + 23 * rh), P(994, 472), fill: green, stroke: none)
})
