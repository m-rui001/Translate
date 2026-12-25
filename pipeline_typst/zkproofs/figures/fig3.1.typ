// =====================================================================
// 图 3.1 —— 二维布尔函数的真值表（列 0/1、行 0/1，取值 1,2,1,4）
// 原图：figures/fig3.1.png（474×306）
// 说明：坐标按原图像素量取（左上原点），CeTZ 中翻转 y 轴绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 474
#let H = 306
#let k = kit(W, H, wcm: 9.5)
#let (P, rect, ln, txt) = (k.P, k.rect, k.ln, k.txt)

#set page(width: 9.5cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 12pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 表格四周边框与内部分隔线（像素坐标实测：x=49,130,212；y=119,197,275）
  let lw = st(ink, 0.8pt)
  rect(49, 119, 212, 275, stroke: lw)
  ln((130, 119), (130, 275), stroke: lw)
  ln((49, 197), (212, 197), stroke: lw)

  // 列标题 0 / 1
  txt(89.5, 77, [0], size: 14pt)
  txt(171, 77, [1], size: 14pt)
  // 行标题 0 / 1（位于表格左侧）
  txt(28, 158, [0], size: 14pt)
  txt(28, 236, [1], size: 14pt)
  // 数据格：(0,0)=1,(0,1)=2,(1,0)=1,(1,1)=4
  txt(89.5, 158, [1], size: 15pt, weight: "bold")
  txt(171, 158, [2], size: 15pt, weight: "bold")
  txt(89.5, 236, [1], size: 15pt, weight: "bold")
  txt(171, 236, [4], size: 15pt, weight: "bold")
})
