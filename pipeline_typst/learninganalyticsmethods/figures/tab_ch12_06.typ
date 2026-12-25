// 表格矢量化：按原图像素坐标绘制横/竖线与单元格文本（非位图）
#set page(width: 400.000pt, height: 64.255pt, margin: 0pt, fill: white)
#set text(font: "Times New Roman", size: 10pt, fill: black)
#set par(justify: false, leading: 0.55em)

#place(top + left, dx: 0.000pt, dy: 3.404pt)[#line(length: 400.000pt, stroke: 0.9pt + luma(151))]
#place(top + left, dx: 0.000pt, dy: 17.872pt)[#line(length: 400.000pt, stroke: 0.5pt + luma(151))]
#place(top + left, dx: 0.000pt, dy: 32.340pt)[#line(length: 400.000pt, stroke: 0.5pt + luma(151))]
#place(top + left, dx: 0.000pt, dy: 46.383pt)[#line(length: 400.000pt, stroke: 0.5pt + luma(151))]
#place(top + left, dx: 0.000pt, dy: 60.426pt)[#line(length: 400.000pt, stroke: 0.9pt + luma(151))]
#place(top + left, dx: 80.851pt, dy: 3.404pt)[#line(angle: 90deg, length: 57.021pt, stroke: 0.45pt + luma(170))]
#place(top + left, dx: 140.851pt, dy: 3.404pt)[#line(angle: 90deg, length: 57.021pt, stroke: 0.45pt + luma(170))]
#place(top + left, dx: 202.979pt, dy: 3.404pt)[#line(angle: 90deg, length: 57.021pt, stroke: 0.45pt + luma(170))]
#place(top + left, dx: 281.702pt, dy: 3.404pt)[#line(angle: 90deg, length: 57.021pt, stroke: 0.45pt + luma(170))]
#place(top + left, dx: 342.128pt, dy: 3.404pt)[#line(angle: 90deg, length: 57.021pt, stroke: 0.45pt + luma(170))]
#place(top + left, dx: 0.000pt, dy: 3.404pt, block(width: 202.979pt, height: 14.468pt, inset: (left: 3.404pt, right: 1.702pt))[#align(left + horizon, text(size: 12.766pt, fill: black)[(a) Stayers])])
#place(top + left, dx: 202.979pt, dy: 3.404pt, block(width: 197.021pt, height: 14.468pt, inset: (left: 3.404pt, right: 1.702pt))[#align(left + horizon, text(size: 12.766pt, fill: black)[(b) Movers])])
#place(top + left, dx: 0.000pt, dy: 17.872pt, block(width: 80.851pt, height: 14.468pt, inset: (left: 1.702pt, right: 1.702pt))[#align(left + horizon, text(size: 12.766pt, fill: black)[Cluster: Stayers])])
#place(top + left, dx: 80.851pt, dy: 17.872pt, block(width: 60.000pt, height: 14.468pt, inset: (left: 1.702pt, right: 1.702pt))[#align(center + horizon, text(size: 12.766pt, fill: black)[Low scores])])
#place(top + left, dx: 140.851pt, dy: 17.872pt, block(width: 62.128pt, height: 14.468pt, inset: (left: 1.702pt, right: 1.702pt))[#align(center + horizon, text(size: 12.766pt, fill: black)[High scores])])
#place(top + left, dx: 202.979pt, dy: 17.872pt, block(width: 78.723pt, height: 14.468pt, inset: (left: 1.702pt, right: 1.702pt))[#align(left + horizon, text(size: 12.766pt, fill: black)[Cluster: Movers])])
#place(top + left, dx: 281.702pt, dy: 17.872pt, block(width: 60.426pt, height: 14.468pt, inset: (left: 1.702pt, right: 1.702pt))[#align(center + horizon, text(size: 12.766pt, fill: black)[Low scores])])
#place(top + left, dx: 342.128pt, dy: 17.872pt, block(width: 57.872pt, height: 14.468pt, inset: (left: 1.702pt, right: 1.702pt))[#align(center + horizon, text(size: 12.766pt, fill: black)[High scores])])
#place(top + left, dx: 0.000pt, dy: 32.340pt, block(width: 80.851pt, height: 14.043pt, inset: (left: 1.702pt, right: 1.702pt))[#align(left + horizon, text(size: 12.766pt, fill: black)[Low ability])])
#place(top + left, dx: 80.851pt, dy: 32.340pt, block(width: 60.000pt, height: 14.043pt, inset: (left: 1.702pt, right: 1.702pt))[#align(center + horizon, text(size: 12.766pt, fill: black)[0.9])])
#place(top + left, dx: 140.851pt, dy: 32.340pt, block(width: 62.128pt, height: 14.043pt, inset: (left: 1.702pt, right: 1.702pt))[#align(center + horizon, text(size: 12.766pt, fill: black)[0.1])])
#place(top + left, dx: 202.979pt, dy: 32.340pt, block(width: 78.723pt, height: 14.043pt, inset: (left: 1.702pt, right: 1.702pt))[#align(left + horizon, text(size: 12.766pt, fill: black)[Low ability])])
#place(top + left, dx: 281.702pt, dy: 32.340pt, block(width: 60.426pt, height: 14.043pt, inset: (left: 1.702pt, right: 1.702pt))[#align(center + horizon, text(size: 12.766pt, fill: black)[0.7])])
#place(top + left, dx: 342.128pt, dy: 32.340pt, block(width: 57.872pt, height: 14.043pt, inset: (left: 1.702pt, right: 1.702pt))[#align(center + horizon, text(size: 12.766pt, fill: black)[0.3])])
#place(top + left, dx: 0.000pt, dy: 46.383pt, block(width: 80.851pt, height: 14.043pt, inset: (left: 1.702pt, right: 1.702pt))[#align(left + horizon, text(size: 12.766pt, fill: black)[High ability])])
#place(top + left, dx: 80.851pt, dy: 46.383pt, block(width: 60.000pt, height: 14.043pt, inset: (left: 1.702pt, right: 1.702pt))[#align(center + horizon, text(size: 12.766pt, fill: black)[0.1])])
#place(top + left, dx: 140.851pt, dy: 46.383pt, block(width: 62.128pt, height: 14.043pt, inset: (left: 1.702pt, right: 1.702pt))[#align(center + horizon, text(size: 12.766pt, fill: black)[0.9])])
#place(top + left, dx: 202.979pt, dy: 46.383pt, block(width: 78.723pt, height: 14.043pt, inset: (left: 1.702pt, right: 1.702pt))[#align(left + horizon, text(size: 12.766pt, fill: black)[High ability])])
#place(top + left, dx: 281.702pt, dy: 46.383pt, block(width: 60.426pt, height: 14.043pt, inset: (left: 1.702pt, right: 1.702pt))[#align(center + horizon, text(size: 12.766pt, fill: black)[0.2])])
#place(top + left, dx: 342.128pt, dy: 46.383pt, block(width: 57.872pt, height: 14.043pt, inset: (left: 1.702pt, right: 1.702pt))[#align(center + horizon, text(size: 12.766pt, fill: black)[0.8])])
