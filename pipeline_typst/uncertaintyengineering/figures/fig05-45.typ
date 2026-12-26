// =====================================================================
// 图 5.45 —— 集成传感与遥测单元（Softsynchro 3）的机床切削过程监测系统
// 原图：figures/fig05-45.png（997×689）
// 说明：中部机床为线框示意；底部为传感/信号处理/A-D/微控制器链路；
//       右侧为数据/P C/OPC-UA/WiFi 通信路径。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 997
#let H = 689
#let wcm = 14.5
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.50 * 1cm, height: H * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black))
#let arr(a, b, t: 0.9pt) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black),
  mark: (end: "stealth", fill: black, scale: 0.45),
)
#let dashbox(x0, y0, x1, y1, r: 10pt) = draw.rect(
  P(x0, y0), P(x1, y1), fill: white, radius: r,
  stroke: (paint: black, thickness: 0.7pt, dash: (3pt, 2pt)),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 左上/左下：切削过程与工件 ----------
  dashbox(68, 228, 260, 330)
  txt(164, 262, [螺纹], size: 11pt, style: "italic")
  txt(164, 286, [切削], size: 11pt, style: "italic")
  txt(164, 310, [过程], size: 11pt, style: "italic")
  txt(164, 196, [工件], size: 11.5pt, style: "italic")
  draw.line(P(166, 208), P(180, 228), stroke: st(0.8pt, black))

  // ---------- 中部：机床线框示意 ----------
  // 机架外轮廓
  let g = rgb("#555555")
  // 底座
  ln((290, 398), (608, 398), t: 1pt)
  ln((290, 398), (290, 310), t: 1pt)
  ln((608, 398), (608, 310), t: 1pt)
  ln((320, 310), (320, 398), t: 1pt)
  ln((578, 310), (578, 398), t: 1pt)
  // 立柱/横梁
  ln((322, 310), (322, 78), t: 1pt)
  ln((576, 310), (576, 78), t: 1pt)
  ln((322, 78), (576, 78), t: 1pt)
  // 主轴头
  ln((402, 78), (402, 36), t: 1pt)
  ln((470, 78), (470, 36), t: 1pt)
  ln((402, 36), (470, 36), t: 1pt)
  ln((418, 36), (418, 78), t: 0.8pt)
  ln((436, 36), (436, 78), t: 0.8pt)
  ln((386, 78), (386, 108), t: 1pt)
  ln((470, 78), (470, 108), t: 1pt)
  ln((386, 108), (470, 108), t: 1pt)
  // 主轴头下端锥形 + 丝锥
  ln((410, 108), (420, 128), t: 1pt)
  ln((446, 108), (436, 128), t: 1pt)
  ln((422, 128), (424, 176), t: 2pt)
  // 工作台与工件（黑色块）
  ln((340, 262), (560, 262), t: 1pt)
  ln((340, 262), (340, 278), t: 1pt)
  ln((560, 262), (560, 278), t: 1pt)
  ln((340, 278), (560, 278), t: 1pt)
  draw.rect(P(388, 234), P(436, 252), fill: rgb("#222222"), stroke: none)
  // 机床标注与引线
  txt(670, 26, [DMG MORI 公司], size: 11.5pt, style: "italic")
  txt(662, 52, [DMC850v 机床], size: 11.5pt, style: "italic")
  ln((620, 66), (574, 82), t: 0.8pt)
  txt(745, 96, [PC/服务器], size: 11.5pt, style: "italic")
  ln((724, 86), (710, 120), t: 0.8pt)

  // ---------- 右上：PC / Server ----------
  dashbox(668, 116, 818, 214)
  // 显示器
  draw.rect(P(700, 140), P(764, 188), fill: white, stroke: st(1.2pt, black), radius: 3pt)
  draw.rect(P(710, 150), P(754, 184), fill: rgb("#444444"), stroke: none)
  ln((722, 188), (720, 200), t: 1.2pt)
  ln((742, 188), (744, 200), t: 1.2pt)
  ln((712, 200), (752, 200), t: 1.2pt)
  // 主机箱
  draw.rect(P(774, 148), P(808, 196), fill: white, stroke: st(1.2pt, black), radius: 2pt)
  draw.rect(P(780, 156), P(796, 166), fill: rgb("#444444"), stroke: none)
  draw.circle(P(788, 178), radius: 4 * u, fill: rgb("#444444"), stroke: none)
  draw.line(P(784, 188), P(798, 188), stroke: st(1.2pt, black))

  // ---------- 右侧：sensor data / OPC-UA / WiFi ----------
  dashbox(640, 254, 820, 302)
  txt(730, 278, [传感器数据], size: 11.5pt, style: "italic")
  arr((730, 254), (730, 214))
  txt(800, 316, [阶段 1], size: 11pt, style: "italic")
  ln((730, 318), (730, 350), t: 0.9pt)
  ln((730, 350), (746, 350), t: 0.9pt)

  // numeric control 小框（标签置于“传感器数据”框下方、控制面板右侧）
  dashbox(512, 306, 646, 386)
  txt(688, 322, [数控], size: 11.5pt, style: "italic")
  txt(688, 344, [控制], size: 11.5pt, style: "italic")
  ln((664, 334), (632, 344), t: 0.8pt)
  // 控制面板图标
  draw.rect(P(536, 326), P(600, 366), fill: white, stroke: st(1pt, black), radius: 2pt)
  draw.rect(P(544, 334), P(570, 356), fill: rgb("#333333"), stroke: none)
  draw.rect(P(578, 336), P(592, 348), fill: rgb("#888888"), stroke: none)

  dashbox(624, 362, 760, 410)
  txt(692, 386, [OPC-UA], size: 11.5pt, style: "italic")
  arr((648, 386), (576, 386))
  txt(692, 426, [阶段 2], size: 11pt, style: "italic")

  // WiFi 符号与弧线（弧线朝左、圆点在右，与 OPC-UA 方向一致，不压 WiFi 文字）
  draw.circle(P(847, 380), radius: 3.5 * u, fill: black, stroke: none)
  for (r, t) in ((14, 1.1pt), (24, 1.1pt), (34, 1.1pt)) {
    let pts = ()
    for i in range(9) {
      let a = 125deg + i * 110deg / 8
      pts.push(P(847 + r * calc.cos(a), 380 + r * calc.sin(a)))
    }
    draw.line(..pts, stroke: st(t, black))
  }
  arr((810, 382), (760, 386))
  txt(868, 398, [WiFi], size: 11.5pt, style: "italic")
  // WiFi 右侧长反馈线 → 底部系统
  draw.line(P(880, 380), P(962, 380), P(962, 610), P(868, 610), stroke: st(0.9pt, black))

  // ---------- 底部：Softsynchro 3 遥测单元 ----------
  dashbox(94, 494, 914, 646, r: 16pt)
  // 四个圆角功能框
  let unit(x0, x1, label, icon) = {
    draw.rect(P(x0, 512), P(x1, 600), fill: white, stroke: st(0.9pt, rgb("#666666")), radius: 8pt)
    icon((x0 + x1) / 2, 554)
    txt((x0 + x1) / 2, 632, label, size: 11.5pt, style: "italic")
  }
  // 1) sensors：折线波形
  unit(108, 242, [传感器], (cx, cy) => {
    draw.line(P(cx - 34, cy), P(cx - 24, cy), P(cx - 18, cy - 24), P(cx - 10, cy + 26),
      P(cx - 2, cy - 16), P(cx + 8, cy + 22), P(cx + 16, cy - 8), P(cx + 24, cy), P(cx + 34, cy),
      stroke: st(1.2pt, black))
  })
  // 2) signal processing：运放三角形
  unit(272, 422, [信号处理], (cx, cy) => {
    draw.line(P(cx - 22, cy - 30), P(cx - 22, cy + 30), P(cx + 30, cy), close: true, stroke: st(1.1pt, black))
    draw.line(P(cx - 42, cy - 10), P(cx - 22, cy - 10), stroke: st(1pt, black))
    draw.line(P(cx - 42, cy + 10), P(cx - 22, cy + 10), stroke: st(1pt, black))
    draw.line(P(cx - 12, cy), P(cx + 14, cy), stroke: st(0.8pt, black), mark: (end: "stealth", fill: black, scale: 0.4))
  })
  // 3) A/D converter：方波
  unit(452, 600, [A/D 转换器], (cx, cy) => {
    draw.line(P(cx - 42, cy), P(cx - 42, cy - 24), P(cx - 28, cy - 24), P(cx - 28, cy + 24),
      P(cx - 14, cy + 24), P(cx - 14, cy - 24), P(cx, cy - 24), stroke: st(1.3pt, black))
    draw.line(P(cx + 2, cy + 24), P(cx + 12, cy + 24), P(cx + 12, cy - 24), P(cx + 22, cy - 24),
      P(cx + 22, cy + 24), P(cx + 32, cy + 24), P(cx + 32, cy - 24), P(cx + 40, cy - 24),
      stroke: st(1.3pt, black))
  })
  // 4) microcontroller：芯片
  unit(636, 816, [微控制器], (cx, cy) => {
    draw.rect(P(cx - 34, cy - 34), P(cx + 34, cy + 34), fill: rgb("#222222"), stroke: none, radius: 3pt)
    draw.rect(P(cx - 16, cy - 16), P(cx + 16, cy + 16), fill: white, stroke: none, radius: 2pt)
    for k in range(6) {
      let off = -25 + k * 10
      draw.line(P(cx + off, cy - 34), P(cx + off, cy - 44), stroke: st(2pt, black))
      draw.line(P(cx + off, cy + 34), P(cx + off, cy + 44), stroke: st(2pt, black))
      draw.line(P(cx - 34, cy + off), P(cx - 44, cy + off), stroke: st(2pt, black))
      draw.line(P(cx + 34, cy + off), P(cx + 44, cy + off), stroke: st(2pt, black))
    }
  })
  // 功能框之间连线
  arr((242, 554), (272, 554))
  arr((422, 554), (452, 554))
  arr((600, 554), (636, 554))
  // 前端：sensors 左侧输入（来自切削过程虚线框左缘）
  ln((68, 300), (42, 300), t: 0.9pt)
  ln((42, 300), (42, 554), t: 0.9pt)
  ln((42, 554), (108, 554), t: 0.9pt)
  arr((86, 554), (108, 554))
  ln((260, 280), (390, 240), t: 0.8pt)
  ln((390, 240), (420, 486), t: 0.8pt)
  // 底部说明
  txt(540, 676, [集成传感器与遥测单元的 Softsynchro 3], size: 12pt, style: "italic")
})
