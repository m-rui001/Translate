// ============================================================
// 图 11.2 甜薯表型采集 App 截图（TRW 录入界面）
// 原图：figures/fig11-2.png（695×1428 px）
// 手机外框 + 绿色状态栏/工具栏 + 白色表单 + 数字键盘，均以矢量几何重绘。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_sweet_lib.typ": ink

#let PW = 695
#let PH = 1428
#let W = 10.0
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#let R(x0, y0, x1, y1, fill: none, stroke: none, r: 0) = draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: stroke, radius: r * u)
#let T(x, y, body, size: 9pt, fill: ink, anchor: "center", weight: "regular") = draw.content(P(x, y), anchor: anchor, text(size: size, fill: fill, weight: weight, body))
#let S(col, t) = (paint: col, thickness: t)

#let g1 = rgb("#649a3d")
#let g2 = rgb("#81b74e")
#let keyc = rgb("#d5d5d5")
#let kline = rgb("#4a4a4a")
#let ui = rgb("#2b2b2b")

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 手机外框 ----
  R(6, 6, 689, 1422, fill: rgb("#1e1e1e"), stroke: S(rgb("#4a4a4a"), 1.2pt), r: 58)
  R(20, 24, 675, 1404, fill: rgb("#111111"), r: 46)
  R(34, 40, 662, 1388, fill: white, r: 32)

  // ---- 顶部状态栏（深绿）----
  draw.rect(P(34, 40), P(662, 108), fill: g1, stroke: none)
  draw.circle(P(82, 82), radius: 13 * u, fill: rgb("#2c2c2c"), stroke: S(rgb("#5a5a5a"), 0.8pt))
  T(140, 82, [1:08], size: 8pt, fill: white)
  // 右侧状态图标：定位、Wi-Fi、信号
  draw.circle(P(520, 78), radius: 6 * u, stroke: S(white, 1.0pt))
  draw.line(P(520, 72), P(520, 79), stroke: S(white, 1.0pt))
  draw.arc(P(578, 82), start: 40deg, stop: 140deg, radius: 13 * u, stroke: S(white, 1.2pt))
  draw.circle(P(578, 84), radius: 2 * u, fill: white)
  draw.line(P(608, 92), P(608, 78), stroke: S(white, 1.2pt))
  draw.line(P(614, 92), P(614, 74), stroke: S(white, 1.2pt))
  draw.line(P(620, 92), P(620, 70), stroke: S(white, 1.2pt))

  // ---- 工具栏（浅绿）----
  draw.rect(P(34, 108), P(662, 208), fill: g2, stroke: none)
  // 返回箭头
  draw.line(P(88, 152), P(72, 168), P(88, 184), stroke: S(ui, 1.8pt))
  // 搜索
  draw.circle(P(374, 158), radius: 12 * u, stroke: S(ui, 1.6pt))
  draw.line(P(383, 168), P(393, 179), stroke: S(ui, 1.8pt))
  // 星标文档
  R(444, 148, 468, 182, fill: rgb("#555555"), stroke: none, r: 3)
  draw.line(P(456, 164), P(462, 172), P(470, 158), stroke: S(ui, 1.4pt))
  draw.line(P(448, 150), P(448, 180), stroke: S(ui, 1.5pt))
  // 文档图标
  R(516, 148, 540, 182, fill: rgb("#555555"), stroke: none, r: 3)
  for yy in (156, 166, 176) { draw.line(P(521, yy), P(535, yy), stroke: S(rgb("#dddddd"), 0.9pt)) }
  // 锁
  R(594, 162, 620, 184, fill: rgb("#666666"), stroke: S(ui, 1.2pt), r: 4)
  draw.arc(P(607, 163), start: 0deg, stop: 180deg, radius: 10 * u, stroke: S(ui, 1.8pt))
  draw.circle(P(607, 172), radius: 3.5 * u, fill: ui)

  // ---- 表单内容 ----
  T(38, 240, [字段名：23ONFT0040WLM], size: 11pt, anchor: "west", weight: "bold")
  T(38, 284, [种质：Covington_G2], size: 11pt, anchor: "west", weight: "bold")

  // 性状标题行：左右绿色尖角 + 下拉三角
  draw.line(P(112, 340), P(82, 370), P(112, 400), stroke: S(g2, 4.5pt))
  draw.line(P(534, 372), P(556, 372), P(545, 386), stroke: S(g2, 3pt))
  T(320, 372, [TRW], size: 12pt, weight: "bold")
  // 右侧绿色尖角
  let rc = rgb("#7fb24c")
  draw.line(P(590, 336), P(622, 366), P(590, 396), stroke: S(rc, 5pt))

  // 说明文字
  T(346, 432, [每 NET 小区贮藏根总重量（kg）], size: 7.6pt, weight: "bold")
  draw.line(P(48, 446), P(636, 446), stroke: S(g2, 1.6pt))
  draw.line(P(40, 462), P(648, 462), stroke: S(rgb("#9a9a9a"), 1.4pt))

  // 大黑色左右尖角（行/列切换）
  draw.line(P(122, 488), P(68, 538), P(122, 588), stroke: S(rgb("#222222"), 7pt))
  draw.line(P(574, 488), P(622, 536), P(574, 584), stroke: S(rgb("#222222"), 7pt))
  T(278, 538, [行：], size: 11pt, weight: "bold", anchor: "east")
  T(450, 538, [1], size: 11pt, weight: "bold")
  T(278, 582, [列：], size: 11pt, weight: "bold", anchor: "east")
  T(450, 582, [1], size: 11pt, weight: "bold")

  // 数值与分隔线
  T(350, 690, [29.91], size: 15pt, weight: "bold")
  draw.line(P(150, 714), P(550, 714), stroke: S(rgb("#c9d3b8"), 1.0pt))

  // ---- 数字键盘（4 列 × 4 行）----
  let ks = ((";", "1", "2", "3"), ("+", "4", "5", "6"), ("-", "7", "8", "9"), ("*", ".", "0", "⌫"))
  let xs = ((77, 206), (213, 343), (349, 480), (486, 616))
  let ys = ((735, 818), (824, 897), (903, 966), (973, 1053))
  for (ri, row) in ks.enumerate() {
    for (ci, ch) in row.enumerate() {
      let (x0, x1) = xs.at(ci)
      let (y0, y1) = ys.at(ri)
      R(x0, y0, x1, y1, fill: keyc, stroke: S(kline, 1.0pt), r: 8)
      if ch == "⌫" {
        // 退格键：黑色五边形 + 白色 ×
        draw.line(P(540, 1005), P(556, 988), P(580, 988), P(580, 1022), P(556, 1022),
          fill: rgb("#222222"), stroke: none, close: true)
        draw.line(P(559, 1000), P(571, 1012), stroke: S(white, 1.3pt))
        draw.line(P(571, 1000), P(559, 1012), stroke: S(white, 1.3pt))
      } else {
        T((x0 + x1) / 2, (y0 + y1) / 2, ch, size: 10pt, weight: "bold", fill: rgb("#2e2e2e"))
      }
    }
  }

  // ---- 底部绿色操作栏 ----
  draw.rect(P(34, 1252), P(662, 1346), fill: g2, stroke: none)
  // 扫码图标
  draw.line(P(92, 1276), P(92, 1300), P(116, 1300), stroke: S(white, 1.4pt))
  draw.line(P(104, 1276), P(104, 1300), stroke: S(white, 1.2pt))
  draw.line(P(116, 1276), P(116, 1300), stroke: S(white, 1.4pt))
  draw.line(P(92, 1276), P(116, 1276), stroke: S(white, 1.4pt))
  draw.line(P(104, 1310), P(104, 1322), stroke: S(white, 1.4pt))
  T(350, 1300, [无数据], size: 7.5pt, fill: white, weight: "bold")
  // 垃圾桶图标
  draw.line(P(598, 1280), P(622, 1280), stroke: S(white, 1.6pt))
  draw.line(P(604, 1274), P(616, 1274), stroke: S(white, 1.6pt))
  draw.line(P(601, 1280), P(603, 1308), P(617, 1308), P(619, 1280), stroke: S(white, 1.4pt))

  // ---- 底部导航条 ----
  R(255, 1378, 440, 1385, fill: white, r: 4)
})
