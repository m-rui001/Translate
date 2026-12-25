// =====================================================================
// 图 27.6 —— 绘制 Lynch 综合征转诊过程（作者概念化，基于 Taylor 等，2016）
// 原图：fig27.6.png（1246×1306 px）
// 绿色圆角框表示流程起止/结果，白色菱形/矩形为决策与环节，
// 白色云朵为临床医生的“设想中的工作”，浅蓝圆为患者数，淡黄圆为时间数据；
// 左下角为图例（Key）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let PW = 1246
#let PH = 1306
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 7.6pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-green = rgb("#92c43e")
#let c-blue = rgb("#bfe2f0")
#let c-yellow = rgb("#f7e2a0")
#let c-flag = rgb("#e60012")
#let s-thin = (paint: black, thickness: 1.2pt)
#let s-tiny = (paint: black, thickness: 1pt)

// 绿色圆角框
#let gbox(x1, y1, x2, y2, lines) = {
  draw.rect(P(x1, y1), P(x2, y2), radius: 26 * u, fill: c-green, stroke: (paint: rgb("#4f7a18"), thickness: 1.1pt))
  let cy = (y1 + y2) / 2
  let y0 = cy - (lines.len() - 1) * 11
  for (i, ln) in lines.enumerate() {
    draw.content(P((x1 + x2) / 2, y0 + i * 22), text(size: 8pt)[#ln], anchor: "center")
  }
}
// 白色直角框
#let wbox(x1, y1, x2, y2, lines, bold: false) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: (paint: black, thickness: 1.4pt))
  let cy = (y1 + y2) / 2
  let y0 = cy - (lines.len() - 1) * 11
  for (i, ln) in lines.enumerate() {
    draw.content(P((x1 + x2) / 2, y0 + i * 22), text(size: 8pt, weight: if bold { "bold" } else { "regular" })[#ln], anchor: "center")
  }
}
// 菱形判定框
#let diamond(cx, cy, hw, hh, lines) = {
  draw.line(P(cx - hw, cy), P(cx, cy - hh), P(cx + hw, cy), P(cx, cy + hh), close: true, fill: white, stroke: s-thin)
  let y0 = cy - (lines.len() - 1) * 10
  for (i, ln) in lines.enumerate() {
    draw.content(P(cx, y0 + i * 20), text(size: 7.8pt)[#ln], anchor: "center")
  }
}
// 箭头（直线，末端小三角）
#let arr(a, b, head: 11) = {
  let ax = a.at(0); let ay = a.at(1)
  let bx = b.at(0); let by = b.at(1)
  let dx = bx - ax; let dy = by - ay
  let d = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / d; let uy = dy / d
  let nx = -uy; let ny = ux
  draw.line(P(ax, ay), P(bx, by), stroke: s-tiny)
  draw.line(P(bx, by), P(bx - ux * head + nx * head * 0.4, by - uy * head + ny * head * 0.4),
    P(bx - ux * head - nx * head * 0.4, by - uy * head - ny * head * 0.4),
    fill: black, stroke: none, close: true)
}
// 无箭头折线
#let seg(pts) = {
  let path = ()
  for p in pts { path.push(P(p.at(0), p.at(1))) }
  draw.line(..path, stroke: s-tiny)
}
// 蓝色/黄色数据圆
#let cnum(cx, cy, r, n, fill: c-blue, size: 8.6pt) = {
  draw.circle(P(cx, cy), radius: r * u, fill: fill, stroke: (paint: rgb("#5a7a8a"), thickness: 1pt))
  draw.content(P(cx, cy), text(size: size)[#n], anchor: "center")
}
// 思想气泡云
#let cloud(cx, cy, rx, ry, lines) = {
  // 外围 10 个小圆形成云朵轮廓
  for i in range(0, 10) {
    let a = i * 36deg
    let bx = cx + rx * 0.74 * calc.cos(a)
    let by = cy + ry * 0.72 * calc.sin(a)
    draw.circle(P(bx, by), radius: (calc.min(rx, ry) * 0.36) * u, fill: white, stroke: (paint: black, thickness: 1.2pt))
  }
  // 中间白色椭圆盖住内部圆弧
  draw.circle(P(cx, cy), radius: (rx * 0.86 * u, ry * 0.82 * u), fill: white, stroke: none)
  let y0 = cy - (lines.len() - 1) * 10.5
  for (i, ln) in lines.enumerate() {
    draw.content(P(cx, y0 + i * 21), text(size: 7.8pt)[#ln], anchor: "center")
  }
}
// 小思考气泡（三个渐小的圆）
#let droplets(pts) = {
  for (x, y, r) in pts {
    draw.circle(P(x, y), radius: r * u, fill: white, stroke: s-tiny)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 流程连线（先画线，后画框体覆盖端点） ----------
  seg(((700, 73), (972, 73), (972, 212)))
  arr((972, 200), (972, 214))
  arr((583, 98), (583, 172))
  draw.content(P(592, 124), text(size: 8pt)[+], anchor: "center")
  // 高/低风险文字与红旗
  draw.content(P(460, 198), text(size: 11.2pt, weight: "bold")[High risk], anchor: "center")
  draw.line(P(400, 200), P(388, 200), stroke: (paint: black, thickness: 2pt))
  draw.line(P(388, 200), P(376, 205), P(388, 211), close: true, fill: c-flag, stroke: none)
  draw.content(P(742, 198), text(size: 11.2pt, weight: "bold")[Low risk], anchor: "center")

  // 菱形 1 → NO REFERRAL
  arr((693, 238), (824, 238))
  draw.content(P(720, 228), text(size: 8pt)[No], anchor: "center")
  // 菱形1 → 菱形2
  arr((583, 304), (583, 368))
  draw.content(P(600, 336), text(size: 8pt)[Yes], anchor: "center")
  // 菱形2 → Referral made
  arr((578, 501), (578, 564))
  draw.content(P(596, 530), text(size: 8pt)[Yes], anchor: "center")
  // 菱形2 → 私立/其他遗传服务
  seg(((468, 435), (350, 435), (350, 505)))
  arr((350, 495), (350, 507))
  // Referral made → 菱形3
  arr((581, 628), (581, 658))
  draw.content(P(598, 642), text(size: 8pt)[Yes], anchor: "center")
  // 菱形3 → Not seen
  arr((457, 740), (407, 740))
  draw.content(P(432, 730), text(size: 8pt)[No], anchor: "center")
  seg(((315, 770), (457, 770)))
  // 菱形3 → Seen at HCC
  arr((583, 822), (583, 960))
  draw.content(P(598, 888), text(size: 8pt)[Yes], anchor: "center")

  // ---------- 工作设想云朵（背景层，先于节点绘制） ----------
  cloud(270, 90, 130, 76, ("Clinicians thought", "there would", "be around 15-20", "patients"))
  droplets(((408, 128, 11), (424, 132, 8), (438, 136, 5)))
  cloud(175, 340, 155, 108, ("Clinicians thought", "there may be some", "patients who", "would attend", "private clinics"))
  droplets(((268, 455, 10), (280, 464, 7), (291, 471, 5)))
  cloud(160, 710, 160, 110, ("Clinicians thought", "there may be some", "patients who", "would not attend"))
  droplets(((322, 672, 10), (336, 676, 7), (349, 679, 5)))
  cloud(1020, 300, 120, 92, ("Clinicians thought", "only 1 or 2 would", "be missed"))
  droplets(((938, 286, 10), (924, 294, 7), (911, 302, 5)))
  cloud(1070, 530, 135, 118, ("Clinicians thought", "referrals could be", "made up to 18", "months after", "surgery"))
  droplets(((860, 532, 10), (846, 540, 7), (833, 548, 5)))
  cloud(960, 850, 160, 98, ("Clinicians thought", "there was a wait", "list to be seen"))
  droplets(((892, 790, 10), (879, 798, 7), (866, 806, 5)))

  // ---------- 流程节点 ----------
  gbox(486, 48, 700, 98, ("Screening test",))
  gbox(826, 212, 1008, 274, ("NO REFERRAL",))
  diamond(583, 238, 110, 66, ("Refer to", "genetics", "service?"))
  diamond(578, 435, 110, 66, ("Patient agrees", "to referral"))
  gbox(225, 505, 475, 618, ("Referral to a private", "clinic or another public", "genetics service"))
  wbox(510, 566, 652, 628, ("Referral made", "to HCC"), bold: true)
  diamond(583, 740, 126, 82, ("Patient attends", "appointment at HCC"))
  wbox(315, 748, 405, 792, ("Not seen",))
  gbox(506, 962, 670, 1015, ("Seen at HCC",))

  // ---------- 计数圆与时间数据圆 ----------
  cnum(543, 131, 27, [16])
  cnum(971, 131, 27, [119])
  cnum(624, 302, 27, [2])
  cnum(855, 282, 27, [14])
  cnum(183, 522, 27, [0])
  cnum(720, 547, 27, [2])
  cnum(773, 547, 38, [\<14#linebreak()days], fill: c-yellow)
  cnum(436, 672, 27, [0])
  cnum(768, 772, 27, [2])
  cnum(846, 772, 38, [\<5#linebreak()days], fill: c-yellow)

  // ---------- 图例 ----------
  draw.rect(P(85, 1045), P(600, 1296), fill: white, stroke: (paint: black, thickness: 1.6pt))
  draw.content(P(110, 1080), text(size: 10pt, weight: "bold")[Key:], anchor: "west")
  // 云朵图例
  cloud(185, 1195, 82, 52, ("Work as", "imagined"))
  // 小气泡
  droplets(((238, 1088, 5), (246, 1074, 7), (254, 1058, 9)))
  // 起止框图例
  gbox(318, 1058, 505, 1116, ("Start/End of", "Process"))
  // 患者数圆
  cnum(368, 1228, 40, [No. of#linebreak()patients], size: 6.6pt)
  // 时间数据圆
  cnum(505, 1228, 40, [Time#linebreak()data], fill: c-yellow, size: 6.6pt)
})
