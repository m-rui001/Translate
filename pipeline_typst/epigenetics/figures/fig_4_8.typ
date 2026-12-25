// 图 4.8：秀丽隐杆线虫性别决定和剂量补偿的遗传控制
// a：XX（雌雄同体）；b：XO（雄性）。纯矢量重绘。
#set page(width: 13cm, height: (13 * 1230 / 1511) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1511
#let H = 1230
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let red = rgb("#d02020")
#let purple = rgb("#7a3f9a")
#let orange = rgb("#e07818")
#let teal = rgb("#1f9a9a")
#let dblue = rgb("#1f5fa0")
#let lblue = rgb("#7fb3e0")

// 波浪线（X 染色体）
#let wavy(x0, x1, yc, amp, period) = {
  let pts = ()
  for x in range(x0, x1 + 1, step: 10) {
    pts.push(P(x, yc + amp * calc.sin(2 * calc.pi * (x - x0) / period)))
  }
  draw.line(..pts, stroke: 5pt + rgb("#7fa8d8"))
  draw.line(..pts, stroke: 2.6pt + dblue)
}

// DNA 双螺旋
#let helix(x0, x1, yc, amp, period) = {
  let p1 = ()
  let p2 = ()
  for x in range(x0, x1 + 1, step: 8) {
    let s = amp * calc.sin(2 * calc.pi * (x - x0) / period)
    p1.push(P(x, yc + s))
    p2.push(P(x, yc - s))
  }
  // 碱基对横档
  for x in range(x0 + 14, x1 - 8, step: 15) {
    let s = amp * calc.sin(2 * calc.pi * (x - x0) / period)
    if calc.abs(s) > 5 {
      draw.line(P(x, yc + s - 2), P(x, yc - s + 2), stroke: 0.9pt + rgb("#2a2a4a"))
    }
  }
  draw.line(..p1, stroke: 4.6pt + rgb("#8fc0ea"))
  draw.line(..p2, stroke: 4.6pt + rgb("#8fc0ea"))
  draw.line(..p1, stroke: 2.6pt + dblue)
  draw.line(..p2, stroke: 2.6pt + dblue)
}

// T 形抑制线
#let tbar(x1, y1, x2, y2, half: 24, col: ink, thick: 1.8pt, dashed: false) = {
  let dx = x2 - x1
  let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  let px = -dy / len
  let py = dx / len
  let st = if dashed { (paint: col, thickness: thick, dash: (4pt, 2.5pt)) } else { thick + col }
  draw.line(P(x1, y1), P(x2, y2), stroke: st)
  draw.line(P(x2 - px * half, y2 - py * half), P(x2 + px * half, y2 + py * half), stroke: thick + col)
}

// 激活箭头
#let act-arrow(x1, y1, x2, y2, col: ink, thick: 1.8pt, dashed: false) = {
  let st = if dashed { (paint: col, thickness: thick, dash: (4pt, 2.5pt)) } else { thick + col }
  draw.line(P(x1, y1), P(x2, y2), stroke: st, mark: (end: "stealth", fill: col, scale: 0.7))
}

