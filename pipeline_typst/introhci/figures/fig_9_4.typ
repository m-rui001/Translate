// ============================================================
// 图 9.4 —— (a) Office 助手 Clippy 的对话气泡与“Yes / No”按钮；
//             (b) 贴在人脸模型上的假眼与旁边的 Logitech 摄像头照片
// 原图：figures/fig_9_4.png（1181×567 px）；坐标系沿用原图像素（y 向下）
// (b) 照片为简化矢量插画重绘
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1181
#let H = 567
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1c1c1c")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en", size: 15pt)

// Catmull 平滑
#let smooth(c, n: 10) = {
  let out = ()
  let m = c.len()
  for i in range(m - 1) {
    let p0 = if i == 0 { c.at(0) } else { c.at(i - 1) }
    let p1 = c.at(i)
    let p2 = c.at(i + 1)
    let p3 = if i + 2 < m { c.at(i + 2) } else { c.at(i + 1) }
    for k in range(n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push(P(x, y))
    }
  }
  out.push(P(c.last().at(0), c.last().at(1)))
  out
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) Clippy 对话 =================
  draw.content(P(10, 26), anchor: "west", text(size: 15.5pt)[(a)])
  // 对话气泡（圆角矩形 + 下方尖角）
  draw.rect(P(10, 46), P(455, 320), radius: 22 * u, fill: rgb("#fdfbd4"),
    stroke: (paint: ink, thickness: 4pt))
  draw.line(P(250, 314), P(268, 362), P(282, 312), fill: rgb("#fdfbd4"), stroke: none, close: true)
  draw.line(P(250, 316), P(268, 362), stroke: (paint: ink, thickness: 4pt))
  draw.line(P(268, 362), P(282, 316), stroke: (paint: ink, thickness: 4pt))
  // 气泡文字
  let bl(x, y, s) = draw.content(P(x, y), anchor: "west", text(size: 12.6pt)[#s])
  bl(24, 96, [嗨！我是 Clippy，你的办公])
  bl(24, 132, [助手。今天需要])
  bl(24, 168, [帮助吗？])
  // 按钮
  let btn(x0, x1, s) = {
    draw.rect(P(x0, 248), P(x1, 300), radius: 4 * u, fill: white,
      stroke: (paint: ink, thickness: 3.6pt))
    draw.content(P((x0 + x1) / 2, 274), anchor: "center", text(size: 12.6pt)[#s])
  }
  btn(28, 184, [是])
  btn(276, 438, [否])

  // 便签纸（倾斜）
  draw.line(P(250, 392), P(436, 368), P(482, 512), P(292, 540),
    fill: rgb("#e8efb4"), stroke: (paint: rgb("#b8c08a"), thickness: 2pt), close: true)
  for (k) in range(6) {
    draw.line(P(258 + k * 8, 412 + k * 12), P(430 + k * 8, 388 + k * 12),
      stroke: (paint: rgb("#cdd89a"), thickness: 1.6pt))
  }
  // 回形针角色（蓝色粗线，内圈 + 眼睛）
  let clip-st = (paint: rgb("#5a6a9a"), thickness: 6pt, join: "round")
  draw.line(..smooth(((290, 400), (275, 372), (292, 342), (322, 335), (345, 350), (352, 390),
    (350, 440), (335, 490), (318, 520), (298, 520), (288, 490), (290, 440), (295, 395), (305, 362),
    (322, 356), (336, 370), (338, 420), (330, 470))), stroke: clip-st)
  // 两只大眼睛
  for (ex, ey, r) in ((292, 384, 13), (340, 414, 13)) {
    draw.circle(P(ex, ey), radius: r * u, fill: white, stroke: (paint: rgb("#4a5a8a"), thickness: 2.4pt))
    draw.circle(P(ex + 2, ey + 1), radius: 5 * u, fill: rgb("#2a3a5a"))
  }
  // 眼镜架/眉线
  draw.line(P(280, 384), P(340, 380), stroke: (paint: rgb("#4a5a8a"), thickness: 2.4pt))

  // ================= (b) 假眼与摄像头 =================
  draw.content(P(465, 26), anchor: "west", text(size: 15.5pt)[(b)])
  draw.rect(P(486, 56), P(1175, 540), fill: rgb("#e8e8ec"), stroke: (paint: ink, thickness: 4pt))
  // 浅色背景渐变（几条水平淡带）
  draw.rect(P(488, 58), P(1173, 200), fill: rgb("#eeeeef"), stroke: none)
  draw.rect(P(488, 400), P(1173, 538), fill: rgb("#e2e2e6"), stroke: none)

  // 黑色底座
  draw.rect(P(542, 404), P(858, 538), fill: rgb("#151515"), stroke: (paint: rgb("#333333"), thickness: 2pt))
  draw.line(P(542, 404), P(850, 390), stroke: (paint: rgb("#333333"), thickness: 3pt))

  // 假眼皮肤块（粉肤色不规则块）
  let face = ((560, 205), (640, 160), (720, 142), (790, 160), (812, 230), (808, 320),
    (790, 400), (740, 448), (680, 470), (612, 448), (566, 380), (552, 290))
  draw.line(..smooth(face), fill: rgb("#e6c2b0"), stroke: (paint: rgb("#c99a86"), thickness: 2pt), close: true)
  // 眉毛（深棕色）
  draw.line(..smooth(((650, 255), (700, 225), (760, 218), (802, 240), (790, 255), (740, 240), (690, 250), (658, 270))),
    fill: rgb("#6a4a3a"), stroke: none, close: true)
  // 眼眶与眼睑
  draw.line(..smooth(((640, 322), (678, 290), (728, 286), (774, 308), (780, 336),
    (750, 364), (704, 374), (664, 358))), fill: rgb("#f4e6dc"),
    stroke: (paint: rgb("#8a6a5a"), thickness: 2.4pt), close: true)
  // 虹膜、瞳孔、高光
  draw.circle(P(714, 330), radius: 27 * u, fill: rgb("#6a7a8a"), stroke: (paint: rgb("#3a4a5a"), thickness: 2pt))
  draw.circle(P(714, 330), radius: 14 * u, fill: rgb("#141414"))
  draw.circle(P(704, 320), radius: 6 * u, fill: white)
  // 眼睑线（上下）
  draw.line(..smooth(((646, 318), (686, 296), (736, 296), (778, 320), (770, 340), (730, 362), (684, 362), (654, 340))),
    stroke: (paint: rgb("#7a5a4a"), thickness: 2pt))
  for (k) in range(7) {
    draw.line(P(648 + k * 18, 320 - k * 2), P(640 + k * 18, 306 - k * 2),
      stroke: (paint: rgb("#5a4a3a"), thickness: 1.4pt))
  }

  // 摄像头（右侧）
  // 支架
  draw.line(P(965, 392), P(1080, 392), P(1072, 432), P(978, 432),
    fill: rgb("#2a2a2e"), stroke: (paint: rgb("#111111"), thickness: 2pt), close: true)
  draw.rect(P(956, 430), P(1092, 474), radius: 6 * u, fill: rgb("#1c1c20"), stroke: rgb("#111111"))
  // 机身
  draw.rect(P(932, 288), P(1108, 392), radius: 16 * u, fill: rgb("#1c1c20"),
    stroke: (paint: rgb("#0e0e10"), thickness: 2.4pt))
  draw.rect(P(940, 300), P(1000, 380), radius: 10 * u, fill: rgb("#3a3a40"), stroke: none)
  draw.rect(P(1040, 292), P(1098, 388), radius: 10 * u, fill: rgb("#3a3a40"), stroke: none)
  // 镜头
  draw.circle(P(1018, 338), radius: 34 * u, fill: rgb("#151518"), stroke: (paint: rgb("#4a4a50"), thickness: 3pt))
  draw.circle(P(1018, 338), radius: 22 * u, fill: rgb("#25252a"), stroke: (paint: rgb("#5a5a60"), thickness: 2pt))
  draw.circle(P(1018, 338), radius: 8 * u, fill: rgb("#55555c"))
  draw.content(P(1068, 362), anchor: "center", text(size: 6.4pt, fill: white)[logitech])
  // 线缆
  draw.line(..smooth(((1108, 350), (1140, 340), (1160, 350), (1175, 366))),
    stroke: (paint: rgb("#222222"), thickness: 4pt, join: "round"))
}, length: 1cm)
