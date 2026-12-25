// =====================================================================
// p050_0 —— 五个农场群体母羊/阉羊年龄结构对比柱状图
// 原图：p050_0.jpg（978×453）
// 布局：上排 3 个面板、下排 2 个面板；纵轴 0–1600（每 400 一格），
//       横轴为年龄组 0-1、1-2、…、5-6（右下面板多 6-7）。
// 图例：粉色实心柱 = Ewes（母羊），浅紫空心柱 = Wethers（阉羊）。
// 说明：柱位与柱高按原图像素逐根量取；面板 1 只有紫色柱（无图例）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 978
#let H = 453
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "DejaVu Sans", "Noto Sans SC"), size: 6.4pt, lang: "zh", region: "cn")

#let axis-col = rgb("#9a9a9a")
#let ewes-col = rgb("#d87a9e")       // Ewes：粉红
#let wethers-col = rgb("#e8e4f8")    // Wethers：浅紫
#let purple-col = rgb("#c8c0f8")     // 面板 1：淡紫
#let edge-col = rgb("#6a6a8a")       // 柱边框

// 画一根柱：x0–x1 为像素左右边界，top 为柱顶像素 y，base 为基线像素 y
#let bar(x0, x1, top, base, col) = {
  rect(x0, top, x1, base, fill: col, stroke: st(edge-col, 0.45pt))
}

// 每个面板的数据：轴 x、轴顶 y、基线 y、x 轴右端、类别标签中心（均为像素）
// 柱：pink = (x0, x1, top)，light = (x0, x1, top)，缺省时画空
#let panels = (
  // ---- 面板 1（左上）：只有紫色柱，无 0-1 柱 ----
  (
    ax: 58, top: 32, base: 182, right: 335, lab-y: 203,
    labels: ((88, "0-1"), (140.5, "1-2"), (196, "2-3"), (250, "3-4"), (304.5, "4-5")),
    pink: (),
    light: (),
    purple: ((128, 153, 36), (184, 208, 39), (238, 262, 42), (292, 317, 45)),
    legend: false,
  ),
  // ---- 面板 2（中上）----
  (
    ax: 386, top: 32, base: 182, right: 660, lab-y: 203,
    labels: ((399.5, "0-1"), (442.5, "1-2"), (485, "2-3"), (527, "3-4"), (569, "4-5"), (611, "5-6")),
    pink: ((393, 406, 126), (437, 448, 144), (480, 490, 145), (520, 532, 147), (563, 574, 149), (605, 616, 150)),
    light: ((408, 418, 126), (450, 460, 132), (492, 501, 133), (534, 546, 134), (576, 588, 134), (618, 630, 135)),
    purple: (),
    legend: true,
  ),
  // ---- 面板 3（右上）----
  (
    ax: 720, top: 32, base: 182, right: 965, lab-y: 203,
    labels: ((733.5, "0-1"), (775, "1-2"), (816.5, "2-3"), (855, "3-4"), (896.5, "4-5"), (938, "5-6")),
    pink: ((727, 740, 98), (770, 780, 125), (811, 822, 127), (849, 864, 130), (890, 903, 133), (932, 944, 135)),
    light: ((741, 752, 99), (781, 792, 107)),
    purple: (),
    legend: true,
  ),
  // ---- 面板 4（左下）----
  (
    ax: 57, top: 252, base: 401, right: 270, lab-y: 421,
    labels: ((70, "0-1"), (106.5, "1-2"), (141.5, "2-3"), (176.5, "3-4"), (209, "4-5"), (245.5, "5-6")),
    pink: ((64, 76, 305), (101, 112, 335), (136, 147, 339), (171, 182, 341), (203, 215, 344), (239, 252, 347)),
    light: (((78, 89, 305),)),
    purple: (),
    legend: true,
  ),
  // ---- 面板 5（中下，多一个 6-7 年龄组）----
  (
    ax: 387, top: 252, base: 401, right: 655, lab-y: 421,
    labels: ((401, "0-1"), (436, "1-2"), (474.5, "2-3"), (510.5, "3-4"), (546, "4-5"), (584.5, "5-6"), (619.5, "6-7")),
    pink: ((396, 406, 289), (470, 479, 345), (506, 515, 347), (541, 551, 351), (579, 590, 354), (615, 624, 356)),
    light: (((407, 418, 290),)),
    purple: (),
    legend: true,
  ),
)

// 画一个面板（坐标轴、刻度、柱、标签、图例）
#let draw-panel(p) = {
  // 坐标轴
  draw.line(P(p.ax, p.base), P(p.right, p.base), stroke: st(axis-col, 0.55pt))
  draw.line(P(p.ax, p.base), P(p.ax, p.top), stroke: st(axis-col, 0.55pt))
  // y 刻度：0,400,800,1200,1600（每 400 对应约 37.5px）
  for i in range(0, 5) {
    let y = p.base - i * 37.5
    draw.line(P(p.ax - 4, y), P(p.ax, y), stroke: st(axis-col, 0.55pt))
    if i > 0 { txt(p.ax - 7, y, str(i * 400), size: 5.4pt, anchor: "east") }
  }
  txt(p.ax - 7, p.base, [0], size: 5.4pt, anchor: "east")
  // x 轴刻度与标签
  for l in p.labels {
    draw.line(P(l.at(0), p.base), P(l.at(0), p.base + 4), stroke: st(axis-col, 0.55pt))
    txt(l.at(0), p.lab-y, l.at(1), size: 6.2pt)
  }
  // 轴标题：横轴 "Age group (years of age)"，纵轴 "Number of animals"（旋转）
  txt((p.ax + p.right) / 2, p.lab-y + 18, [年龄组（岁）], size: 6.4pt)
  txt(p.ax - 48, (p.base + p.top) / 2, [动物数量], size: 6.2pt, angle: -90deg)
  // 紫色柱（面板 1）
  for b in p.purple { bar(b.at(0), b.at(1), b.at(2), p.base, purple-col) }
  // 浅紫柱（Wethers）先画，粉红柱（Ewes）覆盖/并列
  for b in p.light { bar(b.at(0), b.at(1), b.at(2), p.base, wethers-col) }
  for b in p.pink { bar(b.at(0), b.at(1), b.at(2), p.base, ewes-col) }
  // 图例（右上角空白处）
  if p.legend {
    let lx = p.ax + 95
    let ly = if p.base > 300 { p.top + 0 } else { p.top }
    // Ewes：实心方块
    let ly1 = if p.base > 300 { 276 } else { 57 }
    let ly2 = ly1 + 25
    rect(lx, ly1, lx + 16, ly1 + 16, fill: ewes-col, stroke: st(edge-col, 0.5pt))
    txt(lx + 25, ly1 + 8, [母羊], size: 6.5pt, anchor: "west")
    // Wethers：空心方块
    rect(lx, ly2, lx + 16, ly2 + 16, fill: white, stroke: st(edge-col, 0.5pt))
    txt(lx + 25, ly2 + 8, [阉羊], size: 6.5pt, anchor: "west")
  }
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for p in panels { draw-panel(p) }
})
