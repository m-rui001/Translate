// 图 5.16 黏结强度预测模型计算流程图
#set page(width: 10.5cm, height: 4.08cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.4pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(10.5, 4.08)
  // 三列流程：输入参数 → 迭代计算（混凝土开裂/锈胀）→ 黏结强度输出
  let box(x, y, w, h, txt, fill: white) = {
    rect((x, y), (x + w, y + h), fill: fill, stroke: 0.7pt + ink)
    content((x + w / 2, y + h / 2), anchor: "center", text(size: 5.6pt, txt))
  }
  // 左列输入
  box(0.45, 2.75, 2.15, 0.9, [输入几何与材料参数], fill: luma(240))
  box(0.45, 1.65, 2.15, 0.72, [计算锈胀压力 $p$], fill: luma(245))
  box(0.45, 0.55, 2.15, 0.72, [计算裂缝宽度 $w$], fill: luma(245))
  arrow((1.52, 2.72), (1.52, 2.39), th: 0.65pt)
  arrow((1.52, 1.62), (1.52, 1.29), th: 0.65pt)
  // 中列：迭代条件
  box(3.25, 1.55, 2.2, 0.95, [脱粘条件 / 保护层开裂], fill: luma(238))
  arrow((2.63, 1.0), (3.22, 1.85), th: 0.65pt)
  box(3.25, 0.35, 2.2, 0.75, [更新黏结应力 $τ$], fill: luma(245))
  arrow((4.35, 1.52), (4.35, 1.13), th: 0.65pt)
  // 右列：输出
  box(6.25, 1.55, 1.95, 0.95, [否 / 是？], fill: luma(238))
  arrow((5.48, 2.02), (6.22, 2.02), th: 0.65pt)
  box(8.6, 1.85, 1.55, 0.85, [输出黏结强度], fill: luma(238))
  arrow((8.22, 2.02), (8.57, 2.2), th: 0.65pt)
  // 返回循环
  line((4.35, 0.33), (4.35, 0.12), (0.35, 0.12), (0.35, 1.98), stroke: 0.55pt + ink)
  arrow((0.35, 1.98), (0.43, 1.98), th: 0.55pt)
  lbl(9.35, 3.6, [开始], size: 6.6pt)
  arrow((9.35, 3.45), (9.35, 2.75), th: 0.55pt)
  line((9.35, 2.75), (2.62, 2.75), stroke: 0.55pt + ink)
  arrow((2.62, 2.75), (2.62, 2.95), th: 0.55pt)
  lbl(9.35, 3.85, [结束], size: 6.6pt)
})
