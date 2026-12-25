// ============================================================
// 图 25.7 —— 手部力反馈装置的机械结构示意（上：多指组件分解图；
//             下：微伺服单元、棘轮、线性滑块与上下杆件）
// 原图：figures/fig_25_7.png（995×1244 px）；坐标系沿用原图像素（y 向下）
// 机械线描为简化矢量示意，保留全部部件标注与引线
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 995
#let H = 1244
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#222222")
#let st = (paint: ink, thickness: 1.5pt)
#let st2 = (paint: ink, thickness: 1.0pt)

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 13pt)

// 旋转矩形顶点（角度为屏幕角度，弧度）
#let rpts(cx, cy, w, h, a) = {
  let pts = ((-w / 2, -h / 2), (w / 2, -h / 2), (w / 2, h / 2), (-w / 2, h / 2))
  pts.map(((x, y)) => P(cx + x * calc.cos(a) - y * calc.sin(a), cy + x * calc.sin(a) + y * calc.cos(a)))
}
// 旋转矩形
#let rbox(cx, cy, w, h, a, fill: white) = {
  draw.line(..rpts(cx, cy, w, h, a), fill: fill, stroke: st, close: true)
}
// 从点 p1 到 p2 的粗杆（两端平齐的矩形）
#let bar(p1, p2, w, fill: white) = {
  let dx = p2.at(0) - p1.at(0)
  let dy = p2.at(1) - p1.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let a = calc.atan2(dy, dx)
  rbox((p1.at(0) + p2.at(0)) / 2, (p1.at(1) + p2.at(1)) / 2, len, w, a, fill: fill)
}

// 标注文字（左对齐）与引线
#let note(x, y, body, size: 13pt) = {
  draw.content(P(x, y), anchor: "west", text(size: size, fill: ink)[#body])
}
#let leader(a, b) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: ink, thickness: 1pt))
}

