// =====================================================================
// 图 22.11 —— 机组启停与稳态发电运行区间示意图（MW）
// 原图：fig_22_22_11.png（757×264 px）
// 结构：黑色坐标轴；橙色运行框（Ramp-up limit / Ramp-down limit）；
//       梯形斜坡线（Start-up profile / Shut-down profile）；
//       顶部双向箭头表示曲线可平移（Profile can be shifted）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let W0 = 757
#let H0 = 264
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

#let c-orange = rgb("#C55A11")
#let c-fill = rgb("#FBE5D6")

// 三角形箭头辅助（CeTZ 的 mark 也可，但手画更可控）
#let arw(a, b, col, w: 1.6pt, head: 7) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: col, thickness: w))
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let px = -uy
  let py = ux
  draw.line(
    P(b.at(0), b.at(1)),
    P(b.at(0) - ux * head + px * head * 0.5, b.at(1) - uy * head + py * head * 0.5),
    P(b.at(0) - ux * head - px * head * 0.5, b.at(1) - uy * head - py * head * 0.5),
    close: true, fill: col, stroke: none,
  )
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 坐标轴（带箭头）
  draw.line(P(63, 252), P(63, 38), stroke: (paint: black, thickness: 0.9pt))
  draw.line(P(57, 47), P(63, 36), P(69, 47), stroke: (paint: black, thickness: 0.9pt), close: true, fill: black)
  draw.line(P(63, 252), P(744, 252), stroke: (paint: black, thickness: 0.9pt))
  draw.line(P(735, 246), P(746, 252), P(735, 258), stroke: (paint: black, thickness: 0.9pt), close: true, fill: black)
  txt(20, 57, "兆瓦", size: 8pt)

  // 顶部说明与可平移双向箭头
  txt(330, 21, "出力曲线可平移", size: 8pt)
  arw((258, 44), (326, 44), c-orange, head: 6)
  arw((397, 44), (329, 44), c-orange, head: 6)

  // Minimum up-time 标注
  txt(330, 87, "最小开机时间", size: 8pt)

  // 稳态发电矩形框
  draw.rect(P(71, 103), P(599, 203), fill: c-fill, stroke: (paint: c-orange, thickness: 2pt))

  // 启动/停机斜坡线（梯形）
  draw.line(P(103, 252), P(240, 103), stroke: (paint: rgb("#595959"), thickness: 1.4pt))
  draw.line(P(435, 103), P(525, 252), stroke: (paint: rgb("#595959"), thickness: 1.4pt))

  // 框内文字
  txt(135, 121, "爬坡", size: 8pt)
  txt(135, 145, "限值", size: 8pt)
  txt(492, 112, "爬坡", size: 8pt)
  txt(492, 139, "降", size: 8pt)
  txt(492, 166, "限值", size: 8pt)

  // 框外文字
  txt(660, 134, "稳定", size: 8pt)
  txt(660, 160, "generation", size: 8pt)
  txt(208, 228, "启动曲线", size: 8pt)
  txt(632, 228, "停机曲线", size: 8pt)
})
