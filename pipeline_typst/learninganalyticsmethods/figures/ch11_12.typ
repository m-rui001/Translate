// 图 11.12 不同轨迹类型的判别性子序列（三面板条形图，中文标注）
// 原图 928×554 px；按原图三面板布局重绘：上左「以活跃为主」、上右「以中等为主」、
// 下左「以脱离为主」，下右为按 Pearson 残差符号与显著性着色的图例。
#set page(width: 13.3cm, height: 13.3cm * 554 / 928, margin: 0pt, fill: white)
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 928
#let H = 554
#let u = 13.3cm / W
#let P(x, y) = (x * u, -y * u)

// 填充色（与原图 ggplot 配色一致）
#let c-neg01 = rgb("#c71927")
#let c-neg05 = rgb("#f3a483")
#let c-neu = rgb("#f8f8f8")
#let c-pos05 = rgb("#9ecae1")
#let c-pos01 = rgb("#1270af")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 面板通用绘制：axes + bars
  let draw-panel(ox, oy, base-y, title, heights, colors, labels, bar-w: 26, pitch: 37) = {
    // 标题
    draw.content(P(ox + 170, oy + 8), anchor: "north", text(size: 10.5pt, weight: "bold", fill: rgb("#1a1a1a"))[#title])
    // y 轴与刻度（0–0.6，步长 0.2）
    draw.line(P(ox + 58, oy + 40), P(ox + 58, base-y), stroke: 1pt + rgb("#2a2a2a"))
    for (k, lab) in ((0, "0.0"), (0.2, "0.2"), (0.4, "0.4"), (0.6, "0.6")) {
      let yy = base-y - k * 282
      draw.line(P(ox + 52, yy), P(ox + 58, yy), stroke: 1pt + rgb("#2a2a2a"))
      draw.content(P(ox + 46, yy), anchor: "east", rotate(-90deg, text(size: 6.2pt, fill: rgb("#2a2a2a"))[#lab]))
    }
    draw.line(P(ox + 58, base-y), P(ox + 400, base-y), stroke: 1pt + rgb("#2a2a2a"))
    // 柱体与竖排轨迹标签
    for (i, h) in heights.enumerate() {
      let xc = ox + 78 + i * pitch
      let yt = base-y - h * 282
      draw.rect(P(xc - bar-w / 2, yt), P(xc + bar-w / 2, base-y), fill: colors.at(i), stroke: 0.8pt + rgb("#333333"))
      // 标签沿柱体左侧向上竖排，避开柱体与相邻标签
      draw.content(P(xc - bar-w / 2 - 2, base-y - 4), anchor: "south", rotate(-90deg, reflow: true,
        text(size: 5.2pt, fill: rgb("#1a1a1a"))[#labels.at(i)]))
    }
  }

  let labs = (
    "（活跃）", "（中等）→（脱离）", "（脱离）→（中等）", "（脱离）→（中等）",
    "（脱离）", "（活跃）→（中等）", "（活跃）→（中等）", "（活跃）→（中等）", "（中等）→（活跃）",
  )

  // ===== 面板 A：以活跃为主（左上，9 根柱） =====
  draw-panel(0, 0, 250, "以活跃为主",
    (0.70, 0.03, 0.04, 0.50, 0.49, 0.58, 0.57, 0.43, 0.56),
    (c-pos01, c-neg01, c-neg01, c-pos01, c-pos01, c-pos01, c-pos01, c-pos01, c-pos01),
    labs)

  // ===== 面板 B：以中等为主（右上，10 根柱） =====
  draw-panel(485, 0, 250, "以中等为主",
    (0.17, 0.48, 0.17, 0.42, 0.16, 0.24, 0.14, 0.42, 0.10, 0.44),
    (c-neg05, c-neu, c-neu, c-neu, c-neu, c-neu, c-neu, c-neu, c-neu, c-neu),
    ("（活跃）", "（中等）→（脱离）", "（脱离）→（中等）", "（脱离）→（中等）",
     "（脱离）", "（活跃）→（中等）", "（活跃）→（中等）", "（活跃）→（中等）",
     "（中等）→（活跃）", "（中等）→（活跃）"),
    bar-w: 24, pitch: 34)

  // ===== 面板 C：以脱离为主（左下，9 根柱） =====
  draw-panel(0, 300, 500, "以脱离为主",
    (0.02, 0.68, 0.62, 0.72, 0.60, 0.02, 0.02, 0.03, 0.02),
    (c-pos01, c-pos01, c-pos01, c-pos01, c-pos01, c-pos01, c-pos01, c-neg01, c-neg05),
    labs)

  // ===== 图例（右下） =====
  draw.content(P(545, 324), anchor: "west", text(size: 8.6pt, weight: "bold", fill: rgb("#1a1a1a"))[按 Pearson 残差符号与显著性着色])
  let lx = 618
  let ly = 356
  draw.rect(P(lx - 10, ly - 12), P(lx + 230, ly + 128), fill: white, stroke: 0.9pt + rgb("#333333"))
  for (i, (col, lab)) in ((c-neg01, "负 0.01"), (c-neg05, "负 0.05"), (c-neu, "中性"), (c-pos05, "正 0.05"), (c-pos01, "正 0.01")).enumerate() {
    let yy = ly + i * 22
    draw.rect(P(lx, yy), P(lx + 18, yy + 16), fill: col, stroke: 0.8pt + rgb("#333333"))
    draw.content(P(lx + 26, yy + 8), anchor: "west", text(size: 7.4pt, fill: rgb("#1a1a1a"))[#lab])
  }
})
