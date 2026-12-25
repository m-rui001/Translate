// 原始计数与归一化计数的相对表达量对数箱线图（10 个样本）。原图 1536×960。
#set page(width: 14cm, height: 8.75cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 14.0 / 1536
#let P(x, y) = (x * u, -y * u)

// 单个箱线及须（数据坐标 y ∈ [-4,4]）
#let bx(cx, med, q1, q3, lo, hi, py, bw, col) = {
  draw.line(P(cx, py(lo)), P(cx, py(q1)), stroke: (paint: rgb("#222222"), thickness: 0.8pt, dash: "dashed"))
  draw.line(P(cx, py(q3)), P(cx, py(hi)), stroke: (paint: rgb("#222222"), thickness: 0.8pt, dash: "dashed"))
  draw.line(P(cx - 9, py(lo)), P(cx + 9, py(lo)), stroke: 0.9pt + rgb("#222222"))
  draw.line(P(cx - 9, py(hi)), P(cx + 9, py(hi)), stroke: 0.9pt + rgb("#222222"))
  draw.rect(P(cx - bw, py(q3)), P(cx + bw, py(q1)), fill: rgb(col), stroke: 1.0pt + black)
  draw.line(P(cx - bw, py(med)), P(cx + bw, py(med)), stroke: 2.2pt + black)
}

#let panel(x0, x1, y0, y1, title, stats) = {
  draw.rect(P(x0, y0), P(x1, y1), stroke: 0.8pt + black)
  draw.content(P((x0 + x1) / 2, y0 - 36), text(size: 12pt, weight: "bold")[#title], anchor: "center")
  let py(v) = y1 - (y1 - y0) * (v + 4) / 8
  // y 轴刻度
  for v in (-4, -2, 0, 2, 4) {
    draw.line(P(x0 - 7, py(v)), P(x0, py(v)), stroke: 0.8pt + black)
    draw.content(P(x0 - 16, py(v)), text(size: 10pt, rot(-90deg, reflow: true)[#v], ), anchor: "center")
  }
  let n = stats.len()
  let cx(i) = x0 + (x1 - x0) * (i + 0.5) / n
  for (i, st) in stats.enumerate() {
    let col = if i < 5 { "#1a1a1a" } else { "#e05a5a" }
    bx(cx(i), st.at(0), st.at(1), st.at(2), st.at(3), st.at(4), py, 14, col)
    draw.line(P(cx(i), y1), P(cx(i), y1 + 7), stroke: 0.8pt + black)
  }
  // 仅标出 CASE_1、CASE_5、CTRL_4 三个刻度（与原图一致）
  let labs = ((0, "CASE_1"), (4, "CASE_5"), (8, "CTRL_4"))
  for (i, lab) in labs {
    draw.content(P(cx(i), y1 + 30), text(size: 11pt)[#lab], anchor: "center")
  }
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(1536, 960), fill: white, stroke: none)
  // 每个样本：(中位数, Q1, Q3, 下须, 上须)
  let raw = (
    (0.05, -0.42, 0.42, -1.05, 1.05), (0.08, -0.35, 0.45, -0.85, 1.00),
    (-0.22, -0.55, 0.25, -1.10, 0.80), (0.18, -0.30, 0.62, -0.85, 1.35),
    (0.10, -0.32, 0.55, -0.80, 1.00), (0.28, -0.05, 0.55, -0.72, 1.15),
    (-0.06, -0.38, 0.28, -0.85, 0.78), (-0.03, -0.35, 0.28, -0.85, 0.78),
    (-0.55, -0.95, 0.02, -1.82, 0.85), (-0.05, -0.38, 0.32, -1.05, 0.90),
  )
  let norm = (
    (0.02, -0.42, 0.42, -1.25, 1.15), (0.03, -0.40, 0.42, -0.95, 1.00),
    (0.02, -0.42, 0.42, -1.10, 1.05), (0.08, -0.35, 0.45, -0.85, 1.50),
    (0.05, -0.38, 0.42, -0.95, 1.00), (0.02, -0.28, 0.25, -0.75, 0.78),
    (0.02, -0.25, 0.28, -0.80, 0.82), (0.05, -0.22, 0.32, -0.82, 0.82),
    (0.10, -0.25, 0.38, -0.90, 0.98), (0.15, -0.22, 0.42, -0.95, 1.02),
  )
  panel(156, 686, 150, 730, "原始计数", raw)
  panel(900, 1430, 150, 730, "归一化计数", norm)
})
