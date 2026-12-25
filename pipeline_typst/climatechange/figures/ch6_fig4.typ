// =====================================================================
// 图 6-4 —— 四类板块边界三维示意图
// 原图：figures/ch6_fig4.png（886×1223）
// a) 离散边界（洋中脊）；b) 会聚边界—俯冲；c) 会聚边界—陆陆碰撞；
// d) 转换边界。块体为轴测示意，层色：地壳粉白、岩石圈浅橙、软流圈粉红。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 886
#let H = 1223
#let kit = kit(W, H, wcm: 11.0)
#let (P, rect, ln, txt, pl, curve) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.curve)
#let u = kit.u

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.6pt, lang: "zh", region: "cn")

#let c-crust = rgb("#f6ece6")
#let c-lith = rgb("#f4bd9a")
#let c-asth = rgb("#f5c6cf")
#let c-magma = rgb("#d92b2b")
#let c-edge = rgb("#1a1a1a")
#let c-side = rgb("#e8a58f")

// 方向箭头（白填充黑边大箭头）
#let blockarrow(x, y, dx, dy, w: 12) = {
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L
  let uy = dy / L
  let px = -uy
  let py = ux
  let hw = w / 2
  let hl = w * 0.85
  let bx = x
  let by = y
  let tx = x + dx
  let ty = y + dy
  let mx = tx - ux * hl
  let my = ty - uy * hl
  let pts = ((bx + px * hw, by + py * hw), (mx + px * hw, my + py * hw), (mx + px * hw * 1.9, my + py * hw * 1.9), (tx, ty), (mx - px * hw * 1.9, my - py * hw * 1.9), (mx - px * hw, my - py * hw), (bx - px * hw, by - py * hw))
  pl(pts, fill: white, stroke: st(c-edge, 1.3pt), close: true)
}

