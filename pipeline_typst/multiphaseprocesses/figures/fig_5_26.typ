// =====================================================================
// 图 5.26 —— 基于代理模型的候选点筛选与迭代流程图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_26.png（1061×420 px）
//
// 灰色圆角方框表示步骤/量，正交折线与箭头表示数据流；
// 左侧长折线构成闭环（select candidates → current design）。
// 坐标沿用原图像素值（左上原点、y 向下），由 P(x, y) 换算到画布坐标。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例 1061 : 420，宽 20 cm
#let W = 1061
#let H = 420
#let u = 20 / W
#set page(width: 20cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 样式
// ---------------------------------------------------------------------
#let c-box  = rgb("#BBBDC0") // 灰色步骤框
#let c-ink  = rgb("#221F20") // 连线、箭头、文字
#let line-stroke = stroke(paint: c-ink, thickness: 1.1pt)
#let box-radius  = 14          // 方框圆角半径（px）
#let arrow-len   = 13          // 箭头翼长（px）

// 灰色圆角方框 + 居中多行文字
#let step-box(x0, y0, x1, y1, lines) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: box-radius * u, fill: c-box, stroke: none)
  let (cx, cy) = ((x0 + x1) / 2, (y0 + y1) / 2)
  let n = lines.len()
  for (i, line) in lines.enumerate() {
    // 行距 28 px，整体垂直居中
    let dy = (i - (n - 1) / 2) * 28
    draw.content(P(cx, cy + dy), anchor: "center", text(fill: c-ink, line))
  }
}

// 箭头（开放式两翼）：尖端 (x, y)，方向 (dx, dy)
#let arrow-head(x, y, dx, dy) = {
  let ang = calc.atan2(dy, dx)
  for s in (-1, 1) {
    let a = ang + s * 32deg + 180deg
    draw.line(P(x, y), P(x + arrow-len * calc.cos(a), y + arrow-len * calc.sin(a)), stroke: line-stroke)
  }
}

// ---------------------------------------------------------------------
// 画布
// ---------------------------------------------------------------------
#canvas({
  // 白底铺满整页（固定画布边界）
  draw.rect((0cm, 0cm), (20cm, -H * u * 1cm), fill: white, stroke: none)

  // ============ 连线（先画线，再盖上方框，使线止于框边） ============
  // 顶部两步水平箭头：current design → NSS subsets → 训练结果
  draw.line(P(262, 54.5), P(428, 54.5), stroke: line-stroke)
  arrow-head(428, 54.5, 1, 0)
  draw.line(P(645, 54.5), P(831, 54.5), stroke: line-stroke)
  arrow-head(831, 54.5, 1, 0)
  // 主干折线：current design 底部 → 下折 → 水平贯通 → 上折接第三框底部
  draw.line(P(143.5, 96), P(143.5, 155.5), P(942.5, 155.5), P(942.5, 96), stroke: line-stroke)
  // 从主干向下分出两支：到 distance d 框、到 prediction variance 框
  draw.line(P(313, 155.5), P(313, 211), stroke: line-stroke)
  arrow-head(313, 211, 0, 1)
  draw.line(P(756, 155.5), P(756, 211), stroke: line-stroke)
  arrow-head(756, 211, 0, 1)
  // 两框之间的水平连线 + 向下的总分支
  draw.line(P(422, 252.5), P(648, 252.5), stroke: line-stroke)
  draw.line(P(537, 252.5), P(537, 323), stroke: line-stroke)
  arrow-head(537, 323, 0, 1)
  // 闭环折线：select candidates 左侧 → 最左竖线 → 回到 current design 左侧
  draw.line(P(384, 364.5), P(12, 364.5), P(12, 54.5), P(45, 54.5), stroke: line-stroke)
  arrow-head(45, 54.5, 1, 0)

  // ============ 步骤方框 ============
  step-box(45, 13, 262, 96, ("current design",))
  step-box(428, 13, 645, 96, ("NSS subsets",))
  step-box(831, 13, 1047, 96, ([$hat(y)^((0)), hat(y)^((-m))$],))
  step-box(428, 114, 644, 197, ("new candidate", "inputs"))
  step-box(205, 211, 422, 294, ([distance $d$ to], ("current samples")))
  step-box(648, 211, 864, 294, ("prediction", [variance $sigma^2$]))
  step-box(384, 323, 688, 406, ("select candidates", [with max. $eta$]))

  // ============ 连线旁的文字说明 ============
  draw.content(P(346, 39), anchor: "center", text(fill: c-ink, "divide into"))
  draw.content(P(741, 39), anchor: "center", text(fill: c-ink, "train models"))
  draw.content(P(187, 342), anchor: "center", text(fill: c-ink, "calculate outputs and add"))
})
