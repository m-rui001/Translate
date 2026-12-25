// =====================================================================
// 图 ch03_fig03 —— 池化模块（Pooling Module）内部结构
// 原图 923×1293：上图 a 为池化模块整体数据流（编码/提取/融合），
// 下图 b 为细胞内部 LSTM 式门控结构
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 923
#let H = 1293
#let wcm = 13.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let boxfill = rgb("#c5d98a")
#let modfill = rgb("#d8e4bc")
#let cellfill = rgb("#cde4ef")
#let featfill = rgb("#e8f0d8")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== a：整体数据流 =====================
  // Cell 外框（浅蓝）
  rect(102, 96, 884, 510, fill: cellfill, stroke: rgb("#7a9ab0"), radius: 5pt)
  // 循环预测模块 内框（浅绿）
  rect(112, 112, 588, 472, fill: rgb("#e4eccf"), stroke: rgb("#9ab07a"), radius: 4pt)
  txt(160, 484, [循环预测模块], size: 11pt, weight: "bold", anchor: "west")
  txt(704, 486, [单元], size: 16pt, weight: "bold")
  // 三个功能块（绿色圆角）
  rect(126, 150, 296, 226, fill: boxfill, stroke: rgb("#7a9a4a"), radius: 6pt)
  txt(211, 178, [编码], size: 9.5pt, weight: "bold")
  txt(211, 196, [细胞状态], size: 9.5pt, weight: "bold")
  rect(340, 262, 516, 338, fill: boxfill, stroke: rgb("#7a9a4a"), radius: 6pt)
  txt(428, 290, [提取], size: 9.5pt, weight: "bold")
  txt(428, 308, [隐藏状态], size: 9.5pt, weight: "bold")
  rect(126, 340, 296, 428, fill: boxfill, stroke: rgb("#7a9a4a"), radius: 6pt)
  txt(211, 372, [编码], size: 9.5pt, weight: "bold")
  txt(211, 390, [相关状态], size: 9.5pt, weight: "bold")
  // 特征融合模块（右侧浅绿块）
  rect(666, 190, 822, 372, fill: featfill, stroke: rgb("#a8c08a"), radius: 4pt)
  txt(744, 264, [特征], size: 11pt, weight: "bold")
  txt(744, 286, [融合], size: 11pt, weight: "bold")
  txt(744, 308, [模块], size: 11pt, weight: "bold")

  // 输入标签与水平线
  txt(44, 154, [$C_(t-1)^n$], size: 12pt)
  ln(((44, 166), (126, 166)), stroke: 0.8pt)
  txt(120, 176, [$H_(t-1)^n$], size: 12pt, anchor: "east")
  ln(((126, 196), (120, 196)), stroke: 0.8pt)
  txt(60, 340, [$X_t$], size: 12pt)
  ln(((96, 352), (126, 352)), stroke: 0.8pt)
  txt(76, 384, [$R_t^(n-1)$], size: 12pt)
  ln(((126, 396), (96, 396)), stroke: 0.8pt)

  // 编码 细胞状态 输出 → 乘法节点 ⊙ 与 C_hat
  ln(((296, 160), (536, 160)), stroke: 0.9pt)
  ln(((296, 196), (566, 196)), stroke: 0.9pt)
  // 到 提取 隐藏状态 的连线
  ln(((320, 160), (320, 262)), stroke: 0.9pt)
  ln(((320, 300), (340, 300)), stroke: 0.9pt)
  // H_{t-1} 分叉
  ln(((126, 196), (320, 196), (320, 286)), stroke: 0.9pt)
  // X_t 分叉到 提取 与 Relevance
  ln(((126, 340), (300, 340), (300, 318), (340, 318)), stroke: 0.9pt)
  // C_hat^(n)_{t-1} 标签与 ⊙
  txt(520, 114, [$hat(C)_(t-1)^n$], size: 13pt)
  circ(566, 160, 15, fill: white, stroke: 0.9pt)
  ln(((556, 150), (576, 170)), stroke: 0.8pt); ln(((556, 170), (576, 150)), stroke: 0.8pt)
  // H_hat 与 ⊙
  txt(540, 292, [$hat(H)_(t-1)^n$], size: 13pt)
  circ(566, 300, 15, fill: white, stroke: 0.9pt)
  ln(((556, 290), (576, 310)), stroke: 0.8pt); ln(((556, 310), (576, 290)), stroke: 0.8pt)
  // 顶部 C_t^{n-1} 输入
  arr((566, 22), (566, 145), stroke: 0.9pt, scale: 0.5)
  txt(560, 8, [$C_t^(n-1)$], size: 13pt)
  // 底部 H_t^{n-1} 输入
  arr((566, 600), (566, 315), stroke: 1.0pt, scale: 0.5)
  txt(556, 618, [$H_t^(n-1)$], size: 13pt)
  // ⊙ → 特征 融合 与输出
  ln(((581, 160), (666, 160)), stroke: 0.9pt)
  ln(((581, 300), (666, 300)), stroke: 0.9pt)
  arr((822, 216), (890, 216), stroke: 0.9pt, scale: 0.55)
  arr((822, 300), (890, 300), stroke: 0.9pt, scale: 0.55)
  txt(896, 216, [$C_t^n$], size: 13pt, anchor: "west")
  txt(896, 300, [$H_t^n$], size: 13pt, anchor: "west")
  // R_{t-1}^n 底部横线到输出
  ln(((270, 396), (890, 396)), stroke: 0.9pt)
  arr((890, 396), (890, 396.1), stroke: 0.9pt, scale: 0.5)
  txt(896, 424, [$R_t^n$], size: 13pt, anchor: "west")

  // 子图标签 a
  txt(462, 560, [a], size: 16pt, weight: "bold")

  // ===================== b：细胞内部门控结构 =====================
  // 外框（浅灰圆角）
  rect(160, 596, 800, 870, fill: white, stroke: rgb("#888888"), radius: 10pt)
  // 左侧蓝色虚线框（旧式 LSTM 区）与右侧红色虚线框（relativity 区）
  draw.line(P(248, 610), P(248, 856), P(482, 856), P(482, 610), close: true, fill: none, stroke: (paint: rgb("#3060d0"), thickness: 1.2pt, dash: "dashed"))
  draw.line(P(622, 610), P(622, 856), P(780, 856), P(780, 610), close: true, fill: none, stroke: (paint: rgb("#d04040"), thickness: 1.2pt, dash: "dashed"))

  // 输入标签
  txt(224, 582, [$C_(t-1)^n$], size: 12pt)
  ln(((224, 594), (280, 680)), stroke: 0.8pt)
  txt(340, 582, [$H_(t-1)^n$], size: 12pt)
  ln(((340, 594), (340, 610)), stroke: 0.8pt)
  txt(700, 582, [$R_t^(n-1)$], size: 12pt)
  ln(((700, 594), (700, 610)), stroke: 0.8pt)
  txt(400, 582, [$X_t$], size: 9pt)
  ln(((360, 598), (690, 598)), stroke: 0.8pt)
  txt(724, 704, [$X_t$], size: 8pt)
  txt(28, 800, [$H_(t-1)^n$], size: 11pt)
  txt(72, 762, [$X_t$], size: 8pt)
  txt(884, 786, [$R_t^(n-1)$], size: 11pt)
  txt(842, 744, [$X_t$], size: 8pt)

  // 左侧门控：σ, σ, tanh, σ 方框
  let gb = (x, y, lab) => {
    rect(x - 20, y - 14, x + 20, y + 14, fill: white, stroke: rgb("#444444"), radius: 4pt)
    txt(x, y, lab, size: 10pt)
  }
  // 左半部分：遗忘门 f、输入门 i_t、候选 g_t、输出门 o_t
  gb(340, 652, [$sigma$])
  txt(312, 690, [$f_t$], size: 9pt, style: "italic")
  circ(340, 706, 9, fill: white, stroke: 0.8pt)
  txt(340, 706, [$times$], size: 9pt)
  circ(352, 742, 9, fill: white, stroke: 0.8pt)
  txt(352, 742, [$+$], size: 11pt)
  gb(330, 786, [$tanh$])
  txt(360, 798, [$g_t$], size: 9pt, style: "italic")
  circ(376, 786, 9, fill: white, stroke: 0.8pt)
  txt(376, 786, [$times$], size: 9pt)
  gb(376, 836, [$sigma$])
  txt(350, 822, [$i_t$], size: 9pt, style: "italic")
  // 输出门 σ 与 o_t
  gb(222, 772, [$sigma$])
  txt(248, 752, [$o_t$], size: 9pt, style: "italic")
  circ(212, 742, 9, fill: white, stroke: 0.8pt)
  txt(212, 742, [$times$], size: 9pt)
  // H_hat_t 输出（左）
  circ(44, 742, 30, fill: white, stroke: 1pt)
  txt(44, 742, [$hat(H)_t^n$], size: 12pt)
  arr((86, 742), (60, 742), stroke: 1.2pt, scale: 0.5)
  // C_hat_t 输出（中上）
  circ(476, 690, 30, fill: white, stroke: 1pt)
  txt(476, 690, [$hat(C)_t^n$], size: 12pt)
  ln(((428, 726), (472, 706)), stroke: 0.8pt)
  // R_t^n 输出（中下）
  circ(540, 820, 30, fill: white, stroke: 1pt)
  txt(540, 820, [$R_t^n$], size: 12pt)
  ln(((486, 790), (522, 806)), stroke: 0.8pt)

  // 右侧门控
  gb(700, 652, [$sigma$])
  txt(676, 688, [$f'_t$], size: 9pt, style: "italic")
  circ(700, 716, 9, fill: white, stroke: 0.8pt)
  txt(700, 716, [$times$], size: 9pt)
  circ(700, 792, 9, fill: white, stroke: 0.8pt)
  txt(700, 792, [$+$], size: 11pt)
  circ(690, 824, 9, fill: white, stroke: 0.8pt)
  txt(690, 824, [$times$], size: 9pt)
  gb(738, 800, [$tanh$])
  txt(706, 838, [$g'_t$], size: 9pt, style: "italic")
  gb(700, 856, [$sigma$])
  txt(726, 840, [$i'_t$], size: 9pt, style: "italic")
  // 内部连线（简化）
  ln(((340, 666), (340, 698)), stroke: 0.8pt)
  ln(((280, 680), (340, 698)), stroke: 0.8pt)
  ln(((340, 714), (352, 734)), stroke: 0.8pt)
  ln(((352, 750), (352, 776)), stroke: 0.8pt)
  ln(((376, 796), (390, 770), (428, 720)), stroke: 0.8pt)
  ln(((376, 750), (352, 750)), stroke: 0.8pt)
  ln(((376, 822), (376, 796)), stroke: 0.8pt)
  ln(((300, 742), (234, 742)), stroke: 0.8pt)
  ln(((222, 758), (222, 766)), stroke: 0.8pt)
  ln(((330, 800), (280, 800), (280, 742)), stroke: 0.8pt)
  ln(((360, 700), (400, 690)), stroke: 0.8pt)
  // 右半连线
  ln(((700, 666), (700, 706)), stroke: 0.8pt)
  ln(((700, 726), (700, 782)), stroke: 0.8pt)
  ln(((688, 742), (700, 742)), stroke: 0.8pt)
  ln(((738, 792), (716, 792)), stroke: 0.8pt)
  ln(((700, 668), (746, 790)), stroke: 0.8pt)
  ln(((700, 802), (690, 816)), stroke: 0.8pt)
  ln(((700, 834), (700, 842)), stroke: 0.8pt)
  ln(((600, 742), (680, 742)), stroke: 0.8pt)
  ln(((640, 742), (690, 808)), stroke: 0.8pt)
  ln(((690, 832), (600, 820)), stroke: 0.8pt)
  // 子图标签 b
  txt(462, 922, [b], size: 16pt, weight: "bold")
})
