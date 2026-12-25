// 图 12-3　分支与瓶颈结构的频谱图对比（CeTZ 重绘）
// A：8 行频谱图（每行 4 个鸣唱片段；两个灰底方框标出分支/瓶颈示例）；
// B：Branch（Y 节点：一入三出）与 Bottleneck（X 节点：三入一出）结构示意；
// C：分支与瓶颈回放（Playback）的前后对比散点连线图。
// 注：A 中频谱音节为按原图分布绘制的矢量示意。
#import "@preview/cetz:0.5.3": canvas, draw
#import draw: *

#set page(width: 13cm, height: 343 / 562 * 13cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

#let W = 562
#let H = 343
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let g(v) = luma(calc.clamp(v, 0, 255) / 255 * 100%)

// 纺锤形音节
#let spindle(x, y0, y1, w: 1.5, col: 40, tilt: 1.0) = {
  let pts = ()
  for i in range(9) {
    let t = i / 8
    let ww = w * calc.sin(calc.pi * t) + 0.12
    let yy = y0 + (y1 - y0) * t
    let xx = x + tilt * (t - 0.5)
    pts.push(P(xx - ww, yy))
  }
  for i in range(9) {
    let t = 1 - i / 8
    let ww = w * calc.sin(calc.pi * t) + 0.12
    let yy = y0 + (y1 - y0) * t
    let xx = x + tilt * (t - 0.5)
    pts.push(P(xx + ww, yy))
  }
  line(..pts, close: true, fill: g(col), stroke: none)
}

