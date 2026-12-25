// 图 8.3  某商业伊文思蓝样品的技术说明书示例（含红色批注）
#set page(width: 15cm, height: 9.31cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let PXW = 1397
#let PXH = 867
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

#let c-red = rgb(226, 40, 36)
#let c-redd = rgb(160, 22, 20)

// 红色批注框：红色圆角矩形 + 阴影 + 白色斜体文字
#let note(x0, y0, x1, y1, body) = {
  draw.rect(P(x0 + 4, y0 + 5), P(x1 + 4, y1 + 5), fill: rgb(140, 140, 140), stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: c-red, stroke: (paint: c-redd, thickness: 0.8pt))
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2),
    text(size: fs(21), fill: white, style: "italic", weight: "bold", body))
}

// 带实心三角箭头的红色指示线
#let red-arrow(a, b) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: c-red, thickness: 1.6pt))
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let px = -uy
  let py = ux
  draw.line(
    P(b.at(0), b.at(1)),
    P(b.at(0) - ux * 16 + px * 8, b.at(1) - uy * 16 + py * 8),
    P(b.at(0) - ux * 16 - px * 8, b.at(1) - uy * 16 - py * 8),
    close: true, fill: c-red, stroke: none,
  )
}

#let L(x, y, s, size-px: 22, weight: "regular") = {
  draw.content(P(x, y), anchor: "north-west", text(size: fs(size-px), weight: weight)[#s])
}

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  // 纸张阴影与白纸
  rect(P(30, 45), P(1360, 815), fill: rgb(200, 200, 200), stroke: none)
  rect(P(22, 50), P(1352, 820), fill: rgb(230, 230, 230), stroke: none)
  rect(P(18, 35), P(1345, 805), fill: white, stroke: (paint: rgb(180, 180, 180), thickness: 0.9pt))

  // 标题
  content(P(700, 103), text(size: fs(44), weight: "bold")[产品技术规格书])

  // 产品信息
  L(50, 128, "产品名称：", weight: "bold")
  L(50, 158, "伊文思蓝——染料含量 ≥75 %")
  L(50, 216, "产品编号：", weight: "bold")
  L(50, 245, "CAS 号：")
  L(400, 245, "314-13-6")
  L(50, 273, "MDL:")
  L(400, 273, "MFCD00004021")
  L(50, 301, "分子式：")
  L(400, 301, "C34H24N6Na4O14S4")
  L(50, 328, "分子量：")
  L(400, 328, "960.81 g/mol")

  // 下半部分：测试项目表
  L(50, 442, "检测项目", size-px: 27, weight: "bold")
  L(748, 442, "规格要求", size-px: 27, weight: "bold")
  line(P(45, 505), P(1245, 505), stroke: (paint: rgb(40, 40, 40), thickness: 1.2pt))
  L(50, 518, "外观（形态）")
  L(50, 546, "碳含量")
  L(50, 573, "氮含量")
  L(50, 600, "染料含量")
  L(50, 624, "建议复检周期")
  L(80, 652, "4 年", weight: "bold")
  L(748, 518, "粉末、结晶或颗粒")
  L(748, 546, "30.0 - 42.5 %")
  L(748, 573, "6.1 - 8.7 %")
  L(748, 600, "≥ 75 %")
  line(P(748, 628), P(880, 628), stroke: (paint: rgb(90, 90, 90), thickness: 0.9pt, dash: (2pt, 2pt)))
  L(50, 712, "规格编号：PRO.0.ZQ5.10000039937")

  // 红色批注
  note(450, 150, 735, 190, "化学纯度水平")
  red-arrow((445, 172), (395, 172))

  note(1095, 562, 1350, 594, "可能影响溶解度")
  red-arrow((1090, 578), (1035, 578))

  rect(P(994, 660), P(1354, 735), fill: rgb(140, 140, 140), stroke: none)
  rect(P(990, 655), P(1350, 730), fill: c-red, stroke: (paint: c-redd, thickness: 0.8pt))
  content(P(1170, 673), text(size: fs(21), fill: white, style: "italic", weight: "bold")[元素分析提示纯度偏低])
  content(P(1170, 711), text(size: fs(21), fill: white, style: "italic", weight: "bold")[并含未知杂质])
  red-arrow((965, 690), (882, 600))

  note(275, 670, 408, 706, "过长")
  red-arrow((270, 689), (180, 689))
})
