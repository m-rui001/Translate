// 表格矢量化：按原图像素坐标绘制横/竖线与单元格文本（非位图）
#set page(width: 400.000pt, height: 64.530pt, margin: 0pt, fill: white)
#set text(font: "Times New Roman", size: 10pt, fill: black)
#set par(justify: false, leading: 0.55em)

#place(top + left, dx: 0.000pt, dy: 2.991pt)[#line(length: 400.000pt, stroke: 0.9pt + luma(151))]
#place(top + left, dx: 0.000pt, dy: 17.949pt)[#line(length: 400.000pt, stroke: 0.5pt + luma(151))]
#place(top + left, dx: 0.000pt, dy: 32.051pt)[#line(length: 400.000pt, stroke: 0.5pt + luma(151))]
#place(top + left, dx: 0.000pt, dy: 46.154pt)[#line(length: 400.000pt, stroke: 0.5pt + luma(151))]
#place(top + left, dx: 0.000pt, dy: 60.684pt)[#line(length: 400.000pt, stroke: 0.9pt + luma(151))]
#place(top + left, dx: 91.880pt, dy: 2.991pt)[#line(angle: 90deg, length: 57.692pt, stroke: 0.45pt + luma(170))]
#place(top + left, dx: 149.145pt, dy: 2.991pt)[#line(angle: 90deg, length: 57.692pt, stroke: 0.45pt + luma(170))]
#place(top + left, dx: 208.547pt, dy: 2.991pt)[#line(angle: 90deg, length: 57.692pt, stroke: 0.45pt + luma(170))]
#place(top + left, dx: 298.718pt, dy: 2.991pt)[#line(angle: 90deg, length: 57.692pt, stroke: 0.45pt + luma(170))]
#place(top + left, dx: 355.983pt, dy: 2.991pt)[#line(angle: 90deg, length: 57.692pt, stroke: 0.45pt + luma(170))]
#place(top + left, dx: 0.000pt, dy: 2.991pt, block(width: 208.547pt, height: 14.957pt, inset: (left: 3.419pt, right: 1.709pt))[#align(left + horizon, text(size: 12.821pt, fill: black)[(a) Stayers])])
#place(top + left, dx: 208.547pt, dy: 2.991pt, block(width: 191.453pt, height: 14.957pt, inset: (left: 3.419pt, right: 1.709pt))[#align(left + horizon, text(size: 12.821pt, fill: black)[(b) Movers])])
#place(top + left, dx: 0.000pt, dy: 17.949pt, block(width: 91.880pt, height: 14.103pt, inset: (left: 1.709pt, right: 1.709pt))[#align(left + horizon, text(size: 12.821pt, fill: black)[Cluster: Stayers])])
#place(top + left, dx: 91.880pt, dy: 17.949pt, block(width: 57.265pt, height: 14.103pt, inset: (left: 1.709pt, right: 1.709pt))[#align(center + horizon, text(size: 12.821pt, fill: black)[→ Low])])
#place(top + left, dx: 149.145pt, dy: 17.949pt, block(width: 59.402pt, height: 14.103pt, inset: (left: 1.709pt, right: 1.709pt))[#align(center + horizon, text(size: 12.821pt, fill: black)[→ High])])
#place(top + left, dx: 208.547pt, dy: 17.949pt, block(width: 90.171pt, height: 14.103pt, inset: (left: 1.709pt, right: 1.709pt))[#align(left + horizon, text(size: 12.821pt, fill: black)[Cluster: Movers])])
#place(top + left, dx: 298.718pt, dy: 17.949pt, block(width: 57.265pt, height: 14.103pt, inset: (left: 1.709pt, right: 1.709pt))[#align(center + horizon, text(size: 12.821pt, fill: black)[→ Low])])
#place(top + left, dx: 355.983pt, dy: 17.949pt, block(width: 44.017pt, height: 14.103pt, inset: (left: 1.709pt, right: 1.709pt))[#align(center + horizon, text(size: 12.821pt, fill: black)[→ High])])
#place(top + left, dx: 0.000pt, dy: 32.051pt, block(width: 91.880pt, height: 14.103pt, inset: (left: 1.709pt, right: 1.709pt))[#align(left + horizon, text(size: 12.821pt, fill: black)[Low →])])
#place(top + left, dx: 91.880pt, dy: 32.051pt, block(width: 57.265pt, height: 14.103pt, inset: (left: 1.709pt, right: 1.709pt))[#align(center + horizon, text(size: 12.821pt, fill: black)[1])])
#place(top + left, dx: 149.145pt, dy: 32.051pt, block(width: 59.402pt, height: 14.103pt, inset: (left: 1.709pt, right: 1.709pt))[#align(center + horizon, text(size: 12.821pt, fill: black)[0])])
#place(top + left, dx: 208.547pt, dy: 32.051pt, block(width: 90.171pt, height: 14.103pt, inset: (left: 1.709pt, right: 1.709pt))[#align(left + horizon, text(size: 12.821pt, fill: black)[Low →])])
#place(top + left, dx: 298.718pt, dy: 32.051pt, block(width: 57.265pt, height: 14.103pt, inset: (left: 1.709pt, right: 1.709pt))[#align(center + horizon, text(size: 12.821pt, fill: black)[0.6])])
#place(top + left, dx: 355.983pt, dy: 32.051pt, block(width: 44.017pt, height: 14.103pt, inset: (left: 1.709pt, right: 1.709pt))[#align(center + horizon, text(size: 12.821pt, fill: black)[0.4])])
#place(top + left, dx: 0.000pt, dy: 46.154pt, block(width: 91.880pt, height: 14.530pt, inset: (left: 1.709pt, right: 1.709pt))[#align(left + horizon, text(size: 12.821pt, fill: black)[High →])])
#place(top + left, dx: 91.880pt, dy: 46.154pt, block(width: 57.265pt, height: 14.530pt, inset: (left: 1.709pt, right: 1.709pt))[#align(center + horizon, text(size: 12.821pt, fill: black)[0])])
#place(top + left, dx: 149.145pt, dy: 46.154pt, block(width: 59.402pt, height: 14.530pt, inset: (left: 1.709pt, right: 1.709pt))[#align(center + horizon, text(size: 12.821pt, fill: black)[1])])
#place(top + left, dx: 208.547pt, dy: 46.154pt, block(width: 90.171pt, height: 14.530pt, inset: (left: 1.709pt, right: 1.709pt))[#align(left + horizon, text(size: 12.821pt, fill: black)[High →])])
#place(top + left, dx: 298.718pt, dy: 46.154pt, block(width: 57.265pt, height: 14.530pt, inset: (left: 1.709pt, right: 1.709pt))[#align(center + horizon, text(size: 12.821pt, fill: black)[0.3])])
#place(top + left, dx: 355.983pt, dy: 46.154pt, block(width: 44.017pt, height: 14.530pt, inset: (left: 1.709pt, right: 1.709pt))[#align(center + horizon, text(size: 12.821pt, fill: black)[0.7])])
