// =====================================================================
// 图 5.4 —— 健康生成取向与疾病生成取向的对比（CeTZ 手工重绘）
// 原图：pipeline_typst/salutogenesis/figures/fig_5_4.png（1500×656 px）
//
// 双列表格：左列“SALUTOGENIC ORIENTATION”，右列“PATHOGENIC ORIENTATION”，
// 第二行分别为 Heterostasis / Homeostasis，其后六组对照条目。
// 原图英文（含 “dicotomy” 拼写）照录。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let pw = 1500
#let ph = 656
#let u = W / pw
#set page(width: W * 1cm, height: ph * u * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#141414")
#let c-line = rgb("#141414")
#let rule = stroke(paint: c-line, thickness: 1.1pt)

#let head(body) = text(font: ("Calibri", "Arial"), size: 12pt, weight: "bold", fill: c-ink, body)
#let cell(body) = text(font: ("Calibri", "Arial"), size: 10pt, fill: c-ink, body)

#canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)

  // ---- 表框与分隔线 ----
  draw.line(P(2, 2), P(1494, 2), P(1494, 654), P(2, 654), P(2, 2), stroke: rule)
  draw.line(P(2, 72), P(1494, 72), stroke: rule)
  draw.line(P(2, 147), P(1494, 147), stroke: rule)
  draw.line(P(748, 2), P(748, 654), stroke: rule)

  // ---- 表头 ----
  draw.content(P(28, 44), head[促生取向], anchor: "west")
  draw.content(P(768, 44), head[致病方向], anchor: "west")

  // ---- 第二行：Heterostasis / Homeostasis ----
  draw.content(P(28, 108), cell[异稳态], anchor: "west")
  draw.content(P(768, 108), cell[体内平衡], anchor: "west")

  // ---- 六组对照条目 ----
  // 1
  draw.content(P(70, 182), cell[1. 健康缓解/疾病连续体], anchor: "west")
  draw.content(P(831, 184), cell[1.健康/患病二分法], anchor: "west")
  // 2
  draw.content(P(70, 259), cell[2.人物的历史], anchor: "west")
  draw.content(P(831, 262), cell[2. 人的疾病/诊断], anchor: "west")
  // 3
  draw.content(P(70, 335), cell[3. 有益因素], anchor: "west")
  draw.content(P(831, 332), cell[3. 危险因素], anchor: "west")
  // 4（左列两行，右列一行）
  draw.content(P(70, 412), cell[4. 压力源和紧张可能是], anchor: "west")
  draw.content(P(100, 451), cell[致病性、中性或有益性], anchor: "west")
  draw.content(P(831, 412), cell[4.压力是致病的], anchor: "west")
  // 5
  draw.content(P(70, 534), cell[5、主动适应], anchor: "west")
  draw.content(P(831, 534), cell[5. 灵丹妙药], anchor: "west")
  // 6
  draw.content(P(70, 610), cell[6.“越轨”案], anchor: "west")
  draw.content(P(831, 610), cell[6. 假设验证], anchor: "west")
})
