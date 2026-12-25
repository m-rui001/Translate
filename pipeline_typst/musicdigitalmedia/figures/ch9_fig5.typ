// ch9_fig5（CeTZ 重绘，Issue Crawler 网络地图）
// 原图：ch9_fig5.png（1229×863 px）；节点坐标按原图逐点量取，连线由原图网络关系整理。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 10cm, height: 7.02197cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.6pt, lang: "en")
#let u = 10/1229
#let W = 1229
#let H = 863
#let P(x, y) = (x * u, -y * u)
#let ink = rgb(20, 20, 20)
#let grayline = rgb(190, 190, 190)

#let nodes = (
  (x: 506, y: 38, label: "majorlazer.com", fill: white),
  (x: 814, y: 60, label: "shovelsandrape.com", fill: white),
  (x: 920, y: 119, label: "caribou.fm", fill: white),
  (x: 641, y: 150, label: "lowlands.nl", fill: white),
  (x: 1158, y: 165, label: "thastrom.se", fill: white),
  (x: 447, y: 178, label: "thechemicalbrothers.com", fill: white),
  (x: 1005, y: 208, label: "ticket.se", fill: white),
  (x: 716, y: 217, label: "owenpalletteternal.com", fill: white),
  (x: 403, y: 227, label: "fourtet.net", fill: white),
  (x: 70, y: 242, label: "tychomusic.com", fill: white),
  (x: 624, y: 250, label: "boniver.org", fill: white),
  (x: 871, y: 251, label: "greenman.net", fill: white),
  (x: 1130, y: 278, label: "courtneybarnett.com.au", fill: white),
  (x: 410, y: 282, label: "flowfestival.com", fill: white),
  (x: 168, y: 308, label: "ghostly.com", fill: white),
  (x: 664, y: 322, label: "tiketti.fi", fill: white),
  (x: 985, y: 323, label: "oyafestivalen.com", fill: white),
  (x: 318, y: 398, label: "twinshadow.net", fill: white),
  (x: 540, y: 404, label: "ironandwire.com", fill: white),
  (x: 712, y: 432, label: "4ad.com", fill: white),
  (x: 971, y: 468, label: "future-islands.com", fill: white),
  (x: 830, y: 530, label: "ariel-pink.com", fill: white),
  (x: 510, y: 533, label: "seetickets.com", fill: rgb(60,60,60)),
  (x: 933, y: 589, label: "roughtrade.com", fill: rgb(60,60,60)),
  (x: 801, y: 638, label: "pom pom by Ariel Pink (smarturl.it)", fill: rgb(60,60,60)),
  (x: 719, y: 690, label: "setc.co.uk", fill: white),
  (x: 630, y: 746, label: "pclpresents.com", fill: white),
  (x: 218, y: 803, label: "songkick.com", fill: rgb(60,60,60)),
  (x: 656, y: 826, label: "sneakypetes.co.uk", fill: white),
  (x: 405, y: 666, label: "last.fm", fill: rgb(150,150,150)),
)
#let edges = (
  (0, 3),
  (0, 5),
  (0, 7),
  (0, 13),
  (1, 3),
  (1, 11),
  (2, 3),
  (2, 16),
  (3, 5),
  (3, 8),
  (3, 19),
  (4, 6),
  (4, 16),
  (5, 13),
  (6, 19),
  (7, 11),
  (7, 13),
  (8, 13),
  (8, 22),
  (9, 14),
  (10, 13),
  (10, 14),
  (10, 15),
  (10, 24),
  (11, 12),
  (11, 19),
  (12, 16),
  (13, 14),
  (13, 15),
  (13, 17),
  (13, 18),
  (13, 19),
  (15, 19),
  (15, 24),
  (16, 19),
  (16, 20),
  (18, 19),
  (18, 20),
  (19, 20),
  (19, 21),
  (19, 22),
  (19, 23),
  (19, 24),
  (19, 26),
  (22, 29),
  (23, 24),
  (26, 28),
  (26, 29),
  (27, 29),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 连线（先画线，再画节点与文字）
  for (i, j) in edges {
    let a = nodes.at(i); let b = nodes.at(j)
    let flip = calc.rem(i * 7 + j * 3, 2) == 1
    let (s, e) = if flip { (b, a) } else { (a, b) }
    draw.line(P(s.x, s.y), P(e.x, e.y), stroke: 0.7pt + grayline, mark: (end: "stealth", fill: grayline, scale: 0.35))
  }
  // 节点圆与域名标签
  for n in nodes {
    draw.circle(P(n.x, n.y), radius: 14 * u, fill: n.fill, stroke: 1.1pt + ink)
    draw.content(P(n.x, n.y), anchor: "center", text(size: 4.6pt, fill: ink, n.label))
  }
})
