// 图 15.3 流体沉淀 Zn 同位素瑞利分馏模型与 Navan/Irish 闪锌矿数据
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 849 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 849
#let u = 15cm / W
#let blue = rgb("#40a8e0")
#let yellow = rgb("#e0d060")
#let olive = rgb("#808020")
#context canvas({
  bg(u, W, H)
  let x0 = 120; let y0 = 15; let w = 1350; let h = 700
  frame(u, x0, y0, w, h, sw: 2pt)
  // x 轴 1.0 -> 0.0 反向
  let fx(v) = x0 + (1.0 - v) * w
  let fy(v) = y0 + h - (v + 0.5) / 2.5 * h
  for v in range(0, 11, step: 1) { let vv = v / 10; ln(u, fx(vv), y0 + h, fx(vv), y0 + h - 10, w: 1.2pt); txt(u, fx(vv), y0 + h + 30, str(vv), size: 16pt) }
  for v in range(-5, 21, step: 5) { let vv = v / 10; ln(u, x0, fy(vv), x0 + 10, fy(vv), w: 1.2pt); txt(u, x0 - 10, fy(vv), str(vv), size: 16pt, anchor: "east") }
  txt(u, 35, y0 + h/2, [$δ^(66)"Zn"$ (per mil)JMC-Zn], size: 22pt, rot: -90deg)
  txt(u, x0 + w/2, y0 + h + 90, [溶液中剩余锌分数], size: 26pt)
  // 水平虚线
  ln(u, x0, fy(0.33), x0 + w, fy(0.33), w: 1.2pt, dash: "dashed")
  ln(u, x0, fy(1.32), x0 + w, fy(1.32), w: 1.2pt, dash: "dashed")
  // 垂直虚线
  ln(u, fx(0.21), fy(-0.5), fx(0.21), fy(0.33), w: 1.2pt, dash: "dashed")
  ln(u, fx(0.0), fy(-0.5), fx(0.0), fy(1.32), w: 1.2pt, dash: "dashed")
  txt(u, x0 + 10, fy(1.38), [最高值], size: 18pt, anchor: "west"); txt(u, x0 + 10, fy(1.33), [], size: 1pt)
  txt(u, fx(0.21) - 20, fy(-0.38), [第 90 百分位], size: 20pt, anchor: "east")
  // 曲线: 简单函数近似
  let fc(f) = 0.15 - 1.0 * calc.ln(f) / 2.3 - 0.1 * (1 - f)
  let fp(f) = 0.15 + 0.95 * calc.ln(f) / 2.3 + 0.02 * (1 - f)
  // 用 (1-f) 形式: f 从 1 到 0.02
  let n = 80
  for i in range(n) {
    let f1 = 1.0 - i / n * 0.98; let f2 = 1.0 - (i + 1) / n * 0.98
    let y1 = 0.15 - 0.85 * calc.ln(f1) + 0.0; let y2 = 0.15 - 0.85 * calc.ln(f2)
    ln(u, fx(f1), fy(calc.min(y1, 1.45)), fx(f2), fy(calc.min(y2, 1.45)), c: blue, w: 4pt)
    let z1 = 0.15 + 0.8 * calc.ln(f1) - 0.15 * (1 - f1); let z2 = 0.15 + 0.8 * calc.ln(f2) - 0.15 * (1 - f2)
    ln(u, fx(f1), fy(calc.max(calc.min(z1, 1.35), -0.45)), fx(f2), fy(calc.max(calc.min(z2, 1.35), -0.45)), c: yellow, w: 4pt)
  }
  // 图例
  ln(u, 300, 40, 340, 40, c: blue, w: 4pt); txt(u, 350, 40, [流体成分], size: 19pt, anchor: "west")
  ln(u, 300, 75, 340, 75, c: yellow, w: 4pt); txt(u, 350, 75, [沉淀物], size: 19pt, anchor: "west")
  rc(u, 600, 22, 35, 32, fill: olive, stroke: black, sw: 1.5pt); txt(u, 645, 38, [Navan 闪锌矿精矿], size: 19pt, anchor: "west")
  rc(u, 600, 62, 35, 32, fill: rgb("#c8c820"), stroke: black, sw: 1.5pt); txt(u, 645, 78, [爱尔兰闪锌矿数据], size: 19pt, anchor: "west")
  txt(u, 1020, 30, [α = 0.9997, ε = -0.3 ‰], size: 20pt, anchor: "west")
  txt(u, 1020, 65, [初始流体 δ⁶⁶Zn = 0.15‰], size: 20pt, anchor: "west")
  // 左侧直方图条
  let hx = 160
  let barh(y1, y2, len) = rc(u, hx - len, fy(y1), len, fy(y2) - fy(y1), fill: rgb("#9a9a20"), stroke: black, sw: 1.5pt)
  barh(-0.1, 0.15, 30); barh(-0.25, -0.1, 35); barh(-0.3, -0.1, 20); barh(0.15, 0.35, 40); barh(0.35, 0.5, 35); barh(0.5, 0.8, 15); barh(1.25, 1.4, 20); barh(1.55, 1.7, 18)
  // 红色测量点
  let pt(x, y, lab, ax: 0, ay: 0) = {
    el(u, fx(x), fy(y), 5, 5, fill: white, stroke: rgb("#c03030"), sw: 1.5pt)
    ln(u, fx(x), fy(y) - 6, fx(x), fy(y) + 6, w: 1pt, c: rgb("#c03030")); ln(u, fx(x) - 6, fy(y), fx(x) + 6, fy(y), w: 1pt, c: rgb("#c03030"))
    txt(u, fx(x) + ax, fy(y) + ay, lab, size: 14pt, c: rgb("#c03030"))
  }
  pt(0.985, 0.06, [0 m], ax: 20, ay: 25); pt(0.985, -0.12, [], ax: 0, ay: 0)
  pt(0.94, 0.0, [100 m], ax: -25, ay: -25); pt(0.93, 0.05, [130 m], ax: -10, ay: -55); pt(0.93, -0.04, [126 m], ax: 25, ay: 30)
  pt(0.83, 0.04, [188 m], ax: 15, ay: -30); pt(0.78, 0.0, [136 m], ax: 10, ay: -30)
  pt(0.61, 0.10, [362 m], ax: 5, ay: -30); pt(0.48, 0.02, [508 m], ax: 5, ay: 28); pt(0.44, 0.08, [538 m], ax: 10, ay: -30)
  pt(0.34, 0.01, [608 m], ax: 5, ay: -30); pt(0.30, 0.16, [660 m], ax: 5, ay: -30); pt(0.215, 0.36, [730 m], ax: 5, ay: -30)
  // 黄色区域与标注
  rc(u, 250, fy(0.0), 480, fy(-0.25) - fy(0.0), fill: rgb("#e8dc90"), stroke: none)
  txt(u, 440, fy(-0.12), [距 Derryville 断层侧向距离], size: 18pt, c: rgb("#b04040"))
  rc(u, 400, fy(-0.1), 250, fy(-0.32) - fy(-0.1), fill: rgb("#e8dc90"), stroke: none)
  txt(u, 450, fy(-0.28), [精矿], size: 20pt, c: rgb("#607020"))
  txt(u, 1210, fy(0.28), [730 m], size: 14pt, c: rgb("#c03030"))
})
