// 本书插图（依据原书图 1.1、3.1、7.1、7.2 用 CeTZ 重绘；中文标注）
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#22272c")
#let gray = rgb("#6b7178")
#let dot-stroke = (paint: rgb("#2b2f33"), thickness: 0.85pt, dash: (0.8pt, 2.1pt))

// ---------- 封面主视觉：四节点关系图（无箭头，细线，浅金） ----------
#let cover-motif(
  col: rgb("#d9c08a"),
  label-col: rgb("#f2ead9"),
  size: 8.5pt,
) = canvas({
  let st = (paint: col, thickness: 0.65pt, dash: (0.7pt, 2.4pt))
  // 中轴虚线
  draw.line((6, 8.05), (6, 1.75), stroke: st)
  draw.line((2.05, 5), (9.95, 5), stroke: st)
  // 四角外弧
  draw.arc-through((4.25, 8.75), (2.78, 7.60), (1.95, 5.85), stroke: st)
  draw.arc-through((7.75, 8.75), (9.22, 7.60), (10.05, 5.85), stroke: st)
  draw.arc-through((1.95, 4.15), (2.78, 2.40), (4.25, 1.25), stroke: st)
  draw.arc-through((10.05, 4.15), (9.22, 2.40), (7.75, 1.25), stroke: st)
  // 四角内弧
  draw.arc-through((5.06, 7.32), (4.08, 6.61), (3.55, 5.50), stroke: st)
  draw.arc-through((6.94, 7.32), (7.92, 6.61), (8.45, 5.50), stroke: st)
  draw.arc-through((3.55, 4.50), (4.08, 3.39), (5.06, 2.68), stroke: st)
  draw.arc-through((8.45, 4.50), (7.92, 3.39), (6.94, 2.68), stroke: st)
  // 节点标签
  draw.content((6, 9.35), text(font: ("Noto Serif SC", "Noto Sans SC"), size: size + 1.5pt, weight: "bold", fill: label-col, tracking: 0.04em)[民粹主义])
  draw.content((1.25, 5), text(font: ("Noto Serif SC", "Noto Sans SC"), size: size + 1.5pt, weight: "bold", fill: label-col)[市场])
  draw.content((10.75, 5), text(font: ("Noto Serif SC", "Noto Sans SC"), size: size + 1.5pt, weight: "bold", fill: label-col)[民主])
  draw.content((6, 0.75), text(font: ("Noto Serif SC", "Noto Sans SC"), size: size + 1.5pt, weight: "bold", fill: label-col)[竞争法])
}, length: 0.55cm)

// ---------- 图 1.1：民粹主义、民主、竞争法与市场之间的关系 ----------
#let fig1_1() = canvas({
  // 中轴点线
  draw.line((6, 8.05), (6, 1.75), stroke: dot-stroke)
  draw.line((2.05, 5), (9.95, 5), stroke: dot-stroke)
  // 外弧
  draw.arc-through((4.25, 8.75), (2.78, 7.60), (1.95, 5.85), stroke: dot-stroke)
  draw.arc-through((7.75, 8.75), (9.22, 7.60), (10.05, 5.85), stroke: dot-stroke)
  draw.arc-through((1.95, 4.15), (2.78, 2.40), (4.25, 1.25), stroke: dot-stroke)
  draw.arc-through((10.05, 4.15), (9.22, 2.40), (7.75, 1.25), stroke: dot-stroke)
  // 内弧
  draw.arc-through((5.06, 7.32), (4.08, 6.61), (3.55, 5.50), stroke: dot-stroke)
  draw.arc-through((6.94, 7.32), (7.92, 6.61), (8.45, 5.50), stroke: dot-stroke)
  draw.arc-through((3.55, 4.50), (4.08, 3.39), (5.06, 2.68), stroke: dot-stroke)
  draw.arc-through((8.45, 4.50), (7.92, 3.39), (6.94, 2.68), stroke: dot-stroke)
  // 标签
  draw.content((6, 9.35), text(font: ("Noto Sans SC",), size: 11pt, weight: "bold", fill: ink)[民粹主义])
  draw.content((1.25, 5), text(font: ("Noto Sans SC",), size: 11pt, weight: "bold", fill: ink)[市场])
  draw.content((10.75, 5), text(font: ("Noto Sans SC",), size: 11pt, weight: "bold", fill: ink)[民主])
  draw.content((6, 0.75), text(font: ("Noto Sans SC",), size: 11pt, weight: "bold", fill: ink)[竞争法])
}, length: 0.95cm)

