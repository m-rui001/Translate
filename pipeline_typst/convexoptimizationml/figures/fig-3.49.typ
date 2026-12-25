// 图 3.49 基于互信息的公平分类器与 GAN 的结构对比
#set page(width: 15cm, height: 6.42cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 1157
#let Hpx = 495
#let u = 15cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 表头分隔线
  seg(565, 5, 565, 485, color: ink, thick: 2.0pt)
  seg(10, 96, 1150, 96, color: ink, thick: 2.0pt)

  // 表头
  lbl(283, 50, [基于互信息的公平分类器], size: 17pt)
  lbl(858, 50, [GAN], size: 17pt)

  // 左列：MI 公平分类器
  lbl(283, 150, [判别器], size: 16pt)
  lbl(283, 245, [从预测中识别], size: 15pt)
  lbl(283, 290, [敏感属性], size: 15pt)
  lbl(283, 380, [分类器], size: 17pt, fill: rgb("#2f3fa0"))
  lbl(283, 445, [最大化预测准确率], size: 15pt)

  // 右列：GAN
  lbl(858, 150, [判别器], size: 16pt)
  lbl(858, 245, [目标：区分真实样本], size: 15pt)
  lbl(858, 290, [与伪造样本], size: 15pt)
  lbl(858, 380, [生成器], size: 17pt, fill: rgb("#d62b2b"))
  lbl(858, 445, [生成逼真的伪造样本], size: 15pt)
})