// 剂量补偿复合物（简化色块组合）
#let cluster(cx, cy, s: 1) = {
  let X(x) = cx + x * s
  let Y(y) = cy + y * s
  let rr(x0, y0, x1, y1, fill, edge) = draw.rect(P(X(x0), Y(y0)), P(X(x1), Y(y1)), radius: 0.05, fill: fill, stroke: 0.5pt + edge)
  // 顶部的绿色/红色球与连接链
  draw.line(P(X(18), Y(-58)), P(X(28), Y(14)), stroke: 1.6pt + rgb("#20883a"))
  draw.line(P(X(44), Y(-58)), P(X(74), Y(10)), stroke: 1.5pt + rgb("#c02020"))
  draw.line(P(X(48), Y(-44)), P(X(80), Y(18)), stroke: 1.1pt + rgb("#c02020"))
  draw.line(P(X(52), Y(-50)), P(X(72), Y(4)), stroke: 1.1pt + rgb("#c02020"))
  rr(14, -82, 46, -44, rgb("#d9551a"), rgb("#a03a08"))
  rr(-18, -60, 12, 20, rgb("#6a3590"), rgb("#4a2068"))
  rr(-52, -18, -8, 14, rgb("#e88a1a"), rgb("#b05f00"))
  // 黄色、蓝绿色椭圆
  draw.circle(P(X(-28), Y(4)), radius: (20 * s * u, 12 * s * u), fill: rgb("#f2d21a"), stroke: 0.5pt + rgb("#b09a10"))
  draw.circle(P(X(16), Y(10)), radius: (22 * s * u, 16 * s * u), fill: rgb("#2aa79a"), stroke: 0.5pt + rgb("#147a70"))
  // 绿色球簇
  draw.circle(P(X(30), Y(28)), radius: 11 * s * u, fill: rgb("#1e8a3a"), stroke: 0.5pt + rgb("#116028"))
  draw.circle(P(X(48), Y(30)), radius: 11 * s * u, fill: rgb("#1e8a3a"), stroke: 0.5pt + rgb("#116028"))
  draw.circle(P(X(64), Y(18)), radius: 12 * s * u, fill: rgb("#1e8a3a"), stroke: 0.5pt + rgb("#116028"))
  // 紫色团块
  draw.circle(P(X(52), Y(-20)), radius: (28 * s * u, 25 * s * u), fill: rgb("#6a4fa8"), stroke: 0.5pt + rgb("#44306e"))
  draw.circle(P(X(36), Y(2)), radius: (22 * s * u, 17 * s * u), fill: rgb("#2e9a4a"), stroke: 0.5pt + rgb("#1a6a30"))
  // 顶部球
  draw.circle(P(X(18), Y(-64)), radius: 10 * s * u, fill: rgb("#2e9a4a"), stroke: 0.5pt + rgb("#1a6a30"))
  draw.circle(P(X(44), Y(-64)), radius: 10 * s * u, fill: rgb("#d62828"), stroke: 0.5pt + rgb("#8e1010"))
  // 红色球
  draw.circle(P(X(74), Y(20)), radius: 11 * s * u, fill: rgb("#d62828"), stroke: 0.5pt + rgb("#8e1010"))
  draw.circle(P(X(90), Y(14)), radius: 11 * s * u, fill: rgb("#d62828"), stroke: 0.5pt + rgb("#8e1010"))
}

