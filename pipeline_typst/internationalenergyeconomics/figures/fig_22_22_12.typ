// =====================================================================
// 图 22.12 —— 日前市场与连续市场的时间轴（H / HH / QH 合约）
// 原图：fig_22_22_12.png（874×393 px）
// 说明：时间轴上有 12:00（日前市场 H）与 15:00（15 分钟集合竞价 QH）
//       两个时点；下方三个虚线圆角框给出三类连续市场的开放区间。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 874
#let H0 = 393
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#let txt(x, y, s, size: 9pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

// 圆角虚线框
#let dash-box(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: none, radius: 0.12,
    stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 时间轴与箭头
  draw.line(P(28, 104), P(850, 104), stroke: (paint: black, thickness: 2pt))
  draw.line(P(842, 95), P(864, 104), P(842, 113), close: true, fill: black, stroke: none)

  // 12:00 时点
  draw.circle(P(63, 104), radius: 11 * u * 1cm, fill: black, stroke: none)
  txt(63, 16, "12:00", size: 10pt)
  txt(28, 40, "日前", size: 10pt, anchor: "west")
  txt(28, 59, "市场（H）", size: 10pt, anchor: "west")

  // 15:00 时点
  draw.circle(P(205, 104), radius: 11 * u * 1cm, fill: black, stroke: none)
  txt(205, 13, "15:00", size: 10pt)
  txt(205, 42, "15分钟召援", size: 10pt)
  txt(205, 61, "拍卖（QH）", size: 10pt)

  // 三个连续市场区间框
  dash-box(213, 155, 852, 225)
  txt(533, 176, "15:00至交割前5分钟", size: 10pt)
  txt(533, 204, "小时（H）合约连续市场", size: 10pt)

  dash-box(254, 241, 852, 305)
  txt(553, 261, "15:30至交割前5分钟", size: 10pt)
  txt(553, 290, "半小时（HH）合约连续市场", size: 10pt)

  dash-box(316, 322, 852, 384)
  txt(584, 343, "16:00至交割前5分钟", size: 10pt)
  txt(584, 371, "一刻钟（QH）合约连续市场", size: 10pt)
})
