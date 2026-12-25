// =====================================================================
// 图 10.x —— 过程间控制流图示例（原图 ch10_cfg.png，1220×1620 px）
// 五个虚线框分别表示函数 main、foo、ide、inc、dec 的控制流图（CFG）：
//   main: entry → var x,y → x=input → if(x>0) → 两次 foo 调用 → y=... → return y → exit
//   foo : entry → var r → if(n==0) → f=ide → ...=f(n) → r=... → return r → exit
//   ide / inc / dec：entry → return ... → exit
// 调用节点通过粗曲线连到被调用者入口，被调用者出口再连回调用后节点。
// 原图右侧被裁切（dec 只露出左半部分），这里按可见范围重绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let PW = 1220
#let PH = 1620
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

// 椭圆节点：中心 (cx,cy)，半径 rx/ry，文字 body
#let enode(cx, cy, rx, ry, body, sz: 8.5pt) = {
  draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: white, stroke: 1pt)
  draw.content(P(cx, cy), text(size: sz, body), anchor: "center")
}

// 虚线函数边界框
#let fbox(x0, y0, x1, y1, name) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: none,
    stroke: (thickness: 1pt, dash: "dashed"))
  draw.content(P((x0 + x1) / 2, y0 + 18), text(size: 8pt, name), anchor: "center")
}

#let arr(a, b, thick: 1pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)),
  stroke: thick, mark: (end: "stealth", fill: black, scale: 1.6))

#let curve(a, b, c1, c2, thick: 1pt) = draw.bezier(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)),
  P(c1.at(0), c1.at(1)), P(c2.at(0), c2.at(1)),
  stroke: thick, mark: (end: "stealth", fill: black, scale: 1.7))

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ================= 函数边界 =================
  fbox(124, 44, 540, 1538, [main])
  fbox(700, 44, 910, 1150, [foo])
  fbox(930, 700, 1030, 1150, [ide])
  fbox(1080, 700, 1150, 1150, [inc])
  fbox(1180, 700, 1280, 1150, [dec])

  // ================= main =================
  enode(304, 118, 42, 26, [entry])
  enode(304, 318, 44, 26, [var x,y])
  enode(304, 502, 44, 26, [x = input])
  enode(304, 984, 58, 26, [if (x > 0)])
  enode(270, 1124, 78, 26, [... = foo(x,inc)])
  enode(440, 1124, 78, 26, [... = foo(x,dec)])
  enode(290, 1256, 44, 26, [$y = ...$])
  enode(412, 1256, 44, 26, [$y = ...$])
  enode(344, 1372, 44, 26, [return y])
  enode(330, 1492, 44, 26, [exit])

  // ================= foo =================
  enode(790, 120, 42, 26, [entry])
  enode(790, 236, 42, 24, [var r])
  enode(790, 414, 78, 26, [if (n == 0)])
  enode(800, 586, 40, 22, [f = ide], sz: 8pt)
  enode(790, 710, 52, 26, [... = f(n)], sz: 8pt)
  enode(870, 866, 44, 24, [$r = ...$])
  enode(820, 978, 44, 24, [return r])
  enode(780, 1120, 42, 26, [exit])

  // ================= ide / inc / dec =================
  // ide
  enode(980, 782, 44, 24, [entry])
  enode(980, 896, 44, 24, [return k])
  enode(980, 1050, 44, 24, [exit])
  // inc
  enode(1115, 782, 44, 24, [entry])
  enode(1115, 896, 52, 24, [return i + 1], sz: 8pt)
  enode(1115, 1050, 44, 24, [exit])
  // dec（被原图右缘裁切）
  enode(1235, 782, 44, 24, [entry])
  enode(1235, 896, 52, 24, [return j - 1], sz: 8pt)
  enode(1235, 1050, 44, 24, [exit])

  // ================= main 内部边 =================
  arr((304, 144), (304, 292))
  arr((304, 344), (304, 476))
  arr((304, 528), (304, 958))
  arr((274, 1010), (270, 1098))
  arr((334, 1010), (440, 1098))
  draw.content(P(280, 1060), text(size: 8pt, style: "italic")[true], anchor: "center")
  draw.content(P(348, 1060), text(size: 8pt, style: "italic")[false], anchor: "center")
  // 调用点到调用后节点（虚线）
  draw.line(P(270, 1150), P(286, 1230), stroke: (thickness: 0.9pt, dash: "dashed"))
  draw.line(P(440, 1150), P(416, 1230), stroke: (thickness: 0.9pt, dash: "dashed"))
  arr((290, 1282), (338, 1346))
  arr((412, 1282), (350, 1346))
  arr((344, 1398), (332, 1466))

  // ================= foo 内部边 =================
  arr((790, 146), (790, 212))
  arr((790, 260), (790, 388))
  arr((776, 440), (800, 564))
  arr((828, 440), (792, 684))
  draw.content(P(772, 520), text(size: 8pt, style: "italic")[true], anchor: "center")
  draw.content(P(835, 545), text(size: 8pt, style: "italic")[false], anchor: "center")
  arr((806, 608), (790, 684))
  draw.line(P(790, 736), P(862, 842), stroke: (thickness: 0.9pt, dash: "dashed"))
  arr((870, 890), (824, 954))
  arr((820, 1002), (784, 1094))

  // ================= ide / inc / dec 内部边 =================
  for cx in (980, 1115, 1235) {
    arr((cx, 806), (cx, 872))
    arr((cx, 920), (cx, 1026))
  }

  // ================= 跨函数调用/返回边 =================
  // main 的两个 foo 调用 → foo 入口
  curve((312, 1100), (748, 118), (430, 700), (610, 180), thick: 1.8pt)
  curve((470, 1100), (752, 122), (620, 560), (700, 150), thick: 1.8pt)
  // foo 出口 → main 的两个调用后 y = ...
  curve((760, 1100), (330, 1250), (620, 1230), (450, 1290), thick: 1.4pt)
  curve((760, 1105), (368, 1280), (600, 1260), (480, 1330), thick: 1.4pt)
  // ... = f(n) → ide / inc / dec 入口
  curve((842, 708), (960, 770), (900, 720), (920, 750))
  curve((842, 712), (1092, 770), (950, 730), (1030, 750))
  curve((842, 716), (1190, 770), (980, 740), (1120, 750))
  // ide / inc / dec 出口 → foo 的 r = ...
  curve((980, 1074), (850, 880), (930, 1010), (880, 900))
  curve((1115, 1074), (880, 880), (1030, 1020), (900, 900))
  curve((1235, 1074), (892, 884), (1120, 1030), (920, 900))
})
