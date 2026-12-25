// 图 7.14 钢绞线断裂后 PT 梁抗弯承载力计算流程图
#set page(width: 15cm, height: 8.2cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.4pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 8.2)
  let bw = 2.8
  let bh = 0.72
  let node(x, y, txt, shape: "box", fill: white) = {
    if shape == "box" { rect((x - bw / 2, y - bh / 2), (x + bw / 2, y + bh / 2), fill: fill, stroke: 0.6pt + ink) }
    else if shape == "round" { rect((x - bw / 2, y - bh / 2), (x + bw / 2, y + bh / 2), radius: 0.15, fill: fill, stroke: 0.6pt + ink) }
    else if shape == "diam" {
      poly(((x - bw / 2, y), (x, y + bh / 2), (x + bw / 2, y), (x, y - bh / 2)), fill: fill, col: ink, th: 0.6pt, close: true)
    }
    content((x, y), anchor: "center", text(size: 5.8pt, txt))
  }
  let ar(x1, y1, x2, y2) = { arrow((x1, y1), (x2, y2), th: 0.55pt) }
  // 第一列
  node(1.7, 7.2, [Start], shape: "round")
  node(1.7, 6.0, [输入：几何尺寸、材料参数、\ 钢绞线断裂位置])
  node(1.7, 4.75, [计算断裂后钢绞线\ 残余预应力及二次锚固])
  node(1.7, 3.5, [确定截面应变协调\ 与材料本构关系])
  node(1.7, 2.25, [假定中和轴位置\ 计算各材料力])
  node(1.7, 1.0, [$Σ N = 0$ 是否满足？], shape: "diam")
  ar(1.7, 6.72, 1.7, 6.36)
  ar(1.7, 5.64, 1.7, 5.11)
  ar(1.7, 4.39, 1.7, 3.86)
  ar(1.7, 3.14, 1.7, 2.61)
  ar(1.7, 1.89, 1.7, 1.36)
  // 第二列
  node(5.3, 3.5, [计算截面弯矩\ 与抗弯承载力 $M_u$])
  node(5.3, 2.25, [计算极限弯矩\ 与荷载—挠度关系])
  node(5.3, 1.0, [输出：承载力、\ 破坏模式与曲线])
  node(5.3, 7.2, [开始：断裂后 PT 梁], shape: "round", fill: rgb("#eef4fa"))
  node(5.3, 6.0, [建立有限元模型\ 或截面分层模型])
  node(5.3, 4.75, [施加预应力与\ 断裂后残余应力])
  ar(5.3, 6.72, 5.3, 6.36)
  ar(5.3, 5.64, 5.3, 5.11)
  ar(5.3, 4.39, 5.3, 3.86)
  ar(5.3, 3.14, 5.3, 2.61)
  ar(5.3, 1.89, 5.3, 1.36)
  // 连接两列
  ar(3.1, 4.75, 3.9, 4.75)
  ar(3.1, 3.5, 3.9, 3.5)
  // 判断分支：否 → 调整中和轴；是 → 输出
  ar(1.7, 0.64, 1.7, 0.3)
  line((1.7, 0.3), (4.0, 0.3), stroke: 0.55pt + ink)
  ar(4.0, 0.3, 4.0, 0.82)
  lbl(1.9, 0.42, [是], size: 5.6pt)
  line((0.3, 1.0), (0.3, 2.25), stroke: 0.55pt + ink)
  ar(0.3, 1.0, 0.3, 1.0 + 0.01)
  line((1.7, 0.64), (1.7, 0.55), stroke: 0.55pt + ink)
  line((0.3, 0.55), (0.55, 0.55), stroke: 0.55pt + ink)
  line((1.7, 0.55), (1.7, 1.0), stroke: 0.55pt + ink)
  // 循环返回：否
  line((0.3, 2.25), (0.3, 0.4), stroke: 0.55pt + ink)
  ar(0.3, 0.4, 0.3, 2.25 + 0.01)
  lbl(0.78, 0.85, [否], size: 5.6pt)
  // 第三列流程（断裂后承载力计算的分步）
  let seq = (
    (8.9, 7.2, [断裂后预应力损失\ 与传递长度]),
    (8.9, 6.0, [有效预应力 $f_(p e)$]),
    (8.9, 4.75, [截面承载力公式\ 与规范对比]),
    (8.9, 3.5, [试验验证与参数分析]),
    (8.9, 2.25, [结束]),
  )
  for (x, y, t) in seq { node(x, y, t, shape: if t == [结束] { "round" } else { "box" }, fill: if t == [结束] { white } else { rgb("#fafaf6") }) }
  ar(5.3, 4.75, 7.5, 4.75)
  for i in range(4) { ar(8.9, seq.at(i).at(1) - bh / 2, 8.9, seq.at(i + 1).at(1) + bh / 2) }
  lbl(7.6, 5.1, [裂缝/应变], size: 5.4pt)
  // 循环返回线
  line((8.9, 4.39), (8.9, 4.1), stroke: 0.55pt + ink)
})
