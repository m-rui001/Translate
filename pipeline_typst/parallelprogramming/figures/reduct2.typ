// =====================================================================
// 图 42.12  使用连续线程的递归归约
// 原图：pipeline_typst/parallelprogramming/figures/reduct2.png（857×771 px）
// 数据格（蓝）与线程格（绿）：每轮由连续线程读入一对数据并归约回写，
// 粗箭头 = 线程回写数据，细箭头 = 线程读取/下一轮数据归约。
// =====================================================================
#import "../figkit.typ": *

#let W = 11
#let u = W / 857
#let H = 771 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#let lblue = rgb("#cfe2f3")
#let lgreen = rgb("#d9ead3")
#let edge = rgb("#9aa6b2")

#let row8(y) = {
  for i in range(8) {
    let x = 130 + i * 77
    rc(P(x, y), P(x + 77, y + 65), fill: lblue, stroke: 1pt + edge)
    tx(P(x + 38, y + 32), str(i), size: 10pt)
  }
}
// 线程组：n 个连续格
#let threads(x, y, n) = {
  for i in range(n) {
    rc(P(x + i * 77, y), P(x + (i + 1) * 77, y + 60), fill: lgreen, stroke: 1pt + edge)
    tx(P(x + i * 77 + 38, y + 30), str(i), size: 10pt)
  }
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(857, 771), fill: white, stroke: none)

  row8(10)
  threads(230, 110, 4)
  row8(250)
  threads(230, 360, 2)
  row8(490)
  threads(230, 600, 1)
  // 最终单元素 0
  rc(P(130, 665), P(207, 730), fill: lblue, stroke: 1pt + edge)
  tx(P(168, 697), "0", size: 10pt)

  // stride 标注
  tx(P(90, 122), "stride = 1", size: 10pt, anchor: "east")
  tx(P(90, 362), "stride = 2", size: 10pt, anchor: "east")
  tx(P(90, 602), "stride = 4", size: 10pt, anchor: "east")

  // ---- stride=1：线程读入 (0,1),(2,3),(4,5),(6,7)，回写到 0,2,4,6 ----
  for t in (0, 2, 4, 6) {
    let xd = 130 + t * 77 + 38
    let xth = 230 + (t / 2) * 77 + 38
    // 线程 -> 数据（粗箭头，斜向左上）
    ln(P(xth, 110), P(xd, 78), thick: 3.4pt, arrow: true, scale: 0.9)
    // 数据对 -> 线程（细线）
    ln(P(xd, 75), P(xth, 108), thick: 1pt)
    ln(P(xd + 77, 75), P(xth, 108), thick: 1pt)
    // 线程 -> 下一行数据（细箭头）
    ln(P(xth, 170), P(xd, 248), thick: 1pt, arrow: true, scale: 0.55)
  }
  // stride=1 时数据 0..7 到下一行也有竖直/斜线归约（未参与线程的 1,3,5,7 直接丢弃）
  ln(P(130 + 38, 75), P(130 + 38, 248), thick: 1pt, arrow: true, scale: 0.55)
  ln(P(130 + 77 + 38, 75), P(130 + 38, 248), thick: 1pt, arrow: true, scale: 0.55)
  ln(P(130 + 4 * 77 + 38, 75), P(130 + 38, 248), thick: 1pt, arrow: true, scale: 0.55)
  ln(P(130 + 7 * 77 + 38, 75), P(130 + 38, 248), thick: 1pt, arrow: true, scale: 0.55)

  // ---- stride=2：线程读入 (0,2),(4,6)，回写到 0,4 ----
  for k in (0, 1) {
    let t = k * 4
    let xd = 130 + t * 77 + 38
    let xth = 230 + k * 77 + 38
    ln(P(xth, 360), P(xd, 318), thick: 3.4pt, arrow: true, scale: 0.9)
    ln(P(xd, 315), P(xth, 358), thick: 1pt)
    ln(P(xd + 154, 315), P(xth, 358), thick: 1pt)
    ln(P(xth, 420), P(xd, 488), thick: 1pt, arrow: true, scale: 0.55)
  }
  ln(P(130 + 38, 315), P(130 + 38, 488), thick: 1pt, arrow: true, scale: 0.55)
  ln(P(130 + 4 * 77 + 38, 315), P(130 + 38, 488), thick: 1pt, arrow: true, scale: 0.55)
  ln(P(130 + 6 * 77 + 38, 315), P(130 + 4 * 77 + 38, 488), thick: 1pt, arrow: true, scale: 0.55)

  // ---- stride=4：单线程读入 (0,4)，回写到 0 ----
  ln(P(268, 600), P(168, 558), thick: 3.4pt, arrow: true, scale: 0.9)
  ln(P(168, 555), P(268, 598), thick: 1pt)
  ln(P(130 + 4 * 77 + 38, 555), P(268, 598), thick: 1pt)
  ln(P(268, 660), P(168, 663), thick: 1pt, arrow: true, scale: 0.55)
  ln(P(168, 555), P(168, 661), thick: 1pt, arrow: true, scale: 0.55)

  // 图例
  rc(P(760, 10), P(820, 62), fill: lblue, stroke: 1pt + edge)
  tx(P(790, 78), "data", size: 9pt)
  rc(P(760, 110), P(820, 165), fill: lgreen, stroke: 1pt + edge)
  tx(P(790, 182), "thread", size: 9pt)
})
