// 图 12.2：海洋噪声减缓层级（mitigation hierarchy）流程图（手绘 CeTZ）
// 坐标按原图 853×795 像素量取；左侧环境结果圆、1–5 编号绿圆与措施框、顺序箭头与 OFFSET 框。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 853
#let H = 795
#let u = 10.6 / W
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  let green = rgb("#6aa84f")
  let gdark = rgb("#4d7f38")
  let blue = rgb("#2f5f8f")
  let bframe = rgb("#6a8fb5")
  // 中心：环境结果圆
  circ(P, 122, 305, 84, fill: white, stroke: green, sw: 12pt)
  tx(P, 122, 290, "环境", size: 7.6pt, weight: "bold")
  tx(P, 122, 316, "结果", size: 7.6pt, weight: "bold")
  // 编号圆、措施框与文字内容
  let nodes = ((290, 62), (390, 170), (460, 285), (400, 400), (290, 510))
  let rows = (
    ("1", "避免", "例如：空间与时间回避", 340, 30, 625, 96),
    ("2", "减少", "例如：替代技术与工程方案", 440, 150, 760, 214),
    ("3", "管理", "例如：控制措施如禁入区", 510, 265, 800, 329),
    ("4", "监测", "监测影响", 450, 380, 740, 444),
    ("5", "适应", "Revisit mitigation hierarchy if monitoring indicates\nthat environmental outcome is not achieved", 340, 488, 680, 566),
  )
  for (i, (num, head, desc, bx0, by0, bx1, by1)) in rows.enumerate() {
    let (cx, cy) = nodes.at(i)
    circ(P, cx, cy, 37, fill: green, stroke: gdark, sw: 1pt)
    tx(P, cx, cy, num, size: 15pt, fill: white, weight: "bold")
    box(P, bx0, by0, bx1, by1, fill: white, stroke: bframe, sw: 0.9pt)
    tx(P, (bx0 + bx1) / 2, by0 + 13, head, size: 7.5pt, fill: blue, weight: "bold")
    tx(P, (bx0 + bx1) / 2, by0 + 44, desc, size: 4.8pt, fill: luma(55))
  }
  // 环境结果圆 → 各编号圆：双向箭头（连接两圆边缘）
  for i in range(0, 5) {
    let (cx, cy) = nodes.at(i)
    let dx = cx - 122
    let dy = cy - 305
    let d = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / d
    let uy = dy / d
    arr(P, 122 + ux * 90, 305 + uy * 90, cx - ux * 41, cy - uy * 41, paint: ink, thick: 1.1pt, both: true)
  }
  // 编号圆之间的顺序箭头 1→2→3→4→5
  for i in range(0, 4) {
    let (x0, y0) = nodes.at(i)
    let (x1, y1) = nodes.at(i + 1)
    let dx = x1 - x0
    let dy = y1 - y0
    let d = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / d
    let uy = dy / d
    arr(P, x0 + ux * 40, y0 + uy * 40, x1 - ux * 40, y1 - uy * 40, paint: ink, thick: 1.1pt)
  }
  // 底部 OFFSET 框
  box(P, 62, 665, 478, 742, fill: white, stroke: bframe, sw: 0.9pt)
  tx(P, 270, 682, "补偿", size: 7.5pt, fill: blue, weight: "bold")
  tx(P, 270, 708, "如有必要，部分管辖区可采用补偿措施抵消残余", size: 4.7pt, fill: luma(55))
  tx(P, 270, 726, "采取减缓层级后仍残留的影响。", size: 4.7pt, fill: luma(55))
})
