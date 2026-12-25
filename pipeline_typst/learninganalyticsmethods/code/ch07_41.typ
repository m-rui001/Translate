// code/ch07_41.png：代码运行结果表格（手写 Typst 表格，内容与原截图逐项一致）
// 原图 879×417 px；页面按原图比例。
#set page(width: 316.44pt, height: 150.12pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 4.0pt, fill: black)
#pad(left: 4pt, top: 2pt)[
#raw(block: true, lang: "r", "check_collinearity(lr)")

#text(size: 4.0pt)[\# Check for Multicollinearity]

#text(size: 4.0pt)[Low Correlation]

#table(
  columns: (55pt, 18pt, 50pt, 42pt, 42pt, 60pt),
  align: (left, right, right, right, right, right),
  stroke: (x, y) => if y == 0 or y == 1 { (top: 0.5pt) } else if y == 10 { (bottom: 0.5pt) } else { none },
  inset: (x: 0.8pt, y: 1.1pt),
  [*Term*], [*VIF*], [*VIF 95% CI*], [*Increased SE*], [*Tolerance*], [*Tolerance 95% CI*],
  [Course\_materials\_cnt], [3.02], [\[2.32, 4.08\]], [1.74], [0.33], [\[0.25, 0.43\]],
  [Group\_work\_cnt], [4.10], [\[3.09, 5.59\]], [2.02], [0.24], [\[0.18, 0.32\]],
  [Instructions\_cnt], [4.70], [\[3.52, 6.44\]], [2.17], [0.21], [\[0.16, 0.28\]],
  [Practicals\_cnt], [2.30], [\[1.81, 3.08\]], [1.52], [0.43], [\[0.32, 0.55\]],
  [Social\_cnt], [3.74], [\[2.83, 5.09\]], [1.93], [0.27], [\[0.20, 0.35\]],
  [Assignment\_cnt], [2.04], [\[1.63, 2.71\]], [1.43], [0.49], [\[0.37, 0.61\]],
  [avg\_daily\_cnt], [2.89], [\[2.23, 3.90\]], [1.70], [0.35], [\[0.26, 0.45\]],
  [avg\_session\_len], [2.24], [\[1.77, 3.00\]], [1.50], [0.45], [\[0.33, 0.56\]],
  [session\_len\_entropy], [2.65], [\[2.06, 3.56\]], [1.63], [0.38], [\[0.28, 0.49\]],
  [avg\_aday\_dist], [2.34], [\[1.84, 3.13\]], [1.53], [0.43], [\[0.32, 0.54\]],
)
]
