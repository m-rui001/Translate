// 图 6.4 预应力损失计算流程图
#set page(width: 11.4cm, height: 17.6cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(11.4, 17.6)
  let bw = 7.0
  let cx = 4.45
  let lane = 9.85
  let box(y, h, txt, w: bw, fill: white, size: 6.8pt) = {
    rect((cx - w / 2, y), (cx + w / 2, y + h), fill: fill, stroke: 0.7pt + ink)
    content((cx, y + h / 2), anchor: "center", par(first-line-indent: 0pt, justify: false, leading: 0.58em, text(size: size, txt)))
  }
  let dia(y, h, hw, txt) = {
    poly(((cx, y + h), (cx + hw, y + h / 2), (cx, y), (cx - hw, y + h / 2)), fill: white, col: ink, th: 0.7pt, close: true)
    content((cx, y + h / 2), anchor: "center", par(first-line-indent: 0pt, justify: false, leading: 0.58em, text(size: 6.6pt, txt)))
  }
  let dl(x) = arrow((x, 0), (x, 0), th: 0.6pt)

  // 自上而下主流程
  box(16.62, 0.62, "开始", w: 3.0, fill: luma(238))
  arrow((cx, 16.6), (cx, 16.12), th: 0.6pt)
  box(15.4, 0.72, "输入梁参数", fill: luma(238))
  arrow((cx, 15.38), (cx, 14.92), th: 0.6pt)
  box(14.2, 0.72, "将梁划分为若干分段", fill: luma(238))
  arrow((cx, 14.18), (cx, 13.72), th: 0.6pt)
  box(13.0, 0.72, "输入 $i = 1, 1 <= i <= n$")
  arrow((cx, 12.98), (cx, 12.52), th: 0.6pt)
  box(11.8, 0.72, "计算锈胀压力")
  arrow((cx, 11.78), (cx, 11.32), th: 0.6pt)
  box(10.6, 0.72, "计算钢绞线拉应力 $f_(p,i)$")
  arrow((cx, 10.58), (cx, 10.12), th: 0.6pt)
  box(9.4, 0.72, "计算黏结强度")
  arrow((cx, 9.38), (cx, 8.92), th: 0.6pt)
  box(7.92, 1.0, "计算预应力钢绞线、混凝土及钢筋中的力和应变", fill: white)
  arrow((cx, 7.9), (cx, 7.08), th: 0.6pt)

  // 判断 1：应变相容
  dia(5.78, 1.3, 3.25, [应变相容\ $Delta epsilon_(c,i) = Delta epsilon_(p,i)$])
  // 判断 2：力平衡
  dia(3.78, 1.35, 3.55, [力平衡\ $C_i + F'_ (s,i) - T_(p,i) - F_(s,i) = 0$])

  // 判断 1 → 判断 2（是）
  arrow((cx, 5.78), (cx, 5.13), th: 0.6pt)
  content((cx + 0.22, 5.44), anchor: "west", text(size: 6.4pt)[是])
  // 判断 2 → 结果（是）
  arrow((cx, 3.78), (cx, 3.12), th: 0.6pt)
  content((cx + 0.22, 3.44), anchor: "west", text(size: 6.4pt)[是])

  box(2.35, 0.77, "计算有效预应力和预应力损失", fill: luma(238))
  arrow((cx, 2.33), (cx, 1.84), th: 0.6pt)
  box(1.12, 0.62, "结束", w: 3.0, fill: luma(238))

  // 右侧回路：任一判断为“否”时，i = i + 1 并返回输入 i 的步骤
  let y1 = 6.43
  let y2 = 4.455
  let yIn = 13.36
  line((cx + 3.25, y1), (lane, y1), stroke: 0.55pt + ink)
  line((cx + 3.55, y2), (lane, y2), stroke: 0.55pt + ink)
  line((lane, y2), (lane, yIn), stroke: 0.55pt + ink)
  arrow((lane, yIn), (cx + bw / 2, yIn), th: 0.55pt)
  content((cx + 3.38, y1 + 0.22), anchor: "west", text(size: 6.4pt)[否])
  content((cx + 3.68, y2 + 0.22), anchor: "west", text(size: 6.4pt)[否])
  content((lane + 0.62, 9.6), anchor: "center", text(size: 6.3pt)[$i = i + 1$])
})
