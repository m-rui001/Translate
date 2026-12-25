// =====================================================================
// 图 B3.1 —— ADRC 模块库与离散状态空间实现：
//  左上：Linear ADRC 四种模块与 Error-Based ADRC（eADRC）四种模块；
//  右上：ADRC_DiscreteTime_StateSpace 的 Block Parameters 对话框；
//  下方：ADRC (Discrete-Time, State-Space) 内部 Simulink 结构图
//        （Limiter、ESO、反馈 1/z 与增益块）。
// 原图：figures/figB3.1.png（1413×1355 px）
// 说明：界面与框图均以矢量矩形、梯形、圆形加减器、曲线与文字重绘，
// 文字逐项还原；连线走线为清晰示意，保持信号流向一致。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1413
#let H = 1355
#let u = 14.0 / W
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let INK = rgb("#1c1c1c")
#let PANEL = rgb("#f8f5ee")
#let EDGE = rgb("#8f8f8f")
#let TITLE = rgb("#3d7ea6")
#let BODY = rgb("#f4f4f4")
#let BLUE = rgb("#2a6fb0")

#let tx(x, y, body, size: 7pt, fill: INK, anchor: "west", weight: "regular") = {
  draw.content(P(x, y), anchor: anchor, text(size: size * 0.6, fill: fill, weight: weight, body))
}
#let field(x0, y0, x1, y1, value, size: 7pt, fill: rgb("#ffffff")) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: 0.5pt + rgb("#8a8a8a"), radius: 1pt)
  if value != "" { tx(x0 + 5, (y0 + y1) / 2, value, size: size) }
}
#let radio(x, y, on: false) = {
  draw.circle(P(x, y), radius: 5 * u, fill: white, stroke: 0.7pt + rgb("#555555"))
  if on { draw.circle(P(x, y), radius: 2.4 * u, fill: INK, stroke: none) }
}
#let check(x, y, on: false) = {
  draw.rect(P(x - 5, y - 5), P(x + 5, y + 5), fill: white, stroke: 0.7pt + rgb("#555555"))
  if on { draw.line(P(x - 3, y), P(x - 0.5, y + 3), P(x + 4, y - 3), stroke: 1pt + INK) }
}
#let button(x0, y0, x1, y1, label, outline: false, enabled: true) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: if enabled { rgb("#e8e8e8") } else { rgb("#d8d8d8") }, stroke: (if outline { 1.2pt } else { 0.6pt }) + (if outline { BLUE } else { rgb("#8a8a8a") }), radius: 1.5pt)
  tx((x0 + x1) / 2, (y0 + y1) / 2, label, size: 7pt, fill: if enabled { INK } else { rgb("#a0a0a0") }, anchor: "center")
}

// ---- 模块库中的空白 ADRC 模块（带端口与灰色限制箭头） ----
// (x0,y0)-(x1,y1)；in-label 为 r/y 或 e；dual 是否同时画 r 与 y 两个输入
#let lib-block(x0, y0, x1, y1, inlabels: ("r", "y"), out: "u_lim") = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.0pt + INK)
  for (i, l) in inlabels.enumerate() {
    let yy = if inlabels.len() == 2 { y0 + 26 + i * 50 } else { y0 + 34 }
    // 输入折角 >
    draw.line(P(x0 - 12, yy - 10), P(x0, yy), P(x0 - 12, yy + 10), stroke: 2pt + INK)
    tx(x0 + 4, yy, l, size: 7.5pt)
    // 左下灰色向下限制箭头
    if i == inlabels.len() - 1 {
      draw.line(P(x0 + 16, yy + 10), P(x0 + 16, yy + 30), stroke: 1.8pt + rgb("#b8b8b8"), mark: (end: "stealth", scale: 0.7, fill: rgb("#b8b8b8")))
    }
  }
  // 输出与折角
  let oy = (y0 + y1) / 2 + 2
  tx(x1 - 6, oy, out, size: 7.5pt, anchor: "east")
  draw.line(P(x1, oy - 10), P(x1 + 12, oy), P(x1, oy + 10), stroke: 2pt + INK)
}

