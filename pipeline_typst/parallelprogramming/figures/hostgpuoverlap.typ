// =====================================================================
// 图 42.1  主机与设备活动（异步启动 kernel 的时间线）
// 原图：pipeline_typst/parallelprogramming/figures/hostgpuoverlap.png（502×455 px）
// 上半：主机执行并启动 kernel 后立即继续主机执行，GPU 并行执行 kernel；
// 下半：主机等待 GPU 结果后继续执行。
// =====================================================================
#import "../figkit.typ": *

#let W = 8
#let u = W / 502
#let H = 455 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

// 圆角活动框
#let event(x0, y0, x1, y1, fill, lines) = {
  rc(P(x0, y0), P(x1, y1), fill: fill, stroke: 1.2pt + rgb("#666666"), radius: 10pt)
  let cy = (y0 + y1) / 2
  let n = lines.len()
  for (i, s) in lines.enumerate() {
    tx(P((x0 + x1) / 2, cy + (i - (n - 1) / 2) * 17), s, size: 8pt)
  }
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(502, 455), fill: white, stroke: none)

  event(8, 8, 197, 92, rgb("#eeeeee"), ("主机执行；", "启动内核"))
  event(8, 168, 197, 252, rgb("#eeeeee"), ("主机执行",))
  event(307, 168, 496, 252, rgb("#d9ead3"), ("GPU 执行",))
  event(8, 336, 197, 443, rgb("#eeeeee"), ("等待 GPU", "结果后继续", "主机执行"))

  // 启动 kernel 后：向下到主机执行，同时向右折线到 GPU 执行
  ln(P(60, 94), P(60, 166), thick: 1.4pt, arrow: true, scale: 0.7)
  poly((P(110, 94), P(110, 125), P(402, 125), P(402, 166)), thick: 1.4pt, arrow: true)

  // GPU 执行完毕后返回主机（折线左下）
  ln(P(60, 254), P(60, 334), thick: 1.4pt, arrow: true, scale: 0.7)
  poly((P(402, 254), P(402, 290), P(145, 290), P(145, 334)), thick: 1.4pt, arrow: true)
})
