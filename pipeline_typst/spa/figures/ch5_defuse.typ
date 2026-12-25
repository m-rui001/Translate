// =====================================================================
// 图 5.x —— 示例程序的定值–使用图（原图 ch5_defuse.png，480×654 px）
// 方框为程序点，连线表示某变量的定值可到达其使用点（箭头指向使用点）：
//   x=input → x>1 / y=x/2 / x=x-y / z=x-4 / x=x/2 / output x
//   y=x/2   → y>3 / x=x-y
//   x=x-y   → x>1 / x=x/2 / z=x-4 / output x（含自环）
//   z=x-4   → z>0 / z=z-1
//   x=x/2   → x>1 / y=x/2 / z=x-4 / x=x-y / output x（含自环）
//   z=z-1   → z>0
// 注意：原图左侧若干竖直走线在截图时被裁掉，仅留下从左边框进入各框左侧的
// 水平箭头；这里按原图可见部分如实用从 x=0 出发的短横线重现。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12.0
#let PW = 480
#let PH = 654
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

// 程序点方框
#let node(x0, y0, x1, y1, body) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.3pt)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2),
    text(font: ("Consolas", "DejaVu Sans Mono"), size: 11.5pt, body), anchor: "center")
}

// 折线路径（无箭头）
#let wire(pts) = {
  for i in range(0, pts.len() - 1) {
    draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)),
      stroke: 1.3pt)
  }
}

// 折线路径 + 末端箭头
#let wirearrow(pts) = {
  for i in range(0, pts.len() - 2) {
    draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)),
      stroke: 1.3pt)
  }
  let a = pts.at(pts.len() - 2)
  let b = pts.at(pts.len() - 1)
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1.3pt,
    mark: (end: "stealth", fill: black, scale: 1.55))
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 十个程序点方框 ----
  node(19, 28, 128, 56, [x = input])
  node(19, 110, 128, 137, [x>1])
  node(19, 192, 128, 219, [y = x/2])
  node(19, 274, 128, 301, [y>3])
  node(182, 274, 292, 301, [x = x-y])
  node(19, 356, 128, 383, [z = x-4])
  node(19, 437, 128, 465, [z>0])
  node(182, 437, 292, 465, [x = x/2])
  node(19, 519, 128, 546, [z = z-1])
  node(19, 601, 128, 628, [output x])

  // ---- 顶部/左侧被裁切的走线（从左边框进入）----
  wire(((0, 1), (46, 1), (46, 28)))            // 由左上进入 x=input 顶边
  wire(((19, 35), (0, 35)))                    // x=input 左侧两条出线
  wire(((19, 49), (0, 49)))
  wirearrow(((0, 205), (19, 205)))            // 进入 y = x/2 左侧
  wirearrow(((0, 369), (19, 369)))            // 进入 z = x-4 左侧
  wirearrow(((0, 533), (19, 533)))            // 进入 z = z-1 左侧
  wirearrow(((0, 608), (19, 608)))            // 进入 output x 左侧（上）
  wirearrow(((0, 622), (19, 622)))            // 进入 output x 左侧（下）

  // ---- 固定点/使用点之间的折线 ----
  wirearrow(((73, 56), (73, 110)))            // x=input → x>1
  wirearrow(((128, 42), (237, 42), (237, 274)))   // x=input → x=x-y
  wirearrow(((128, 36), (373, 36), (373, 458), (292, 458))) // x=input → x=x/2（右）

  // x=x-y 的自环（顶部小矩形）
  wire(((257, 274), (257, 240), (278, 240), (278, 270)))
  draw.line(P(278, 244), P(278, 274), stroke: 1.3pt,
    mark: (end: "stealth", fill: black, scale: 1.55))

  // x=x-y → x>1（右上方长折线，进入 x>1 顶边）
  wirearrow(((292, 280), (333, 280), (333, 69), (114, 69), (114, 110)))
  // x=x-y → output x（右侧长竖线，进入 output x 右侧）
  wirearrow(((292, 287), (333, 287), (333, 615), (128, 615)))
  // x=x-y → z=x-4（左侧折线，进入 z=x-4 顶边）
  wirearrow(((182, 287), (142, 287), (142, 322), (73, 322), (73, 356)))

  wirearrow(((73, 219), (73, 274)))           // y=x/2 → y>3
  wirearrow(((128, 199), (210, 199), (210, 274))) // y=x/2 → x=x-y

  // x=x/2 → y=x/2（左折上行，进入 y=x/2 底边）
  wirearrow(((182, 444), (162, 444), (162, 260), (101, 260), (101, 219)))
  // x=x/2 → z=x-4（左折下行，进入 z=x-4 底边）
  wirearrow(((182, 458), (142, 458), (142, 423), (101, 423), (101, 383)))

  // x=x-y 与 x=x/2 之间的两条竖线
  wirearrow(((237, 301), (237, 437)))         // x=x-y → x=x/2（向下）
  wirearrow(((210, 437), (210, 301)))         // x=x/2 → x=x-y（向上）

  // x=x/2 的自环（顶部小矩形）
  wire(((257, 437), (257, 403), (278, 403)))
  draw.line(P(278, 407), P(278, 437), stroke: 1.3pt,
    mark: (end: "stealth", fill: black, scale: 1.55))

  // x=x/2 → x>1（右侧上行，进入 x>1 右侧）
  wirearrow(((292, 444), (353, 444), (353, 124), (128, 124)))
  // x=x/2 → output x（下折左行，进入 output x 顶边）
  wirearrow(((210, 465), (210, 566), (74, 566), (74, 601)))

  wirearrow(((73, 383), (73, 437)))           // z=x-4 → z>0
  wirearrow(((73, 519), (73, 465)))           // z=z-1 → z>0（向上）
})
