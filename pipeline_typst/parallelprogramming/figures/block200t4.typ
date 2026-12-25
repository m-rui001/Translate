// =====================================================================
// 图 1(block200t4)  OpenMP 4 线程版 block200 的 TAU 线程时间线
// 原图：pipeline_typst/parallelprogramming/figures/img/block200t4.png（2415×548 px）
// 主线程与 3 个 worker 线程的 CPU Time（橄榄色）/ Spin and Overhead（橙红）分布，
// 右侧为勾选式图例面板。
// =====================================================================
#import "../figkit.typ": *

#let W = 16
#let u = W / 1000
#let H = 227 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.71pt, lang: "en")

#let olive = rgb("#6b5a00")
#let orange = rgb("#ff4a10")
#let lpanel = rgb("#f2f2f2")

// 勾选框
#let chk(x, y, on: true, col: rgb("#1c73d8")) = {
  rc(P(x, y), P(x + 11, y + 11), fill: if on { col } else { white }, stroke: 0.47pt + luma(100))
  if on {
    poly((P(x + 2.5, y + 5.5), P(x + 4.5, y + 8), P(x + 8.5, y + 3)), thick: 0.82pt, fill: white)
  }
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 227), fill: white, stroke: none)

  // 左侧 Thread 竖排标题
  draw.content(P(9, 100), text(size: 5.89pt, rotate(90deg, "线程")), anchor: "center")
  // 行标签与时间线区域
  let rows = ("OMP 主线程 #0 (TI...", "OMP 工作线程 #1 (TI...", "OMP 工作线程 #2 (TI...", "OMP 工作线程 #3 (TI...")
  let y0 = 2
  let rh = 58
  for (i, lab) in rows.enumerate() {
    let y = y0 + i * rh
    rc(P(18, y), P(196, y + rh - 4), fill: white, stroke: 0.47pt + luma(160))
    tx(P(24, y + rh / 2 - 2), lab, size: 5.06pt, anchor: "west")
    // 时间线底
    rc(P(197, y), P(832, y + rh - 4), fill: olive, stroke: 0.47pt + luma(160))
    if i < 3 {
      // 橄榄底上的橙红尖峰（线程 0 中部少量；线程 1、2 靠右少量）
      let spikes = if i == 0 { (2, 360) } else if i == 1 { (2, 500, 545, 575, 585) } else { (2, 175, 195, 815) }
      for sx in spikes {
        ln(P(sx, y + 1), P(sx, y + rh - 6), thick: 0.71pt, fill: orange)
      }
      // 起始处一小段橙红
      rc(P(197, y + 1), P(206, y + rh - 5), fill: orange, stroke: none)
    } else {
      // 第 3 行：橙红底 + 橄榄色尖峰
      rc(P(197, y + 1), P(832, y + rh - 5), fill: orange, stroke: none)
      let x = 200
      let k = 0
      while x < 830 {
        let h = 16 + calc.rem(k * 7, 28)
        ln(P(x, y + 1), P(x, y + 1 + h), thick: 0.94pt, fill: olive)
        x += 7
        k += 1
      }
    }
  }
  // 竖直黑色时间标线
  ln(P(357, 2), P(357, 226), thick: 0.82pt, fill: ink)

  // 右侧图例面板
  rc(P(834, 0), P(1000, 226), fill: lpanel, stroke: 0.47pt + luma(160))
  let item(y, checked, label, col: none, kind: "box") = {
    chk(842, y, on: checked)
    if col != none {
      if kind == "line" {
        ln(P(862, y + 10), P(878, y + 6), thick: 0.94pt, fill: col)
      } else {
        rc(P(862, y + 2), P(878, y + 11), fill: col, stroke: 0.29pt + luma(80))
      }
    }
    tx(P(886, y + 6), label, size: 4.83pt, anchor: "west")
  }
  item(6, true, "区域实例")
  item(22, false, "OpenMP 屏障到")
  tx(P(886, 36), "屏障段", size: 4.83pt, anchor: "west")
  // 线程下拉框
  chk(842, 42, on: true)
  rc(P(862, 41), P(994, 56), fill: white, stroke: 0.47pt + luma(100))
  tx(P(866, 48), "线程", size: 4.95pt, anchor: "west")
  ln(P(988, 46), P(992, 50), thick: 0.53pt)
  ln(P(996, 46), P(992, 50), thick: 0.53pt)
  item(62, true, "运行", col: rgb("#2eaa2e"))
  item(78, true, "等待", col: rgb("#cdeacd"))
  item(94, true, "CPU 时间", col: olive)
  item(110, true, "自旋与开销 ...", col: orange)
  item(126, false, "CPU 采样", col: rgb("#2e6a2e"))
  item(142, false, "状态转换", col: rgb("#e8c400"), kind: "line")
  chk(842, 160, on: true)
  tx(P(860, 166), "CPU 利用率", size: 4.95pt, weight: "bold", anchor: "west")
  item(178, true, "CPU 时间", col: olive)
  item(194, true, "自旋与开销 ...", col: orange)
})
