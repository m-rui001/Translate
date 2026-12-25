// =====================================================================
//  图 ch13_fig06 —— 层次化 HRD 运动检测网络
//  Layer I：4 个 Os 单元（带 τ 延迟）经交叉连接送入 Layer II；
//  Layer II：6 个 Os 单元（左右各 3 个），汇总至 HRD；
//  顶部分别以红/绿箭头表示 Right to left / Left to right 两种方向选择性
//  原图：figures/ch13_fig06.png（685×371）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 371, wcm: 14.0)
#let (P, rect, circle, txt, ln, arr, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.arr, kit.u)
#set page(width: 14.0cm, height: 371 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let redc = rgb("#c02020")
#let greenc = rgb("#20a040")
#let osbox(x, y) = rect(x - 15, y - 12, x + 15, y + 12, fill: white, stroke: st(ink, 0.8pt))

#context canvas({
  draw.rect(P(0, 0), P(685, 371), fill: white, stroke: none)

  // ---------- 方向箭头 ----------
  draw.line(P(270, 28), P(560, 28), stroke: st(redc, 3.4pt), mark: (end: "stealth", scale: 0.6, fill: redc))
  draw.line(P(545, 46), P(255, 46), stroke: st(greenc, 3.4pt), mark: (end: "stealth", scale: 0.6, fill: greenc))

  // ---------- Layer I ----------
  txt(45, 100, [第 I 层], size: 12pt)
  let l1 = (270, 350, 430, 510)
  for x in l1 {
    // 顶部输入端（小圆圈）
    draw.line(P(x, 70), P(x, 86), stroke: st(ink, 0.8pt))
    draw.line(P(x - 6, 70), P(x + 6, 70), stroke: st(ink, 0.8pt))
    draw.line(P(x - 6, 70), P(x, 78), P(x + 6, 70), stroke: st(ink, 0.8pt))
    osbox(x, 100)
    txt(x, 100, [Os], size: 8.5pt)
    rect(x - 8, 118, x + 8, 142, fill: white, stroke: st(ink, 0.8pt))
    txt(x, 130, [τ], size: 8.5pt)
    draw.line(P(x, 112), P(x, 118), stroke: st(ink, 0.8pt))
    draw.line(P(x, 142), P(x, 190), stroke: st(ink, 0.8pt))
  }
  // 水平延迟连接
  for x in (270, 350, 430) {
    draw.line(P(x, 156), P(x + 68, 156), stroke: st(ink, 0.8pt))
    txt(x + 34, 170, [τ], size: 8pt)
  }

  // ---------- Layer II ----------
  txt(45, 290, [第 II 层], size: 12pt)
  let l2 = (250, 330, 410, 520, 580, 640)
  for (i, x) in l2.enumerate() {
    draw.line(P(x, 190), P(x, 236), stroke: st(ink, 0.8pt))
    osbox(x, 248)
    txt(x, 248, [Os], size: 8.5pt)
    rect(x - 8, 264, x + 8, 288, fill: white, stroke: st(ink, 0.8pt))
    txt(x, 276, [τ], size: 8.5pt)
    draw.line(P(x, 260), P(x, 264), stroke: st(ink, 0.8pt))
  }
  // 交叉连线（Layer I 输出 -> Layer II 未延迟输入）
  for (i, x) in l1.enumerate() {
    // 分别连接到相邻 Layer II 单元顶部
    let targets = if i < 2 { (250, 330, 410) } else { (520, 580, 640) }
    for t in targets {
      draw.line(P(x, 190), P(t, 190), stroke: st(ink, 0.5pt))
      draw.line(P(t, 190), P(t, 236), stroke: st(ink, 0.5pt))
    }
  }

  // 输出汇合线
  draw.line(P(250, 300), P(640, 300), stroke: st(ink, 0.7pt))
  for x in l2 { draw.line(P(x, 288), P(x, 300), stroke: st(ink, 0.7pt)) }
  draw.line(P(640, 300), P(640, 320), stroke: st(ink, 0.7pt))

  // ---------- HRD ----------
  rect(654, 200, 682, 310, fill: white, stroke: st(ink, 0.9pt))
  txt(668, 255, [HRD], size: 9pt, angle: 90deg)
  draw.line(P(668, 190), P(668, 200), stroke: st(ink, 0.7pt))
  // 顶部小圆圈输入
  for dx in (-10, 0, 10) {
    circle(668 + dx, 178, 4, fill: white, stroke: st(ink, 0.7pt))
  }
  draw.line(P(640, 178), P(658, 178), stroke: st(ink, 0.7pt))

  // 底部方向文字
  txt(330, 356, [从右到左], size: 10pt, fill: greenc)
  txt(590, 356, [从左到右], size: 10pt, fill: redc)
})