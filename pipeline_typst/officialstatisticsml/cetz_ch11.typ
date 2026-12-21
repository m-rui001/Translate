// ============================================================
//  第 11 章 CeTZ 重绘：统计匹配流水线（图 11.1）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let _ink = luma(25)
#let _font = ("Noto Sans SC", "Microsoft YaHei")
#let _st = (paint: _ink, thickness: 0.65pt)
#let _arr = (mark: (end: "stealth", scale: 0.6, fill: luma(40)))

#let fig_11_1() = canvas({
  import draw: *
  let cbody = rgb("#eaf1f7"); let cedge = rgb("#9fb6cc"); let chead = rgb("#2f6b9a")
  let steps = (
    ("输入", [数据库 / 文件]),
    ("预处理", [清洗与简单插补]),
    ("模型选择", [嵌套重采样]),
    ("训练与调参", [最优模型]),
    ("预测", [应用于接收数据]),
    ("输出", [匹配数据与报告]),
  )
  let w = 1.85; let gap = 0.28; let x = 0.3
  for (k, (head, sub)) in steps.enumerate() {
    let cx = x + w/2
    // 顶部标题条
    draw.rect((x, 2.55), (x + w, 2.95), fill: chead, stroke: none, radius: 0.05)
    draw.content((cx, 2.75), text(font: _font, size: 5.9pt, fill: white, head), anchor: "center")
    // 主体框
    draw.rect((x, 0.75), (x + w, 2.45), fill: cbody, stroke: (paint: cedge, thickness: 0.8pt), radius: 0.16)
    // 简化图标：小圆/小矩形
    if k == 0 {
      draw.circle((cx - 0.45, 1.75), radius: (0.24, 0.30), fill: white, stroke: _st)
      draw.rect((cx - 0.08, 1.5), (cx + 0.1, 1.95), fill: white, stroke: _st, radius: 0.03)
      draw.rect((cx + 0.28, 1.5), (cx + 0.5, 1.95), fill: white, stroke: _st, radius: 0.03)
    } else if k == 1 {
      draw.circle((cx - 0.45, 1.85), radius: (0.22, 0.25), fill: white, stroke: _st)
      draw.circle((cx + 0.25, 1.65), radius: (0.25, 0.32), fill: white, stroke: _st)
    } else if k == 2 {
      // 嵌套重采样：多个小格
      for r in range(3) {
        for c in range(4) {
          let fx = cx - 0.75 + c*0.36; let fy = 1.25 + r*0.34
          draw.rect((fx, fy), (fx + 0.30, fy + 0.26), fill: if (c == 0) { chead } else { white }, stroke: _st)
        }
      }
    } else if k == 3 {
      draw.circle((cx - 0.35, 1.75), radius: (0.28, 0.35), fill: white, stroke: _st)
      draw.circle((cx - 0.35, 1.75), radius: (0.12, 0.15), fill: cedge, stroke: none)
      draw.line((cx - 0.1, 1.45), (cx + 0.45, 1.3), stroke: (paint: _ink, thickness: 1pt))
    } else if k == 4 {
      draw.rect((cx - 0.55, 1.55), (cx - 0.05, 1.95), fill: white, stroke: _st, radius: 0.04)
      draw.rect((cx + 0.05, 1.35), (cx + 0.55, 1.75), fill: white, stroke: _st, radius: 0.04)
    } else {
      draw.circle((cx - 0.25, 1.95), radius: (0.32, 0.14), fill: white, stroke: _st)
      draw.rect((cx - 0.57, 1.45), (cx + 0.07, 1.95), fill: white, stroke: _st)
      draw.circle((cx - 0.25, 1.45), radius: (0.32, 0.14), fill: white, stroke: _st)
      draw.rect((cx + 0.2, 1.35), (cx + 0.6, 1.85), fill: white, stroke: _st, radius: 0.04)
    }
    draw.content((cx, 1.05), text(font: _font, size: 5.5pt, fill: luma(70), sub), anchor: "center")
    if k < steps.len() - 1 {
      draw.line((x + w + 0.03, 1.6), (x + w + gap - 0.03, 1.6), stroke: (paint: luma(40), thickness: 1.4pt), .._arr)
    }
    x += w + gap
  }
}, padding: 0.15)
