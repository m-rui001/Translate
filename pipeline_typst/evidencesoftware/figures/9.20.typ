// =====================================================================
// 图 9.20 —— Alaris 容积输液泵的可用状态转换图（未显示按钮动作）
// 原图：figures/9.20.png（744×592 px）
// 蓝字为状态名称，红点（黄晕）为状态节点，红色曲线为状态间转换。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 744
#set page(width: W*1cm, height: 592 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RD = rgb("#ff1010")
#let DB = rgb("#101080")
#let YL = rgb("#ffff00")

#let edge(x1, y1, x2, y2, bend: 0, sw: 0.55) = {
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / l
  let ny = dx / l
  let mx = (x1 + x2) / 2 + nx * bend
  let my = (y1 + y2) / 2 + ny * bend
  let n = 16
  let pts = ()
  for i in range(0, n + 1) {
    let t = i / n
    pts.push(((1 - t) * (1 - t) * x1 + 2 * t * (1 - t) * mx + t * t * x2, (1 - t) * (1 - t) * y1 + 2 * t * (1 - t) * my + t * t * y2))
  }
  for i in range(0, n) {
    draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)), stroke: sw * 1pt + RD)
  }
}
#let node(x, y) = {
  draw.circle(P(x, y), radius: 6.5 * u, fill: YL, stroke: none)
  draw.circle(P(x, y), radius: 3.2 * u, fill: RD, stroke: none)
}
#let lab(x, y, t, sz: 8.5pt) = {
  draw.content(P(x, y), text(size: sz, fill: DB)[#t], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(744, 592), fill: white, stroke: none)
  let hx = 385
  let hy = 335
  // 以关闭/Set_Rate 为中心的辐射边
  for p in ((310, 40), (430, 123), (345, 172), (438, 180), (220, 180), (160, 208), (250, 242), (388, 230), (425, 258), (140, 325), (548, 340), (665, 340), (160, 440), (335, 455), (160, 480), (425, 462), (300, 480), (430, 515), (185, 525), (355, 545), (390, 555)) {
    let b = 12 + 18 * calc.sin((p.at(0) + p.at(1)) * 0.07)
    edge(hx, hy, p.at(0), p.at(1), bend: b)
  }
  // 节点之间的链状转换
  let links = (
    (310, 40, 345, 172, -14), (430, 123, 438, 180, 8), (438, 180, 425, 258, -7),
    (425, 258, 388, 230, 5), (345, 172, 388, 230, -8), (220, 180, 160, 208, 7),
    (160, 208, 140, 325, -9), (140, 325, 160, 440, -7), (160, 440, 160, 480, 4),
    (160, 480, 185, 525, 7), (185, 525, 355, 545, 18), (160, 440, 335, 455, 13),
    (335, 455, 425, 462, -5), (335, 455, 300, 480, 5), (548, 340, 665, 340, 5),
    (345, 172, 375, 100, 8), (375, 100, 430, 123, -5),
  )
  for (a, b, c, d, e) in links { edge(a, b, c, d, bend: e) }
  // 节点圆点
  for p in ((310, 40), (430, 123), (345, 172), (438, 180), (220, 180), (160, 208), (250, 242), (388, 230), (425, 258), (140, 325), (hx, hy), (430, 335), (548, 340), (665, 340), (160, 440), (335, 455), (160, 480), (425, 462), (300, 480), (430, 515), (185, 525), (355, 545), (390, 555)) {
    node(p.at(0), p.at(1))
  }
  // 状态名称
  lab(280, 30, [500ml_tbi])
  lab(410, 106, [L8])
  lab(363, 160, [Set_VTBI])
  lab(444, 172, [L5])
  lab(208, 178, [Dosing_Only])
  lab(115, 210, [Dosing_Unit_Selection])
  lab(270, 245, [毫升/小时], sz: 11pt)
  lab(410, 228, [Volume_Infused])
  lab(447, 260, [L2])
  lab(150, 320, [Set_Weight])
  lab(330, 330, [关闭], sz: 12pt)
  lab(430, 330, [Set_Rate], sz: 11pt)
  lab(630, 340, [Infusing_On_Hold])
  lab(170, 440, [Set_Volume])
  lab(330, 442, [Infusion_Setup])
  lab(160, 490, [Confirm_Dosing])
  lab(430, 460, [Set_VTBI_Over_Time])
  lab(300, 480, [Set_Volume_Infusion_Rate])
  lab(430, 515, [调整闹钟音量], sz: 11pt)
  lab(150, 520, [Set_Drug_Amount])
  lab(340, 535, [Dosing_Summary])
  lab(380, 565, [Pump_Details])
})
