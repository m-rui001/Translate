// 表 9.5  聚焦（左）与散焦（右）双透镜峰定义文件 BF2.inc / BD2.inc（等宽文本矢量重排）
#set page(width: 13.5cm, height: 9.86cm, margin: 0.12cm)
#set text(font: ("DejaVu Sans Mono", "Consolas", "Courier New"), size: 8.5pt, fill: black)
#set par(leading: 0.85em, first-line-indent: 0pt, justify: false)
#let col(s) = raw(block: true, s)
#grid(columns: (1fr, 1fr), column-gutter: 0.5cm,
  col("! File: BF2.inc

'MARKER'  BF2_S

'DRIFT'
23.999061
'INCLUDE'
1
F_BEND.inc[F_BEND_S:F_BEND_E]
 'DRIFT'
23.999061
'DRIFT'
23.999061
'INCLUDE'
1
F_BEND.inc[F_BEND_S:F_BEND_E]
 'DRIFT'
23.999061

'MARKER'  BF2_E

'END'"),
  col("! File: BD2.inc

'MARKER'  BD2_S

'DRIFT'
24.126561
'INCLUDE'
1
D_BEND.inc[D_BEND_S:D_BEND_E]
 'DRIFT'
24.126561
'DRIFT'
24.126561
'INCLUDE'
1
D_BEND.inc[D_BEND_S:D_BEND_E]
 'DRIFT'
24.126561

'MARKER'  BD2_E

'END'"))
