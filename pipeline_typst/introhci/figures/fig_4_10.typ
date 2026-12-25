// ============================================================
// 图 4.10 —— 视觉搜索/分组示例：(a) 单个大框中的 7 行汽车；
//   (b)(c) 依次叠放并编号 1–4 的四个框，展示逐层揭示的汽车分组
// 原图：figures/fig_4_10.png（1523×443 px）；坐标系沿用原图像素（y 向下）
// 汽车以简化矢量小图标重绘（保留颜色与类型：轿车/两厢/敞篷）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1523
#let H = 443
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1c1c1c")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 14pt)

#let colmap = (
  red: rgb("#e0605a"),
  teal: rgb("#6fc2b8"),
  yellow: rgb("#f0d06a"),
  blue: rgb("#6a9fc8"),
)

// 简化小汽车（统一朝左）
#let car(cx, cy, col, kind: "sedan") = {
  let c = colmap.at(col)
  let ost = (paint: rgb("#555555"), thickness: 1.1pt)
  // 车身
  draw.rect(P(cx - 25, cy - 5), P(cx + 25, cy + 10), radius: 5 * u, fill: c, stroke: ost)
  if kind == "conv" {
    // 敞篷：倾斜风挡 + 防滚架
    draw.line(P(cx - 12, cy - 5), P(cx - 5, cy - 18), P(cx + 6, cy - 18), P(cx + 12, cy - 5),
      fill: rgb("#cfe8ee"), stroke: (paint: rgb("#555555"), thickness: 1.1pt), close: true)
    draw.line(P(cx + 4, cy - 18), P(cx + 10, cy - 24), stroke: (paint: rgb("#555555"), thickness: 1.6pt))
  } else {
    // 车顶与车窗
    draw.line(P(cx - 14, cy - 5), P(cx - 8, cy - 20), P(cx + 10, cy - 20), P(cx + 15, cy - 5),
      fill: c, stroke: ost, close: true)
    draw.rect(P(cx - 8, cy - 17), P(cx + 1, cy - 7), fill: rgb("#cfe8ee"), stroke: (paint: rgb("#555555"), thickness: 0.8pt))
    draw.rect(P(cx + 3, cy - 17), P(cx + 9, cy - 7), fill: rgb("#cfe8ee"), stroke: (paint: rgb("#555555"), thickness: 0.8pt))
  }
  // 车轮
  for (wx) in (cx - 14, cx + 14) {
    draw.circle(P(wx, cy + 11), radius: 6.5 * u, fill: rgb("#3a3a3a"))
    draw.circle(P(wx, cy + 11), radius: 2.6 * u, fill: rgb("#999999"))
  }
}
#let fbox(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: rgb("#444444"), thickness: 2.4pt))
}
#let badge(cx, cy, s) = {
  draw.circle(P(cx, cy), radius: 23 * u, fill: rgb("#111111"))
  draw.content(P(cx, cy), anchor: "center", text(size: 15pt, fill: white)[#s])
}
#let num(x, y, s) = {
  draw.content(P(x, y), anchor: "center", text(size: 24pt)[#s])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 单个大框 =================
  fbox(30, 28, 425, 436)
  badge(32, 30, [a])
  num(72, 400, [1])
  let rcolors = (
    (("red", "conv"), ("teal", "hatch"), ("yellow", "hatch"), ("teal", "hatch"), ("red", "conv")),
    (("blue", "sedan"), ("yellow", "hatch"), ("teal", "hatch"), ("red", "conv"), ("blue", "sedan")),
    (("yellow", "hatch"), ("red", "conv"), ("blue", "sedan"), ("yellow", "hatch"), ("teal", "hatch")),
    (("red", "conv"), ("blue", "sedan"), ("yellow", "hatch"), ("teal", "hatch"), ("red", "conv")),
    (("red", "conv"), ("blue", "sedan"), ("yellow", "hatch"), ("teal", "hatch")),
    (("blue", "sedan"), ("yellow", "hatch"), ("teal", "hatch"), ("blue", "sedan")),
    (("teal", "hatch"), ("blue", "sedan"), ("yellow", "hatch"), ("red", "conv")),
  )
  let cols5 = (88, 158, 228, 298, 368)
  let cols4 = (158, 228, 298, 368)
  for (ri, row) in rcolors.enumerate() {
    let yy = 68 + ri * 52
    let cols = if row.len() == 5 { cols5 } else { cols4 }
    for (ci, (c, k)) in row.enumerate() {
      car(cols.at(ci), yy, c, kind: k)
    }
  }

  // ================= (b) 四个叠放框 =================
  badge(522, 30, [b])
  // 框 1
  fbox(516, 40, 772, 216)
  num(545, 196, [1])
  car(562, 78, "blue", kind: "sedan")
  car(632, 78, "yellow", kind: "hatch")
  car(704, 78, "teal", kind: "hatch")
  car(545, 140, "yellow", kind: "hatch")
  // 框 2
  fbox(592, 104, 836, 286)
  num(612, 266, [2])
  car(648, 140, "red", kind: "conv")
  car(716, 140, "yellow", kind: "hatch")
  car(786, 140, "teal", kind: "hatch")
  car(625, 210, "teal", kind: "hatch")
  car(690, 210, "blue", kind: "sedan")
  car(752, 210, "red", kind: "conv")
  car(812, 210, "yellow", kind: "hatch")
  // 框 3
  fbox(668, 174, 908, 372)
  num(698, 352, [3])
  car(690, 232, "teal", kind: "hatch")
  car(752, 232, "blue", kind: "sedan")
  car(812, 232, "teal", kind: "hatch")
  car(872, 232, "yellow", kind: "hatch")
  car(782, 304, "red", kind: "conv")
  car(842, 304, "yellow", kind: "hatch")
  car(896, 304, "teal", kind: "hatch")
  // 框 4
  fbox(746, 244, 982, 438)
  num(772, 418, [4])
  car(812, 312, "yellow", kind: "hatch")
  car(872, 312, "blue", kind: "sedan")
  car(864, 376, "yellow", kind: "hatch")
  car(924, 376, "blue", kind: "sedan")

  // ================= (c) 四个叠放框（按颜色/类型分层） =================
  badge(1026, 30, [c])
  // 框 1：蓝色轿车
  fbox(1062, 40, 1318, 216)
  num(1090, 196, [1])
  car(1108, 78, "blue", kind: "sedan")
  car(1178, 78, "blue", kind: "sedan")
  car(1248, 78, "blue", kind: "sedan")
  car(1090, 140, "blue", kind: "sedan")
  // 框 2：红色敞篷 + 青色两厢
  fbox(1094, 104, 1382, 286)
  num(1152, 266, [2])
  car(1160, 140, "red", kind: "conv")
  car(1228, 140, "red", kind: "conv")
  car(1296, 140, "red", kind: "conv")
  car(1160, 202, "red", kind: "conv")
  car(1230, 238, "teal", kind: "hatch")
  car(1292, 238, "teal", kind: "hatch")
  car(1352, 238, "teal", kind: "hatch")
  // 框 3：更多青色两厢
  fbox(1160, 176, 1456, 374)
  num(1238, 354, [3])
  car(1240, 242, "teal", kind: "hatch")
  car(1300, 242, "teal", kind: "hatch")
  car(1360, 242, "teal", kind: "hatch")
  car(1240, 304, "teal", kind: "hatch")
  car(1300, 342, "yellow", kind: "hatch")
  car(1360, 342, "yellow", kind: "hatch")
  car(1420, 342, "yellow", kind: "hatch")
  // 框 4：黄色两厢
  fbox(1300, 246, 1520, 438)
  num(1340, 418, [4])
  car(1348, 278, "yellow", kind: "hatch")
  car(1408, 278, "yellow", kind: "hatch")
  car(1468, 278, "yellow", kind: "hatch")
  car(1348, 340, "yellow", kind: "hatch")
  car(1408, 340, "yellow", kind: "hatch")
  car(1468, 340, "yellow", kind: "hatch")
  car(1408, 400, "yellow", kind: "hatch")
  car(1468, 400, "yellow", kind: "hatch")
}, length: 1cm)
