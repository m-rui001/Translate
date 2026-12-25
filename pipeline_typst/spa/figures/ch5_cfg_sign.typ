// =====================================================================
// 图 5.x —— 计算 JOIN(v) 的示例控制流图（原图 ch5_cfg_sign.png，306×291 px）
// 结构：b > 5 分支为 true/false 两支（c = b 与 c = -5），汇合到 a = c + 2。
// 顶部为进入本片段的入边，底部为离开本片段的出边（原图在此处裁切）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 9.5
#let PW = 306
#let PH = 291
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

// 代码方框（等宽字体）
#let node(x0, y0, x1, y1, body) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.4pt)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2),
    text(font: ("Consolas", "DejaVu Sans Mono"), size: 19pt, body), anchor: "center")
}

// 带箭头的线
#let arr(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1.4pt,
  mark: (end: "stealth", fill: black, scale: 1.8))

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 四个方框 ----
  node(96, 24, 207, 61, [b > 5])
  node(23, 133, 106, 171, [c=b])
  node(197, 133, 289, 171, [c=-5])
  node(96, 243, 207, 280, [a=c+2])

  // ---- 入口箭头（从画布上缘进入 b > 5）----
  arr((151, 0), (151, 23))

  // ---- 条件分支 ----
  arr((151, 61), (64, 132))
  arr((151, 61), (243, 132))
  draw.content(P(96, 82), text(size: 17pt)[true], anchor: "center")
  draw.content(P(207, 82), text(size: 17pt)[false], anchor: "center")

  // ---- 两支汇合到 a = c + 2 ----
  arr((64, 171), (151, 242))
  arr((243, 171), (151, 242))

  // ---- 出口边（原图在页面下缘截断，无箭头头部）----
  draw.line(P(151, 280), P(151, 291), stroke: 1.4pt)
})