// ---------- 图 7.1：民粹主义、民主、市场与竞争法之间的相互关系 ----------
#let fig7_1() = canvas({
  let arrow = (mark: (end: "stealth", scale: 0.55, fill: rgb("#2b2f33")))
  let a-col = rgb("#2b2f33")
  // 中轴点线
  draw.line((6, 8.05), (6, 1.75), stroke: dot-stroke)
  draw.line((2.05, 5), (9.95, 5), stroke: dot-stroke)
  // 外弧（B1、A1、B2、A2）
  draw.arc-through((4.25, 8.75), (2.78, 7.60), (1.95, 5.95), stroke: dot-stroke, mark: (end: "stealth", scale: 0.55, fill: a-col))
  draw.arc-through((7.75, 8.75), (9.22, 7.60), (10.05, 5.95), stroke: dot-stroke, mark: (end: "stealth", scale: 0.55, fill: a-col))
  draw.arc-through((1.95, 4.05), (2.78, 2.40), (4.25, 1.25), stroke: dot-stroke, mark: (end: "stealth", scale: 0.55, fill: a-col))
  draw.arc-through((10.05, 4.05), (9.22, 2.40), (7.75, 1.25), stroke: dot-stroke, mark: (end: "stealth", scale: 0.55, fill: a-col))
  // 内弧（B4、A4、B3、A3）
  draw.arc-through((3.55, 5.50), (4.08, 6.61), (5.06, 7.32), stroke: dot-stroke, mark: (end: "stealth", scale: 0.55, fill: a-col))
  draw.arc-through((8.45, 5.50), (7.92, 6.61), (6.94, 7.32), stroke: dot-stroke, mark: (end: "stealth", scale: 0.55, fill: a-col))
  draw.arc-through((5.06, 2.68), (4.08, 3.39), (3.55, 4.50), stroke: dot-stroke, mark: (end: "stealth", scale: 0.55, fill: a-col))
  draw.arc-through((6.94, 2.68), (7.92, 3.39), (8.45, 4.50), stroke: dot-stroke, mark: (end: "stealth", scale: 0.55, fill: a-col))
  // 节点
  draw.content((6, 9.35), text(font: ("Noto Sans SC",), size: 11pt, weight: "bold", fill: ink)[民粹主义])
  draw.content((1.25, 5), text(font: ("Noto Sans SC",), size: 11pt, weight: "bold", fill: ink)[市场])
  draw.content((10.75, 5), text(font: ("Noto Sans SC",), size: 11pt, weight: "bold", fill: ink)[民主])
  draw.content((6, 0.75), text(font: ("Noto Sans SC",), size: 11pt, weight: "bold", fill: ink)[竞争法])
  // 弧线编号
  let lab = text.with(font: ("Times New Roman",), size: 8.5pt, weight: "bold", fill: gray)
  draw.content((1.55, 8.45), lab[B1], anchor: "center")
  draw.content((9.85, 8.45), text(font: ("Times New Roman",), size: 8.5pt, weight: "bold", fill: gray)[A1], anchor: "center")
  draw.content((4.35, 8.10), text(font: ("Times New Roman",), size: 8.5pt, weight: "bold", fill: gray)[B4], anchor: "center")
  draw.content((7.65, 8.10), text(font: ("Times New Roman",), size: 8.5pt, weight: "bold", fill: gray)[A4], anchor: "center")
  draw.content((1.55, 1.55), text(font: ("Times New Roman",), size: 8.5pt, weight: "bold", fill: gray)[B2], anchor: "center")
  draw.content((4.35, 1.90), text(font: ("Times New Roman",), size: 8.5pt, weight: "bold", fill: gray)[B3], anchor: "center")
  draw.content((7.65, 1.90), text(font: ("Times New Roman",), size: 8.5pt, weight: "bold", fill: gray)[A3], anchor: "center")
  draw.content((9.85, 1.55), text(font: ("Times New Roman",), size: 8.5pt, weight: "bold", fill: gray)[A2], anchor: "center")
}, length: 0.95cm)

// ---------- 图 3.1 / 7.2：影响情景矩阵 ----------
#let impact-matrix() = canvas({
  let ax = (paint: rgb("#2b2f33"), thickness: 0.75pt, dash: (0.8pt, 2.1pt))
  // 纵轴（向上箭头）
  draw.line((0, -2.55), (0, 2.45), stroke: ax, mark: (end: "stealth", scale: 0.55, fill: rgb("#2b2f33")))
  // 横轴（向右箭头）
  draw.line((-3.35, 0), (3.55, 0), stroke: ax, mark: (end: "stealth", scale: 0.55, fill: rgb("#2b2f33")))
  // 轴标签
  draw.content((0, 3.10), text(font: ("Noto Sans SC",), size: 9pt, fill: ink)[对自由市场经济模式的重新评价])
  draw.content((1.55, -0.42), text(font: ("Noto Sans SC",), size: 8.6pt, fill: ink)[制衡与法治的削弱], anchor: "north")
  // 象限标题
  let q = text.with(font: ("Noto Sans SC",), size: 13pt, weight: "bold", fill: rgb("#3a3f45"))
  draw.content((-1.75, 1.55), q[边缘化], anchor: "center")
  draw.content((1.75, 1.55), q[解构], anchor: "center")
  draw.content((-1.75, -1.15), q[有限影响], anchor: "center")
  draw.content((1.75, -1.15), q[萎缩], anchor: "center")
}, length: 1.45cm)
