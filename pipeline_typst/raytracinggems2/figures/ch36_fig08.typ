// ============================================================
// 图 36-8：主机端与设备端处理伪代码（849×432 像素）
// 左列 Host-Side Processing（10 步），右列 Device-Side Processing（8 步）。
// ============================================================
#set page(width: 849pt, height: 432pt, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), lang: "en", size: 14pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)

// 编号行
#let ln(xnum, xtext, y, n, body) = {
  draw.content(P(xnum, y), anchor: "east", text(size: 13pt)[#n])
  draw.content(P(xtext, y), anchor: "west", text(size: 14pt)[#body])
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 432), fill: white, stroke: none)
  // 左右框
  draw.rect(P(26, 26), P(392, 372), fill: white, stroke: 1.3pt + black)
  draw.rect(P(456, 26), P(824, 372), fill: white, stroke: 1.3pt + black)
  draw.content(P(209, 54), anchor: "center", text(size: 15pt, weight: "bold")[主机端处理])
  draw.content(P(640, 54), anchor: "center", text(size: 15pt, weight: "bold")[设备端处理])

  // 左列
  let xl = (36, 50); let y = 88; let dy = 27
  ln(xl.at(0), xl.at(1), y + 0 * dy, 1, [Initialize samples, done buffers;])
  ln(xl.at(0), xl.at(1), y + 1 * dy, 2, [pass ← 0;])
  ln(xl.at(0), xl.at(1), y + 2 * dy, 3, [Launch device-render(pass, ... );])
  ln(xl.at(0), xl.at(1), y + 3 * dy, 4, [Copy samples buffer;])
  ln(xl.at(0), xl.at(1), y + 4 * dy, 5, [n_complete ← sum-reduce(done);])
  ln(xl.at(0), xl.at(1), y + 5 * dy, 6, [while n_complete < n_total do])
  ln(xl.at(0) + 12, xl.at(1) + 12, y + 6 * dy, 7, [pass ← pass + 1;])
  ln(xl.at(0) + 12, xl.at(1) + 12, y + 7 * dy, 8, [Launch device-render(pass, ... );])
  ln(xl.at(0) + 12, xl.at(1) + 12, y + 8 * dy, 9, [Copy samples buffer;])
  ln(xl.at(0) + 12, xl.at(1) + 12, y + 9 * dy, 10, [n_complete ← sum-reduce(done);])
  // 左列缩进竖线
  draw.line(P(58, 250), P(58, 340), stroke: 0.9pt + rgb(120, 120, 120))

  // 右列
  let xr = (466, 480)
  ln(xr.at(0), xr.at(1), y + 0 * dy, 1, [if pass = 0 then])
  ln(xr.at(0) + 12, xr.at(1) + 12, y + 1 * dy, 2, [Initialize curved ray paths c;])
  ln(xr.at(0) + 12, xr.at(1) + 12, y + 2 * dy, 3, [done_c ← trace-path(c, ... );])
  ln(xr.at(0), xr.at(1), y + 3 * dy, 4, [else])
  ln(xr.at(0) + 12, xr.at(1) + 12, y + 4 * dy, 5, [if done_c then])
  ln(xr.at(0) + 24, xr.at(1) + 24, y + 5 * dy, 6, [return;])
  ln(xr.at(0) + 12, xr.at(1) + 12, y + 6 * dy, 7, [Load curved ray paths c;])
  ln(xr.at(0) + 12, xr.at(1) + 12, y + 7 * dy, 8, [done_c ← resume-path(c, ... );])
  // 右列缩进竖线
  draw.line(P(486, 142), P(486, 350), stroke: 0.9pt + rgb(120, 120, 120))
  draw.line(P(510, 196), P(510, 350), stroke: 0.9pt + rgb(120, 120, 120))
  draw.line(P(534, 250), P(534, 278), stroke: 0.9pt + rgb(120, 120, 120))

  draw.line(P(14, 408), P(836, 408), stroke: 4pt + rgb(0, 71, 49))
})
