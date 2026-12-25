// =====================================================================
// 图 8.3 —— Prechelt 实验中实验对象的编程语言（Java / Perl / PHP）
// 原图：figures/8.3.png（723×755 px）
// 箱线图：纵轴 经验年限（0–20+）；箱体 Q1–Q3，粗线中位数，虚线须，
// 十字为离群点（Java 15 年，PHP 16 年）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 9.5
#let u = W / 723
#set page(width: W*1cm, height: 755 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let C-JAVA = rgb("#E394A4")
#let C-PERL = rgb("#85B875")
#let C-PHP = rgb("#7CAFDD")
// 经验年限 → 像素 y
#let Y(v) = 658 - v * 31.3

#let box(xc, q1, med, q3, wlo, whi, out, col) = {
  let hw = 55
  // 须（虚线）与端帽
  draw.line(P(xc, Y(q3)), P(xc, Y(whi)), stroke: (paint: K, thickness: 1.6pt, dash: "dashed"))
  draw.line(P(xc, Y(wlo)), P(xc, Y(q1)), stroke: (paint: K, thickness: 1.6pt, dash: "dashed"))
  draw.line(P(xc - 28, Y(whi)), P(xc + 28, Y(whi)), stroke: 1.8pt + K)
  draw.line(P(xc - 28, Y(wlo)), P(xc + 28, Y(wlo)), stroke: 1.8pt + K)
  // 箱体
  draw.rect(P(xc - hw, Y(q3)), P(xc + hw, Y(q1)), fill: col, stroke: 2pt + K)
  // 中位数粗线
  draw.line(P(xc - hw, Y(med)), P(xc + hw, Y(med)), stroke: 4.2pt + K)
  // 离群点
  for v in out {
    draw.line(P(xc - 8, Y(v)), P(xc + 8, Y(v)), stroke: 1.8pt + K)
    draw.line(P(xc, Y(v) - 8), P(xc, Y(v) + 8), stroke: 1.8pt + K)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(723, 755), fill: white, stroke: none)
  // 坐标框
  draw.line(P(101, 30), P(101, 658), stroke: 1.6pt + K)
  draw.line(P(101, 658), P(698, 658), stroke: 1.6pt + K)
  for (x, t) in ((217, "Java"), (404, "Perl"), (591, "PHP")) {
    draw.line(P(x, 658), P(x, 665), stroke: 1.4pt + K)
    draw.content(P(x, 692), [#t], anchor: "center")
  }
  for (y, t) in ((39.5, "20"), (196, "15"), (352.5, "10"), (509, "5")) {
    draw.line(P(93, y), P(101, y), stroke: 1.4pt + K)
    draw.content(P(86, y), [#t], anchor: "east")
  }
  draw.content(P(398, 733), [语言], anchor: "center")
  draw.content(P(42, 340), text(rotate(-90deg, reflow: true)[经验年限]), anchor: "center")
  // 三组箱线
  box(217, 4, 6, 8, 1.5, 12, (15,), C-JAVA)
  box(404, 5, 10, 11, 1.5, 20, (), C-PERL)
  box(591, 8, 10, 11, 5, 13, (16,), C-PHP)
})
