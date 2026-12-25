// 图 18.4：多层陶瓷-铜带绕组的立体结构示意图（内外裸铜对、陶瓷片与铜层）
// 原图 1074×569 px；斜二测画法，橙色为铜层、蓝色为电极引线、白色/剖面线为陶瓷片。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1074
#let H = 569
#let w-cm = 14
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt, lang: "zh", region: "cn")

#let orange = rgb("#d99a3a")
#let blue = rgb("#3a55b0")
#let line = rgb("#222222")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 斜二测方向向量：深度方向 (dx, dy) = (-46, -16) 表示从前排向右上后方延伸
  let ddx = 58
  let ddy = -18

  // 画一片长条板（前面 + 顶面）
  let slab(x0, y0, w, h, depth, fill: white, stroke: line) = {
    // 前面
    draw.line(P(x0, y0), P(x0 + w, y0), P(x0 + w, y0 + h), P(x0, y0 + h), close: true, fill: fill, stroke: 1.2pt + stroke)
    // 顶面
    draw.line(P(x0, y0), P(x0 + w, y0), P(x0 + w + ddx, y0 - ddy * -1 + ddy), P(x0 + ddx, y0 + ddy), close: true, fill: fill, stroke: 1.2pt + stroke)
  }

  // 后方延伸的铜层板（自后向前排列）
  for i in range(0, 9) {
    let xx = 282 - i * 25
    let yy = 232 - i * 8
    // 每层长条铜板
    draw.line(P(xx, yy), P(xx + 420, yy), P(xx + 420 + 30, yy - 10), P(xx + 30, yy - 10), close: true, fill: orange, stroke: 1.0pt + line)
  }
  // 上方叉指状的蓝色引线阵列
  for i in range(0, 10) {
    let xx = 338 + i * 33
    let yy = 118 - i * 10
    draw.line(P(xx, yy + 12), P(xx + 16, yy - 26), stroke: 5pt + blue)
    draw.line(P(xx - 12, yy + 16), P(xx + 4, yy - 22), stroke: 4.5pt + orange)
  }

  // 前排左侧：交替的蓝色铜线条与白色陶瓷片（4 层）
  for i in range(0, 4) {
    let xx = 38 + i * 34
    let yy = 306 - i * 4
    // 陶瓷片（白色带斜线）
    draw.line(P(xx, yy), P(xx + 238, yy), P(xx + 238, yy + 76), P(xx, yy + 76), close: true, fill: white, stroke: 1.6pt + line)
    // 斜剖面线
    for k in range(0, 5) {
      draw.line(P(xx + 12 + k * 10, yy + 70), P(xx + 34 + k * 10, yy + 8), stroke: 0.6pt + line)
    }
    // 顶面
    draw.line(P(xx, yy), P(xx + 238, yy), P(xx + 268, yy - 12), P(xx + 30, yy - 12), close: true, fill: white, stroke: 1.4pt + line)
    // 蓝色竖条（绕在陶瓷外侧的裸铜）
    draw.line(P(xx + 250, yy - 84), P(xx + 250, yy + 76), stroke: 8pt + blue)
    draw.line(P(xx + 232, yy - 80), P(xx + 232, yy + 76), stroke: 8pt + blue)
  }
  // 中央橙色块（铜块）
  draw.line(P(330, 254), P(516, 246), P(516, 316), P(330, 322), close: true, fill: orange, stroke: 1.4pt + line)
  draw.line(P(330, 254), P(360, 236), P(546, 230), P(516, 246), close: true, fill: rgb("#e3b45c"), stroke: 1.2pt + line)
  // 陶瓷块（中部右侧两块剖面）
  for (x0, y0) in ((334, 330), (506, 276)) {
    draw.line(P(x0, y0), P(x0 + 96, y0 - 4), P(x0 + 96, y0 + 64), P(x0, y0 + 68), close: true, fill: white, stroke: 1.6pt + line)
    draw.line(P(x0, y0), P(x0 + 28, y0 - 16), P(x0 + 124, y0 - 20), P(x0 + 96, y0 - 4), close: true, fill: white, stroke: 1.4pt + line)
    draw.line(P(x0 + 96, y0 - 4), P(x0 + 124, y0 - 20), P(x0 + 124, y0 + 44), P(x0 + 96, y0 + 64), close: true, fill: rgb("#eeeeee"), stroke: 1.4pt + line)
    for k in range(0, 5) {
      draw.line(P(x0 + 16 + k * 14, y0 + 62), P(x0 + 34 + k * 14, y0 + 6), stroke: 0.7pt + line)
    }
  }
  // 右侧后部延伸到远处的白色/蓝边层
  for i in range(0, 4) {
    let xx = 628 + i * 26
    let yy = 210 - i * 12
    draw.line(P(xx, yy), P(xx + 110, yy - 16), P(xx + 110, yy + 36), P(xx, yy + 52), close: true, fill: white, stroke: 1.2pt + line)
    draw.line(P(xx + 104, yy - 14), P(xx + 104, yy + 34), stroke: 6pt + blue)
  }

  // ---- 指引虚线与标注 ----
  // 右上：BARE COPPER OUTER WINDING PAIR
  draw.content(P(660, 40), text(size: 12pt, font: "Arial", weight: "bold")[裸铜])
  draw.content(P(660, 68), text(size: 12pt, font: "Arial", weight: "bold")[外绕组对])
  draw.line(P(855, 108), P(875, 170), stroke: (paint: line, thickness: 1.2pt, dash: "dashed"))
  draw.line(P(875, 170), P(820, 204), stroke: (paint: line, thickness: 1.2pt, dash: "dashed"))
  // 右中：CERAMIC
  draw.content(P(650, 352), text(size: 12pt, font: "Arial", weight: "bold")[陶瓷])
  draw.line(P(646, 390), P(600, 400), P(578, 336), stroke: (paint: line, thickness: 1.2pt, dash: "dashed"))
  // 中下：CERAMIC（左）
  draw.content(P(270, 428), text(size: 12pt, font: "Arial", weight: "bold")[陶瓷])
  draw.line(P(360, 424), P(360, 384), stroke: (paint: line, thickness: 1.2pt, dash: "dashed"))
  // 中下：COPPER
  draw.content(P(520, 440), text(size: 12pt, font: "Arial", weight: "bold")[铜])
  draw.line(P(540, 432), P(500, 372), P(492, 310), stroke: (paint: line, thickness: 1.2pt, dash: "dashed"))
  // 左下：BARE COPPER INNER WINDING PAIR
  draw.content(P(34, 490), text(size: 12pt, font: "Arial", weight: "bold")[裸铜])
  draw.content(P(34, 520), text(size: 12pt, font: "Arial", weight: "bold")[内绕组对])
  draw.line(P(128, 482), P(128, 420), stroke: (paint: line, thickness: 1.2pt, dash: "dashed"))
  draw.line(P(150, 470), P(150, 412), stroke: (paint: line, thickness: 1.2pt, dash: "dashed"))
  // 一条弧形箭头从左下指向层间
  draw.line(P(150, 400), P(175, 372), stroke: 1.3pt + line)
  draw.line(P(164, 372), P(175, 372), stroke: 1.3pt + line)
  draw.line(P(172, 382), P(175, 372), stroke: 1.3pt + line)
})
