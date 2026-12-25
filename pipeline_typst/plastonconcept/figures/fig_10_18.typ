// =====================================================================
// 图 10.18 —— 高氮奥氏体不锈钢疲劳裂纹扩展机制概念图
// 原图：figures/fig_10_18.png（799×507）
// 蓝色框为微观机制/影响因素，红色箭头表示作用路径，中部为 II 型裂纹示意图
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 799
#let H = 507
#let wcm = 14.0
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "en")

#let blue = rgb("#2b78c5")
#let red = rgb("#d02020")

// 蓝色圆角框 + 居中蓝字
#let bbox(x0, y0, x1, y1, body, size: 11.5pt) = {
  rect(x0, y0, x1, y1, fill: white, stroke: blue + 1.1pt, radius: 3pt)
  txt((x0 + x1) / 2, (y0 + y1) / 2, body, size: size, fill: blue, font: "Arial")
}
#let blabel(x, y, body, size: 12pt) = txt(x, y, body, size: size, fill: black, weight: "bold", font: "Arial")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 蓝色机制框 =================
  // 左上：层错能 / 短程有序
  bbox(9, 9, 257, 79, [堆垛层错能 \ 短程有序])
  // 顶部：位错平面性
  bbox(325, 10, 590, 55, [位错平面性])
  // 中上：FCC 到 BCC 转变
  bbox(170, 107, 368, 183, [FCC 向 BCC \ 相变])
  // 左中：硬度不均匀性
  bbox(9, 182, 200, 248, [硬度 \ 不均匀性])
  // 右中：晶粒细化
  bbox(531, 168, 756, 213, [晶粒细化], size: 12.5pt)
  // 右中下：应变时效
  bbox(608, 260, 776, 305, [应变时效], size: 12.5pt)
  // 右下：间隙-置换原子交互
  bbox(603, 351, 769, 392, [间隙–置换原子相互作用], size: 12pt)
  // 左下：长周期结构形成？
  bbox(33, 364, 302, 441, [长周期 \ 结构形成？])
  // 右下：FCC 到 HCP 转变
  bbox(534, 418, 748, 495, [FCC 向 HCP \ 相变])

  // ================= 红色箭头与连接线 =================
  let rarrow(a, b, head: 10, wing: 5) = arrow(a, b, stroke: red + 1.3pt, fill: red, head: head, wing: wing)
  // 层错能 → 位错平面性（空心粗箭头）
  draw.line(P(262, 21), P(318, 21), P(318, 12), P(336, 27), P(318, 42), P(318, 33), P(262, 33), close: true, fill: white, stroke: black + 1.2pt)
  // 位错平面性 → 损伤演化
  rarrow((571, 57), (571, 78))
  // 位错平面性 → 裂纹前沿
  rarrow((417, 57), (362, 236))
  // FCC→BCC → 裂纹尖端
  rarrow((370, 184), (475, 260))
  // 晶粒细化 → 裂纹扩展区
  rarrow((532, 188), (402, 237))
  // FCC→BCC → 裂纹闭合
  rarrow((300, 184), (300, 242))
  // 硬度不均匀性 → 裂纹闭合
  rarrow((198, 208), (247, 243))
  // 晶粒细化 → 裂纹尖端硬度
  rarrow((545, 214), (545, 261))
  // 应变时效 → 裂纹尖端硬度
  rarrow((607, 284), (572, 284))
  // 长周期结构 → 裂纹尾迹变形
  rarrow((160, 441), (260, 469))
  // FCC→HCP → 裂纹尾迹变形
  rarrow((535, 484), (410, 484))
  // 间隙-置换交互 → 应变时效（空心向上箭头）
  draw.line(P(659, 351), P(659, 326), P(646, 326), P(668, 306), P(690, 326), P(677, 326), P(677, 351), close: true, fill: white, stroke: black + 1.2pt)
  // 右侧大回路：i-s interaction / FCC→HCP → 损伤演化
  draw.line(P(769, 456), P(790, 456), P(790, 89), P(752, 89), stroke: red + 1.3pt)
  draw.line(P(745, 89), P(757, 84), P(757, 94), close: true, fill: red, stroke: none)

  // ================= 中部裂纹示意图 =================
  // 裂纹上下表面（张开的楔形裂纹）
  draw.line(P(168, 256), P(405, 283), stroke: black + 1.2pt)
  draw.line(P(168, 323), P(405, 297), stroke: black + 1.2pt)
  // 裂纹闭合区：上下两排相向的小箭头
  for i in range(0, 11) {
    let x = 176 + i * 21
    let yt = 258 + (x - 168) / 237 * 25
    let yb = 321 - (x - 168) / 237 * 24
    arrow((x, yt + 2), (x, yt + 24), stroke: black + 0.9pt, fill: black, head: 7, wing: 3.2)
    arrow((x, yb - 2), (x, yb - 22), stroke: black + 0.9pt, fill: black, head: 7, wing: 3.2)
  }
  blabel(322, 245, [裂纹闭合], size: 12pt)
  txt(222, 300, [裂纹], size: 12pt, weight: "bold", font: "Arial", rot: -6deg)

  // 裂纹尖端分叉（上支与下支）
  let tip = (406, 290)
  draw.line(P(tip.at(0), tip.at(1)), P(486, 88), stroke: black + 1.3pt)
  draw.line(P(tip.at(0), tip.at(1)), P(463, 466), stroke: black + 1.3pt)
  // 分支上的位错符号（垂直短粗线）
  for i in range(0, 8) {
    let t = (i + 0.6) / 9
    let x = 406 + t * 80
    let y = 290 - t * 202
    draw.line(P(x - 9, y + 3), P(x + 9, y - 3), stroke: black + 3pt)
    draw.line(P(x - 6, y + 11), P(x + 6, y + 11), stroke: black + 3pt)
  }
  // 上支上的小圆圈（位错源/析出相）
  circ(452, 160, 6.5, fill: white, stroke: black + 1.4pt)
  for i in range(0, 9) {
    let t = (i + 0.6) / 10
    let x = 406 + t * 57
    let y = 290 + t * 176
    draw.line(P(x - 8, y - 4), P(x + 8, y + 4), stroke: black + 3pt)
    draw.line(P(x - 12, y + 5), P(x - 2, y - 2), stroke: black + 3pt)
  }
  // 裂纹尖端硬度（虚线椭圆）
  ell(505, 293, 72, 38, fill: white, stroke: (paint: black, thickness: 1.1pt, dash: "dashed"))
  blabel(505, 282, [裂纹尖端], size: 12pt)
  blabel(505, 308, [硬度], size: 12pt)

  // 其他黑色文字
  blabel(638, 86, [损伤演化], size: 12.5pt)
  blabel(640, 112, [II 型裂纹扩展], size: 12.5pt)
  blabel(347, 449, [裂纹尾迹], size: 11pt)
  blabel(347, 473, [变形], size: 11pt)
})
