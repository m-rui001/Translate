// =====================================================================
// 图 ch04_fig03 —— 基于卫星图像的 IW 波峰位置预测模型流程
// 原图 923×543：卫星图像 → 初始 IW 波峰 → 参数提取 → 预测模型（PD/PS 模块，
// 全连接神经网络）→ 预测位置；虚线为迭代重算回路
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 923
#let H = 543
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let green = rgb("#82b366")
#let orange = rgb("#d79b00")
#let gray = rgb("#a8a8a8")
#let blue = rgb("#5b8fc9")
#let 模块 = (x0, y0, x1, y1, fillc, body, size: 8pt) => {
  rect(x0, y0, x1, y1, fill: fillc, stroke: rgb("#666666"), radius: 3pt)
  txt((x0 + x1) / 2, (y0 + y1) / 2, body, size: size, fill: white, weight: "bold")
}
#let dash-line(pts) = ln(pts, stroke: (paint: rgb("#555555"), thickness: 0.8pt), dash: "dashed")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部：卫星图像 → 初始 IW 波峰
  模块(320, 10, 466, 34, green, [卫星图像], size: 8pt)
  arr((393, 34), (393, 46), stroke: 0.8pt, scale: 0.5)
  模块(326, 46, 466, 80, green, [初始内波], size: 8pt)
  txt(396, 60, [初始内波], size: 8pt, fill: white, weight: "bold")
  txt(396, 72, [波峰], size: 8pt, fill: white, weight: "bold")

  // 浅蓝主框（预测模型外框）
  rect(142, 108, 650, 474, fill: rgb("#e8f0fa"), stroke: rgb("#6c8ebf"))
  // 浅橙参数提取区
  rect(156, 118, 638, 292, fill: rgb("#fde6cc"), stroke: none)
  txt(580, 286, [参数], size: 9pt, weight: "bold", style: "italic")
  txt(580, 300, [提取], size: 9pt, weight: "bold", style: "italic")

  // 四个初始参数（橙 + 蓝）
  模块(166, 126, 288, 162, orange, [长度], size: 8pt)
  txt(227, 152, [长度], size: 8pt, fill: white, weight: "bold")
  txt(227, 164, [], size: 8pt)
  // 重新写完整多行文字
  rect(166, 126, 288, 168, fill: orange, stroke: rgb("#666666"), radius: 3pt)
  txt(227, 140, [长度], size: 8pt, fill: white, weight: "bold")
  txt(227, 154, [波峰], size: 8pt, fill: white, weight: "bold")
  rect(296, 126, 398, 168, fill: orange, stroke: rgb("#666666"), radius: 3pt)
  txt(347, 140, [纬度], size: 8pt, fill: white, weight: "bold")
  txt(347, 154, [经度], size: 8pt, fill: white, weight: "bold")
  rect(406, 126, 508, 168, fill: orange, stroke: rgb("#666666"), radius: 3pt)
  txt(457, 140, [峰峰值], size: 8pt, fill: white, weight: "bold")
  txt(457, 154, [距离], size: 8pt, fill: white, weight: "bold")
  rect(512, 126, 632, 168, fill: blue, stroke: rgb("#666666"), radius: 3pt)
  txt(572, 140, [初始传播], size: 8pt, fill: white, weight: "bold")
  txt(572, 154, [方向], size: 8pt, fill: white, weight: "bold")
  // 顶部波峰指向四个参数块
  for c in (227, 347, 457, 572) { arr((393, 80), (c, 124), stroke: 0.8pt, scale: 0.45) }

  // 外部数据源
  模块(200, 196, 268, 226, gray, [Etopo1], size: 8pt)
  模块(352, 196, 448, 226, gray, [WOA2018], size: 8pt)
  arr((200, 168), (210, 194), stroke: 0.8pt, scale: 0.45)
  arr((347, 168), (250, 194), stroke: 0.8pt, scale: 0.45)
  arr((572, 168), (448, 194), stroke: 0.8pt, scale: 0.45)

  // 三个提取参数
  rect(180, 240, 274, 282, fill: orange, stroke: rgb("#666666"), radius: 3pt)
  txt(227, 254, [水深], size: 8pt, fill: white, weight: "bold")
  rect(286, 240, 390, 282, fill: orange, stroke: rgb("#666666"), radius: 3pt)
  txt(338, 254, [Mixed Layer], size: 8pt, fill: white, weight: "bold")
  txt(338, 268, [depth], size: 8pt, fill: white, weight: "bold")
  rect(404, 240, 500, 282, fill: orange, stroke: rgb("#666666"), radius: 3pt)
  txt(452, 254, [Density], size: 8pt, fill: white, weight: "bold")
  txt(452, 268, [difference], size: 8pt, fill: white, weight: "bold")
  arr((234, 226), (227, 238), stroke: 0.8pt, scale: 0.45)
  arr((452, 226), (338, 238), stroke: 0.8pt, scale: 0.45)
  arr((452, 226), (452, 238), stroke: 0.8pt, scale: 0.45)

  // 预测模型标题与向下箭头
  txt(244, 322, [Forecast 模型], size: 10pt, weight: "bold")
  arr((404, 292), (404, 310), stroke: 3pt, fill: gray, scale: 0.8)

  // 两个虚线模块框
  draw.line(P(190, 344), P(318, 344), P(318, 466), P(190, 466), close: true, fill: none, stroke: (paint: rgb("#444444"), thickness: 0.8pt, dash: "dashed"))
  txt(254, 330, [PD 模块], size: 8pt, weight: "bold")
  draw.line(P(470, 344), P(602, 344), P(602, 466), P(470, 466), close: true, fill: none, stroke: (paint: rgb("#444444"), thickness: 0.8pt, dash: "dashed"))
  txt(536, 330, [PS 模块], size: 8pt, weight: "bold")
  // 模块内神经网络示意（灰线束）
  for i in range(7) {
    for j in range(5) {
      let yl = 356 + i * 14
      let yr = 366 + j * 18
      ln(((212, yl), (300, yr)), stroke: (paint: rgb("#b8b8b8"), thickness: 0.4pt))
    }
  }
  for i in range(6) {
    for j in range(5) {
      ln(((486, 356 + i * 16), (586, 366 + j * 18)), stroke: (paint: rgb("#b8b8b8"), thickness: 0.4pt))
    }
  }
  // 模块下方标注
  txt(254, 482, [Propagation direction], size: 7.5pt)
  txt(536, 482, [Propagation velocity], size: 7.5pt)
  // 全连接神经网络文字
  txt(396, 406, [Fully 全连接], size: 9pt, weight: "bold", style: "italic")
  txt(396, 420, [Neural Network], size: 9pt, weight: "bold", style: "italic")

  // 底部输出
  arr((404, 476), (404, 494), stroke: 3pt, fill: gray, scale: 0.8)
  模块(346, 500, 466, 534, green, [], size: 8pt)
  txt(406, 510, [预测ed], size: 8pt, fill: white, weight: "bold")
  txt(406, 524, [IW location], size: 8pt, fill: white, weight: "bold")

  // 左侧迭代回路：预测ed → Recalculation → 顶部 初始内波
  dash-line(((346, 518), (60, 518), (60, 286), (576, 110), (466, 110)))
  // Recalculation of input parameters（绿框）
  rect(8, 260, 112, 312, fill: green, stroke: rgb("#666666"), radius: 3pt)
  txt(60, 274, [Recalculation of], size: 7.5pt, fill: white, weight: "bold")
  txt(60, 288, [input parameters], size: 7.5pt, fill: white, weight: "bold")
  arr((60, 312), (60, 336), stroke: 0.8pt, scale: 0.5)
  // 左侧竖排 Iterative running
  draw.content(P(36, 180), anchor: "center", text(size: 9pt, weight: "bold", rotate(-90deg, reflow: true)[Iterative running]))
  // 顶部虚线指回初始波峰
  dash-line(((60, 70), (326, 70)))
  arr((60, 286), (60, 70), stroke: 0.8pt, scale: 0.5)

  // 图例（右下）
  let ly = (380, 408, 436, 464)
  let items = ((green, [模型 input/输出]), (gray, [External data source]), (orange, [输入 parameters for PS]), (blue, [Additional input parameter for PD]))
  for i in range(4) {
    rect(668, ly.at(i) - 9, 694, ly.at(i) + 9, fill: items.at(i).at(0), stroke: rgb("#666666"))
    txt(700, ly.at(i), items.at(i).at(1), size: 8pt, weight: "bold", style: "italic", anchor: "west")
  }
})