// 云朵（火山灰）示意
#let cloud(x, y, r) = {
  for (dx, dy, rr) in ((0, 0, r), (-r * 0.8, r * 0.15, r * 0.75), (r * 0.8, r * 0.15, r * 0.75), (-r * 0.3, -r * 0.5, r * 0.7), (r * 0.35, -r * 0.45, r * 0.65)) {
    draw.circle(P(x + dx, y + dy), radius: rr * u, fill: rgb("#bdbdbd"), stroke: st(luma(80), 0.6pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // =================== a) 离散边界 ===================
  // 右侧面
  pl(((298, 118), (362, 62), (362, 232), (298, 288)), fill: c-side, stroke: st(c-edge, 1.4pt), close: true)
  // 前面剖面
  pl(((26, 118), (298, 118), (298, 288), (26, 288)), fill: c-crust, stroke: st(c-edge, 1.4pt), close: true)
  // 前面分层：上地幔（橙）与软流圈（粉）
  pl(((26, 190), (120, 170), (150, 205), (200, 205), (230, 170), (298, 185), (298, 288), (26, 288)), fill: c-asth, stroke: none, close: true)
  pl(((26, 158), (110, 150), (135, 172), (150, 196), (200, 196), (215, 172), (245, 150), (298, 158), (298, 188), (230, 170), (200, 205), (150, 205), (120, 170), (26, 190)), fill: c-lith, stroke: st(c-edge, 1.0pt), close: true)
  // 中央岩浆通道
  pl(((148, 288), (156, 230), (164, 200), (174, 200), (178, 230), (186, 288)), fill: rgb("#f08a8a"), stroke: st(c-magma, 0.8pt), close: true)
  pl(((158, 200), (168, 172), (178, 200), (168, 224)), fill: c-magma, stroke: none, close: true)
  draw.circle(P(168, 246), radius: 10 * u, fill: c-magma, stroke: none)
  // 顶部面（两板块向两侧分开，中央裂谷）
  pl(((26, 118), (90, 62), (362, 62), (298, 118)), fill: c-crust, stroke: st(c-edge, 1.4pt), close: true)
  pl(((26, 118), (150, 196), (168, 170), (90, 62)), fill: c-crust, stroke: st(c-edge, 1.2pt), close: true)
  pl(((168, 170), (200, 196), (298, 118), (362, 62), (362, 62), (240, 62)), fill: c-crust, stroke: st(c-edge, 1.2pt), close: true)
  // 中央裂谷阴影线
  draw.line(P(160, 185), P(168, 170), P(176, 185), stroke: st(c-edge, 1.2pt))
  // 分离箭头
  blockarrow(135, 120, -55, 20, w: 15)
  blockarrow(215, 115, 80, -12, w: 15)
  // 岩浆小箭头
  for (x, y, dx, dy) in ((135, 240, -14, -12), (200, 240, 14, -12), (168, 235, 0, -16)) {
    ln((x, y), (x + dx, y + dy), stroke: st(c-edge, 1.2pt), mark: (end: "stealth", scale: 0.5, fill: c-edge))
  }
  txt(430, 44, [a) 离散边界], size: 14pt, anchor: "west")

  // =================== b) 会聚边界—俯冲 ===================
  // 右侧面
  pl(((300, 400), (362, 345), (362, 540), (300, 595)), fill: c-side, stroke: st(c-edge, 1.4pt), close: true)
  // 前面剖面
  pl(((26, 400), (300, 400), (300, 595), (26, 595)), fill: c-crust, stroke: st(c-edge, 1.4pt), close: true)
  // 俯冲板片（左侧向右下倾斜插入）
  pl(((26, 470), (150, 470), (300, 560), (300, 595), (255, 595), (150, 510), (26, 510)), fill: c-lith, stroke: st(c-edge, 1.2pt), close: true)
  // 上覆板块底部岩石圈
  pl(((190, 470), (300, 470), (300, 560), (260, 548)), fill: c-lith, stroke: none)
  // 软流圈与岩浆
  pl(((26, 510), (150, 510), (255, 595), (26, 595)), fill: c-asth, stroke: none, close: true)
  pl(((182, 470), (190, 420), (198, 470), (190, 490)), fill: c-magma, stroke: none, close: true)
  pl(((55, 510), (70, 480), (85, 510), (70, 530)), fill: c-magma, stroke: none, close: true)
  // 顶部面
  pl(((26, 400), (90, 345), (362, 345), (300, 400)), fill: c-crust, stroke: st(c-edge, 1.4pt), close: true)
  pl(((150, 470), (214, 415), (300, 400), (190, 470)), fill: c-lith, stroke: st(c-edge, 1.0pt), close: true)
  // 海沟线（两板块交界，带小齿）
  draw.line(P(150, 470), P(214, 415), stroke: st(c-edge, 1.6pt))
  for i in range(7) {
    let t = i / 6.0
    let x = 150 + (214 - 150) * t
    let y = 470 + (415 - 470) * t
    ln((x, y), (x + 8, y + 2), stroke: st(c-edge, 1.0pt))
  }
  // 火山与灰云
  for (vx, vy, s) in ((170, 450, 1.0), (120, 458, 0.9), (75, 468, 0.8)) {
    pl(((vx, vy + 10 * s), (vx + 16 * s, vy - 20 * s), (vx + 32 * s, vy + 10 * s)), fill: rgb("#f0a060"), stroke: st(c-edge, 1.0pt), close: true)
    cloud(vx + 10 * s, vy - 38 * s, 12 * s)
  }
  // 板块运动箭头
  blockarrow(130, 408, -48, 8, w: 14)
  blockarrow(255, 392, 60, -18, w: 14)
  // 地震 x 标记
  for (x, y) in ((92, 508), (100, 518), (108, 528), (116, 538), (90, 548)) {
    ln((x - 4, y - 4), (x + 4, y + 4), stroke: st(c-edge, 1.6pt))
    ln((x - 4, y + 4), (x + 4, y - 4), stroke: st(c-edge, 1.6pt))
  }
  ln((140, 595), (125, 545), stroke: st(c-edge, 1.0pt))
  txt(95, 618, [地震], size: 10pt)
  ln((140, 612), (160, 590), stroke: st(c-edge, 1.0pt))
  txt(430, 372, [b) 汇聚边界], size: 14pt, anchor: "west")
  txt(470, 432, [俯冲], size: 14pt, anchor: "west")

  // =================== c) 会聚边界—陆陆碰撞 ===================
  // 块体顶面（透视）带山脉
  pl(((26, 740), (100, 690), (490, 690), (500, 740)), fill: c-lith, stroke: st(c-edge, 1.4pt), close: true)
  // 顶部山脉（锯齿状）
  let mts = ((175, 720), (200, 676), (220, 704), (245, 662), (270, 698), (295, 668), (320, 704), (345, 672), (370, 706), (395, 680), (420, 716), (450, 690), (480, 720))
  pl(mts, fill: rgb("#e8d8c8"), stroke: st(c-edge, 1.4pt), close: true)
  // 前面剖面（加厚陆壳根）
  pl(((26, 740), (500, 740), (500, 900), (26, 900)), fill: c-crust, stroke: st(c-edge, 1.4pt), close: true)
  // 加厚地壳（棕色根下垂）
  pl(((26, 740), (500, 740), (500, 800), (420, 800), (380, 860), (320, 880), (260, 860), (220, 810), (150, 800), (26, 800)), fill: rgb("#d9b99a"), stroke: st(c-edge, 1.2pt), close: true)
  // 岩石圈（浅橙）与软流圈（粉）
  pl(((26, 800), (150, 800), (220, 810), (260, 860), (320, 880), (380, 860), (420, 800), (500, 800), (500, 850), (430, 850), (380, 900), (320, 910), (260, 900), (210, 850), (140, 850), (26, 850)), fill: c-lith, stroke: st(c-edge, 1.0pt), close: true)
  pl(((26, 850), (140, 850), (210, 850), (260, 900), (320, 910), (380, 900), (430, 850), (500, 850), (500, 900), (26, 900)), fill: c-asth, stroke: none, close: true)
  // 碰撞箭头
  blockarrow(125, 750, 55, -8, w: 14)
  blockarrow(315, 752, -55, -8, w: 14)
  txt(215, 822, [大陆], size: 11pt, anchor: "west")
  txt(215, 845, [地壳], size: 11pt, anchor: "west")
  txt(45, 862, [岩石圈], size: 11pt, anchor: "west")
  txt(45, 892, [软流圈], size: 11pt, anchor: "west")
  txt(230, 690, [山脉], size: 11pt, angle: 52deg)
  txt(400, 715, [高], size: 10pt, angle: 90deg)
  txt(423, 718, [平台], size: 10pt, angle: 90deg)
  txt(430, 654, [c) 汇聚边界], size: 14pt, anchor: "west")
  txt(470, 714, [大陆—大陆], size: 14pt, anchor: "west")
  txt(470, 760, [碰撞], size: 14pt, anchor: "west")

  // =================== d) 转换边界 ===================
  // 右侧块体（右后错动）
  pl(((300, 935), (365, 880), (365, 1120), (300, 1175)), fill: c-crust, stroke: st(c-edge, 1.4pt), close: true)
  pl(((26, 1040), (140, 1040), (140, 1175), (26, 1175)), fill: c-crust, stroke: st(c-edge, 1.4pt), close: true)
  pl(((140, 1040), (300, 935), (365, 880), (365, 935), (300, 990), (140, 1095)), fill: c-side, stroke: st(c-edge, 1.4pt), close: true)
  // 左前块体（向下错动）
  pl(((26, 1000), (150, 1000), (300, 900), (365, 845), (365, 880), (300, 935), (140, 1040), (26, 1040)), fill: c-crust, stroke: st(c-edge, 1.4pt), close: true)
  pl(((26, 1000), (140, 1040), (140, 1175), (26, 1175)), fill: c-crust, stroke: st(c-edge, 1.4pt), close: true)
  // 左侧块体顶面
  pl(((26, 1000), (90, 950), (330, 800), (365, 845), (150, 970), (40, 1035)), fill: c-crust, stroke: st(c-edge, 1.4pt), close: true)
  // 分层：岩石圈/软流圈（底边）
  pl(((26, 1110), (140, 1110), (140, 1175), (26, 1175)), fill: c-lith, stroke: none, close: true)
  pl(((26, 1140), (140, 1140), (140, 1175), (26, 1175)), fill: c-asth, stroke: none, close: true)
  pl(((140, 1085), (300, 980), (365, 925), (365, 1030), (300, 1085), (140, 1175)), fill: c-lith, stroke: st(c-edge, 1.2pt), close: true)
  // 断层线（锯齿状，自左下到右上）
  draw.line(P(140, 1040), P(300, 935), P(365, 880), stroke: st(c-edge, 2.0pt, dash: "dashed"))
  // 地震星/点沿断层
  for (x, y) in ((150, 1025), (165, 1010), (182, 998), (200, 985), (218, 970), (235, 958), (252, 945)) {
    draw.circle(P(x, y), radius: 4.5 * u, fill: c-edge, stroke: none)
  }
  ln((45, 978), (150, 1025), stroke: st(c-edge, 1.2pt))
  txt(42, 966, [地震], size: 10pt, anchor: "west")
  // 剪切箭头（相反方向）
  blockarrow(100, 960, 55, -35, w: 15)
  blockarrow(250, 900, -55, 35, w: 15)
  txt(430, 1002, [d) 转换边界], size: 14pt, anchor: "west")
})
