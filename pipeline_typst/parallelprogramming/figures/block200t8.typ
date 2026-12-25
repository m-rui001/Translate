// =====================================================================
// 图 2(block200t8)  OpenMP 8 线程版 block200 的 TAU 线程时间线
// 原图：pipeline_typst/parallelprogramming/figures/img/block200t8.png（2396×421 px）
// 主线程与 7 个 worker 线程的 CPU Time（橄榄色）/ Spin and Overhead（橙红）分布，
// 右侧为勾选式图例面板。
// =====================================================================
#import "../figkit.typ": *

#let W = 16
#let u = W / 1000
#let H = 175 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.71pt, lang: "en")

#let olive = rgb("#6b5a00")
#let orange = rgb("#ff4a10")
#let lpanel = rgb("#f2f2f2")

#let chk(x, y, on: true, col: rgb("#1c73d8")) = {
  rc(P(x, y), P(x + 11, y + 11), fill: if on { col } else { white }, stroke: 0.47pt + luma(100))
  if on {
    poly((P(x + 2.5, y + 5.5), P(x + 5, y + 8.5), P(x + 8.5, y + 3)), thick: 0.82pt, fill: white)
  }
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 175), fill: white, stroke: none)

  let rows = ("OMP 主线程 #0 (TI...", "OMP 工作线程 #1 (TI...", "OMP 工作线程 #2 (TI...", "OMP 工作线程 #3 (TI...", "OMP 工作线程 #4 (TI...", "OMP 工作线程 #5 (TI...", "OMP 工作线程 #6 (TI...", "OMP 工作线程 #7 (TI...")
  let rh = 21.6
  for (i, lab) in rows.enumerate() {
    let y = 1 + i * rh
    rc(P(0, y), P(190, y + rh - 1), fill: white, stroke: 0.47pt + luma(160))
    tx(P(6, y + rh / 2 - 0.5), lab, size: 4.36pt, anchor: "west")
    // 时间线底：橄榄色
    rc(P(191, y), P(832, y + rh - 1), fill: olive, stroke: 0.47pt + luma(160))
    // 前段（约 191..340）与后段（约 720..832）的橙红块，中部随机稀疏尖峰
    rc(P(191, y + 0.5), P(232, y + rh - 1.5), fill: orange, stroke: none)
    if i == 0 { rc(P(232, y + 0.5), P(252, y + rh - 1.5), fill: orange, stroke: none) }
    let mid0 = 330 + calc.rem(i * 7, 20)
    rc(P(mid0, y + 0.5), P(355 + calc.rem(i * 11, 30), y + rh - 1.5), fill: orange, stroke: none)
    rc(P(712, y + 0.5), P(832, y + rh - 1.5), fill: orange, stroke: none)
    // 中部零星橙红尖峰
    for k in range(3) {
      let sx = 360 + calc.rem(i * 53 + k * 137, 340)
      let ww = 2 + calc.rem(i + k, 5)
      rc(P(sx, y + 0.5), P(sx + ww, y + rh - 1.5), fill: orange, stroke: none)
    }
    // 绿色细线（Running / Waits 边界）
    ln(P(195, y + 2), P(828, y + 2), thick: 0.41pt, fill: rgb("#2eaa2e"))
  }
  // 时间标线
  ln(P(357, 1), P(357, 174), thick: 0.82pt, fill: ink)

  // 右侧图例面板
  rc(P(834, 0), P(1000, 174), fill: lpanel, stroke: 0.47pt + luma(160))
  let item(y, checked, label, col: none, kind: "box") = {
    chk(842, y, on: checked)
    if col != none {
      if kind == "line" {
        ln(P(862, y + 10), P(878, y + 6), thick: 0.94pt, fill: col)
      } else {
        rc(P(862, y + 2), P(878, y + 10), fill: col, stroke: 0.29pt + luma(80))
      }
    }
    tx(P(886, y + 6), label, size: 4.71pt, anchor: "west")
  }
  item(4, true, "区域实例")
  item(19, false, "OpenMP 屏障到")
  tx(P(886, 32), "屏障段", size: 4.71pt, anchor: "west")
  chk(842, 37, on: true)
  rc(P(862, 36), P(994, 50), fill: white, stroke: 0.47pt + luma(100))
  tx(P(866, 43), "线程", size: 4.71pt, anchor: "west")
  ln(P(988, 41), P(992, 45), thick: 0.53pt)
  ln(P(996, 41), P(992, 45), thick: 0.53pt)
  item(54, true, "运行", col: rgb("#2eaa2e"))
  item(69, true, "等待", col: rgb("#cdeacd"))
  item(84, true, "CPU 时间", col: olive)
  item(99, true, "自旋与开销 ...", col: orange)
  item(114, false, "CPU 采样", col: rgb("#2e6a2e"))
  item(129, false, "状态转换", col: rgb("#e8c400"), kind: "line")
})
