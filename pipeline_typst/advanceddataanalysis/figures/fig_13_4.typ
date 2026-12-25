// 图 13.4：未剪枝的大型回归树（标签密集重叠；此处按原图主要的树形与叶簇重绘）
#set page(width: 10cm, height: (10 * 631 / 709) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 709
#let H = 631
#let u = 10 / W
#let P(x, y) = (x * u, -y * u)
#let split(x, y, x1, x2, label, size: 5.6pt) = {
  draw.content(P(x, y), text(size: size, fill: ink, label), anchor: "center")
  draw.line(P(x1, y + 8), P(x2, y + 8), stroke: 0.7pt + ink)
  draw.line(P(x, y + 2), P(x, y + 8), stroke: 0.7pt + ink)
}
#let vv(x, y1, y2) = draw.line(P(x, y1), P(x, y2), stroke: 0.7pt + ink)
// 叶簇：在 (cx, y) 附近画若干个小叶节点（模拟密集且重叠的标签）
#let cluster(cx, y, vals) = {
  let n = vals.len()
  for (i, v) in vals.enumerate() {
    let x = cx - (n - 1) * 3.2 + i * 6.4
    draw.line(P(x, y - 12), P(x, y - 2), stroke: 0.6pt + ink)
    draw.line(P(x - 2.4, y - 2), P(x + 2.4, y - 2), stroke: 0.6pt + ink)
    draw.content(P(x - 2, y + 9), text(size: 4.4pt, fill: ink, v), anchor: "center")
  }
}
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  // 顶部主干
  split(485, 18, 240, 675, [纬度 < 38.485], size: 6.4pt)
  vv(240, 26, 140); vv(675, 26, 140)
  // 左大支
  split(195, 140, 50, 345, [经度 < -121.655], size: 6.2pt)
  vv(50, 148, 215); split(95, 215, 35, 155, [纬度 < 37.925], size: 5.8pt)
  vv(35, 223, 250); vv(155, 223, 250)
  cluster(60, 262, ([12.4],[12.1],[12.5],[12.6],[12.0],[11.7],[12.9],[12.5],[12.1],[11.9],[12.1],[11.7]))
  cluster(150, 262, ([12.1],[12.2],[12.5],[12.1],[11.8],[12.1],[11.4],[12.2]))
  vv(345, 148, 215); split(360, 215, 300, 420, [纬度 < 34.675], size: 5.8pt)
  // 右大支
  vv(675, 148, 160); draw.line(P(616, 160), P(700, 160), stroke: 0.7pt + ink)
  draw.content(P(660, 150), text(size: 5.4pt)[纬度 < 39.355], anchor: "center")
  cluster(655, 195, ([12.2],[12.7],[12.1],[11.3],[11.4],[11.2],[11.5],[12.1],[11.4],[11.3]))
  // 中部主干
  vv(320, 223, 395); split(330, 395, 245, 460, [经度 < -118.315], size: 6pt)
  vv(245, 403, 465); split(250, 465, 190, 300, [纬度 < 34.165], size: 5.6pt)
  cluster(245, 515, ([12.9],[12.1],[12.7],[11.4],[12.1],[11.6]))
  vv(460, 403, 465); split(460, 465, 395, 530, [经度 < -117.545], size: 5.6pt)
  vv(395, 473, 520); split(410, 520, 340, 470, [纬度 < 33.725], size: 5.4pt)
  vv(340, 528, 585); cluster(345, 592, ([12.1],[12.4],[12.5],[11.9],[12.1],[12.2],[12.9]))
  vv(470, 528, 560); draw.line(P(430, 560), P(505, 560), stroke: 0.7pt + ink)
  draw.content(P(468, 550), text(size: 5pt)[纬度 < 34.105], anchor: "center")
  cluster(468, 585, ([12.4],[12.2],[11.5],[12.1],[12.1],[12.9],[12.1],[12.0],[12.1]))
  vv(530, 473, 520); draw.line(P(485, 520), P(575, 520), stroke: 0.7pt + ink)
  draw.content(P(530, 510), text(size: 5pt)[纬度 < 33.59], anchor: "center")
  cluster(520, 560, ([11.2],[11.3],[11.5],[12.1],[11.5],[11.2],[11.1],[11.4],[12.1]))
  // 右下 经度 < -120.275
  vv(575, 403, 465); split(580, 465, 535, 625, [经度 < -120.275], size: 5.6pt)
  cluster(575, 515, ([12.1],[12.5],[11.3],[11.1],[12.1],[11.3],[11.6],[11.9],[12.1],[11.6]))
})
