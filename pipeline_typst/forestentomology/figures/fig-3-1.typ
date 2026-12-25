// 图 3.1 森林生态系统各消费者类群所占比例（3D 饼图示意）
// 原图 904×432 px；使用屏幕坐标（y 向下），角度自正右方顺时针计
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 904
#let PH = 432
#let W = 11cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, lang: "zh", region: "cn")

// 饼图几何：顶面椭圆中心、半径、圆柱厚度
#let cx = 545
#let cy = 200
#let rx = 245
#let ry = 120
#let depth = 78

// 扇区（起始角,终止角,颜色），y 向下坐标系：0=右，90=下，180=左，270=上
#let slices = (
  (295, 360, rgb("#5B8FD9")),  // 脊椎动物（蓝，右上）
  (0,   95,  rgb("#F2A03D")),  // 昆虫（橙，右侧大扇区）
  (95,  140, rgb("#E6553D")),  // 其他节肢动物（红，下方）
  (140, 190, rgb("#C97BB5")),  // 其他无脊椎动物（紫，左下）
  (190, 193, rgb("#F4D03F")),  // 细菌、病毒…（极窄黄）
  (193, 195, rgb("#1E9E3E")),  // 藻类（极窄绿）
  (195, 240, rgb("#4CAF50")),  // 植物（绿，左上）
  (240, 268, rgb("#4FC3C7")),  // 真菌（青，上）
  (268, 295, rgb("#7FA8E8")),  // 脊椎动物（蓝，上偏右）
)

// 角度 → 顶面椭圆上的点
#let pt(ang, dy: 0) = {
  let a = ang * 1deg
  (cx + rx * calc.cos(a), cy + ry * calc.sin(a) + dy)
}

#context canvas({
  // 白色满幅底板，固定包围盒
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 先画圆柱侧壁：每个扇区位于下半部（0°≤θ≤180°）的弧段下移 depth ----
  for (a0, a1, col) in slices {
    // 处理跨越 360° 的扇区：拆成两段
    let segs = if a1 > 360 { ((a0, 360), (0, a1 - 360)) } else { ((a0, a1),) }
    for seg in segs {
      let lo = calc.max(seg.at(0), 0)
      let hi = calc.min(seg.at(1), 180)
      if hi > lo {
        let steps = calc.max(2, int((hi - lo) / 3))
        // 顶面弧上的点（从上向下）
        let top = ()
        for k in range(steps + 1) {
          let t = lo + (hi - lo) * k / steps
          let p = pt(t)
          top.push(p)
        }
        // 底部弧（反向闭合）
        let bot = ()
        for k in range(steps + 1) {
          let t = hi - (hi - lo) * k / steps
          let p = pt(t, dy: depth)
          bot.push(p)
        }
        let poly = ()
        for p in top { poly.push(P(p.at(0), p.at(1))) }
        for p in bot { poly.push(P(p.at(0), p.at(1))) }
        draw.line(..poly, close: true, fill: col.darken(28%), stroke: 0.8pt + rgb("#444444"))
      }
    }
  }

  // ---- 顶面各扇区 ----
  for (a0, a1, col) in slices {
    let segs = if a1 > 360 { ((a0, 360), (0, a1 - 360)) } else { ((a0, a1),) }
    for seg in segs {
      let steps = calc.max(2, int((seg.at(1) - seg.at(0)) / 3))
      let poly = ()
      // 从圆心出发
      poly.push(P(cx, cy))
      for k in range(steps + 1) {
        let t = seg.at(0) + (seg.at(1) - seg.at(0)) * k / steps
        let p = pt(t)
        poly.push(P(p.at(0), p.at(1)))
      }
      draw.line(..poly, close: true, fill: col, stroke: 0.8pt + rgb("#444444"))
    }
  }

  // ---- 引线与文字标签 ----
  // 左侧：藻类（折线指向极窄绿色扇区附近）
  draw.line(P(300, 182), P(268, 158), P(205, 136), stroke: 0.7pt)
  draw.content(P(195, 136), anchor: "east", text(size: 10pt)[藻类])
  // 左侧：细菌、病毒…
  draw.line(P(302, 190), P(280, 172), P(205, 174), stroke: 0.7pt)
  draw.content(P(195, 174), anchor: "east", text(size: 10pt)[细菌、病毒…])

  // 上方标签
  draw.content(P(315, 74), anchor: "south", text(size: 10pt)[植物])
  draw.content(P(500, 34), anchor: "south", text(size: 10pt)[真菌])
  draw.content(P(622, 34), anchor: "south", text(size: 10pt)[脊椎动物])
  // 右侧：昆虫（带浅灰底框）
  draw.rect(P(800, 132), P(876, 166), fill: rgb("#E6E6E6"), stroke: none)
  draw.content(P(838, 149), anchor: "center", text(size: 10pt)[昆虫])
  // 左下：其他无脊椎动物
  draw.content(P(210, 346), anchor: "east", text(size: 10pt)[其他无脊椎动物])
  // 底部：其他节肢动物
  draw.content(P(450, 412), anchor: "north", text(size: 10pt)[其他节肢动物])
})
