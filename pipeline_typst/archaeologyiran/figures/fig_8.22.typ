// =====================================================================
// 图 8.22 —— 乌尔米耶湖与阿利戈尔湖的气候、火历史与植被对比
// 原图：figures/fig_8.22.jpg（1041×405）
// 上下两幅为 Lake Urmia 与 Lake Aligol 的温度曲线、火历史（黑色填充
// 剪影）、植被带，底部为史前分期时间轴（cal BC/AD）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1041
#let H = 405
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.8pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let gray = rgb("#666666")
#let dash = (paint: gray, thickness: 0.55pt, dash: (3pt, 2.5pt))

// 折线
#let fold(pts, stroke: 0.9pt, fill: none, close: false) = {
  draw.line(..pts.map(((x, y)) => P(x, y)), stroke: (paint: ink, thickness: stroke), fill: fill, close: close)
}
// 填充剪影（基线 + 曲线）
#let silhouette(base, pts) = {
  let all = ((pts.first().at(0), base),) + pts + ((pts.last().at(0), base),)
  draw.line(..all.map(((x, y)) => P(x, y)), stroke: none, fill: ink, close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上图：Lake Urmia =================
  draw.content(P(960, 14), text(size: 8.2pt)[乌尔米耶湖], anchor: "west")
  draw.content(P(1040, 48), text(size: 8.0pt)[温度], anchor: "east")
  // 温度曲线（示意，按原图起伏）
  fold(((70, 38), (95, 32), (130, 23), (175, 20), (215, 22), (255, 30), (300, 38), (345, 30), (390, 18), (430, 12), (470, 8), (500, 5), (520, 14), (540, 8), (558, 16), (580, 28), (620, 22), (660, 30), (700, 20), (730, 26), (760, 22), (790, 26), (820, 18), (850, 24), (880, 16), (905, 24), (930, 20), (950, 30), (965, 22), (980, 14), (995, 24), (1010, 18), (1035, 26)), stroke: 1.0pt)

  // 火历史剪影（上）
  silhouette(78, ((75, 78), (170, 78), (195, 72), (230, 66), (260, 72), (300, 68), (340, 74), (380, 72), (410, 78)))
  silhouette(78, ((430, 78), (460, 76), (490, 62), (515, 52), (535, 40), (548, 58), (562, 78)))
  silhouette(78, ((730, 78), (752, 70), (762, 52), (770, 64), (778, 44), (786, 66), (794, 54), (802, 72), (812, 62), (822, 76)))
  draw.content(P(1038, 72), text(size: 8.0pt)[火灾历史], anchor: "east")

  // 植被带（上）：外框 + 分隔
  draw.rect(P(80, 84), P(900, 152), stroke: (paint: ink, thickness: 0.7pt))
  for x in (390, 448, 730) { draw.line(P(x, 84), P(x, 152), stroke: (paint: ink, thickness: 0.7pt)) }
  draw.content(P(235, 112), text(size: 8.0pt)[干燥草地], anchor: "center")
  draw.content(P(235, 130), text(size: 8.0pt)[含 few 树], anchor: "center")
  draw.content(P(419, 112), text(size: 8.0pt)[橡树], anchor: "center")
  draw.content(P(419, 130), text(size: 8.0pt)[稀树草原], anchor: "center")
  draw.content(P(588, 112), text(size: 8.0pt)[冷杉—], anchor: "center")
  draw.content(P(588, 130), text(size: 8.0pt)[松树], anchor: "center")
  draw.content(P(588, 146), text(size: 8.0pt)[稀树草原], anchor: "center")
  draw.content(P(815, 116), text(size: 8.0pt)[草原], anchor: "center")
  draw.content(P(815, 134), text(size: 8.0pt)[grasslands], anchor: "center")
  draw.content(P(1038, 118), text(size: 8.0pt)[植被], anchor: "east")

  // ================= 下图：Lake Aligol =================
  draw.content(P(1000, 170), text(size: 8.2pt)[湖 Aligol], anchor: "west")
  draw.content(P(1040, 186), text(size: 8.0pt)[温度], anchor: "east")
  fold(((22, 212), (45, 208), (65, 196), (85, 190), (100, 186), (120, 198), (140, 204), (170, 212), (210, 216), (250, 220), (290, 228), (330, 232), (370, 226), (400, 216), (440, 206), (480, 196), (520, 190), (555, 188), (575, 182), (595, 190), (625, 196), (660, 200), (700, 206), (740, 210), (775, 214), (800, 206), (820, 216), (840, 210), (860, 220), (880, 232), (900, 224), (915, 240), (930, 218), (945, 232), (962, 208), (975, 214), (985, 192), (998, 180), (1005, 200)), stroke: 1.0pt)

  // 火历史剪影（下）
  silhouette(266, ((75, 266), (120, 266), (160, 258), (210, 252), (270, 246), (330, 242), (380, 224), (420, 202), (450, 208), (480, 216), (520, 224), (560, 230), (600, 232), (660, 236), (720, 238), (760, 240), (820, 236), (870, 240), (900, 232), (916, 120), (925, 236), (940, 220), (955, 238), (970, 210), (982, 232), (1000, 220)))
  draw.content(P(1038, 250), text(size: 8.0pt)[火灾历史], anchor: "east")

  // 植被带（下）
  draw.rect(P(22, 272), P(900, 334), stroke: (paint: ink, thickness: 0.7pt))
  for x in (90, 488, 575, 830) { draw.line(P(x, 272), P(x, 334), stroke: (paint: ink, thickness: 0.7pt)) }
  draw.line(P(600, 334), P(650, 272), stroke: (paint: ink, thickness: 0.7pt))
  draw.content(P(56, 292), text(size: 7.8pt)[柱-], anchor: "center")
  draw.content(P(56, 308), text(size: 7.8pt)[glacial], anchor: "center")
  draw.content(P(56, 324), text(size: 7.8pt)[草原], anchor: "center")
  draw.content(P(280, 300), text(size: 8.0pt)[干燥草地], anchor: "center")
  draw.content(P(280, 318), text(size: 8.0pt)[含 few 树], anchor: "center")
  draw.content(P(532, 300), text(size: 8.0pt)[橡树], anchor: "center")
  draw.content(P(532, 318), text(size: 8.0pt)[稀树草原], anchor: "center")
  draw.content(P(730, 292), text(size: 8.0pt)[冷杉—], anchor: "center")
  draw.content(P(730, 308), text(size: 8.0pt)[松树], anchor: "center")
  draw.content(P(730, 324), text(size: 8.0pt)[稀树草原], anchor: "center")
  draw.content(P(865, 300), rotate(-90deg, reflow: true, text(size: 7.6pt)[草原]), anchor: "center")
  draw.content(P(1038, 302), text(size: 8.0pt)[植被], anchor: "east")

  // ================= 时间轴 =================
  draw.line(P(22, 356), P(1000, 356), stroke: (paint: ink, thickness: 0.8pt))
  // 刻度与年代标签
  let ticks = ((22, "10000"), (75, "9000"), (135, "8000"), (195, "7000"), (252, "6000"), (312, "5000"), (372, "4000"), (432, "3000"), (492, "2000"), (552, "1000"), (612, "公元前/公元后"), (672, "1000"), (732, "2000"))
  for (x, lab) in ticks {
    draw.line(P(x, 356), P(x, 364), stroke: (paint: ink, thickness: 0.6pt))
    draw.content(P(x, 373), text(size: 7.0pt)[#lab], anchor: "center")
  }
  draw.content(P(1035, 372), text(size: 8.2pt)[时间轴], anchor: "east")

  // 分期分区（虚线在曲线图内向上延伸）
  for x in (135, 252, 372, 492, 552, 732) {
    draw.line(P(x, 28), P(x, 356), stroke: dash)
  }
  // 分期名称
  let ages = ((88, "中石器时代"), (192, "新石器时代"), (312, "铜石并用时代"), (422, "早—中期"), (422, "青铜时代"))
  draw.content(P(88, 342), text(size: 8.0pt)[中石器时代], anchor: "center")
  draw.content(P(192, 342), text(size: 8.0pt)[新石器时代], anchor: "center")
  draw.content(P(312, 342), text(size: 8.0pt)[铜石并用时代], anchor: "center")
  draw.content(P(425, 332), text(size: 8.0pt)[早—中期], anchor: "center")
  draw.content(P(425, 348), text(size: 8.0pt)[青铜时代], anchor: "center")
})