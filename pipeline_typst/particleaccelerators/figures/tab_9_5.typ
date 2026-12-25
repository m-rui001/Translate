// 表 9.6  FODO 单元输入文件 FD.inc（等宽文本矢量重排）
#set page(width: 8.0cm, height: 9.88cm, margin: 0.15cm)
#set text(font: ("DejaVu Sans Mono", "Consolas", "Courier New"), size: 8.5pt, fill: black)
#set par(leading: 0.85em, first-line-indent: 0pt, justify: false)
#raw(block: true, "! File: FD.inc

'MARKER'  FD_S
'INCLUDE'
1
BF2.inc[BF2_S:BF2_E]
'INCLUDE'
1
BD2.inc[BD2_S:BD2_E]
'MARKER'  FD_E
'END'")