// ---- 梯形增益块（方向：+1 向右，-1 向左） ----
#let gain-block(x0, y0, x1, y1, label, dir: 1, size: 6.8pt) = {
  let ym = (y0 + y1) / 2
  let inset = (y1 - y0) * 0.22
  if dir > 0 {
    draw.line(P(x0, ym - inset), P(x1, y0), P(x1, y1), P(x0, ym + inset), close: true, fill: white, stroke: 1.0pt + INK)
    draw.line(P(x0, ym - inset), P(x0, ym + inset), stroke: 1.0pt + INK)
  } else {
    draw.line(P(x1, ym - inset), P(x0, y0), P(x0, y1), P(x1, ym + inset), close: true, fill: white, stroke: 1.0pt + INK)
    draw.line(P(x1, ym - inset), P(x1, ym + inset), stroke: 1.0pt + INK)
  }
  tx((x0 + x1) / 2, ym, label, size: size, anchor: "center")
}
// ---- 求和圆（带 +/− 号） ----
#let sumc(x, y, r: 13, minus: false) = {
  draw.circle(P(x, y), radius: r * u, fill: white, stroke: 1.0pt + INK)
  tx(x, y, if minus { [−] } else { [+] }, size: 10pt, anchor: "center")
}
// ---- 1/z 离散延迟块 ----
#let zblock(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.0pt + INK)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), anchor: "center", text(size: 5pt)[$frac(1, z)$])
}
// ---- 饱和非线性小图标 ----
#let sat-icon(x, y, w: 30, h: 22) = {
  draw.rect(P(x - w / 2, y - h / 2), P(x + w / 2, y + h / 2), fill: white, stroke: 0.6pt + rgb("#777777"))
  draw.line(P(x - w / 2 + 3, y + h / 2 - 4), P(x - w / 4, y + h / 2 - 4), P(x - w / 8, y - h / 2 + 4), P(x + w / 4, y - h / 2 + 4), P(x + w / 2 - 3, y - h / 2 + 4), stroke: 1.2pt + INK)
}
// ---- 阶跃信号图标 ----
#let step-icon(x, y, s: 26) = {
  draw.rect(P(x - s / 2, y - s / 2), P(x + s / 2, y + s / 2), fill: white, stroke: 0.9pt + INK)
  draw.line(P(x - s / 2 + 5, y + 5), P(x - 2, y + 5), P(x - 2, y - 6), P(x + s / 2 - 5, y - 6), stroke: 1.4pt + INK)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // =================================================================
  // 左上：Linear ADRC 模块族
  // =================================================================
  draw.rect(P(20, 18), P(690, 410), fill: PANEL, stroke: 0.8pt + EDGE)
  tx(36, 40, [线性自抗扰控制（ADRC）], size: 9.4pt)
  lib-block(52, 68, 320, 178)
  lib-block(372, 68, 640, 178)
  lib-block(52, 238, 320, 348)
  lib-block(372, 238, 640, 348)
  tx(48, 196, [ADRC_ContinuousTime_StateSpace], size: 8pt)
  tx(372, 196, [ADRC_DiscreteTime_StateSpace], size: 8pt)
  tx(40, 368, [ADRC_DiscreteTime_TransferFunction], size: 8pt)
  tx(366, 368, [ADRC_DiscreteTime_DualFeedbackTF], size: 8pt)

  // =================================================================
  // 左中：eADRC 模块族
  // =================================================================
  draw.rect(P(20, 438), P(690, 752), fill: PANEL, stroke: 0.8pt + EDGE)
  tx(32, 460, [基于误差的线性自抗扰控制（eADRC）], size: 9.4pt)
  lib-block(52, 490, 320, 596, inlabels: ("e",))
  lib-block(372, 490, 640, 596, inlabels: ("e",))
  lib-block(52, 644, 320, 730, inlabels: ("e",))
  lib-block(372, 644, 640, 730, inlabels: ("e",))
  tx(48, 614, [eADRC_ContinuousTime_StateSpace], size: 8pt)
  tx(372, 614, [eADRC_DiscreteTime_StateSpace], size: 8pt)
  tx(40, 744, [eADRC_DiscreteTime_TransferFunction], size: 8pt)
  tx(366, 744, [eADRC_DiscreteTime_DualFeedbackTF], size: 8pt)

  // =================================================================
  // 右上：Block Parameters 对话框
  // =================================================================
  draw.rect(P(730, 26), P(1392, 760), fill: BODY, stroke: 0.9pt + rgb("#7a7a7a"))
  draw.rect(P(730, 26), P(1392, 54), fill: TITLE, stroke: none)
  draw.rect(P(738, 33), P(752, 47), fill: rgb("#f2f2f2"), stroke: 0.5pt + rgb("#4a6a80"))
  tx(758, 40, [模块参数：ADRC_DiscreteTime_StateSpace], size: 6.8pt, fill: white)
  draw.line(P(1376, 35), P(1386, 45), stroke: 0.8pt + white)
  draw.line(P(1386, 35), P(1376, 45), stroke: 0.8pt + white)

  tx(740, 72, [ADRC（离散时间，状态空间）（掩膜）], size: 7.2pt)
  tx(740, 94, [线性自抗扰控制的离散时间状态空间实现], size: 6.8pt)
  tx(740, 108, [（ADRC）对控制器输出进行幅值和速率限制], size: 6.8pt)
  tx(740, 118, [参数], size: 7pt)
  // Plant modeling
  draw.rect(P(740, 152), P(1380, 232), fill: none, stroke: 0.5pt + EDGE)
  draw.rect(P(746, 136), P(846, 156), fill: BODY, stroke: none)
  tx(750, 141, [对象建模], size: 6.8pt)
  tx(750, 172, [对象阶数（N）], size: 6.8pt)
  tx(1030, 172, [对象增益（b0）], size: 6.8pt)
  field(746, 184, 1010, 214, "1", fill: white)
  // 数值微调上下箭头
  draw.rect(P(996, 184), P(1010, 214), fill: rgb("#e4e4e4"), stroke: 0.5pt + EDGE)
  draw.line(P(999, 198), P(1003, 192), P(1007, 198), stroke: 0.8pt + INK)
  draw.line(P(999, 202), P(1003, 208), P(1007, 202), stroke: 0.8pt + INK)
  field(1030, 184, 1370, 214, "1", fill: white)
  // Controller tuning
  draw.rect(P(740, 256), P(1380, 392), fill: none, stroke: 0.5pt + EDGE)
  draw.rect(P(746, 240), P(850, 260), fill: BODY, stroke: none)
  tx(750, 245, [控制器整定], size: 6.8pt)
  tx(750, 278, [选择整定参数], size: 6.8pt)
  tx(1050, 278, [整定参数值], size: 6.8pt)
  draw.rect(P(746, 288), P(1022, 384), fill: none, stroke: 0.4pt + rgb("#c0c0c0"))
  radio(760, 308, on: true)
  tx(774, 308, [带宽（rad/s）], size: 6.8pt)
  radio(760, 352, on: false)
  tx(774, 352, [98% 调节时间（s）], size: 6.8pt)
  field(1050, 294, 1370, 322, "1", fill: white)
  check(1050, 352, on: false)
  tx(1064, 352, [半增益整定], size: 6.8pt)
  // Observer tuning
  draw.rect(P(740, 416), P(1380, 552), fill: none, stroke: 0.5pt + EDGE)
  draw.rect(P(746, 400), P(850, 420), fill: BODY, stroke: none)
  tx(750, 405, [观测器整定], size: 6.8pt)
  tx(750, 438, [选择整定参数], size: 6.8pt)
  tx(1050, 438, [整定参数值], size: 6.8pt)
  draw.rect(P(746, 448), P(1022, 544), fill: none, stroke: 0.4pt + rgb("#c0c0c0"))
  radio(760, 468, on: false)
  tx(774, 468, [带宽（rad/s）], size: 6.8pt)
  radio(760, 512, on: true)
  tx(774, 512, [相对带宽因子], size: 6.8pt)
  field(1050, 454, 1370, 482, "5", fill: white)
  check(1050, 512, on: false)
  tx(1064, 512, [半增益整定], size: 6.8pt)
  // 控制器输出 limitation
  draw.rect(P(740, 576), P(1380, 696), fill: none, stroke: 0.5pt + EDGE)
  draw.rect(P(746, 560), P(906, 580), fill: BODY, stroke: none)
  tx(750, 565, [控制器输出限幅], size: 6.8pt)
  tx(750, 598, [最小], size: 6.8pt)
  tx(1050, 598, [最大], size: 6.8pt)
  field(746, 610, 1018, 640, "-Inf", fill: white)
  field(1050, 610, 1370, 640, "Inf", fill: white)
  tx(750, 668, [速率最小/最大（1/s）], size: 6.8pt)
  field(886, 656, 1370, 686, "Inf", fill: white)
  // Discrete-time implementation
  draw.rect(P(740, 720), P(1380, 746), fill: none, stroke: 0.5pt + EDGE)
  draw.rect(P(746, 704), P(906, 724), fill: BODY, stroke: none)
  tx(750, 709, [离散时间实现], size: 6.8pt)
  tx(750, 738, [采样间隔（s）], size: 6.8pt)
  field(886, 726, 1370, 748, "0.001", fill: white)
  // 按钮栏
  // 对话框底部按钮（与原图一样位于对话框最下方）
  draw.rect(P(730, 720), P(1392, 760), fill: rgb("#f0f0f0"), stroke: 0.5pt + EDGE)
  button(1052, 730, 1112, 754, [OK], outline: true)
  button(1124, 730, 1184, 754, [取消])
  button(1196, 730, 1256, 754, [帮助])
  button(1268, 730, 1328, 754, [应用], enabled: false)

  // =================================================================
  // 下方：ADRC (Discrete-Time, State-Space) 内部结构图
  // =================================================================
  // 外框
  draw.rect(P(105, 800), P(1392, 1332), fill: rgb("#fbfbfb"), stroke: 0.8pt + rgb("#8a8a8a"))
  tx(112, 811, [ADRC（离散时间，状态空间）], size: 7.4pt)

  // 输入端口 1 r 与阶跃
  draw.circle(P(26, 850), radius: 11 * u, fill: white, stroke: 1.0pt + INK)
  draw.content(P(26, 850), anchor: "center", text(size: 4.8pt)[1])
  tx(26, 872, [r], size: 8pt, anchor: "center")
  step-icon(62, 850, s: 24)
  draw.line(P(37, 850), P(50, 850), stroke: 1.0pt + INK)
  draw.line(P(74, 850), P(158, 850), stroke: 1.0pt + INK, mark: (end: "stealth", scale: 0.5, fill: INK))
  tx(116, 842, [参考], size: 6.8pt)
  // K(1) 增益
  gain-block(160, 822, 212, 878, [K(1)])
  draw.line(P(212, 850), P(248, 850), stroke: 1.0pt + INK, mark: (end: "stealth", scale: 0.5, fill: INK))
  // 求和点1
  sumc(262, 850)
  draw.line(P(275, 850), P(302, 850), stroke: 1.0pt + INK, mark: (end: "stealth", scale: 0.5, fill: INK))
  // 1/b0
  gain-block(304, 822, 356, 878, [1/b0])
  draw.line(P(356, 850), P(390, 850), stroke: 1.0pt + INK, mark: (end: "stealth", scale: 0.5, fill: INK))

  // Limiter 子系统
  draw.rect(P(392, 812), P(748, 950), fill: PANEL, stroke: 0.6pt + EDGE)
  tx(398, 828, [限幅器], size: 7pt)
  sumc(404, 850, r: 10, minus: true)
  draw.line(P(414, 850), P(440, 850), stroke: 1.0pt + INK)
  // Limit_Rate 块
  draw.rect(P(442, 830), P(520, 874), fill: white, stroke: 0.9pt + INK)
  sat-icon(481, 838, w: 34, h: 16)
  tx(481, 864, [Limit_Rate], size: 5.2pt, anchor: "center")
  draw.line(P(520, 850), P(544, 850), stroke: 1.0pt + INK, mark: (end: "stealth", scale: 0.5, fill: INK))
  sumc(558, 850, r: 10)
  draw.line(P(568, 850), P(590, 850), stroke: 1.0pt + INK, mark: (end: "stealth", scale: 0.5, fill: INK))
  // Limit_Magnitude 块
  draw.rect(P(592, 830), P(676, 874), fill: white, stroke: 0.9pt + INK)
  sat-icon(634, 838, w: 34, h: 16)
  tx(634, 864, [Limit_Magnitude], size: 5.2pt, anchor: "center")
  // 1/z 反馈块
  zblock(640, 894, 700, 940)
  tx(670, 960, [1/z], size: 6pt, anchor: "center")
  // 输出连线
  draw.line(P(676, 850), P(1340, 850), stroke: 1.0pt + INK, mark: (end: "stealth", scale: 0.5, fill: INK))
  tx(1070, 842, [受限控制器输出], size: 6.8pt)
  // u_lim 输出端口
  draw.circle(P(1352, 850), radius: 11 * u, fill: white, stroke: 1.0pt + INK)
  draw.content(P(1352, 850), anchor: "center", text(size: 4.8pt)[1])
  tx(1352, 872, [u_lim], size: 8pt, anchor: "center")
  // 限幅后的反馈走线
  draw.line(P(706, 850), P(706, 914), P(700, 914), stroke: 0.9pt + INK)
  draw.line(P(640, 914), P(634, 914), stroke: 0.9pt + INK)
  draw.line(P(634, 874), P(634, 914), stroke: 0.9pt + INK)
  draw.line(P(404, 850), P(404, 900), P(468, 900), P(468, 890), stroke: 0.9pt + INK)
  draw.line(P(468, 900), P(468, 912), stroke: 0.7pt + INK)
  draw.circle(P(468, 912), radius: 2.5 * u, fill: INK, stroke: none)
  draw.line(P(468, 912), P(558, 912), P(558, 860), stroke: 0.9pt + INK, mark: (end: "stealth", scale: 0.45, fill: INK))

  // ESO 子系统
  draw.rect(P(806, 884), P(1210, 1110), fill: PANEL, stroke: 0.6pt + EDGE)
  tx(812, 900, [ESO], size: 7pt)
  // B_ESO*u 增益（向右梯形）
  gain-block(840, 926, 914, 978, [B_ESO*u], dir: 1, size: 6pt)
  draw.line(P(752, 930), P(840, 930), stroke: 0.9pt + INK)
  tx(800, 922, [], size: 5pt)
  draw.line(P(914, 952), P(946, 952), stroke: 1.0pt + INK, mark: (end: "stealth", scale: 0.5, fill: INK))
  sumc(960, 952, r: 10)
  draw.line(P(970, 952), P(996, 952), stroke: 1.0pt + INK, mark: (end: "stealth", scale: 0.5, fill: INK))
  zblock(998, 930, 1052, 976)
  draw.line(P(1052, 952), P(1074, 952), stroke: 1.0pt + INK, mark: (end: "stealth", scale: 0.5, fill: INK))
  sumc(1088, 952, r: 10, minus: true)
  draw.line(P(1098, 952), P(1122, 952), stroke: 1.0pt + INK, mark: (end: "stealth", scale: 0.5, fill: INK))
  // L*u 增益（向左梯形）
  gain-block(1124, 926, 1196, 978, [L*u], dir: -1, size: 6.4pt)
  draw.line(P(1196, 952), P(1204, 952), P(1204, 1010), P(1088, 1010), P(1088, 962), stroke: 0.9pt + INK)
  // A_ESO*u 增益（向左梯形）与 ESO 内部反馈
  gain-block(1000, 1034, 1072, 1086, [A_ESO*u], dir: -1, size: 6pt)
  draw.line(P(1072, 1060), P(1130, 1060), P(1130, 1010), P(1000, 1010), P(1000, 1060), P(1072, 1060), stroke: 0.9pt + INK)
  draw.line(P(1070, 1060), P(1070, 1010), stroke: 0.9pt + INK)
  draw.line(P(1000, 1060), P(968, 1060), P(968, 962), stroke: 0.9pt + INK, mark: (end: "stealth", scale: 0.45, fill: INK))
  draw.line(P(1130, 1010), P(1130, 952), stroke: 0.9pt + INK)
  draw.line(P(1130, 1060), P(1010, 1060), stroke: 0.7pt + INK)
  // ESO 输出到外部反馈
  draw.line(P(1074, 1010), P(1074, 1110), P(1050, 1110), P(1050, 1124), P(760, 1124), stroke: 0.9pt + INK)
  tx(900, 1116, [估计状态], size: 6.8pt)

  // 下方通道：测量输出与状态反馈
  draw.circle(P(26, 1256), radius: 11 * u, fill: white, stroke: 1.0pt + INK)
  draw.content(P(26, 1256), anchor: "center", text(size: 4.8pt)[2])
  tx(26, 1278, [y], size: 8pt, anchor: "center")
  step-icon(62, 1256, s: 24)
  draw.line(P(37, 1256), P(50, 1256), stroke: 1.0pt + INK)
  draw.line(P(74, 1256), P(1320, 1256), P(1320, 1050), P(1204, 1050), P(1204, 978), stroke: 0.9pt + INK)
  tx(760, 1276, [实测对象输出], size: 6.8pt)
  // 状态反馈增益 [K 1]*u（向左梯形）
  gain-block(470, 1180, 548, 1236, [#text("[K 1]*u")], dir: -1, size: 6.4pt)
  draw.line(P(470, 1208), P(262, 1208), P(262, 863), stroke: 0.9pt + INK, mark: (end: "stealth", scale: 0.45, fill: INK))
  tx(700, 1204, [估计状态], size: 6.8pt)
  draw.line(P(1050, 1140), P(548, 1208), stroke: 0.9pt + INK)
})
