// =====================================================================
// 图 5.x —— 示例程序的控制流图（原图 ch5_cfg_example.png，345×666 px）
// 程序：var a,b,c → a = 42 → b = 87 → input，按 true/false 分为
// c=a+b 与 c=a-b 两支，再汇合到出口节点 v8。
// 图中各框右侧标有节点编号 v2…v8。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 10.0
#let PW = 345
#let PH = 666
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

// 代码方框
#let node(x0, y0, x1, y1, body) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.6pt)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2),
    text(font: ("Consolas", "DejaVu Sans Mono"), size: 17pt, body), anchor: "center")
}

// 节点编号标签
#let vnum(x, y, sub) = draw.content(P(x, y), text(size: 17pt)[$v_#sub$], anchor: "center")

// 带箭头直线
#let arr(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1.5pt,
  mark: (end: "stealth", fill: black, scale: 2.0))

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 程序点方框 ----
  node(74, 61, 220, 98, [var a,b,c])
  node(92, 170, 201, 207, [a = 42])
  node(92, 279, 202, 316, [b = 87])
  node(110, 388, 184, 425, [input])
  node(1, 497, 111, 535, [c=a+b])
  node(183, 497, 293, 535, [c=a-b])

  // ---- 出口汇合节点 v8（空心圆）----
  draw.circle(P(147, 600), radius: 9 * u, fill: white, stroke: 1.5pt)

  // ---- 节点编号 v2…v8 ----
  vnum(236, 80, 2)
  vnum(216, 188, 3)
  vnum(217, 298, 4)
  vnum(197, 406, 5)
  vnum(125, 517, 6)
  vnum(307, 517, 7)
  vnum(166, 613, 8)

  // ---- 顺序控制流 ----
  arr((147, 0), (147, 61))
  arr((147, 98), (147, 170))
  arr((147, 207), (147, 279))
  arr((147, 316), (147, 388))

  // ---- input 的 true / false 分支 ----
  arr((147, 425), (56, 497))
  arr((147, 425), (238, 497))
  draw.content(P(94, 449), text(size: 15pt)[true], anchor: "center")
  draw.content(P(207, 449), text(size: 15pt)[false], anchor: "center")

  // ---- 两支汇合到 v8 ----
  arr((56, 535), (139, 591))
  arr((238, 535), (155, 591))
})