// 黄色转录箭头（L 形），with-x 为是否叠加红叉
#let trans-arrow(xstem, ybase, ytop, xtip, with-x: false) = {
  let pts = (P(xstem, ybase), P(xstem, ytop), P(xtip, ytop))
  draw.line(..pts, stroke: 4.8pt + rgb("#b8a400"))
  draw.line(..pts, stroke: 2.8pt + rgb("#f2df2e"), mark: (end: "stealth", fill: rgb("#f2df2e"), scale: 1.1))
  if with-x {
    let cy = (ybase + ytop) / 2
    draw.line(P(xstem - 26, cy - 26), P(xstem + 26, cy + 26), stroke: 2.8pt + red)
    draw.line(P(xstem - 26, cy + 26), P(xstem + 26, cy - 26), stroke: 2.8pt + red)
  }
}

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: rgb("#ffffff"), stroke: none)

  // ================= 面板 a：XX 雌雄同体 =================
  draw.content(P(108, 56), text(size: 14pt, weight: "bold", fill: ink)[a], anchor: "center")
  draw.content(P(432, 78), text(size: 17pt, fill: ink)[♀], anchor: "center")
  draw.content(P(110, 330), text(size: 12pt, weight: "bold", fill: ink)[XX], anchor: "center")
  draw.content(P(110, 360), text(size: 8pt, fill: rgb("#444444"))[雌雄同体], anchor: "center")

  draw.content(P(212, 168), text(size: 9.4pt, weight: "bold", fill: ink)[XSEs（2 份）], anchor: "center")
  draw.content(P(212, 462), text(size: 9.4pt, weight: "bold", fill: ink)[ASEs（2 份）], anchor: "center")
  draw.content(P(462, 330), text(size: 11pt, style: "italic", fill: ink)[xol-1], anchor: "center")
  draw.content(P(558, 278), text(size: 8.2pt, weight: "bold", fill: ink)[关闭], anchor: "center")
  draw.content(P(462, 372), text(size: 7.2pt, fill: rgb("#555555"))[（xol-1 被抑制）], anchor: "center")

  tbar(305, 205, 398, 300, half: 26)
  act-arrow(305, 432, 400, 348)

  // xol-1 下游：两条通路
  act-arrow(530, 312, 628, 252)
  act-arrow(530, 350, 628, 400)
  draw.content(P(578, 190), text(size: 9.2pt, weight: "bold", fill: purple)[SDC-3], anchor: "center")
  draw.content(P(578, 228), text(size: 9.2pt, weight: "bold", fill: orange)[SDC-2], anchor: "center")
  draw.content(P(588, 424), text(size: 9.2pt, weight: "bold", fill: orange)[SDC-2], anchor: "center")
  draw.content(P(588, 464), text(size: 9.2pt, weight: "bold", fill: purple)[SDC-3], anchor: "center")

  // 上方：her-1 染色质与 DCC 复合物
  helix(690, 1420, 260, 24, 112)
  cluster(850, 168, s: 1.3)
  trans-arrow(1290, 250, 110, 1465, with-x: true)
  draw.content(P(1235, 306), text(size: 10.5pt, style: "italic", fill: ink)[her-1], anchor: "center")
  draw.content(P(1235, 356), text(size: 9.6pt, weight: "bold", fill: red)[被抑制 20 倍], anchor: "center")

  // 下方：X 染色体上的两个 DCC 复合物
  wavy(700, 1450, 480, 16, 250)
  cluster(820, 438, s: 1.0)
  cluster(1085, 438, s: 1.0)
  draw.content(P(838, 535), text(size: 9.2pt, weight: "bold", fill: teal)[DPY-21], anchor: "center")
  draw.content(P(1190, 496), text(size: 10pt, weight: "bold", fill: ink)[X 染色体], anchor: "center")
  draw.content(P(1230, 548), text(size: 9.6pt, weight: "bold", fill: red)[被抑制 2 倍], anchor: "center")

  // ================= 面板 b：XO 雄性 =================
  draw.content(P(108, 672), text(size: 14pt, weight: "bold", fill: ink)[b], anchor: "center")
  draw.content(P(432, 694), text(size: 17pt, fill: ink)[♂], anchor: "center")
  draw.content(P(110, 960), text(size: 12pt, weight: "bold", fill: ink)[XO], anchor: "center")
  draw.content(P(110, 990), text(size: 8pt, fill: rgb("#444444"))[雄性], anchor: "center")

  draw.content(P(212, 805), text(size: 9.4pt, weight: "bold", fill: ink)[XSEs（1 份）], anchor: "center")
  draw.content(P(212, 1090), text(size: 9.4pt, weight: "bold", fill: ink)[ASEs（2 份）], anchor: "center")
  draw.content(P(462, 960), text(size: 11pt, style: "italic", fill: ink)[xol-1], anchor: "center")
  draw.content(P(552, 922), text(size: 8.2pt, weight: "bold", fill: ink)[开启], anchor: "center")
  draw.content(P(462, 1002), text(size: 7.2pt, fill: rgb("#555555"))[（xol-1 有活性）], anchor: "center")

  tbar(305, 845, 398, 930, half: 24, thick: 1.4pt, dashed: true)
  act-arrow(305, 1060, 400, 985)

  // her-1 表达
  helix(690, 1300, 800, 24, 112)
  trans-arrow(1190, 790, 690, 1310, with-x: false)
  draw.content(P(1245, 850), text(size: 10.5pt, style: "italic", fill: ink)[her-1], anchor: "center")

  // 游离的 DCC 复合物与未被抑制的 X 染色体
  cluster(850, 1018, s: 1.0)
  wavy(720, 1450, 1090, 16, 250)
  draw.content(P(1190, 1126), text(size: 10pt, weight: "bold", fill: ink)[X 染色体], anchor: "center")

  // 底部注释
  draw.content(P(755, 1176), text(size: 7.4pt, fill: rgb("#333333"))[注：DCC 为剂量补偿复合物（含 SDC-2、SDC-3 等）；DPY-21 为剂量补偿蛋白。], anchor: "center")
  draw.content(P(755, 1208), text(size: 7.4pt, fill: rgb("#333333"))[SDC-2 仅在 XX 动物中表达，并可将剂量补偿蛋白靶向到 X 染色体。], anchor: "center")
})