#context canvas({
  rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ═══════════ 面板 A ═══════════
  content(P(2, 2), anchor: "north-west", text(size: 9pt)[A])
  // 两个灰底高亮方框
  rect(P(132, 2), P(190, 30), fill: g(205), stroke: none)
  rect(P(300, 211), P(355, 240), fill: g(205), stroke: none)

  // 边框与 8 行分隔线
  for r in range(1, 9) {
    line(P(22, r * 30), P(355, r * 30), stroke: 0.6pt + g(120))
  }
  line(P(22, 2), P(22, 240), stroke: 0.6pt + g(120))
  line(P(355, 2), P(355, 240), stroke: 0.6pt + g(120))
  line(P(22, 2), P(355, 2), stroke: 0.6pt + g(120))

  // 每行 4 个鸣唱片段：按行/片段用确定性函数布置音节簇
  let clusters = ((30, 112), (128, 212), (228, 292), (304, 350))
  for r in range(8) {
    let ytop = r * 30 + 3
    let ybot = r * 30 + 27
    let cy = r * 30 + 15
    for (ci, cl) in clusters.enumerate() {
      let (x0, x1) = cl
      // 每行每簇密度不同（空白/稀/密），模拟原图不同鸣唱结构
      let n = 5 + calc.rem(r * 5 + ci * 3 + (if r == 0 and ci == 2 { 1 } else { 0 }), 9)
      if r == 0 and ci == 2 { n = 4 }
      if r == 7 and ci == 2 { n = 4 }
      for k in range(n) {
        let t = (k + 0.5) / n
        let x = x0 + (x1 - x0) * t
        let ph = r * 1.7 + ci * 2.3 + k * 0.85
        let seglen = 4 + 3 * calc.abs(calc.sin(ph))
        let yy = cy - 9 * calc.sin(ph) * 0.6
        if calc.rem(k + r + ci, 4) == 0 {
          // 长水平颤音（一串细小竖纹）
          for j in range(5) {
            spindle(x - 5 + j * 2.2, yy - 2, yy + 2, w: 0.8, col: 55, tilt: 0.2)
          }
        } else {
          spindle(x, yy - seglen, yy + seglen, w: 1.3 + 0.6 * calc.abs(calc.sin(k + r)), col: 38 + 30 * calc.rem(k + ci, 3), tilt: 1.2 * calc.sin(k * 1.3 + r))
        }
      }
    }
  }
  content(P(12, 124), anchor: "center", angle: -90deg, text(size: 9pt)[频率（kHz）])
  content(P(352, 246), anchor: "north-east", text(size: 8pt)[时间（s）])

  // ═══════════ 面板 B ═══════════
  content(P(2, 266), anchor: "north-west", text(size: 9pt)[B])
  // 灰色圆形节点
  let node(x, y, r: 8.5) = circle(P(x, y), radius: r * u, fill: g(195), stroke: none)
  let arrow(x0, y0, x1, y1) = {
    let dx = x1 - x0
    let dy = y1 - y0
    let len = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / len
    let uy = dy / len
    // 线到目标圆边缘
    line(P(x0, y0), P(x1 - ux * 9, y1 - uy * 9), stroke: 0.7pt + black)
    // 箭头翼
    let bx = x1 - ux * 9
    let by = y1 - uy * 9
    let px = -uy
    let py = ux
    line(P(bx, by), P(bx - ux * 5 + px * 3, by - uy * 5 + py * 3), stroke: 0.7pt + black)
    line(P(bx, by), P(bx - ux * 5 - px * 3, by - uy * 5 - py * 3), stroke: 0.7pt + black)
  }

  // Branch 图：左节点 → Y → 三个输出
  content(P(127, 270), anchor: "center", text(size: 7.6pt)[分支])
  node(88, 306, r: 8); node(127, 306, r: 8); node(163, 282, r: 8); node(176, 306, r: 8); node(163, 330, r: 8)
  content(P(127, 306), anchor: "center", text(size: 8pt)[Y])
  arrow(96, 306, 119, 306)
  arrow(135, 303, 155, 289)
  arrow(135, 306, 168, 306)
  arrow(135, 309, 155, 323)

  // Bottleneck 图：三个输入 → X → 右节点
  content(P(250, 268), anchor: "center", text(size: 7.6pt)[瓶颈])
  node(214, 282, r: 8); node(204, 306, r: 8); node(214, 330, r: 8); node(250, 306, r: 8); node(286, 306, r: 8)
  content(P(250, 306), anchor: "center", text(size: 8pt)[X])
  arrow(220, 287, 242, 300)
  arrow(212, 306, 242, 306)
  arrow(220, 325, 242, 312)
  arrow(258, 306, 278, 306)

  // ═══════════ 面板 C ═══════════
  content(P(388, 2), anchor: "north-west", text(size: 9pt)[C])
  // 竖直双向箭头与标签
  line(P(433, 18), P(433, 132), stroke: 2.4pt + black)
  // 上箭头
  line(P(433, 16), P(427, 28), fill: black, stroke: 2.4pt + black)
  line(P(433, 16), P(439, 28), fill: black, stroke: 2.4pt + black)
  // 下箭头
  line(P(433, 134), P(427, 122), stroke: 2.4pt + black)
  line(P(433, 134), P(439, 122), stroke: 2.4pt + black)
  content(P(447, 36), anchor: "center", angle: 90deg, text(size: 8.2pt)[分支])
  content(P(447, 105), anchor: "center", angle: 90deg, text(size: 8.2pt)[瓶颈])

  // 左右两列三角点（y 像素）
  let ly = (172, 182, 192, 202, 218, 236, 252, 264, 274, 282)
  let ry = (24, 40, 54, 66, 80, 96, 116, 142, 230, 240)
  let perm = (8, 5, 9, 4, 6, 3, 7, 2, 0, 1)
  let tri(x, y) = {
    line(P(x - 3.5, y + 3), P(x + 3.5, y + 3), P(x, y - 3.5), close: true, fill: black, stroke: none)
  }
  for i in range(10) {
    let (lx, rx) = (478, 520)
    line(P(lx, ly.at(i)), P(rx, ry.at(perm.at(i))), stroke: 0.45pt + g(120))
  }
  for y in ly { tri(478, y) }
  for y in ry { tri(520, y) }

  // 底部标尺与标签
  line(P(470, 292), P(470, 297), P(530, 297), P(530, 292), stroke: 0.8pt + black)
  content(P(477, 305), anchor: "center", text(size: 6.2pt)[分支])
  content(P(522, 305), anchor: "center", text(size: 6.2pt)[瓶颈])
  content(P(500, 316), anchor: "center", text(size: 7pt)[回放])
})
