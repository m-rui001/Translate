// =====================================================================
// 图 5.2 —— 安全文化的八个维度
// 原图：fig5.2.png（934×636 px）
// 中央圆形（原图为医患沟通照片，此处以矢量示意重绘）外接八条彩色波浪
// 连线，对应八个色块：Open disclosure、Non-hierarchical、Data、
// Systems-thinking、Blame-free、Patient-centred、Human factors、
// Risk awareness。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let PW = 934
#let PH = 636
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 9.4pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 三次 Bezier 采样折线
#let bez(p0, p1, p2, p3, n: 30) = {
  let out = ()
  for i in range(0, n + 1) {
    let t = i / n; let mt = 1 - t
    let x = mt*mt*mt*p0.at(0) + 3*mt*mt*t*p1.at(0) + 3*mt*t*t*p2.at(0) + t*t*t*p3.at(0)
    let y = mt*mt*mt*p0.at(1) + 3*mt*mt*t*p1.at(1) + 3*mt*t*t*p2.at(1) + t*t*t*p3.at(1)
    out.push(P(x, y))
  }
  out
}
// 彩色波浪连线
#let wave(p0, p1, p2, p3, col, w: 3pt) = {
  draw.line(..bez(p0, p1, p2, p3), stroke: (paint: col, thickness: w))
}
// 彩色标签框
#let boxlbl(x1, y1, x2, y2, col, lines, tcol: white) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: col, stroke: none)
  let cx = (x1 + x2) / 2
  let cy = (y1 + y2) / 2
  let y0 = cy - (lines.len() - 1) * 13
  for (i, ln) in lines.enumerate() {
    draw.content(P(cx, y0 + i * 26), text(fill: tcol, size: 10.2pt)[#ln], anchor: "center")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ================= 中央圆形：医患沟通场景（矢量示意） =================
  let cc = P(460, 318)
  let R = 145 * u
  draw.clip({ draw.circle(cc, radius: R, fill: white, stroke: none) }, {
    // 背景
    draw.rect(P(300, 160), P(620, 480), fill: rgb("#e9e6df"), stroke: none)
    // 左上监护仪
    draw.rect(P(398, 215), P(505, 268), fill: rgb("#d8d8d8"), stroke: (paint: rgb("#777777"), thickness: 1.4pt))
    draw.rect(P(408, 224), P(495, 258), fill: rgb("#f2f2f2"), stroke: none)
    draw.line(P(420, 240), P(440, 240), P(448, 230), P(456, 248), P(464, 238), P(482, 238),
      stroke: (paint: rgb("#555555"), thickness: 1.5pt))
    // 病床与白色床单
    draw.line(P(330, 400), P(600, 385), P(610, 435), P(340, 452), close: true, fill: rgb("#fbfbfb"), stroke: (paint: rgb("#777777"), thickness: 1.4pt))
    // 患者（躺卧，肤色头部与手臂）
    draw.circle(P(430, 385), radius: (20 * u, 17 * u), fill: rgb("#e7b58f"), stroke: (paint: rgb("#8a6a52"), thickness: 1pt))
    draw.line(P(452, 392), P(520, 405), P(535, 420), P(455, 412), close: true, fill: rgb("#e7b58f"), stroke: none)
    // 床单褶皱线
    draw.line(P(500, 392), P(540, 420), stroke: (paint: rgb("#b0b0b0"), thickness: 1.2pt))
    draw.line(P(550, 388), P(575, 430), stroke: (paint: rgb("#b0b0b0"), thickness: 1.2pt))
    // 医生（左侧，白大褂、灰发、低头查看）
    draw.line(P(370, 430), P(405, 300), P(470, 290), P(485, 430), P(455, 442), P(440, 360), P(405, 442),
      close: true, fill: rgb("#fdfdfd"), stroke: (paint: rgb("#888888"), thickness: 1.3pt))
    // 内搭与领带
    draw.line(P(425, 305), P(438, 305), P(440, 350), P(432, 360), P(424, 350), close: true, fill: rgb("#b04a55"), stroke: none)
    // 头部与灰发
    draw.circle(P(425, 280), radius: (26 * u, 30 * u), fill: rgb("#eab78f"), stroke: (paint: rgb("#8a6a52"), thickness: 1.2pt))
    draw.line(P(398, 278), P(400, 258), P(425, 248), P(450, 258), P(452, 280), P(445, 268), P(425, 262), P(405, 268),
      close: true, fill: rgb("#c9c6bf"), stroke: (paint: rgb("#8f8c86"), thickness: 1pt))
    // 眼镜与听诊器
    draw.line(P(414, 284), P(428, 284), stroke: (paint: rgb("#333333"), thickness: 1.2pt))
    draw.line(P(432, 284), P(446, 284), stroke: (paint: rgb("#333333"), thickness: 1.2pt))
    draw.line(P(420, 320), P(418, 352), P(430, 372), P(448, 360), P(446, 330),
      stroke: (paint: rgb("#333333"), thickness: 2pt))
    // 右侧护士（深发、白衣）
    draw.line(P(530, 430), P(545, 315), P(590, 305), P(602, 430), close: true,
      fill: rgb("#f4f4f6"), stroke: (paint: rgb("#8a8a8a"), thickness: 1.2pt))
    draw.circle(P(570, 286), radius: (22 * u, 26 * u), fill: rgb("#e6b28c"), stroke: (paint: rgb("#8a6a52"), thickness: 1pt))
    draw.line(P(548, 286), P(552, 260), P(575, 250), P(595, 262), P(596, 292), P(590, 268), P(570, 262), P(552, 272),
      close: true, fill: rgb("#3a2a22"), stroke: none)
    // 手部（轻触患者）
    draw.circle(P(452, 400), radius: (13 * u, 9 * u), fill: rgb("#eab78f"), stroke: none)
    draw.circle(P(515, 390), radius: (11 * u, 8 * u), fill: rgb("#e6b28c"), stroke: none)
  }, mode: "inside")
  draw.circle(cc, radius: R, fill: none, stroke: (paint: black, thickness: 3pt))

  // ================= 八条波浪连线 =================
  wave((470, 172), (500, 140), (420, 130), (455, 98), rgb("#1b8ec4"))
  wave((326, 230), (285, 170), (275, 215), (238, 162), rgb("#8c8c8c"))
  wave((578, 235), (625, 195), (625, 190), (682, 168), rgb("#6a2c91"))
  wave((318, 340), (270, 300), (230, 380), (180, 330), rgb("#d8231c"))
  wave((604, 350), (650, 390), (680, 305), (770, 350), rgb("#b2a27c"))
  wave((350, 395), (300, 430), (270, 370), (245, 480), rgb("#2f5b9a"))
  wave((498, 462), (525, 510), (425, 500), (466, 542), rgb("#19a35a"))
  wave((560, 458), (610, 480), (600, 535), (678, 520), rgb("#71973c"))

  // ================= 八个彩色标签框 =================
  boxlbl(340, 12, 586, 96, rgb("#f5b31c"), ("Open disclosure", "culture"), tcol: black)
  boxlbl(54, 82, 230, 208, rgb("#8c8c8c"), ("Non-", "hierarchical", "culture"))
  boxlbl(684, 124, 846, 206, rgb("#6a2c91"), ("Data", "culture"))
  boxlbl(8, 282, 177, 408, rgb("#d8231c"), ("Systems-", "thinking", "culture"))
  boxlbl(772, 300, 928, 422, rgb("#b2a27c"), ("Blame-", "free", "culture"), tcol: black)
  boxlbl(68, 464, 222, 588, rgb("#2f5b9a"), ("Patient-", "centred", "culture"))
  boxlbl(362, 544, 584, 628, rgb("#19a35a"), ("Human factors", "culture"))
  boxlbl(680, 496, 914, 584, rgb("#71973c"), ("Risk awareness", "culture"))
})
