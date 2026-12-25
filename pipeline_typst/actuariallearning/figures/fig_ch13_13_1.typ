// 图 13.1 1982 年至 2015 年间法国的 22 个大区
// 手写 CeTZ 矢量图。
#import "/fig_kit.typ": *

#fig(675, 667, (u, p) => {
  let f = n => fpt(n, u)
  txt(p, 337, 28, [1982—2015 年法国 22 个地区], size: f(22), weight: "bold", anchor: "center")
  draw.line(p(373,369),p(366,377),p(346,379),p(324,379),p(322,369),p(323,362),p(346,355),p(369,360), close: true, fill: rgb(230,100,90), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(472,361),p(455,367),p(441,373),p(425,370),p(412,361),p(424,353),p(441,348),p(459,355), close: true, fill: rgb(140,210,130), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(293,407),p(278,415),p(267,423),p(255,416),p(240,407),p(255,396),p(267,393),p(279,399), close: true, fill: rgb(100,140,210), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(408,407),p(397,417),p(377,423),p(359,415),p(343,407),p(360,396),p(377,395),p(394,398), close: true, fill: rgb(220,170,100), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(508,415),p(508,425),p(488,426),p(469,422),p(465,415),p(470,406),p(488,405),p(505,405), close: true, fill: rgb(150,200,90), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(349,461),p(352,469),p(330,470),p(308,468),p(311,461),p(309,454),p(330,450),p(351,451), close: true, fill: rgb(230,140,160), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(468,464),p(464,471),p(441,473),p(416,473),p(416,464),p(415,457),p(441,451),p(466,455), close: true, fill: rgb(120,200,190), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  draw.line(p(615,415), p(630,430), p(622,462), p(610,445), close: true, fill: rgb(200,190,150), stroke: (paint: rgb(60,60,60), thickness: 0.45pt))
  txt(p, 410, 330, [R31], size: f(20), weight: "bold")
  txt(p, 330, 400, [R73], size: f(20), weight: "bold")
  txt(p, 460, 405, [R91], size: f(20), weight: "bold")
  txt(p, 590, 395, [R93], size: f(20), weight: "bold")
  txt(p, 635, 555, [R94], size: f(20), weight: "bold")
  txt(p, 170, 250, [Franche-Comté R43], size: f(12)); txt(p, 170, 275, [Pays de la Loire R52], size: f(12))
  txt(p, 170, 300, [Bretagne R53], size: f(12)); txt(p, 170, 325, [Poitou-Charentes R54], size: f(12))
  txt(p, 170, 350, [Aquitaine R72], size: f(12)); txt(p, 170, 375, [Midi-Pyrénées R73], size: f(12))
  txt(p, 170, 400, [Limousin R74], size: f(12)); txt(p, 170, 425, [Rhône-Alpes R82], size: f(12))
  txt(p, 170, 450, [Auvergne R83], size: f(12)); txt(p, 170, 475, [Languedoc-Roussillon R91], size: f(12))
  txt(p, 170, 500, [Provence-Alpes-Côte d'Azur R93], size: f(12)); txt(p, 170, 525, [Corse R94], size: f(12))
})
