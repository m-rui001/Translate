// =====================================================================
// 图 5.x —— 可用表达式分析的示例程序控制流图（原图 ch5_cfg_avail.png，285×531 px）
// 程序：var x,y,z,a,b → z = a+b → y = a*b → while (y > a+b) { a = a+1; x = a+b; }
// 条件为 true 时进入循环体，为 false 时从左侧退出；循环体末尾有一条回边。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 9.0
#let PW = 285
#let PH = 531
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

// 代码方框
#let node(x0, y0, x1, y1, body) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.6pt)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2),
    text(font: ("Consolas", "DejaVu Sans Mono"), size: 18pt, body), anchor: "center")
}

// 向下/向箭头
#let arr(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1.5pt,
  mark: (end: "stealth", fill: black, scale: 2.1))

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 六个方框 ----
  node(58, 14, 225, 45, [var x,y,z,a,b])
  node(79, 107, 204, 139, [z = a+b])
  node(79, 201, 204, 233, [y = a*b])
  node(79, 295, 204, 327, [y > a+b])
  node(80, 389, 204, 420, [a = a+1])
  node(79, 482, 204, 514, [x = a+b])

  // ---- 顺序箭头与入口箭头 ----
  arr((141, 0), (141, 14))
  arr((141, 45), (141, 107))
  arr((141, 139), (141, 201))
  arr((141, 233), (141, 295))
  arr((141, 327), (141, 389))       // while 条件为 true
  arr((141, 420), (141, 482))

  // ---- 条件标签 ----
  draw.content(P(160, 351), text(size: 16pt)[true], anchor: "center")
  draw.content(P(30, 283), text(size: 16pt)[false], anchor: "center")

  // ---- 循环回边：x = a+b 右侧 → 条件框右侧 ----
  draw.line(P(204, 498), P(266, 498), stroke: 1.5pt)
  draw.line(P(266, 498), P(266, 310), stroke: 1.5pt)
  draw.line(P(266, 310), P(206, 310), stroke: 1.5pt,
    mark: (end: "stealth", fill: black, scale: 2.1))

  // ---- false 分支：条件框左侧 → 画布下缘 ----
  draw.line(P(79, 310), P(17, 310), stroke: 1.5pt)
  draw.line(P(17, 310), P(17, 529), stroke: 1.5pt,
    mark: (end: "stealth", fill: black, scale: 2.1))
})