// 带齿的轮（棘轮/齿轮示意）：圆周上画短齿线
#let gear(cx, cy, r, teeth: 16) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: st)
  for i in range(teeth) {
    let a = i / teeth * 360deg
    let p1 = (cx + r * calc.cos(a), cy + r * calc.sin(a))
    let p2 = (cx + (r + 9) * calc.cos(a), cy + (r + 9) * calc.sin(a))
    draw.line(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), stroke: (paint: ink, thickness: 2.4pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上半部：三指力反馈组件 =================
  // 主控制器盒（倾斜的长方体板）
  draw.line(
    P(492, 252), P(636, 236), P(652, 388), P(506, 406),
    fill: white, stroke: st, close: true,
  )
  // 侧面厚度（右侧一条窄边）
  draw.line(P(636, 236), P(654, 250), P(668, 398), P(652, 388), fill: white, stroke: st, close: true)
  // 面板上的 4 个螺钉圆孔与中央矩形
  for (cx, cy) in ((540, 282), (604, 274), (546, 356), (610, 348)) {
    draw.circle(P(cx, cy), radius: 6 * u, fill: none, stroke: st2)
  }
  draw.line(P(572, 300), P(588, 298), P(592, 330), P(576, 332), fill: none, stroke: st2, close: true)

  // 三个指部组件（从右到左依次平移，沿 -28° 方向伸出）
  let arm(hc) = {
    let a = 28deg
    // 力反馈单元长方盒
    rbox(hc.at(0), hc.at(1), 118, 36, a, fill: white)
    draw.line(P(hc.at(0) - 26, hc.at(1) + 8), P(hc.at(0) + 46, hc.at(1) + 2), stroke: st2)
    // 连接杆（盒 → 指尖帽）
    let tipx = hc.at(0) - 112
    let tipy = hc.at(1) - 60
    bar((hc.at(0) - 54, hc.at(1) - 28), (tipx + 12, tipy + 8), 13, fill: white)
    // 指尖帽
    rbox(tipx, tipy, 22, 46, a, fill: white)
    // 与主控制器相连的下连杆
    bar((hc.at(0) + 46, hc.at(1) + 20), (hc.at(0) - 8, hc.at(1) + 105), 12, fill: white)
    // 盒体内部小圆
    draw.circle(P(hc.at(0) - 18, hc.at(1) + 2), radius: 6 * u, fill: none, stroke: st2)
  }
  arm((430, 168))
  arm((362, 252))
  arm((294, 336))
  // 各指部组件与主控制器之间的短连接杆
  bar((482, 196), (512, 278), 14, fill: white)
  bar((414, 280), (508, 336), 14, fill: white)
  bar((346, 364), (508, 394), 14, fill: white)
  // 三个臂靠控制器端的小联结块
  for (cx, cy, a) in ((470, 250, 28deg), (402, 334, 28deg), (334, 418, 28deg)) {
    rbox(cx, cy, 30, 30, a, fill: white)
  }

  // 拇指附加连杆（从主控制器底部向下弯折）
  bar((548, 408), (588, 486), 16, fill: white)
  rbox(600, 512, 66, 46, 82deg, fill: white)
  // 弯折的拇指杆：向左延伸，末端小帽
  bar((566, 548), (476, 540), 16, fill: white)
  bar((476, 540), (388, 566), 16, fill: white)
  rbox(360, 582, 24, 42, 100deg, fill: white)
  rbox(432, 528, 40, 34, -8deg, fill: white)

  // ---- 上半部标注与引线 ----
  note(612, 62, [力反馈单元])
  leader((604, 76), (505, 132))
  note(734, 232, [主控制器])
  note(734, 270, [])
  leader((708, 248), (652, 278))
  note(734, 414, [额外])
  note(734, 452, [连杆])
  note(734, 490, [（拇指用）])
  leader((722, 452), (618, 468))
  note(12, 384, [指套])
  leader((140, 370), (168, 312))
  note(110, 448, [下连接件])
  leader((228, 436), (322, 384))
  note(22, 508, [上连接件])
  leader((228, 520), (536, 500))
  leader((536, 500), (530, 408))

  // ================= 下半部：线性驱动与杆件 =================
  // 底座长导轨
  draw.line(P(252, 978), P(760, 1000), P(756, 1040), P(250, 1018), fill: white, stroke: st, close: true)
  draw.line(P(262, 996), P(742, 1016), stroke: st2)

  // 左上方杆 + 齿轮（旋转传感器处）
  bar((148, 878), (300, 952), 34, fill: white)
  draw.line(P(148, 878), P(184, 866), P(330, 936), P(300, 952), fill: white, stroke: st, close: true)
  gear(214, 930, 30, teeth: 14)
  draw.circle(P(214, 930), radius: 10 * u, fill: white, stroke: st2)

  // 微伺服单元（立方体盒）
  draw.line(P(322, 792), P(462, 786), P(496, 812), P(496, 902), P(356, 910), P(322, 884),
    fill: white, stroke: st, close: true)
  draw.line(P(322, 792), P(356, 818), P(496, 812), stroke: st2)
  draw.line(P(356, 818), P(356, 910), stroke: st2)
  // 伺服右侧阶梯块
  draw.line(P(462, 878), P(586, 870), P(600, 900), P(474, 916), fill: white, stroke: st, close: true)
  draw.line(P(586, 870), P(598, 884), P(610, 910), P(600, 900), stroke: st2)
  // 左侧圆筒（传动轴套）
  draw.circle(P(282, 940), radius: 26 * u, fill: white, stroke: st)
  draw.circle(P(282, 940), radius: 12 * u, fill: white, stroke: st2)

  // 线性滑块与弹簧/齿条
  draw.line(P(432, 956), P(714, 974), P(712, 1022), P(430, 1004), fill: white, stroke: st, close: true)
  // 中间一排小齿（正弦状）
  let teeth = ()
  for i in range(41) {
    let xx = 456 + i * 4.8
    let yy = 984 + i * 0.75 + 7 * calc.sin(i * 1.2)
    teeth.push(P(xx, yy))
  }
  draw.line(..teeth, stroke: st2)

  // 右侧棘轮
  gear(906, 990, 38, teeth: 16)
  draw.circle(P(906, 990), radius: 12 * u, fill: white, stroke: st2)
  // 制动滑块（棘轮左侧小方块）
  draw.line(P(760, 972), P(806, 972), P(806, 1030), P(760, 1030), fill: white, stroke: st, close: true)
  draw.circle(P(783, 1000), radius: 11 * u, fill: white, stroke: st2)

  // 下杆：自棘轮向右上延伸并折转
  bar((936, 950), (948, 972), 30, fill: white)
  draw.line(P(922, 930), P(950, 906), P(978, 944), P(990, 926), P(984, 1000), P(950, 1000),
    fill: white, stroke: st, close: true)
  leader((902, 930), (960, 890))
  leader((902, 930), (890, 990))

  // ---- 下半部标注与引线 ----
  note(294, 728, [微型伺服单元])
  leader((392, 744), (398, 786))
  note(620, 750, [棘轮])
  leader((678, 766), (690, 956))
  note(12, 810, [旋转传感器])
  leader((268, 824), (232, 900))
  note(90, 1084, [上杆])
  leader((170, 1066), (168, 950))
  note(296, 1156, [任意驱动])
  note(296, 1192, [机构，用于])
  note(296, 1228, [线性滑块])
  // 括号式双引线指向线性滑块底部
  draw.line(P(448, 1128), P(448, 1108), P(548, 1108), P(548, 1128), stroke: (paint: ink, thickness: 1pt))
  leader((498, 1128), (498, 1200))
  leader((448, 1108), (498, 1128))
  leader((548, 1108), (498, 1128))
  leader((448, 1108), (470, 1004))
  leader((548, 1108), (552, 1012))
  note(606, 1146, [止动滑块])
  leader((736, 1130), (740, 1030))
  note(752, 1122, [下杆])
  leader((860, 1096), (930, 1010))
}, length: 1cm)
