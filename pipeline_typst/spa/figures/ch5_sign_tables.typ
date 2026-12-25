// =====================================================================
// 图 5.x —— 抽象符号运算的运算表（原图 ch5_sign_tables.png，741×735 px）
// 六张 6×6 表按 2 列 × 3 行排列，分别给出符号域 {⊥,0,-,+,⊤} 上
// 加法、乘法、除法以及比较运算的抽象运算表；表头列与行之间用双线隔开。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let PW = 741
#let PH = 735
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

// 符号表记（与各单元格一一对应）
#let sym(s) = {
  if s == "bot" { $⊥$ }
  else if s == "top" { $⊤$ }
  else if s == "zero" { $0$ }
  else if s == "minus" { $-$ }
  else if s == "plus" { $+$ }
}

// 绘制一张运算表。x0/y0 为表左上角；hat 为表头运算符号；rows 为 5×5 结果矩阵
#let table(x0, y0, hat, rows) = {
  let cw = 57.0
  let rh = 37.0
  let hh = 38.0
  let labels = ("bot", "zero", "minus", "plus", "top")
  // 外框
  draw.rect(P(x0, y0), P(x0 + 6 * cw, y0 + 6 * rh + hh), fill: white, stroke: 1pt)
  // 表头行底线（双线）
  draw.line(P(x0, y0 + hh), P(x0 + 6 * cw, y0 + hh), stroke: 1pt)
  draw.line(P(x0, y0 + hh + 4), P(x0 + 6 * cw, y0 + hh + 4), stroke: 1pt)
  // 表头列右线（双线）
  draw.line(P(x0 + cw + 3, y0), P(x0 + cw + 3, y0 + 6 * rh + hh), stroke: 1pt)
  // 其余竖线
  for j in range(1, 6) {
    if j != 1 {
      draw.line(P(x0 + j * cw, y0), P(x0 + j * cw, y0 + 6 * rh + hh), stroke: 1pt)
    }
  }
  // 数据行横线
  for i in range(1, 5) {
    let yy = y0 + hh + 4 + i * (5 * rh - 4) / 5
    draw.line(P(x0, yy), P(x0 + 6 * cw, yy), stroke: 1pt)
  }
  // 表头
  draw.content(P(x0 + cw / 2, y0 + hh / 2), text(size: 14pt)[$hat(#hat)$], anchor: "center")
  for j in range(0, 5) {
    draw.content(P(x0 + (j + 1.5) * cw, y0 + hh / 2), text(size: 14pt, sym(labels.at(j))), anchor: "center")
  }
  // 行标签与数据
  for i in range(0, 5) {
    let yy = y0 + hh + 4 + (i + 0.5) * (5 * rh - 4) / 5
    draw.content(P(x0 + cw / 2, yy), text(size: 14pt, sym(labels.at(i))), anchor: "center")
    for j in range(0, 5) {
      draw.content(P(x0 + (j + 1.5) * cw, yy),
        text(size: 14pt, sym(rows.at(i).at(j))), anchor: "center")
    }
  }
}

// 便捷写法：结果矩阵使用符号简写
#let b = "bot"; #let t = "top"; #let z = "zero"; #let m = "minus"; #let p = "plus"

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 第一行：加法 +、乘法 * ----
  table(0, 0, $+$, (
    (b, b, b, b, b),
    (b, z, m, p, t),
    (b, m, m, t, t),
    (b, p, t, p, t),
    (b, t, t, t, t),
  ))
  table(385, 0, $*$, (
    (b, b, b, b, b),
    (b, z, z, z, z),
    (b, z, m, p, t),
    (b, z, p, m, t),
    (b, z, t, t, t),
  ))

  // ---- 第二行：除法 /、比较 > ----
  table(0, 245, $"/"$, (
    (b, b, b, b, b),
    (b, b, z, z, z),
    (b, b, t, t, t),
    (b, b, t, t, t),
    (b, b, t, t, t),
  ))
  table(385, 245, $>$, (
    (b, b, b, b, b),
    (b, z, p, z, t),
    (b, z, t, z, t),
    (b, p, p, t, t),
    (b, t, t, t, t),
  ))

  // ---- 第三行：比较 <、相等 = ----
  table(0, 490, $<$, (
    (b, b, b, b, b),
    (b, p, z, z, t),
    (b, z, t, z, t),
    (b, z, z, t, t),
    (b, t, t, t, t),
  ))
  table(385, 490, $=$, (
    (b, b, b, b, b),
    (b, z, z, z, t),
    (b, z, t, z, t),
    (b, z, z, t, t),
    (b, t, t, t, t),
  ))
})
