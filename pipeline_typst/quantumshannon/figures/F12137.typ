// F12137：经典码字集合（A、B 两面板）分别与 Bob / Eve 的典型子空间关系示意
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 1027 / 1832, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 1832
#let H = 1027
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt

#let ink = rgb("#111111")
#let teal = rgb("#2f8f8f")
#let pink = rgb("#e39a9a")
#let pinkline = rgb("#c06060")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 30, fnt: "Times New Roman", anchor: "center") = draw.content(
  P(x, y), anchor: anchor, text(font: fnt, size: L(sz), fill: ink, body)
)
#let TA(x, y, body, sz: 30, anchor: "center") = T(x, y, body, sz: sz, fnt: "Arial", anchor: anchor)

// 带阴影的圆角矩形
#let RBox(x0, y0, x1, y1, fill: white, stroke: ink, sw: 6, r: 24, shadow: true) = {
  if shadow { draw.rect(P(x0 + 10, y0 + 10), P(x1 + 10, y1 + 10), fill: shd, stroke: none, radius: r * u * 1cm) }
  draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: (paint: stroke, thickness: L(sw)), radius: r * u * 1cm)
}
// 渐变锥形（由点展开到区间）
#let cone(x0, y0, y1a, y1b, x1, c0: rgb("#555555"), c1: rgb("#e8e8e8")) = {
  // 用若干细三角层模拟灰度渐变
  let n = 12
  for i in range(n) {
    let t0 = i / n
    let t1 = (i + 1) / n
    let yy0 = y1a + (y1b - y1a) * t0
    let yy1 = y1a + (y1b - y1a) * t1
    let tt2 = (t0 + t1) / 2
    let cl = color.mix((c0, 100% - tt2 * 100%), (c1, tt2 * 100%))
    draw.line(P(x0, y0), P(x1, yy0), P(x1, yy1), close: true, fill: cl, stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 标题 =====
  TA(585, 66, "经典码字集合", sz: 36)
  TA(1470, 22, "Bob 的典型子空间", sz: 36)
  TA(300, 1000, "Eve 的典型子空间", sz: 36)
  TA(1040, 1000, "Eve 的典型子空间", sz: 36)

  // ===== 顶部白色大框（含 A、B 两个子面板） =====
  RBox(283, 176, 886, 489, fill: white, stroke: ink, sw: 6, r: 20, shadow: true)
  RBox(328, 214, 550, 466, fill: white, stroke: teal, sw: 5, r: 16, shadow: false)
  RBox(623, 214, 840, 466, fill: white, stroke: teal, sw: 5, r: 16, shadow: false)
  TA(425, 195, "A", sz: 30)
  TA(730, 195, "B", sz: 30)

  // 码字点：A 面板 4 点，B 面板 4 点
  let Ad = ((386, 240), (516, 240), (386, 400), (516, 400))
  let Bd = ((677, 240), (794, 240), (677, 400), (794, 400))
  for (x, y) in Ad { draw.circle(P(x, y), radius: L(13), fill: ink, stroke: none) }
  for (x, y) in Bd { draw.circle(P(x, y), radius: L(13), fill: ink, stroke: none) }

  // ===== Bob 典型子空间（右侧青绿大框 + 8 个小格） =====
  RBox(1206, 61, 1830, 611, fill: rgb("#e9f5f5"), stroke: teal, sw: 6, r: 22, shadow: true)
  let cols = ((1240, 1478), (1547, 1786))
  let rows = ((89, 194), (213, 318), (340, 445), (469, 574))
  for (cx0, cx1) in cols {
    for (ry0, ry1) in rows {
      RBox(cx0, ry0, cx1, ry1, fill: rgb("#cfeeee"), stroke: teal, sw: 4, r: 12, shadow: false)
    }
  }

  // ===== B 右点 → Bob 子空间的灰度锥 =====
  cone(794, 240, 90, 200, 1206)
  cone(794, 400, 290, 400, 1206)

  // ===== Eve 左侧粉框 + 内部重叠圆角矩形 =====
  RBox(12, 695, 623, 950, fill: rgb("#fbeaea"), stroke: pinkline, sw: 5, r: 22, shadow: true)
  RBox(55, 760, 580, 840, fill: pink, stroke: pinkline, sw: 4, r: 20, shadow: false)
  RBox(45, 800, 380, 910, fill: pink, stroke: pinkline, sw: 4, r: 20, shadow: false)
  RBox(270, 720, 390, 925, fill: pink, stroke: pinkline, sw: 4, r: 20, shadow: false)

  // ===== Eve 右侧粉框 + 内部重叠圆角矩形 =====
  RBox(764, 695, 1390, 950, fill: rgb("#fbeaea"), stroke: pinkline, sw: 5, r: 22, shadow: true)
  RBox(810, 760, 1340, 840, fill: pink, stroke: pinkline, sw: 4, r: 20, shadow: false)
  RBox(800, 800, 1120, 910, fill: pink, stroke: pinkline, sw: 4, r: 20, shadow: false)
  RBox(1010, 720, 1130, 925, fill: pink, stroke: pinkline, sw: 4, r: 20, shadow: false)

  // ===== A 四点 → 左粉框的箭头 =====
  let al = ((145, 850), (390, 850), (200, 900), (435, 900))
  for i in range(4) {
    draw.line(P(Ad.at(i).at(0), Ad.at(i).at(1)), P(al.at(i).at(0), al.at(i).at(1)), stroke: (paint: ink, thickness: L(4.5)), mark: (end: "stealth", length: L(16), width: L(10)))
  }
  // ===== B 四点 → 右粉框的箭头 =====
  let bl = ((850, 850), (1150, 850), (920, 900), (1180, 900))
  for i in range(4) {
    draw.line(P(Bd.at(i).at(0), Bd.at(i).at(1)), P(bl.at(i).at(0), bl.at(i).at(1)), stroke: (paint: ink, thickness: L(4.5)), mark: (end: "stealth", length: L(16), width: L(10)))
  }
})
