// =====================================================================
// 图 1 —— 可解释性研究综述的分类树（Taxonomy）
// 原图：images/fig01_taxonomy.png（2417×2509）
// 结构：左侧根节点“Survey of Interpretability for Safety”，向右分出
//       7 个类别、21 个子类别及对应文献列表。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_mk.typ": *

#let W = 2417
#let H = 2509
#let wcm = 20.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let cats = (
  (0, "基于概念的方法", 80.0, 104.0, "Kim et al. (2018), Koh et al. (2020), Zarlenga et al. (2022), Dalvi et al. (2022), Kim et al. (2023), Yang et al. (2023), Oikarinen et al. (2023), Vandenbussche et al. (2024), Zhao et al. (2024c), Yu et al. (2024), Dominici et al. (2025), Yu et al. (2026)"),
  (0, "归因和显着性方法", 197.3, 104.0, "Simonyan et al. (2014), Bach et al. (2015), Ribeiro et al. (2016), Zhou et al. (2016), Lundberg & Lee (2017), Shrikumar et al. (2017), Sundararajan et al. (2017), Selvaraju et al. (2017), Smilkov et al. (2017)"),
  (1, "神经元水平的解释", 314.5, 79.3, "Bau et al. (2017), Bau et al. (2019), Dalvi et al. (2019), Bau et al. (2020), Hernandez et al. (2022), Oikarinen & Weng (2023), Wu et al. (2024)"),
  (1, "SAE 和变体", 407.0, 128.8, "Bricken et al. (2023), Cunningham et al. (2024), Rajamanoharan et al. (2024a), Rajamanoharan et al. (2024b), Bussmann et al. (2024), Templeton et al. (2024), Marks et al. (2024b), Kissane et al. (2024), Lieberum et al. (2024), He et al. (2024), Gao et al. (2025), Bussmann et al. (2025), Chen et al. (2025a), Korznikov et al. (2025), McDougall et al. (2025), Miller et al. (2026)"),
  (1, "多层方法", 549.0, 54.5, "Dunefsky et al. (2024), Lindsey et al. (2024), Paulo et al. (2025c), Harrasse et al. (2026)"),
  (1, "替代特征提取方法", 616.7, 104.0, "Pearson (1901), Hotelling (1933), Lee & Seung (1999), Hyvärinen & Oja (2000), Aharon et al. (2006), Ding et al. (2010), Yun et al. (2021), Geiger et al. (2024), Tibshirani et al. (2026), Shang et al. (2020), Shafran et al. (2026), Liu & Han (2026)"),
  (1, "设计方法的可解释性", 734.0, 128.8, "Elhage et al. (2022b), Oldfield et al. (2024), Pearce et al. (2025), Park et al. (2025), Yang et al. (2025), Lei et al. (2025), Liu et al. (2025b), Oldfield et al. (2025), Dooms et al. (2025), Lindsey et al. (2025b), Adler et al. (2025), Braun et al. (2025), Bushnag et al. (2025), Gao et al. (2026), Draye et al. (2026)"),
  (2, "任务级电路发现", 876.0, 128.8, "Giles et al. (1992), Omlin & Giles (1996), Csordás et al. (2021), Cao et al. (2021), Chan et al. (2022a), Conmy et al. (2023), Wang et al. (2023), Hanna et al. (2023), Goldberg-Dill et al. (2023), Hanna et al. (2024), Bhaskar et al. (2024), Zhang & Nanda (2024), Syed et al. (2024), Haklay et al. (2025), Zhang et al. (2025b), Kharlapenko et al. (2025), Hader et al. (2026), Arora et al. (2026)"),
  (2, "查询级电路发现", 1018.0, 79.3, "Marks et al. (2025a), Ferullo et al. (2025), Lindsey et al. (2025a), Amiesen et al. (2025), Lindsey et al. (2025c), Kamath et al. (2025), Wu & Barez (2026)"),
  (3, "免训练自然语言解码", 1110.5, 104.0, "nostalgebraist (2020), Geva et al. (2021), Geva et al. (2022), Dar et al. (2023), Yom Din et al. (2024), Ghandeharioun et al. (2024), Chen et al. (2024b), Belrose et al. (2025), Gurnee et al. (2026), Blank et al. (2026)"),
  (3, "基于训练的自然语言解码", 1227.8, 79.3, "Pan et al. (2026), Karvonen et al. (2026a), Huang et al. (2026), Bauer et al. (2026), Fraser-Taliente et al. (2026)"),
  (3, "探测", 1320.2, 153.6, "Gupta et al. (2015), Köhn (2015), Shi et al. (2016), Adi et al. (2017), Belinkov et al. (2017), Alain & Bengio (2017), Conneau et al. (2018), Giulianelli et al. (2018), Hewitt & Liang (2019), Hewitt & Manning (2019), Tenney et al. (2019), Voita & Titov (2020), Raffel et al. (2020), Pimentel et al. (2020a), Pimentel et al. (2020b), Blevins et al. (2022), Gurnee et al. (2023), Li et al. (2023), Marks & Tegmark (2024), Arora et al. (2024), MacDiarmid et al. (2024)"),
  (4, "模型比较", 1487.0, 153.6, "Li et al. (2015), Raghu et al. (2017), Morcos et al. (2018), Wang et al. (2018), Kornblith et al. (2019), Lindsey et al. (2024), Bricken et al. (2024), Anthropic (2024), Thasarathan et al. (2025), Inaba et al. (2025), Aranguri & McGrath (2025), Dunas et al. (2025b), Dunas et al. (2025a), Jiralerspong & Bricken (2025), Baek & Tegmark (2025), Xu et al. (2025b), Sawmya et al. (2025), Wang et al. (2026a), Ge et al. (2026), Bayazit et al. (2026), Hu et al. (2026), Kempf et al. (2026), Batra et al. (2026)"),
  (4, "知识本地化", 1653.8, 79.3, "Dai et al. (2022), Meng et al. (2022), Meng et al. (2023), Sharma et al. (2024c), Gur-Arieh et al. (2025b), Fang et al. (2025), Ikram et al. (2026)"),
  (4, "表示工程和指导", 1746.3, 128.8, "Rimsky et al. (2024), Arditi et al. (2024), Tan et al. (2024), Makelov et al. (2024), Huang et al. (2024), Turner et al. (2024), Dunefsky & Cohan (2025), Oozeer et al. (2025), Wu et al. (2025b), Zhao et al. (2025), Mueller et al. (2025), Chen et al. (2025b), Raval et al. (2026), Wurgaft et al. (2026), Eshuijs et al. (2026)"),
  (5, "实证训练动力", 1888.3, 104.0, "Achille et al. (2019), Frankle et al. (2020), Power et al. (2022), Olsson et al. (2022), Nanda et al. (2023), Lubana et al. (2023), Hu et al. (2023), Saphra (2023), Singh et al. (2024), Groeneveld et al. (2024), Chang et al. (2024), Yin & Steinhardt (2025), van der Wal et al. (2025), Kangaslahti et al. (2026)"),
  (5, "培训干预", 2005.6, 79.3, "Biderman et al. (2023b), Cloud et al. (2024), Shilov et al. (2025), O'Brien et al. (2026), Rathi & Radford (2026), Bruijns et al. (2026)"),
  (5, "预测训练中的行为", 2098.1, 79.3, "Biderman et al. (2023a), Tigges et al. (2024), Snell et al. (2024), Jones et al. (2025), Biderman et al. (2026), Zhang et al. (2026b), Abahana et al. (2026)"),
  (5, "发展的可解释性", 2190.5, 54.5, "Hoogland et al. (2023), Hoogland et al. (2025), Lau et al. (2025), Wang et al. (2025b)"),
  (6, "逐字数据归属", 2258.3, 54.5, "Piktus et al. (2023a), Piktus et al. (2023b), Liu et al. (2024a), Liu et al. (2025a), Xu et al. (2025a)"),
  (6, "基于梯度的归因", 2326.0, 104.0, "Martens & Grosse (2015), Koh & Liang (2017), George et al. (2018), Garima et al. (2020), Ilyas et al. (2022), Bae et al. (2022), Park et al. (2023), Grosse et al. (2023), Georgiev et al. (2023), Bae et al. (2024), Wang et al. (2025a), Mlodzeniec et al. (2025), Kowal et al. (2026), Habibi et al. (2026)"),
)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial",), size: 4pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 根节点（竖排）
  let root-top = 520.0
  let root-h = 1560.0
  rrect(P, u: u, 170, root-top, 130, root-h, fill: rgb("#f6f6f6"), stroke: (paint: rgb("#555555"), thickness: 1.5pt), r: 16)
  draw.content(P(235, root-top + root-h / 2), anchor: "center",
    rotate(-90deg, reflow: true, text(size: 11pt, fill: ink, weight: "bold", "安全可解释性调查")))
  // 根到类别分支点的连线
  draw.line(P(300, 1300), P(360, 1300), stroke: (paint: rgb("#777777"), thickness: 1.3pt))
  draw.line(P(360, 100.0), P(360, 2410.0), stroke: (paint: rgb("#777777"), thickness: 1.3pt))

  // 类别、子类别与文献框
  for (ci, sc, y, h, cites) in cats {
    // 文献框
    rrect(P, u: u, 1120, y, 1230, h, fill: white, stroke: (paint: rgb("#f0d9b0"), thickness: 1.3pt), r: 8)
    draw.content(P(1136, y + h/2), anchor: "west", box(width: 12.0 * 1cm, text(size: 3.2pt, fill: rgb("#333333"), cites)))
    // 子类别框
    rrect(P, u: u, 775, y + 2, 335, h - 4, fill: rgb("#fff9ee"), stroke: (paint: rgb("#d8b070"), thickness: 1.3pt), r: 6)
    draw.content(P(942, y + h/2), anchor: "center", box(width: 2.65 * 1cm, text(size: 4.1pt, fill: ink, align(center, [#sc]))))
    draw.line(P(1110, y + h/2), P(1120, y + h/2), stroke: (paint: rgb("#777777"), thickness: 1.3pt))
  }

  draw.line(P(760, 132.0), P(775, 132.0), stroke: (paint: rgb("#777777"), thickness: 1.3pt))
  draw.line(P(760, 354.1), P(775, 354.1), stroke: (paint: rgb("#777777"), thickness: 1.3pt))
  draw.line(P(760, 471.4), P(775, 471.4), stroke: (paint: rgb("#777777"), thickness: 1.3pt))
  draw.line(P(760, 576.3), P(775, 576.3), stroke: (paint: rgb("#777777"), thickness: 1.3pt))
  draw.line(P(760, 940.4), P(775, 940.4), stroke: (paint: rgb("#777777"), thickness: 1.3pt))
  draw.line(P(760, 1057.7), P(775, 1057.7), stroke: (paint: rgb("#777777"), thickness: 1.3pt))
  draw.line(P(760, 1397.0), P(775, 1397.0), stroke: (paint: rgb("#777777"), thickness: 1.3pt))
  draw.line(P(760, 1563.8), P(775, 1563.8), stroke: (paint: rgb("#777777"), thickness: 1.3pt))
  draw.line(P(760, 1693.5), P(775, 1693.5), stroke: (paint: rgb("#777777"), thickness: 1.3pt))
  draw.line(P(760, 1940.3), P(775, 1940.3), stroke: (paint: rgb("#777777"), thickness: 1.3pt))
  draw.line(P(760, 2045.2), P(775, 2045.2), stroke: (paint: rgb("#777777"), thickness: 1.3pt))
  draw.line(P(760, 2217.8), P(775, 2217.8), stroke: (paint: rgb("#777777"), thickness: 1.3pt))
  draw.line(P(760, 2285.5), P(775, 2285.5), stroke: (paint: rgb("#777777"), thickness: 1.3pt))
  draw.line(P(760, 2378.0), P(775, 2378.0), stroke: (paint: rgb("#777777"), thickness: 1.3pt))
  // 类别 1
  draw.line(P(360, 190.6), P(420, 190.6), stroke: (paint: rgb("#777777"), thickness: 1.3pt))
  draw.line(P(420, 190.6), P(420, 190.6), stroke: none)
  rrect(P, u: u, 420, 80.0, 340, 221.3, fill: rgb("#eef3fb"), stroke: (paint: rgb("#5a6a9a"), thickness: 1.5pt), r: 8)
  draw.content(P(590, 190.6), anchor: "center", box(width: 2.85 * 1cm, text(size: 5.4pt, fill: ink, weight: "bold", align(center, [基于概念与归因的方法]))))
  draw.line(P(760, 190.6), P(775, 190.6), stroke: (paint: rgb("#777777"), thickness: 1.3pt))
  // 类别 2
  draw.line(P(360, 588.6), P(420, 588.6), stroke: (paint: rgb("#777777"), thickness: 1.3pt))
  draw.line(P(420, 588.6), P(420, 588.6), stroke: none)
  rrect(P, u: u, 420, 314.5, 340, 548.3, fill: rgb("#eef3fb"), stroke: (paint: rgb("#5a6a9a"), thickness: 1.5pt), r: 8)
  draw.content(P(590, 588.6), anchor: "center", box(width: 2.85 * 1cm, text(size: 5.4pt, fill: ink, weight: "bold", align(center, [特征提取与分析]))))
  draw.line(P(760, 588.6), P(775, 588.6), stroke: (paint: rgb("#777777"), thickness: 1.3pt))
  // 类别 3
  draw.line(P(360, 986.6), P(420, 986.6), stroke: (paint: rgb("#777777"), thickness: 1.3pt))
  draw.line(P(420, 986.6), P(420, 986.6), stroke: none)
  rrect(P, u: u, 420, 876.0, 340, 221.3, fill: rgb("#eef3fb"), stroke: (paint: rgb("#5a6a9a"), thickness: 1.5pt), r: 8)
  draw.content(P(590, 986.6), anchor: "center", box(width: 2.85 * 1cm, text(size: 5.4pt, fill: ink, weight: "bold", align(center, [回路发现]))))
  draw.line(P(760, 986.6), P(775, 986.6), stroke: (paint: rgb("#777777"), thickness: 1.3pt))
  // 类别 4
  draw.line(P(360, 1292.2), P(420, 1292.2), stroke: (paint: rgb("#777777"), thickness: 1.3pt))
  draw.line(P(420, 1292.2), P(420, 1292.2), stroke: none)
  rrect(P, u: u, 420, 1110.5, 340, 363.3, fill: rgb("#eef3fb"), stroke: (paint: rgb("#5a6a9a"), thickness: 1.5pt), r: 8)
  draw.content(P(590, 1292.2), anchor: "center", box(width: 2.85 * 1cm, text(size: 5.4pt, fill: ink, weight: "bold", align(center, [理解中间表示]))))
  draw.line(P(760, 1292.2), P(775, 1292.2), stroke: (paint: rgb("#777777"), thickness: 1.3pt))
  // 类别 5
  draw.line(P(360, 1681.1), P(420, 1681.1), stroke: (paint: rgb("#777777"), thickness: 1.3pt))
  draw.line(P(420, 1681.1), P(420, 1681.1), stroke: none)
  rrect(P, u: u, 420, 1487.0, 340, 388.1, fill: rgb("#eef3fb"), stroke: (paint: rgb("#5a6a9a"), thickness: 1.5pt), r: 8)
  draw.content(P(590, 1681.1), anchor: "center", box(width: 2.85 * 1cm, text(size: 5.4pt, fill: ink, weight: "bold", align(center, [表示分析]))))
  draw.line(P(760, 1681.1), P(775, 1681.1), stroke: (paint: rgb("#777777"), thickness: 1.3pt))
  // 类别 6
  draw.line(P(360, 2066.7), P(420, 2066.7), stroke: (paint: rgb("#777777"), thickness: 1.3pt))
  draw.line(P(420, 2066.7), P(420, 2066.7), stroke: none)
  rrect(P, u: u, 420, 1888.3, 340, 356.7, fill: rgb("#eef3fb"), stroke: (paint: rgb("#5a6a9a"), thickness: 1.5pt), r: 8)
  draw.content(P(590, 2066.7), anchor: "center", box(width: 2.85 * 1cm, text(size: 5.4pt, fill: ink, weight: "bold", align(center, [训练动态]))))
  draw.line(P(760, 2066.7), P(775, 2066.7), stroke: (paint: rgb("#777777"), thickness: 1.3pt))
  // 类别 7
  draw.line(P(360, 2344.1), P(420, 2344.1), stroke: (paint: rgb("#777777"), thickness: 1.3pt))
  draw.line(P(420, 2344.1), P(420, 2344.1), stroke: none)
  rrect(P, u: u, 420, 2258.3, 340, 171.7, fill: rgb("#eef3fb"), stroke: (paint: rgb("#5a6a9a"), thickness: 1.5pt), r: 8)
  draw.content(P(590, 2344.1), anchor: "center", box(width: 2.85 * 1cm, text(size: 5.4pt, fill: ink, weight: "bold", align(center, [训练数据归因]))))
  draw.line(P(760, 2344.1), P(775, 2344.1), stroke: (paint: rgb("#777777"), thickness: 1.3pt))

})
