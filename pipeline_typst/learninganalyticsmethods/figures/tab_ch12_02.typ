// 表格矢量化：按原图像素坐标绘制横/竖线与单元格文本（非位图）
#set page(width: 400.000pt, height: 50.589pt, margin: 0pt, fill: white)
#set text(font: "Times New Roman", size: 10pt, fill: black)
#set par(justify: false, leading: 0.55em)

#place(top + left, dx: 0.000pt, dy: 3.001pt)[#line(length: 400.000pt, stroke: 0.9pt + luma(151))]
#place(top + left, dx: 0.000pt, dy: 17.578pt)[#line(length: 400.000pt, stroke: 0.5pt + luma(151))]
#place(top + left, dx: 0.000pt, dy: 32.154pt)[#line(length: 400.000pt, stroke: 0.5pt + luma(151))]
#place(top + left, dx: 0.000pt, dy: 46.731pt)[#line(length: 400.000pt, stroke: 0.9pt + luma(151))]
#place(top + left, dx: 158.628pt, dy: 3.001pt)[#line(angle: 90deg, length: 43.730pt, stroke: 0.45pt + luma(170))]
#place(top + left, dx: 337.835pt, dy: 3.001pt)[#line(angle: 90deg, length: 43.730pt, stroke: 0.45pt + luma(170))]
#place(top + left, dx: 0.000pt, dy: 3.001pt, block(width: 158.628pt, height: 14.577pt, inset: (left: 1.715pt, right: 1.715pt))[#align(left + horizon, text(size: 12.862pt, fill: black)[])])
#place(top + left, dx: 158.628pt, dy: 3.001pt, block(width: 179.207pt, height: 14.577pt, inset: (left: 1.715pt, right: 1.715pt))[#align(center + horizon, text(size: 12.862pt, fill: black)[→ Low])])
#place(top + left, dx: 337.835pt, dy: 3.001pt, block(width: 62.165pt, height: 14.577pt, inset: (left: 1.715pt, right: 1.715pt))[#align(center + horizon, text(size: 12.862pt, fill: black)[→ High])])
#place(top + left, dx: 0.000pt, dy: 17.578pt, block(width: 158.628pt, height: 14.577pt, inset: (left: 1.715pt, right: 1.715pt))[#align(left + horizon, text(size: 12.862pt, fill: black)[Low →])])
#place(top + left, dx: 158.628pt, dy: 17.578pt, block(width: 179.207pt, height: 14.577pt, inset: (left: 1.715pt, right: 1.715pt))[#align(center + horizon, text(size: 12.862pt, fill: black)[8/20 = 0.4])])
#place(top + left, dx: 337.835pt, dy: 17.578pt, block(width: 62.165pt, height: 14.577pt, inset: (left: 1.715pt, right: 1.715pt))[#align(center + horizon, text(size: 12.862pt, fill: black)[12/20 = 0.6])])
#place(top + left, dx: 0.000pt, dy: 32.154pt, block(width: 158.628pt, height: 14.577pt, inset: (left: 1.715pt, right: 1.715pt))[#align(left + horizon, text(size: 12.862pt, fill: black)[High →])])
#place(top + left, dx: 158.628pt, dy: 32.154pt, block(width: 179.207pt, height: 14.577pt, inset: (left: 1.715pt, right: 1.715pt))[#align(center + horizon, text(size: 12.862pt, fill: black)[10/16 = 0.625])])
#place(top + left, dx: 337.835pt, dy: 32.154pt, block(width: 62.165pt, height: 14.577pt, inset: (left: 1.715pt, right: 1.715pt))[#align(center + horizon, text(size: 12.862pt, fill: black)[6/16 = 0.375])])
