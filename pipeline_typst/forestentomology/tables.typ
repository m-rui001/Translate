// 表格定义（由 gen_tables.py 自 tables_raw.json + tables_zh.json 自动生成）
#let table-group = rgb("#f1ede4")
#let table-group2 = rgb("#faf8f3")
#let tbl-1-1() = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.8pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.42em)
  set align(left + horizon)
  table(
      columns: (34fr, 66fr,),
      align: (left+horizon, left+horizon,),
      inset: (x: 4pt, y: 2.6pt),
      stroke: none,
      table.hline(stroke: 0.7pt + luma(80)),
      table.cell(colspan: 2, fill: table-group)[#strong[节肢动物门（Phylum Arthropoda）]],
      [#strong[螯肢亚门（Subphylum Chelicerata）]], [蛛形纲：蜘蛛、蝎、避日蛛、日蛛、蜱、螨；肢口纲：鲎；海蜘蛛纲：海蜘蛛],
      [#strong[倍足亚门（Subphylum Diplopoda）]], [马陆],
      [#strong[唇足亚门（Subphylum Chilopoda）]], [蜈蚣],
      [#strong[少足亚门（Subphylum Pauropoda）]], [少足类],
      [#strong[综合亚门（Subphylum Symphyla）]], [综合类],
      [#strong[甲壳亚门\*（Subphylum Crustacea）]], [龙虾、蟹、虾、桡足类、腕足类、藤壶、海虱],
      [#strong[六足亚门\*（Subphylum Hexapoda）]], [弹尾纲：跳虫；原尾纲：原尾虫；双尾纲：双尾虫；昆虫纲：昆虫],
      table.hline(stroke: 0.7pt + luma(80)),
    )
    block(width: 100%, above: 0.35em, below: 0.2em, {
      set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
      set text(size: 7.9pt, fill: luma(58))
      [注：\* 目前许多系统学家将甲壳类和六足类归入一个单一类群，称为泛甲壳类（Pancrustacea）。支持这一归并的分子与形态学证据十分有力。由此得到的这些亚门（以及倍足亚门和唇足亚门）的分类颇为复杂，超出了本章的范围。在此层次上，读者只需理解界定昆虫纲的特征即可。]
    })
}
#let tbl-1-2() = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.6pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.42em)
  set align(left + horizon)
  table(
      columns: (36fr, 64fr,),
      align: (left+horizon, left+horizon,),
      inset: (x: 4pt, y: 2.6pt),
      stroke: none,
      table.hline(stroke: 0.7pt + luma(80)),
      table.cell(colspan: 2, fill: table-group)[#strong[昆虫纲（Class Insecta）]],
      [#strong[石蛃目 Archaeognatha]], [跳蛃],
      [#strong[衣鱼目 Zygentoma]], [衣鱼、家衣鱼],
      [#strong[蜉蝣目 Ephemeroptera]], [蜉蝣],
      [#strong[蜻蜓目 Odonata]], [蜻蜓、豆娘],
      [#strong[直翅目 Orthoptera]], [蝗、蟋蟀、螽斯],
      [#strong[䗛目 Phasmatodea]], [竹节虫、叶䗛],
      [#strong[纺足目 Embioptera]], [足丝蚁],
      [#strong[蛩蠊目 Notoptera]], [蛩蠊、螳䗛],
      [#strong[革翅目 Dermaptera]], [蠼螋],
      [#strong[襀翅目 Plecoptera]], [石蝇],
      [#strong[缺翅目 Zoraptera]], [缺翅虫],
      [#strong[螳螂目 Mantodea]], [螳螂],
      [#strong[蜚蠊目 Blattodea]], [蜚蠊、白蚁],
      [#strong[啮虫目 Psocoptera]], [书虱],
      [#strong[虱目 Phthiraptera]], [虱],
      [#strong[缨翅目 Thysanoptera]], [蓟马],
      [#strong[半翅目 Hemiptera]], [蝽、叶蝉、蚜、粉虱、木虱、蚧],
      [#strong[鞘翅目 Coleoptera]], [甲虫],
      [#strong[蛇蛉目 Raphidioptera]], [蛇蛉],
      [#strong[脉翅目 Neuroptera]], [草蛉、蚁蛉],
      [#strong[广翅目 Megaloptera]], [泥蛉、齿蛉],
      [#strong[捻翅目 Strepsiptera]], [捻翅虫],
      [#strong[毛翅目 Trichoptera]], [石蛾],
      [#strong[鳞翅目 Lepidoptera]], [蝶、蛾],
      [#strong[蚤目 Siphonaptera]], [蚤],
      [#strong[长翅目 Mecoptera]], [蝎蛉],
      [#strong[双翅目 Diptera]], [蝇],
      [#strong[膜翅目 Hymenoptera]], [蜂、蚁、叶蜂],
      table.hline(stroke: 0.7pt + luma(80)),
    )
}
#let tbl-3-1() = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.4pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.42em)
  set align(left + horizon)
  table(
      columns: (18fr, 10.5fr, 10.5fr, 10.5fr, 10.5fr, 10.5fr, 10.5fr, 12.5fr,),
      align: (left+horizon, center+horizon, center+horizon, center+horizon, center+horizon, center+horizon, center+horizon, center+horizon,),
      inset: (x: 4pt, y: 2.6pt),
      stroke: none,
      table.hline(stroke: 0.7pt + luma(80)),
      table.header(repeat: true, table.cell(rowspan: 2)[目], table.cell(colspan: 2, fill: table-group)[叶片或针叶], table.cell(colspan: 2, fill: table-group)[枝梢], table.cell(colspan: 2, fill: table-group)[木质部], table.cell(rowspan: 2)[合计], [暴露取食], [隐蔽取食], [暴露取食], [隐蔽取食], [暴露取食], [隐蔽取食]),
      table.hline(stroke: 0.5pt + luma(120)),
      [鞘翅目], [5a], [2a], [], [3g], [2g], [16b, c, d], [28],
      [双翅目], [], [3f], [], [], [], [], [3],
      [半翅目], [1e], [5e, f], [2e], [5e, f], [], [6e, f], [19],
      [膜翅目（Hymenoptera）], [13a], [3a], [], [], [], [1d], [17],
      [鳞翅目（Lepidoptera）], [17a], [23a], [], [4g, h], [], [1d], [45],
      [前气门亚目], [1e], [2f], [], [], [], [], [3],
      [缨翅目], [1a], [], [], [], [], [], [1],
      [#strong[合计]], [#strong[38]], [#strong[38]], [#strong[2]], [#strong[12]], [#strong[2]], [#strong[21]], [#strong[116]],
      table.hline(stroke: 0.7pt + luma(80)),
    )
}
#let tbl-3-2() = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.3pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.42em)
  set align(left + horizon)
  table(
      columns: (17fr, 41.5fr, 41.5fr,),
      align: (left+horizon, left+horizon, left+horizon,),
      inset: (x: 4pt, y: 2.6pt),
      stroke: none,
      table.hline(stroke: 0.7pt + luma(80)),
      [#strong[时空可预测性]], [• 事件发生前几小时或几天可预测], [• 通过有效监测可在几周或几个月前预测],
      [#strong[持续时间]], [• 持续数小时或数天；在短时间内杀死大多数树木], [• 持续数月或数年；在较长时间内逐渐杀死树木],
      [#strong[选择性]], [• 程度不同地影响所有树种#linebreak()• 杀死所有类型的树木，包括健康的树木], [• 仅影响寄主树种#linebreak()• 首先杀死弱树，健康的树木稍后才死亡],
      [#strong[土壤干扰]], [• 对土壤产生物理干扰], [• 对土壤不产生物理干扰],
      table.hline(stroke: 0.7pt + luma(80)),
    )
}
#let tbl-4-1() = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.8pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.42em)
  set align(left + horizon)
  table(
      columns: (36fr, 32fr, 32fr,),
      align: (left+horizon, center+horizon, center+horizon,),
      inset: (x: 4pt, y: 2.6pt),
      stroke: none,
      table.hline(stroke: 0.7pt + luma(80)),
      table.header(repeat: true, [#strong[特征]], [#strong[r-选择]], [#strong[K-选择]]),
      table.hline(stroke: 0.5pt + luma(120)),
      [体型], [小型], [大型],
      [定殖能力], [机会主义], [非机会主义],
      [扩散能力], [高], [低],
      [发育速率], [快], [慢],
      [卵大小], [小型], [大型],
      [繁殖力], [高], [低],
      [亲代对后代的投入], [小型], [大型],
      [寿命], [短], [长],
      [繁殖年龄], [早], [晚],
      [繁殖频率], [一次（少数）], [重复（多次）],
      [内禀增长率], [高], [低],
      [种群密度水平], [波动], [稳定],
      [种内竞争], [竞争利用], [干扰竞争],
      [性比], [雌性偏向], [中性],
      [生态演替], [早期演替阶段], [晚期（顶极）],
      [相对于环境容纳量的密度], [远低于], [接近或处于],
      [密度制约过程的重要性], [较不重要], [非常重要],
      table.hline(stroke: 0.7pt + luma(80)),
    )
}
#let tbl-4-2() = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.7pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.42em)
  set align(left + horizon)
  table(
      columns: (16fr, 16fr, 24fr, 20fr, 24fr,),
      align: (left+horizon, center+horizon, left+horizon, center+horizon, center+horizon,),
      inset: (x: 4pt, y: 2.6pt),
      stroke: none,
      table.hline(stroke: 0.7pt + luma(80)),
      table.header(repeat: true, [#strong[生活阶段 (x)]], [#strong[进入该阶段的个体数 (lx)]], [#strong[死亡因子 (dxF)]], [#strong[死亡数 (dx)]], [#strong[表观死亡率 (100qx)]]),
      table.hline(stroke: 0.5pt + luma(120)),
      [#strong[卵]], [23,425], [Trichogramma spp.], [11,236], [48.0],
      [#strong[1龄幼虫]], [12,189], [树脂溢泌], [881], [7.2],
      [], [], [其他], [845], [7.0],
      [], [], [总计], [1,726], [14.2],
      [#strong[2龄幼虫]], [10,463], [树脂溢泌], [121], [1.2],
      [], [], [其他], [1,257], [12.0],
      [], [], [总计], [1,378], [13.2],
      [#strong[3龄幼虫]], [9,085], [树脂溢泌], [64], [0.7],
      [], [], [其他], [912], [10.0],
      [], [], [总计], [976], [10.7],
      [#strong[4龄幼虫]], [8,109], [未知], [881], [10.9],
      [#strong[5龄幼虫]], [7,228], [寄生蜂/寄生虫], [1,153], [15.9],
      [], [], [其他], [1,024], [14.2],
      [], [], [总计], [2,177], [30.1],
      [#strong[蛹]], [5,051], [寄生蜂/寄生虫], [569], [11.3],
      [], [], [其他], [1,942], [38.4],
      [], [], [总计], [2,511], [49.7],
      [#strong[蛾类]], [2,540], [], [], [],
      [#strong[世代]], [], [], [], [89.2],
      table.hline(stroke: 0.7pt + luma(80)),
    )
}
#let tbl-8-1() = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.2pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.42em)
  set align(left + horizon)
  table(
      columns: (15fr, 9fr, 10fr, 7fr, 9fr, 9fr, 8fr, 33fr,),
      align: (left+horizon, center+horizon, center+horizon, center+horizon, center+horizon, center+horizon, center+horizon, left+horizon,),
      inset: (x: 4pt, y: 2.6pt),
      stroke: none,
      table.hline(stroke: 0.7pt + luma(80)),
      table.header(repeat: true, [#strong[分类群]], [#strong[生物群系]], [#strong[地点]], [#strong[阶段数]], [#strong[林龄 (年)]], [#strong[多度]], [#strong[丰富度]], [#strong[参考文献]]),
      table.hline(stroke: 0.5pt + luma(120)),
      [蜘蛛], [北方森林], [Finland], [4], [0–60], [−], [−], [Niemelä et al. 1996],
      [步行虫], [北方森林], [Finland], [4], [0–60], [−], [−], [Niemelä et al. 1996],
      [蚂蚁], [北方森林], [Finland], [4], [0–60], [−], [−], [Niemelä et al. 1996],
      [蜘蛛], [北方森林], [Canada], [3], [1–29], [无变化], [+], [Buddle et al. 2000],
      [步行虫], [北方森林], [Finland], [5], [5–60], [无变化], [−], [Koivula et al. 2002],
      [步行虫], [北方森林], [Canada], [连续], [0–341], [?], [U 形], [Paquin 2008],
      [所有甲虫], [北方森林], [Sweden], [连续], [5–290], [+], [+], [Gibb et al. 2013],
      [蜘蛛], [温带], [USA], [4], [], [−], [−], [McIver et al. 1992],
      [蜘蛛], [温带], [Canada], [4], [], [?], [−], [Brumwell et al. 1998],
      [步行虫], [温带], [Canada], [4], [], [?], [−], [Brumwell et al. 1998],
      [蜘蛛], [温带], [USA], [连续], [0–15], [无变化], [无变化], [Niwa and Peck, 2002],
      [步行虫], [温带], [USA], [连续], [0–15], [无变化], [无变化], [Niwa and Peck 2002],
      [地栖甲虫], [温带], [USA], [4], [5−], [U 形], [−], [Heyborne et al. 2003],
      [蝴蝶], [温带], [Japan], [4], [1−], [−], [−], [Inoue 2003],
      [步行虫], [温带], [Spain], [5], [2–80], [U 形], [U 形], [Taboada et al. 2008],
      [步行虫], [温带], [New Zealand], [6], [1–29], [−], [无变化], [Pawson et al. 2009],
      [直翅目], [温带], [Germany], [3], [], [单峰], [单峰], [Helbing et al. 2014],
      [蜘蛛], [温带], [Japan], [连续], [1–107], [−], [−], [Haraguchi and Tayasu 2016],
      [叶甲], [亚热带], [Mexico], [4], [4−], [+], [U 形], [Sánchez-Reyes et al. 2019],
      [蝴蝶], [热带], [Cameroon], [4], [], [?], [+], [Lawton et al. 1998],
      [林冠甲虫], [热带], [Cameroon], [4], [], [?], [无变化], [Lawton et al. 1998],
      [林冠蚂蚁], [热带], [Cameroon], [4], [], [?], [无变化], [Lawton et al. 1998],
      [落叶层蚂蚁], [热带], [Cameroon], [4], [], [?], [单峰], [Lawton et al. 1998],
      [白蚁], [热带], [Cameroon], [4], [], [?], [+], [Lawton et al. 1998],
      [蜂类], [热带], [Malaysia], [3], [20−], [+], [−], [Liow et al. 2001],
      [尺蛾], [热带], [Malaysia], [6], [], [无变化], [+], [Beck et al. 2002],
      [蝴蝶], [热带], [Indonesia], [3], [], [?], [+], [Schulze et al. 2004],
      [粪金龟], [热带], [Indonesia], [3], [], [?], [+], [Schulze et al. 2004],
      [螟蛾类], [热带], [Malaysia], [6], [], [?], [+], [Fiedler and Schulze 2004],
      [灯蛾类], [热带], [厄瓜多尔], [3], [], [单峰], [单峰], [Hilt and Fiedler 2005],
      [蝴蝶], [热带], [Indonesia], [4], [], [单峰], [+], [Vedderler et al. 2005],
      [尺蛾], [热带], [厄瓜多尔], [3], [], [?], [单峰], [Nöske et al. 2008],
      [灯蛾类], [热带], [厄瓜多尔], [3], [], [?], [单峰], [Nöske et al. 2008],
      [造瘿昆虫], [热带], [巴西], [连续], [0–21], [?], [单峰], [Fernandes et al. 2010],
      table.hline(stroke: 0.7pt + luma(80)),
    )
    block(width: 100%, above: 0.35em, below: 0.2em, {
      set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
      set text(size: 7.9pt, fill: luma(58))
      [注：多度与丰富度栏中，“+”表示增加，“−”表示减少，“U”表示呈 U 形变化，“无变化”表示无显著变化，“?”表示方向不确定，“单峰（hump）”表示在演替中期达到峰值。]
    })
}
#let tbl-9-1() = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.0pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.42em)
  set align(left + horizon)
  table(
      columns: (26fr, 40fr, 34fr,),
      align: (left+horizon, left+horizon, left+horizon,),
      inset: (x: 3.5pt, y: 2.6pt),
      stroke: none,
      table.hline(stroke: 0.7pt + luma(80)),
      table.header(repeat: true, [#strong[物种与俗名]], [#strong[地理分布/主要寄主树种]], [#strong[主要参考文献]]),
      table.hline(stroke: 0.5pt + luma(120)),
      table.cell(colspan: 3, fill: table-group)[#strong[鳞翅目（Lepidoptera）]],
      table.cell(colspan: 3, fill: table-group)[#strong[裳蛾科]],
      [修女毒蛾（_Lymantria monacha_）], [分布区：欧洲、温带古北界至日本 寄主：Picea abies、Pinus sylvestris], [(Bejer 1986; Skuhravý 1987; Maksimov 1999; Keena 2003; Platek 2007; Vanhanen et al. 2007; Sukovata 2010; Ilyinykh 2011; Lee et al. 2015; Nakládal and Brinkeová 2015; Faelt-Nardmann et al. 2018a, 2018b, 2018c; Hentschel et al. 2018; Melin et al. 2020)],
      [黄尾毒蛾（_Euproctis chrysorrhoea_）], [分布区：欧洲中部和南部至西亚和北非 入侵分布区：美国东北部至加拿大（19世纪90年代）；中国、日本、新几内亚有报道 寄主树木：多食性，果园、观赏树木、大多数硬阔叶树包括栎属], [(Blair 1979; Purrini 1979; Schaefer 1986; Kelly et al. 1988; Sterling and Speight 1989; Cory et al. 2000; Elkinton et al. 2006, 2008; Frago et al. 2010, 2011; Moraal and Jagers op Akkerhuis 2011; Elkinton and Boettner 2012; Frago et al. 2012; Klapwijk et al. 2013; Marques et al. 2014); Boyd et al. 2021],
      [花旗松毒蛾（_Orgyia pseudotsugata_）], [分布区：北美西部至不列颠哥伦比亚 寄主树木：Pseudotsuga、Abies、P. menziesii、Abies grandis、A. concolor、A. lasiocarpa], [(Beckwith 1976; Mason 1976, 1978, 1996; Dahlsten et al. 1977; Berryman 1978; Brookes et al. 1978; Torgersen and Ryan 1981; Mason et al. 1983, 1993; Wickman et al. 1986; Alfaro et al. 1987; Mason and Torgersen 1987; Shepherd et al. 1988; Swetnam et al. 1995; Negrón et al. 2014)],
      [缎白毒蛾（_Leucoma salicis_）], [分布区：欧亚大陆极圈以南至西伯利亚东北部 寄主树木：Salix、Populus], [(Burgess 1921; Burgess and Crossman 1927; Brown 1931; Doucette 1954; Wagner and Leonard 1979, 1980; Humphreys 1996)],
      [云杉卷蛾（_Choristoneura fumiferana_）], [分布区：美国东部和加拿大 寄主树木：Abies balsamea、Picea glauca、P. mariana], [(Royama 1984; Crawford and Jennings 1989; Campbell 1993; Régnière and Lysyk 1995; Nealis 2003; Belle-Isle and Kneeshaw 2007; Venier and Holmes 2010; Sonia et al. 2011; Boulanger et al. 2012; Chang et al. 2012; Rhainds et al. 2012; Régnière et al. 2013; MacLean 2016; Pureswaran et al. 2016; Fuentealba et al. 2017; Royama et al. 2017; Bouchard et al. 2018a, 2018b; Drever et al. 2018; Goodbody et al. 2018; Rahimzadeh-Bajgiran et al. 2018; Legault and James 2018; Pureswaran et al. 2019; Regniere et al. 2019a, 2019b; Regniere and Nealis 2019; Lumley et al. 2020); Bhattarai et al. 2021; Berguet et al. 2021; Donovan et al. 2021; Germain et al. 2021; Maclean et al. 2019; Regniere et al. 2021; Nealis and Regniere 2021; Rhainds et al. 2022],
      [西方云杉卷蛾（_Choristoneura freemani_）], [分布区：北美西部（加拿大西部至美国太平洋西北地区） 寄主树木：Pseudotsuga menziesi、Abies grandis、A. concolor 等], [(McKnight 1974; Torgersen and Campbell 1982; Campbell et al. 1983; Anderson et al. 1987; Swetnam and Lynch 1989; Alfaro and Maclauchlan 1992; Campbell 1993; Clancy et al. 1993; Swetnam and Lynch 1993; Volney 1994; Shepherd et al. 1995; Williams and Liebhold 1995a, 1995b; Chen et al. 2001, 2002; Hummel and Agee 2003; Clancy et al. 2004; Campbell et al. 2006; Maclauchlan et al. 2006; Alfaro et al. 2014; Flower et al. 2014a, 2014b; Gilligan and Brown 2014; Nealis and Régnière 2014; Axelson et al. 2015; Meigs et al. 2015; Flower 2016; Nealis and Régnière 2016; Senf et al. 2017; Vane et al. 2017; Régnière and Nealis 2018; Santiago 2022)],
      [短叶松卷蛾（_Choristoneura pinus_）], [寄主树木：Pinus banksiana], [Nealis 1995; McCullough 2000; Radeloff et al. 2000; Mamet et al. 2015; Robson et al. 2015; Fahrner et al. 2016; Cadogan et al. 2018)],
      [栎绿卷蛾（_Tortrix viridana_）], [分布区：欧洲、北非、西亚 寄主树木：Quercus], [(Carlisle et al. 1966; Witrowski 1975; Horstmann 1977; Du Merle 1983; Hunter 1998; Simchuk et al. 1999; Ivashov et al. 2001; Mannai et al. 2010; Ghirardo et al. 2012; Schroeder and Degen 2012; Klapwijk et al. 2013; Schroeder et al. 2015; Nedorezov 2019)],
      [落叶松小卷蛾（_Zeiraphera griseana_）], [分布区：欧洲、中国、韩国、日本、俄罗斯、北美 寄主树木：Larix], [(Baltensweiler et al. 1977; Baltensweiler 1993a, 1993b; Bjørnstad et al. 2002; Peltonen et al. 2002; Dormont et al. 2006; Esper et al. 2007; Kress et al. 2009; Iyengar et al. 2016; Hartl-Meier et al. 2017; Saulnier et al. 2017); Büntgen et al. 2020; Liebhold et al. 2020; Rozenberg et al. 2020; Din 2021],
      table.cell(colspan: 3, fill: table-group)[#strong[枯叶蛾科]],
      [森林天幕毛虫（_Malacosoma disstria_）], [分布区：遍布北美 寄主树木：Quercus、Liquidambar、Nyssa、Populus、Acer saccharum], [(Daniel and Myers 1995; Parry 1995; Parry et al. 1997; Rothman and Roland 1998; Cooke and Roland 2000; Parry et al. 2001; Cooke and Roland 2003; Parry et al. 2003; Wood et al. 2009; Trudeau et al. 2010; Wood et al. 2010; Charbonneau et al. 2012; Cooke et al. 2012; Moulinier et al. 2013; Hughes et al. 2015; Uelmen et al. 2016; Schowalter 2017; Haynes et al. 2018b; Lait and Hebert 2018; Plenzich and Despland 2018; Robert et al 2020; Cooke et al 2022],
      [西伯利亚松毛虫（_Dendrolimus sibiricus_）], [寄主树木：Larix、Picea、Pinus], [2018; Kovacs et al. 2005; Kirichenko et al. 2009; Jeger et al. 2018)],
      table.cell(colspan: 3, fill: table-group)[#strong[尺蛾科]],
      [布鲁斯尺蛾（_Operophtera bruceata_）], [分布区：加拿大南部、美国北部、阿拉斯加、格陵兰 寄主树木：Acer saccharum、Fagus、Populus], [(Brown 1962; Eidt et al. 1966; Ives and Cunningham 1980; Ives 1984; Troubridge and Fitzpatrick 1993; Elkinton et al. 2010; Gwiazdowski et al. 2013; Broadley et al. 2017; Havill et al. 2017); Andersen et al. 2022],
      [秋尺蛾（_Epirrita autumnata_）], [分布区：古北界和中东 寄主树木：Betula], [(Ayres and MacLean 1987; Tenow and Nilssen 1990; Ruohomäki and Haukioja 1992; Tammaru et al. 1996; Ruohomäki et al. 2000; Tammaru et al. 2001; Tanhuanpaa et al. 2001; Klemola et al. 2004; Nilssen et al. 2007; Ruuhola et al. 2007; Tenow et al. 2007; Jepsen et al. 2008; Klemola et al. 2008; Ruuhola et al. 2008; Klemola et al. 2009; Ammunét et al. 2010; Jepsen et al. 2011; Myers and Cory 2013; Klemola et al. 2014)],
      [秋青尺蛾（_Alsophila pometaria_）], [分布区：横跨北美，南至科罗拉多州 寄主树木：Ulmus、Fraxinus、Acer], [(Smith 1958; Kegg 1967; Appleby et al. 1975; Mitter and Futuyma 1977; Schneider 1980; Mitter et al. 1987; Walter et al. 2016)],
      [榆尺蛾（_Ennomos subsignaria_）], [分布区：北美东部，南至得克萨斯州，北至艾伯塔省 寄主树木：Ulmus、Malus、Betula、Acer、Quercus], [(Ciesla 1964a, 1964b; Fedde 1965; Kaya and Anderson 1974; Anderson and Kaya 1976; Fry et al. 2008, 2009; Ryall 2010)],
      [铁杉尺蛾（_Lambdina fiscellaria_）], [宾夕法尼亚州、威斯康星州和加利福尼亚州 寄主树木：Tsuga、Abies balsamea、Picea、Quercus、其他硬阔叶树], [et al. 2001; Pelletier and Piché 2003; Butt et al. 2010; Iqbal et al. 2011; Rochefort et al. 2011; Legault et al. 2012; Delisle et al. 2013, 2016; Seehausen et al. 2015; Wilson et al. 2016; Oswald et al. 2017; Sabbahi et al. 2018)],
      table.cell(colspan: 3, fill: table-group)[#strong[舟蛾科]],
      [鞍背舟蛾（_Heterocampa guttivitta_）], [分布区：北美中部和东部 寄主树木：Malus、Betula、Cornus、Corylus、Acer、Quercus、Rhus、Juglans], [(Fiske and Burgess 1910; Fisher 1970; Allen 1972, 1973; Ticehurst and Allen 1973; Martinat and Allen 1987)],
      [山毛榉舟蛾（_Syntypistis punctatella_）], [日本 寄主树木：Fagus], [(Kamata 2000, 2002)],
      table.cell(colspan: 3, fill: table-group)[#strong[鞘蛾科]],
      [落叶松鞘蛾（_Coleophora laricella_）], [分布区：中欧和北欧 引种：北美（19世纪）#linebreak()寄主树木：Larix decidua；在入侵区：L. occidentalis、L. laricina], [(Ryan 1983, 1986, 1997; Habermann 2000; Ward and Aukema 2019; Ward et al. 2019, 2020a, 2020b)],
      table.cell(colspan: 3, fill: table-group)[#strong[异舟蛾科]],
      [松异舟蛾（_Thaumetopoea pityocampa_）], [寄主树木：Pinus、Cedrus], [Pérez-Contreras et al. 2003; Carus 2004, 2010; Battisti et al. 2005, 2006; Stastny et al. 2006; Arnaldo et al. 2010; Ronnås et al. 2010; Seixas Arnaldo et al. 2011; Jacquet et al. 2012; Van Dyck 2012; Tamburini et al. 2013; Cayuela et al. 2014; Li et al. 2015; Castagneyrol et al. 2016; Salman et al. 2016; Pimentel et al. 2017); Atvis et al. 2018; Camerero et al. 2022; Georgiev et al. 2022; Martin et al. 2022; Mirchev et al. 2021],
      table.cell(colspan: 3, fill: table-group)[#strong[膜翅目（Hymenoptera）]],
      table.cell(colspan: 3, fill: table-group)[#strong[松叶蜂科]],
      [欧洲松叶蜂（_Neodiprion sertifer_）], [分布区：原生：欧洲 引种：北美（1925年） 寄主树木：Pinus、P. sylvestris、P. resinosa、P. banksiana、P. mugo], [(Austara et al. 1987; Pschorn-Walcher 1987; Kouki et al. 1998; Larsson et al. 2000; Lyytikainen-Saarenmaa et al. 2001; Gur’yanova 2006; Kollberg et al. 2013, 2014; Bellone et al. 2017; Kosunen et al. 2016; Klapwijk and Björkman 2018; Chorbadjian et al. 2019)],
      [相似松叶蜂（_Diprion similis_）], [分布区：中欧和北欧、西伯利亚、中国 引种（1914年）：美国东部和加拿大#linebreak()寄主树木：Pinus、P. strobus], [(Weber 1977; Drooz et al. 1985)],
      [欧洲云杉叶蜂（_Gilpinia hercyniae_）], [分布区：魁北克、新布 Brunswick、美国东北部 寄主树木：Picea], [(Balch 1939; Dowden 1939; Neilson and Morris 1964; Wong 1972; Schopf 1989; Williams et al. 2003)],
      table.cell(colspan: 3, fill: table-group)[#strong[扁叶蜂科]],
      [红头松扁叶蜂（_Acantholyda erythrocephala_）], [分布区：原生：欧洲 引种（1925年）：北美#linebreak()寄主树木：（引种区）：Pinus strobus、P. sylvestris、P. Resinosa], [(Asaro and Allen 2001; Kenis and Kloosterman 2001; Mayfield et al. 2007)],
      table.hline(stroke: 0.7pt + luma(80)),
    )
}
#let tbl-12-1() = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.9pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.42em)
  set align(left + horizon)
  table(
      columns: (20.5fr, 6.625fr, 6.625fr, 6.625fr, 6.625fr, 6.625fr, 6.625fr, 6.625fr, 6.625fr, 6.625fr, 6.625fr, 6.625fr, 6.625fr,),
      align: (left+horizon, center+horizon, center+horizon, center+horizon, center+horizon, center+horizon, center+horizon, center+horizon, center+horizon, center+horizon, center+horizon, center+horizon, center+horizon,),
      inset: (x: 2.6pt, y: 2.6pt),
      stroke: none,
      table.hline(stroke: 0.7pt + luma(80)),
      table.header(repeat: true, table.cell(rowspan: 2)[目/科/亚科/属], table.cell(colspan: 4, fill: table-group)[天牛科], table.cell(colspan: 4, fill: table-group)[吉丁虫科], table.cell(colspan: 4, fill: table-group)[树蜂科], [EC/EN], [C/B], [I/K], [S/G], [EC/EN], [C/B], [I/K], [S/G], [EC/EN], [C/B], [I/K], [S/G]),
      table.hline(stroke: 0.5pt + luma(120)),
      table.cell(colspan: 13, fill: table-group)[#strong[膜翅目（Hymenoptera）]],
      table.cell(colspan: 13, fill: table-group2)[#strong[Ichneumonidae]],
      [#strong[Campopleginae]], [EN], [], [K], [S], [], [], [], [], [], [], [], [],
      [_Rhimphoctona_ Foerster], [EN], [C], [K], [S], [], [], [], [], [], [], [], [],
      table.cell(colspan: 13, fill: table-group2)[#strong[Cryptinae]],
      [_Cryptus_ Fabricius], [], [], [], [], [EC], [B], [], [], [], [], [], [],
      [_Echthrus_ Gravenhorst], [EC], [C], [I], [], [], [], [], [], [], [], [], [],
      table.cell(colspan: 13, fill: table-group2)[#strong[Pimplinae]],
      [_Dolichomitus_ Smith], [EN], [BC], [I], [G], [EN], [B], [I], [], [], [], [], [],
      table.cell(colspan: 13, fill: table-group2)[#strong[Poemeniinae]],
      [_Neoxorides_ Clement], [EC], [BC], [I], [], [EC], [BC], [I], [], [], [], [], [],
      [_Pseudorhyssa_ Merilla], [], [], [], [], [], [], [], [], [EC], [C], [I], [S],
      table.cell(colspan: 13, fill: table-group2)[#strong[Rhyssinae]],
      [_Megarhyssa_ Ashmead], [], [], [], [], [], [], [], [], [EC], [BC], [I], [S],
      [_Rhyssa_ Gravenhorst], [], [], [], [], [], [], [], [], [EC], [BC], [I], [S],
      table.cell(colspan: 13, fill: table-group2)[#strong[Xoridinae]],
      [_Ischnocerus_ Agassiz], [EC], [BC], [I], [], [EC], [B], [I], [], [], [], [], [],
      table.cell(colspan: 13, fill: table-group2)[#strong[Aulacidae]],
      table.cell(colspan: 13, fill: table-group2)[#strong[Aulacinae]],
      [_Pristaulacus_ Keiffer], [EN], [C], [], [], [EN], [], [], [], [], [], [], [],
      table.cell(colspan: 13, fill: table-group2)[#strong[Stephanidae]],
      table.cell(colspan: 13, fill: table-group2)[#strong[Stephaninae]],
      [_Foenatopus_ Smith], [], [], [], [], [], [B], [], [], [], [], [], [],
      table.cell(colspan: 13, fill: table-group2)[#strong[Schletteriinae]],
      [_Schlettererius_ Ashmead], [], [], [], [], [], [], [], [], [EC], [C], [I], [],
      table.cell(colspan: 13, fill: table-group2)[#strong[Braconidae]],
      table.cell(colspan: 13, fill: table-group2)[#strong[Doryctinae]],
      [_Callihormius_ Ashmead], [EC], [B], [I], [], [EC], [B], [], [], [], [], [], [],
      [_Doryctes_ Haliday], [EC], [BC], [I], [], [EC], [B], [], [], [], [], [], [],
      [_Ecphylus_ Foerster], [EC], [], [I], [], [EC], [B], [], [], [], [], [], [],
      [_Heterospilus_ Haliday], [EC], [BC], [I], [], [EC], [B], [I], [G], [], [], [], [],
      [_Jarra_ Marsh & Austin], [EC], [B], [I], [], [], [], [], [], [], [], [], [],
      [_Leluthia_ Cameron], [EC], [], [I], [], [EC], [B], [], [G], [], [], [], [],
      [_Polystenus_ Foerster], [], [], [], [], [EC], [B], [I], [], [], [], [], [],
      [_Rhoptrocentrus_ Marshall], [EC], [B], [I], [G], [], [], [], [], [], [], [], [],
      [_Spathius_ Nees], [EC], [B], [I], [], [EC], [BC], [I], [], [], [], [], [],
      [_Syngaster_ Brullé], [EC], [B], [I], [], [], [], [], [], [], [], [], [],
      table.cell(colspan: 13, fill: table-group2)[#strong[Braconinae]],
      [_Atanycolus_ Foerster], [EC], [BC], [I], [], [EC], [BC], [I], [], [], [], [], [],
      [_Coeloides_ Wesmael], [EC], [BC], [I], [], [EC], [C], [I], [], [], [], [], [],
      [_Cyanopterus_ Haliday], [EC], [C], [I], [], [], [], [], [], [], [], [], [],
      [_Digonogastra_ Viereck], [EC], [C], [I], [], [], [], [], [], [], [], [], [],
      [_Iphiaulax_ Foerster], [EC], [BC], [I], [G], [EC], [B], [I], [G], [], [], [], [],
      [_Megalommum_ Szepligeti], [EC], [B], [I], [], [], [], [], [], [], [], [], [],
      [_Monogonogastra_ Viereck], [], [], [], [], [EC], [B], [I], [], [], [], [], [],
      table.cell(colspan: 13, fill: table-group2)[#strong[Helconinae]],
      [_Helcon_ Nees], [EN], [BC], [K], [], [], [], [], [], [], [], [], [],
      [_Helconidea_ Viereck], [EN], [C], [K], [], [], [], [], [], [], [], [], [],
      [_Cenocoelius_ Westwood], [EN], [B], [K], [], [EN], [B], [K], [], [], [], [], [],
      table.cell(colspan: 13, fill: table-group2)[#strong[Entedoninae]],
      [_Entedon_ Dalman], [], [], [], [], [EN], [B], [K], [], [], [], [], [],
      [_Pediobius_ Walker], [], [], [], [], [EN], [B], [], [], [], [], [], [],
      table.cell(colspan: 13, fill: table-group2)[#strong[Euderinae]],
      [_Euderus_ Haliday], [EN], [B], [], [], [EN], [B], [], [], [], [], [], [],
      table.cell(colspan: 13, fill: table-group2)[#strong[Tetrastichinae]],
      [_Aprostocetus_ Westwood], [EN], [B], [], [], [], [], [], [], [], [], [], [],
      [_Baryscapus_ Foerster], [], [], [], [], [EN], [B], [], [], [], [], [], [],
      [_Quadrastichus_ Girault], [], [], [], [], [EN], [B], [], [], [], [], [], [],
      [_Tetrastichus_ Haliday], [], [], [], [], [EN], [B], [K], [S], [], [], [], [],
      table.cell(colspan: 13, fill: table-group2)[#strong[Encyrtidae]],
      table.cell(colspan: 13, fill: table-group2)[#strong[Encyrtinae]],
      [_Avetianella_ Trjapitzin], [], [], [], [], [E], [B], [I], [], [], [], [], [],
      [_Ooencrytus_ Ashmead], [], [], [], [], [E], [B], [I], [], [], [], [], [],
      [_Oobius_ Trjapitzin], [E], [B], [I], [S], [E], [B], [I], [S], [], [], [], [],
      [_Orianos_ Noyes], [], [], [], [], [E], [B], [I], [], [], [], [], [],
      [_Balcha_ Walker], [], [], [], [], [EC], [B], [I], [], [], [], [], [],
      [_Calosota_ Curtis], [], [], [], [], [EC], [B], [], [], [], [], [], [],
      table.cell(colspan: 13, fill: table-group2)[#strong[Eupelminae]],
      [_Eupelmus_ Dalman], [], [], [], [], [E], [B], [], [], [], [], [], [],
      table.cell(colspan: 13, fill: table-group2)[#strong[Neanastatinae]],
      [_Metapelma_ Westwood], [], [], [], [], [], [B], [], [], [], [], [], [],
      table.cell(colspan: 13, fill: table-group2)[#strong[Pteromalidae]],
      table.cell(colspan: 13, fill: table-group2)[#strong[Clyonyminae]],
      [_Cleonymus_ Latreille], [], [B], [], [], [], [], [], [], [], [], [], [],
      [_Oodera_ Westwood], [], [], [], [], [], [B], [], [], [], [], [], [],
      table.cell(colspan: 13, fill: table-group2)[#strong[Pteromalinae]],
      [_Trigonoderus_ Westwood], [], [], [], [], [EC], [B], [], [], [], [], [], [],
      [_Zatropis_ Crawford], [], [], [], [], [], [B], [], [], [], [], [], [],
      table.cell(colspan: 13, fill: table-group2)[#strong[Chalcididae]],
      table.cell(colspan: 13, fill: table-group2)[#strong[Chalcidinae]],
      [_Phasgonophora_ Westwood], [], [], [], [], [], [B], [K], [S], [], [], [], [],
      [_Ibalia_ Latreille], [], [], [], [], [], [], [], [], [EN], [BC], [K], [S],
      table.cell(colspan: 13, fill: table-group2)[#strong[Bethylidae]],
      table.cell(colspan: 13, fill: table-group2)[#strong[Epyrinae]],
      [_Sclerodermus_ Latreille], [EC], [B], [I], [G], [EC], [B], [I], [G], [], [], [], [],
      table.cell(colspan: 13, fill: table-group)[#strong[双翅目]],
      table.cell(colspan: 13, fill: table-group2)[#strong[Tachinidae]],
      table.cell(colspan: 13, fill: table-group2)[#strong[Dexiinae]],
      [_Billaea_ Robineau-Desvoidy], [EN], [BC], [], [], [], [], [], [], [], [], [], [],
      table.cell(colspan: 13, fill: table-group)[#strong[鞘翅目]],
      table.cell(colspan: 13, fill: table-group2)[#strong[Bothrideridae]],
      [_Dastarcus_ Walker], [EC], [B], [], [G], [], [], [], [], [], [], [], [],
      table.hline(stroke: 0.7pt + luma(80)),
    )
    block(width: 100%, above: 0.35em, below: 0.2em, {
      set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
      set text(size: 7.9pt, fill: luma(58))
      [注：C = 针叶树；B = 阔叶树；EC = 外寄生蜂；EN = 内寄生蜂；I = 抑性寄生蜂；K = 容性寄生蜂；E = 卵寄生蜂；G = 广食性；S = 狭食性（已知仅寄生于一个或少数几个寄主属）。a 寄生于 _Rhyssa_ spp. 的盗寄生者。改编自 Kenis and Hilszczanski（2004）、Schimitschek（1944）及 Paine（2017）。]
    })
}
#let tbl-13-1() = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.7pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.42em)
  set align(left + horizon)
  table(
      columns: (20fr, 22fr, 33fr, 25fr,),
      align: (left+horizon, left+horizon, left+horizon, left+horizon,),
      inset: (x: 4pt, y: 2.6pt),
      stroke: none,
      table.hline(stroke: 0.7pt + luma(80)),
      table.header(repeat: true, [#strong[亚目]], [#strong[总科或科]], [#strong[俗名]], [#strong[作为森林害虫的重要性]]),
      table.hline(stroke: 0.5pt + luma(120)),
      table.cell(rowspan: 4)[#strong[腹吻群 (Auchenorrhyncha)]], [沫蝉总科 (Cercopoidea)], [沫蝉], [低],
      [蝉总科 (Cicadoidea)], [蝉], [低],
      [角蝉总科 (Membracoidea)], [叶蝉和角蝉], [低],
      [蜡蝉总科 (Fulgoroidea)], [飞虱及蜡蝉], [低],
      table.cell(rowspan: 1)[#strong[鞘吻亚目 (Coleorrhyncha)]], [Peloriidae], [苔藓蝽], [无],
      table.cell(rowspan: 1)[#strong[异翅亚目 (Heteroptera)]], [八个下目], [蝽类（真蝽）], [低],
      table.cell(rowspan: 5)[#strong[腹吻亚目 (Sternorrhyncha)]], [粉虱总科 (Aleyrodoidea)], [粉虱], [低],
      [蚜总科 (Aphidoidea)], [蚜虫], [高],
      [蚧总科 (Coccoidea)], [蚧虫], [高],
      [根瘤蚜总科 (Phylloxeroidea)], [球蚜、根瘤蚜], [高],
      [木虱总科 (Psylloidea)], [跳木虱、木虱], [高],
      table.hline(stroke: 0.7pt + luma(80)),
    )
}
#let tbl-13-2() = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.4pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.42em)
  set align(left + horizon)
  table(
      columns: (14fr, 20fr, 20fr, 23fr, 23fr,),
      align: (left+horizon, left+horizon, left+horizon, left+horizon, left+horizon,),
      inset: (x: 4pt, y: 2.6pt),
      stroke: none,
      table.hline(stroke: 0.7pt + luma(80)),
      table.header(repeat: true, [#strong[科]], [#strong[金合欢属 Acacia]], [#strong[桉属 Eucalyptus]], [#strong[栎属 Quercus]], [#strong[松属 Pinus]]),
      table.hline(stroke: 0.5pt + luma(120)),
      [球蚜科 (Adelgidae)], [无], [无], [无], [若干种类，主要属于Pineus属],
      [根瘤蚜科 (Phylloxeridae)], [无], [无], [若干种类，主要属于Phylloxera属], [无],
      [蚜科 (Aphididae)], [经常记录到非专性、多食性物种], [很少记录到非专性、多食性物种], [225种，来自6个属：Hoplocallis、Lachnus、Myzocallis、Stomaphis、Thelaxes、Tuberculatus], [大蚜亚科 (Lachninae) 成员，主要为Cinara属、Eulachnus属和Schizolachnus属],
      table.hline(stroke: 0.7pt + luma(80)),
    )
}
#let tbl-13-3() = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.7pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.42em)
  set align(left + horizon)
  table(
      columns: (16fr, 42fr, 42fr,),
      align: (left+horizon, left+horizon, left+horizon,),
      inset: (x: 4pt, y: 2.6pt),
      stroke: none,
      table.hline(stroke: 0.7pt + luma(80)),
      table.header(repeat: true, [#strong[类型]], [#strong[韧皮部]], [#strong[木质部]]),
      table.hline(stroke: 0.5pt + luma(120)),
      [#strong[树液流]], [从源端（如叶片）到汇端组织（如根、生长中的嫩枝和果实）], [从根系到地上组织],
      [#strong[树液压力]], [正压], [负压],
      [#strong[运输的化合物]], [水、矿物质（尤其是K）、氨基酸、有机酸、糖类（如蔗糖、棉子糖、多元醇）、信息分子（如植物激素、蛋白质、RNA）], [水、矿物质、极少有机营养物质（如氨基酸、有机酸、糖类）、信息分子（如植物激素）],
      [#strong[主要功能]], [分配光合产物和信息分子], [运输水、矿物质和信息分子],
      table.hline(stroke: 0.7pt + luma(80)),
    )
}
#let tbl-13-4() = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.42em)
  set align(left + horizon)
  table(
      columns: (26fr, 24fr, 50fr,),
      align: (left+horizon, left+horizon, left+horizon,),
      inset: (x: 4pt, y: 2.6pt),
      stroke: none,
      table.hline(stroke: 0.7pt + luma(80)),
      table.header(repeat: true, [#strong[寄主昆虫类群]], [#strong[所研究的寄主食物来源]], [#strong[初生内共生菌]]),
      table.hline(stroke: 0.5pt + luma(120)),
      table.cell(colspan: 3, fill: table-group)[#strong[腹吻亚目 (Sternorrhyncha)]],
      [#strong[– 木虱总科 (Psylloidea)]], [韧皮部汁液], [Carsonella rudii (Gammaproteobacteria)],
      [#strong[– 粉虱总科 (Aleyrodoidea)]], [韧皮部汁液], [Portiera aleyrodidarum (Gammaproteobacteria)],
      [#strong[– 蚜总科 (Aphidoidea)]], [韧皮部汁液], [Buchnera aphidicola (Gammaproteobacteria)],
      [#strong[– 粉蚧科 (Pseudococcidae)]], [韧皮部汁液], [Tremblaya princeps (Betaproteobacteria)],
      [腹吻群 (Auchenorrhyncha)], [韧皮部或木质部汁液], [Sulcia muelleri (Bacteroidetes) 以及来自不同细菌纲的共初级共生菌，例如 Hodgkinia (Alphaproteobacteria)、Vidania、Nasuia 和 Zinderia (Betaproteobacteria)、Baumannia 和 Purcelliella (Gammaproteobacteria)],
      table.hline(stroke: 0.7pt + luma(80)),
    )
}
#let tbl-13-5() = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.42em)
  set align(left + horizon)
  table(
      columns: (22fr, 34fr, 44fr,),
      align: (left+horizon, left+horizon, left+horizon,),
      inset: (x: 4pt, y: 2.6pt),
      stroke: none,
      table.hline(stroke: 0.7pt + luma(80)),
      table.cell(rowspan: 4)[专性两性生殖\#linebreak()（有性生殖）\#linebreak()雌性从双亲各获得一套单倍体基因组], [双单倍体（Diplodiploidy）], [雄性从双亲各获得一套单倍体基因组], [大多数昆虫物种],
      [单双倍体（Haplodiploidy）\#linebreak()产雄孤雌生殖（Arrhenotoky）], [仅母源基因组得以传递；雄性由未受精卵发育而来，仅继承母源的单倍体基因组], [大多数昆虫物种；粉虱（粉虱总科）、珠蚧族蚧虫（珠蚧科）],
      [单双倍体（Haplodiploidy）\#linebreak()父源基因组消除（_Paternal genome_ elimination）], [雄性由二倍体合子发育而来，但仅传递母源基因组], [大多数蚧虫（蚧总科）],
      table.cell(rowspan: 4)[产雌孤雌生殖（Thelytoky）\#linebreak()（孤雌生殖）\#linebreak()雌性仅传递母源基因组，仅产生女儿], [产雌孤雌生殖\#linebreak()无融合生殖（Apomixis）\#linebreak()无交配、无雄性；非减数分裂孤雌生殖], [某些蚜虫物种（蚜科）、蚧虫（珠蚧科、蜡蚧科、粉蚧科、盾蚧科）及飞虱科],
      [产雌孤雌生殖\#linebreak()自体融合（Automixis）\#linebreak()减数分裂孤雌生殖], [某些粉虱物种及蚧虫（珠蚧科、粉蚧科、蜡蚧科、盾蚧科）],
      [精子依赖性产雌孤雌生殖（假受精，Pseudogamy）], [需要与近缘种群的雄性交配以启动发育；精子核不与卵核融合，仅母源基因得以传递], [已知于飞虱科],
      table.cell(rowspan: 3)[混合系统\#linebreak()两性生殖与产雌孤雌生殖之间的规则或不规则交替], [产雌孤雌生殖与单双倍体交替\#linebreak()兼性单双倍体—产雌孤雌生殖；兼性孤雌生殖], [已知于少数半翅目昆虫],
      [产雌孤雌生殖与双单倍体交替\#linebreak()周期性双单倍体—产雌孤雌生殖；周期性孤雌生殖], [球蚜（球蚜科）、根瘤蚜（根瘤蚜科）和蚜虫（蚜科）],
      table.hline(stroke: 0.7pt + luma(80)),
    )
}
#let tbl-13-6() = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.3pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.42em)
  set align(left + horizon)
  table(
      columns: (15fr, 14fr, 26fr, 24fr, 21fr,),
      align: (left+horizon, left+horizon, left+horizon, left+horizon, left+horizon,),
      inset: (x: 4pt, y: 2.6pt),
      stroke: none,
      table.hline(stroke: 0.7pt + luma(80)),
      table.header(repeat: true, [#strong[半翅目害虫总科]], [#strong[科]], [#strong[主要生物因子]], [#strong[1–3 个主要捕食者类群]], [#strong[1–2 个主要拟寄生物类群]]),
      table.hline(stroke: 0.5pt + luma(120)),
      table.cell(rowspan: 1)[#strong[蚜总科 (Aphidoidea)]], [蚜科 (Aphididae)], [植物抗性与天敌并存], [瓢虫科 (Coccinellidae)], [蚜茧蜂亚科 (Aphidiinae)],
      table.cell(rowspan: 2)[#strong[根瘤蚜总科 (Phylloxeroidea)]], [球蚜科 (Adelgidae)], [植物抗性], [瓢虫科、幽天牛科、锯角叩甲科], [—],
      [根瘤蚜科 (Phylloxeridae)], [植物抗性], [瓢虫科 (Coccinellidae)], [—],
      table.cell(rowspan: 5)[#strong[蚧总科 (Coccoidea)]], [介壳虫科 (Coccidae)], [天敌], [瓢虫科 (Coccinellidae)], [Encyrtidae],
      [盾蚧科 (Diaspididae)], [天敌], [瓢虫科 (Coccinellidae)], [蚜小蜂科 (Aphelinidae)],
      [松干蚧科 (Matsucoccidae)], [植物抗性], [花蝽科 (Anthocoridae)], [—],
      [硕蚧科 (Monophlebidae)], [天敌], [瓢虫科 (Coccinellidae)], [毛脉跳小蜂科],
      [粉蚧科 (Pseudococcidae)], [天敌], [瓢虫科、褐蛉科], [Encyrtidae],
      table.cell(rowspan: 1)[#strong[木虱总科 (Psylloidea)]], [Phacopteronidae Aphalaridae Liviidae], [植物抗性与天敌并存], [优势类群与不同类群和环境相关a], [姬小蜂科 (Eulophidae) 跳小蜂科 (Encyrtidae)],
      table.hline(stroke: 0.7pt + luma(80)),
    )
    block(width: 100%, above: 0.35em, below: 0.2em, {
      set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
      set text(size: 7.9pt, fill: luma(58))
      [注：a 优势类群与不同类群及环境有关。]
    })
}
#let tbl-13-7() = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.3pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.42em)
  set align(left + horizon)
  table(
      columns: (20fr, 16fr, 26fr, 38fr,),
      align: (left+horizon, left+horizon, left+horizon, left+horizon,),
      inset: (x: 4pt, y: 2.6pt),
      stroke: none,
      table.hline(stroke: 0.7pt + luma(80)),
      table.header(repeat: true, [名称], [寄主植物], [产蜜露昆虫#super[a]], [国家]),
      table.hline(stroke: 0.5pt + luma(120)),
      [银杉蜜露蜜], [_Abies alba_], [#super[b] _Cinara_ spp.], [德国，意大利],
      [希腊冷杉蜜], [_Abies cephalonica_], [#super[c] _Physokermes hemicryphus_], [希腊],
      [橡树蜜露蜜], [_Quercus spp_.], [#super[b] _Tuberculatus annulatus_, _T. borealis_], [保加利亚，克罗地亚，法国，希腊，意大利，塞尔维亚，斯洛伐克],
      [松树蜜露蜜], [_Pinus spp_.], [#super[c] _Marchalina hellenica_], [希腊，土耳其],
      [云杉蜜露蜜], [_Picea abies_], [#super[b] _Cinara costata_, _C. piceae_, _Physokermes hemicryphus_], [斯洛文尼亚，捷克共和国，意大利],
      [白斑蛾蜡蝉蜜露蜜], [许多野生、观赏和栽培植物], [#super[d] _Melcalfa pruinosa_], [法国，意大利],
      [山毛榉蜜露蜜], [_Nothofagus fusca_], [#super[c] _Ultracoelostoma assimile_, _U. brittini_], [New Zealand],
      [柳树蜜露蜜], [_Salix spp_.], [#super[b] _Tuberolachnus salignus_], [克罗地亚、丹麦、意大利、立陶宛、挪威、西班牙、瑞典],
      table.hline(stroke: 0.7pt + luma(80)),
    )
    block(width: 100%, above: 0.35em, below: 0.2em, {
      set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
      set text(size: 7.9pt, fill: luma(58))
      [注：a 相关产蜜露昆虫：b 蚜虫（蚜总科）；c 蚧虫（蚧总科）；d 蜡蝉（蜡蝉总科）。]
    })
}
#let tbl-13-8() = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.0pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.42em)
  set align(left + horizon)
  table(
      columns: (14fr, 13fr, 19fr, 10fr, 11fr, 15fr, 18fr,),
      align: (left+horizon, left+horizon, left+horizon, left+horizon, left+horizon, left+horizon, left+horizon,),
      inset: (x: 3.5pt, y: 2.6pt),
      stroke: none,
      table.hline(stroke: 0.7pt + luma(80)),
      table.header(repeat: true, [#strong[持久性]], [#strong[部位]], [#strong[复制]], [#strong[潜育期]], [#strong[获取时间]], [#strong[保持时间]], [#strong[保持部位]]),
      table.hline(stroke: 0.5pt + luma(120)),
      [#strong[非持久性]], [非循环性], [—], [No], [分钟], [\<12 h], [口针或前肠],
      [#strong[半持久性]], [非循环性], [—], [No], [几小时至几天], [几小时至几天；蜕皮后失去传染性], [消化道或肠腔],
      [#strong[持久性]], [循环性], [非增殖性（病原体在媒介中不增殖）], [小时], [几小时至几天], [直到昆虫死亡], [唾液腺],
      [#strong[持久性]], [循环性], [增殖性（病原体在媒介中增殖）], [几天至几周], [几小时至几天], [直到昆虫死亡], [唾液腺],
      table.hline(stroke: 0.7pt + luma(80)),
    )
}
#let tbl-14-1() = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.0pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.42em)
  set align(left + horizon)
  table(
      columns: (27fr, 28fr, 45fr,),
      align: (left+horizon, left+horizon, left+horizon,),
      inset: (x: 3.5pt, y: 2.6pt),
      stroke: none,
      table.hline(stroke: 0.7pt + luma(80)),
      table.header(repeat: true, [#strong[物种]], [#strong[客居昆虫]], [#strong[拟寄生物]]),
      table.hline(stroke: 0.5pt + luma(120)),
      table.cell(colspan: 3, fill: table-group)[#strong[膜翅目：瘿蜂科]],
      [_Andricus burgundus_], [_Synophrus politus_], [_Mesopolobus dubius_, _M. xanthocerus_, _M. mediterraneus_, _Ormocerus vernalis_, _Aulogymnus gallaru_, _A. testaceoviridis_, _Aprostocetus sp._ 1, _Tetrastichus sp._ 1, _Torymus auratus_, _Macroneura vesicularis_],
      [_Andricus corruptrix_], [有性世代：_Synergus reinhardii & S. umbraculus_], [有性世代：_Mesopolobus dubius_, _M. fuscipes_, _M. tibialis and M. xanthocerus_],
      [_Andricus grossulariae_], [_Ceroptres cerri_ (_Cynipidae_)], [],
      [_Andricus kollari_], [有性世代：_Synergus reinhardii_, _S. umbraculus_], [有性世代：_Mesopolobus dubius_, _M. fuscipes_, _M. tibialis and M. xanthocerus_],
      [_Andricus lignicola_], [有性世代：_Synergus reinhardii_, _S. umbraculus_], [有性世代：_Mesopolobus dubius_, _M. fuscipes_, _M. tibialis and M. xanthocerus_],
      [_Andricus quercuscalisis_ (匈牙利橡瘿蜂)], [无性瘿：_Synergus gallaepomiformis_, _S. umbraculus_；有性瘿：_Synergus reinhardii_, _S. umbraculus_], [无性瘿：_Sycophila biguttata_, _Mosopolobus amaenus_, _Megastigmus stigmatizana_, _Gelis formicarcius_。有性瘿：_Mesopolobus dubius_, _M. fuscipes_, _M. tibialis and M. xanthocerus_],
      [_Dryocosmus kuriphilus_ (栗山跗线蜂 / 东方栗瘿蜂)], [], [_Torymus sinensis_],
      [_Neuroterus saltatorius_ (跳跃橡瘿蜂)], [], [_Ormyrus distinctus_, _Amphidocius schickae_, _Mesopolobus longicausae_, _Dibrachys cavus_, _Amphidociusn_. sp., _Aprostocetus pattersonae_, _Aprostocetus verrucarii_, _Aprostocetus_ n. sp., _Brasema sp._],
      table.cell(colspan: 3, fill: table-group)[#strong[膜翅目：姬小蜂科]],
      [_Leptocybe invasa_ (蓝桉姬小蜂)], [], [_Selitrichodes neseri_, _Quadrastichus mendeli_, _Selitrichodes kryceri_],
      [_Ophelimus maskelli_ (桉树瘿蜂)], [], [_Closterocerus chamaeleon_],
      [_Quadrastichodella nova_], [], [_Leprosa milga_],
      table.cell(colspan: 3, fill: table-group)[#strong[双翅目：瘿蚊科]],
      [_Obolodiplosis robiniae_], [], [_Platygaster robiniae_],
      [_Thecodiplosis jaonensis_ (松针瘿蚊)], [], [_Inostemma matsutama_, _I. seoulis_],
      table.hline(stroke: 0.7pt + luma(80)),
    )
}
#let tbl-14-2() = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.9pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.42em)
  set align(left + horizon)
  table(
      columns: (21fr, 15fr, 17fr, 28fr, 19fr,),
      align: (left+horizon, left+horizon, left+horizon, left+horizon, left+horizon,),
      inset: (x: 3pt, y: 2.6pt),
      stroke: none,
      table.hline(stroke: 0.7pt + luma(80)),
      table.header(repeat: true, [#strong[物种]], [#strong[已知分布]], [#strong[寄主]], [#strong[虫瘿类型]], [#strong[参考文献]]),
      table.hline(stroke: 0.5pt + luma(120)),
      table.cell(colspan: 5, fill: table-group)[#strong[鞘翅目：天牛科]],
      [_Podapion gallicola_（松瘿象甲）], [北美洲], [松属 (_Pinus_)], [纺锤形茎瘿], [Drooz (1985), and Rose and Lindquist (1999)],
      [_Saperda inornata_ (杨树瘿天牛)], [北美洲], [_Populus spp_.], [小枝和茎上的球形瘿], [Browne (1968), and Ciesla (2011)],
      [_Saperda concolor_], [北美洲], [_Populus spp_.], [球形茎瘿], [],
      [_Saperda pupulnea_ (小杨天牛)], [欧洲 (N)；中国 (N)；北美洲 (I)；加拿大 (I)], [_Populus spp_. 尤见于土耳其的 _P. nigra_ 和 _P. tremula_ 以及 _Salix spp_. (柳属)], [球形茎瘿], [Ciesla (2011)],
      table.cell(colspan: 5, fill: table-group)[#strong[双翅目：潜蝇科]],
      [_Hexomyza_ (=_Melanagromyza_) schineri (杨树枝瘿蝇)], [北半球], [_Populus spp_. 和 _Salix spp_.], [新梢上的球形瘿，随树木生长而继续生长], [Browne (1968), and Ciesla (2011)],
      table.cell(colspan: 5, fill: table-group)[#strong[双翅目：瘿蚊科]],
      [_Contarinia pseudotsugae_ (花旗松针瘿蚊)], [北美洲 (I)；欧洲 (I)], [_Pseudotsuga menziesii_ (花旗松)], [针叶上的淡黄色瘿], [Bulaon (2005)],
      [_Dasineura gleditchiae_ (皂荚瘿蚊)], [北美洲 (I)；欧洲 (I)], [_Gleditsia triacanthos_ (皂荚)], [单个小叶上的豆荚状瘿：每个瘿包含 1–5 只幼虫], [Molnár et al. (2009), and Csóka et al. (2017)],
      [_Dasineura kellneri_], [中欧], [_Larix decidua_], [茎和花芽上的洋蓟状瘿], [Isaev et al. (1988), and Ciesla (2011)],
      [_Dasineura rozhkovi_], [欧洲；亚洲], [_Larix czekanowski_, _L. gmelinii_ & L sibirica], [茎和花芽上的洋蓟状瘿], [Isaev et al. (1988), and Ciesla (2011)],
      [_Dasineura strobilas_], [澳大利亚], [_Leptospermum laevigatum_ (海岸茶树) (桃金娘科)], [茎和花芽上的洋蓟状瘿], [Isaev et al. (1988), and Ciesla (2011)],
      [_Dasineura verae_], [欧洲；亚洲], [_L. gmelinii_ & L sibirica], [茎和花芽上的洋蓟状瘿], [Isaev et al. (1988), and Ciesla (2011)],
      [_Obolodiplosis robiniae_], [欧洲；韩国；日本；俄罗斯], [_Robinia pseudoacacia_ (北美刺槐)], [向下折叠的肿胀部], [Molnár et al. (2009), and Csóka et al. (2017)],
      [_Oligotrophus apicis_], [中美洲], [_Juniperus spp_.], [蓝绿色顶端圆锥形瘿，类似于小花，在枝条上成熟时变成红/褐色], [Ciesla (2011)],
      [_Oligotrophus betheli_ (杜松顶瘿蚊)], [北美洲 (N)；不列颠哥伦比亚 (I)；加拿大 (I)], [_Juniperus spp_. _J. occidentalis_, _J. osteosperma_, _J. scopulorum & J. virginiana_], [蓝绿色顶端圆锥形瘿，类似于小花，在枝条上成熟时变成红/褐色], [Ciesla (2011)],
      [_Oligotrophus gemmarum_], [欧洲], [_Juniperus spp_.], [蓝绿色顶端圆锥形瘿，类似于小花，在枝条上成熟时变成红/褐色], [Ciesla (2011)],
      [_Oligotrophus nezu_], [Japan], [_Juniperus spp_.], [蓝绿色顶端圆锥形瘿，类似于小花，在枝条上成熟时变成红/褐色], [Ciesla (2011)],
      [_Oligotrophus panteli_], [欧洲], [_Juniperus spp_.], [蓝绿色顶端圆锥形瘿，类似于小花，在枝条上成熟时变成红/褐色], [Ciesla (2011)],
      [_Paradiplosis tumiflex_ (香脂冷杉瘿蚊)], [加拿大 (I)；北美洲 (N)], [_Abie balsamea_ (香脂冷杉) 和 _Abies fraseri_ (弗雷泽冷杉)], [针叶上的卵形瘿], [Drooz (1985), and Ciesla (2011)],
      [_Taxodiomyia cupressiananassa_ (柏树枝瘿蚊)], [北美洲；中美洲], [_Taxodium distichum_ (落羽杉)], [小枝末端的卵形瘿，成熟时酷似菠萝；粉红色，后变为绿/白色], [Chen and Applybyby (1984), and Ciesla (2011)],
      [_Thecodiplosis jaonensis_（松针瘿蚊）], [日本 (N)；韩国 (I)；朝鲜 (I)], [_Pinus densiflora & P. thunbergii_], [针叶基部的纺锤形虫瘿], [Ciesla (2011)],
      [瘿蚊）], [], [], [当年生针叶], [],
      [_Rhabdophaga rosaria_], [欧洲], [_Salix spp_. _Salix alba_], [松果状虫瘿], [Kollár (2007), and Ciesla (2011)],
      [_Rhabdophaga strobiloides_（柳松果瘿）], [北美洲 (N)；南美洲 (I)；中美洲 (I)], [_Salix spp_.], [松果状芽瘿（25 毫米）], [Kollár (2007), and Ciesla (2011)],
      table.cell(colspan: 5, fill: table-group)[#strong[半翅目：球蚜科]],
      [_Adelges abietis_（东部云杉球蚜）], [欧洲 (N)；北美洲 (I)], [_Picea spp_.], [新枝基部的球形至小型菠萝/松果状虫瘿（长 10–18 毫米），大小和形状因寄主而异], [Carter (1971), and Ciesla (2011)],
      [_Adelges cooleyi_（库利云杉球蚜）], [北美洲 (N)；欧洲 (I)], [_Picea spp_. _Picea sitchensis_（西加云杉）（诱发虫瘿的主寄主）；_Pseudotsuga species_（_Pseudotsuga menziesii_ - 花旗松）], [嫩枝和针叶上淡绿色至深紫色的微型菠萝状虫瘿], [Havill and Foottit (2007), and Csóka et al. (2017)],
      [_Adelges glandulae_], [中国], [_Picea_（主寄主）& _Abies_（次寄主）], [无伴生针叶的叶片圆锥状虫瘿], [Zhang et al. (1980), and Havill and Foottit (2007)],
      [_Adelges isedakii_], [Japan], [_Picea_（主寄主）& _Larix_（次寄主）], [松果状虫瘿], [Havill and Foottit (2007), and Ciesla (2011)],
      [_Adelges knucheli_], [南亚], [_Picea_（主寄主）& _Larix kaempferi_（次寄主）], [松果状虫瘿], [Ciesla (2011)],
      [_Adelges lapponicus_], [欧洲], [_Picea_（主寄主）& _Larix decidua_（次寄主）], [松果状虫瘿], [Ciesla (2011)],
      [_Adelges lariciatus_], [北美洲东部 (N)；加拿大 (I)], [_Picea_（主寄主）], [芽和球果], [Ciesla (2011)],
      [_Adelges laricis_], [欧洲], [_Picea_（主寄主）& _Larix laricina & L. lyallii_（次寄主）], [嫩枝和针叶的小型菠萝状虫瘿], [Carter (1971)],
      [_Adelges merkeri_], [小亚细亚 (N)；欧洲 (I)], [_Albies_（次寄主）], [松果状虫瘿], [Havill and Foottit (2007), and Csóka et al. (2017)],
      [_Adelges nebrodensis_], [欧洲], [_Picea_（主寄主）& _Abies_（次寄主）], [松果状虫瘿], [Ciesla (2011)],
      [_Adelges nordmanniana_], [北美洲 (N)；欧洲 (I)；澳大利亚 (I)；新西兰 (I)], [_Picea spp_.（主寄主）& _Abies nordmanniana_（次寄主）], [松果状虫瘿], [Ciesla (2011), and Csóka et al. (2017)],
      [_Adelges normannianae_], [North America (N); Europe (I) Japan], [_Picea orientalis_（主寄主）；_Albies_（次寄主）], [主寄主上嫩枝和针叶的松果状虫瘿；次寄主上针叶卷曲增厚（类似于瓶刷）], [Carter (1971)],
      [_Adelges piceae_（冷杉毛球蚜）], [中欧 (I)；北美洲 (I)], [_Abies_（冷杉属）：_A. balsamea_ 和 _A. fraseri_（香脂冷杉和弗雷泽冷杉）], [嫩枝和针叶的肿胀与增厚], [Carter (1971), and Ciesla (2011)],
      [_Adelges prelli_], [北美洲 (N)；欧洲 (I)], [_Picea spp_.（主寄主）& _Pinus_（次寄主）], [松果状虫瘿], [Ciesla (2011), and Csóka et al. (2017)],
      [_Adelges tardoides_], [欧洲], [_Picea_（主寄主）& _Larix_（次寄主）], [松果状虫瘿], [Ciesla (2011)],
      [_Adelges torii_], [Japan], [_Picea_（主寄主）& _Larix_（次寄主）], [松果状虫瘿], [Ciesla (2011)],
      [_Adelges tsugae_（铁杉毛球蚜）], [亚洲和北美洲西部 (N)；北美洲东部 (I)], [_Picea_（原产分布区的主寄主）；_Tsuga_（次寄主）], [嫩枝和针叶的小型菠萝状虫瘿], [Ciesla (2011)],
      [_Adelges viridis_], [欧洲], [_Picea_（主寄主）& _Larix decidua_（次寄主）], [松果状虫瘿], [Ciesla (2011)],
      [_Pineus pinifoliae_（松叶球蚜）], [北美洲 (N)], [_Picea spp_.], [幼枝上松散、顶生且具叶的圆锥状虫瘿], [Drooz (1985)],
      table.cell(colspan: 5, fill: table-group)[#strong[半翅目：蚜科]],
      [_Eriosoma lanigerum_（苹果绵蚜）], [北美洲 (N)；南非 (I)；澳大利亚 (I)], [_Malus pulima_（苹果）& _Pyrus_（梨）], [根部及肿胀扭曲的枝瘿], [Nicholas et al. (2005)],
      [流浪蚜）], [加拿大 (I)；土耳其 (I)], [spp.（千屈菜属）（替代寄主）], [或嫩枝顶端的褐色虫瘿（5–7 厘米）], [],
      [_Pachypsylla celtidisgemma_（芽瘿木虱）], [北美洲], [_Celtis occidentalis_（朴树）], [小型圆形芽瘿], [Riley (1885)],
      [_Pachypsylla venusta_（叶柄瘿木虱）], [北美洲], [_Celtis occidentalis_（朴树）], [木质亚球形叶柄瘿], [Johnson and Lyon (1988)],
      [_Pachypsylla celtidisvesicula_（朴树水泡瘿木虱）], [北美洲], [_Celtis occidentalis_（朴树）], [叶面上的水泡状虫瘿（直径 3–4 毫米，微隆起）], [Johnson and Lyon (1988)],
      [_Pachypsylla celtidismamma_（朴树乳头瘿木虱）], [北美洲], [_Celtis sp._（朴树属），尤其是 _Celtis occidentalis_], [小型圆形黄至黄绿色虫瘿（直径 4 毫米，高 6 毫米）], [Drooz (1985), and Ciesla (2011)],
      [_Pemphigus populivenae_（甜菜根蚜）], [欧洲；北美洲], [_Celtis laevigata_（甜菜）], [细长的根瘿], [Foottit et al. (2010)],
      table.cell(colspan: 5, fill: table-group)[#strong[半翅目：同模木虱科]],
      [_Phytolyma fusca_], [热带非洲], [_Milicia sp._，尤其是 _M. excelsia_], [叶瘿呈球形；茎和嫩枝上的虫瘿呈长圆形], [Wagner et al. (2008), and Ciesla (2011)],
      [_Phytolyma lata_（伊罗科木虱）], [热带非洲], [_Milicia sp._，尤其是 _M. regia_], [枝、芽和叶瘿], [Hollis (1973), and Cobbinah (1986)],
      [_Phytolyma tuberculate_], [热带非洲], [_Milicia sp._，尤其是 _M. excelsia_], [], [Hollis (1973)],
      table.cell(colspan: 5, fill: table-group)[#strong[膜翅目：瘿蜂科]],
      [_Amphibolips californicus_], [北美洲], [_Quercus alba_（白栎）], [苹果状虫瘿], [],
      [瘿蜂）], [美洲 (I)], [_Q. rubra & Q. velutina_], [相当坚固；成熟时变为褐色], [],
      [_Andricus quercuscalifornicus_ (=californicus)（加州瘿蜂）], [北美洲], [_Quercus garryana_], [苹果状虫瘿（无性世代）], [Drooz (1985)],
      [_Andricus corruptrix_], [欧洲东南部 (N)；英国及不列颠群岛 (I)], [_Quercus robur_, _Quercus cerris & Quercus petraea_], [单顶具暗尖的圆锥形虫瘿（有性世代）；具 3–5 裂尖的不规则形光滑虫瘿（无性世代）], [Schönrogge et al. (1996, 2012)],
      [_Andricus lucidus_], [欧洲东南部 (N)；英国及不列颠群岛 (I)], [有性世代：_Quercus cerris_。无性世代：_Q. robur & Q. petreae_], [成簇的鲜黄绿色苹果状虫瘿], [Schönrogge et al. (2012)],
      [_Andricus grossulariae_], [欧洲东南部 (N)；英国及不列颠群岛 (I)], [有性世代：_Quercus cerris_。无性世代：_Q. robur & Q. petreae_], [柔荑花序上的单室深紫色圆形虫瘿（通常成簇）；带刺的绿紫色虫瘿（无性世代）], [Schönrogge et al. (1996, 2012)],
      [_Andricus kollari_], [欧洲东南部 (N)；英国及不列颠群岛 (I)], [_Quercus robur_, _Quercus petraea & Quercus cerris_], [1–8 thin pointed galls per bud and occasionally have tufts of hair on the upper part (bisexual); hard, round and smooth small red-brown globular bumps on the bud (marble gall) (asexual) plunt rounded tip on a bud (bisexual); leathery brown globular bud gall (asexual)], [Schönrogge et al. (1996, 2012)],
      [_Andricus lucidus_（刺猬瘿）], [欧洲东南部 (N)；英国及不列颠群岛 (I)], [_Quercus robur_, _Quercus cerris & Quercus petraea_], [聚集在一起的鲜绿色虫瘿（有性世代）；覆满刺的圆形虫瘿（刺猬瘿）（无性世代）], [Chinery (2011)],
      [_Andricus quercuscalicis_（帽形瘿蜂）], [欧洲东南部 (N)；英国及不列颠群岛 (I)], [_Quercus robur_（英国栎）& _Quercus cerris_（土耳其栎）], [土耳其栎雄花上的细尖单生虫瘿（有性世代）；出现在英国栎坚果周围的不规则虫瘿（帽形瘿）（无性世代）], [Schönrogge et al. (1996, 2012)],
      [_Aphelonyx cerricola_], [欧洲东南部 (N)；英国及不列颠群岛 (I)], [_Quercus cerris_], [大型不规则形虫瘿，初时绿色呈天鹅绒状，后变为褐色木质；相邻的虫瘿常融合在一起], [Crawley (1997), and Schönrogge et al. (2012)],
      [_Biorhiza pallida_], [欧洲], [_Quercus spp_.（栎属）], [海绵状苹果芽虫瘿（两性代）；球形根虫瘿（孤雌代）], [Drooz (1985)],
      [_Callirhytis tumifica_], [北美洲 (N)；欧洲 (I)], [_Quercus rubra_（在其他国家作为人工林树种引种）、_Q. palustris_、_Q. coccinea_、_Q. schumardi_ 等（北美红栎类）], [坚果（孤雌代）；叶片（两性代）], [Csóka et al. (2017)],
      [蜂）], [], [], [具角状突起的虫瘿（孤雌代）和小型水疱状叶虫瘿（两性代）], [],
      [_Callirhytis quercusclaviger_], [], [加拿大；北美洲 _Quercus laurifolia_（月桂栎）], [带有刺的木质茎马铃薯状虫瘿（生刺马铃薯瘿）], [Felt (1917)],
      [_Callirhytis quercuspomiformis_ (=pomiformis)（栎苹果瘿蜂）], [英国；北美洲], [_Quercus agrifolia_（加州栎）], [表面粗糙的大型苹果型虫瘿（孤雌代）；叶虫瘿（两性代）], [],
      [_Cycloneuroterus hisashii_], [Japan], [_Quercus (Cyclobalanopsis) glauca_], [球形芽瘿], [Ide et al. (2012)],
      [_Cycloneuroterus arakashiphagus_], [Japan], [_Quercus (Cyclobalanopsis) sessilifolia_；_Quercus (Cyclobalanopsis) glauca_], [成簇的淡绿色/黄褐色椭圆形芽瘿（孤雌代）；叶虫瘿（两性代）], [Ide et al. (2012)],
      [_Cycloneuroterus akagashiphilus_], [Japan], [_Quercus (Cyclobalanopsis) acuta_], [幼叶边缘/顶端的椭圆形虫瘿], [Ide et al. (2012)],
      [_Cycloneuroterus fortuitusus_], [日本；台湾], [_Quercus (Cyclobalanopsis) sessilifolia_；_Quercus (Cyclobalanopsis) glauca_], [幼芽基部和芽上的椭圆形虫瘿], [Ide et al. (2012)],
      [_Cycloneuroterus wangi_], [中国东南；日本], [_Quercus (Cyclobalanopsis) sessilifolia_], [芽瘿], [Mendel et al. (2004)],
      [_Cynips longiventris_], [欧洲；亚洲], [_Quercus spp_.], [具红褐色斑纹的黄色虫瘿（孤雌代）；鲜黄棕色光滑虫瘿（红疣瘿）（两性代）], [],
      [_Cynips insana_], [], [_Quercus infectoria_], [], [Fagan (1918) 和 Felt (1940)],
      [_Cynips quercusfolii_（栎芽瘿蜂）], [亚洲], [栎属，最常见于 _Q. petraea_ 和 _Q. robur_], [小型卵形虫瘿，初发时呈深红/紫色，随着虫瘿成熟变为黑色（紫蛋瘿）（两性代）；球形黄/黄绿色坚硬且易碎的叶虫瘿（孤雌代）], [Ciesla (2011)],
      [_Disholcaspis cinerosa_], [北美洲], [_Quercus fusiforme & Q. virginiana_], [性世代：芽上不显眼的虫瘿；孤雌代：茎上大小从 3 到 25 mm 不等的大型虫瘿], [Ciesla (2011)],
      [_Disholcaspis quercusmamma_（粗栎子弹瘿蜂）], [中美洲], [_Quercus bicolor_（沼泽白栎）和 _Q. macrocarpa_（大果栎）], [圆形木质虫瘿，顶端有一尖头，随着成熟虫瘿变为红/褐色；昆虫离开后虫瘿在枝条上保留数年], [Ciesla (2011)],
      [瘿蜂）], [北美洲 (I)；欧洲 (I)], [韩国与日本：_C. crenata_ 和 _C. crenata_ x _C. mollissim_。美国：_C. mollissima_。意大利：_C. denata_（意大利本土种）], [], [以及 Csóka et al. (2017)],
      [_Neuroterus saliens_], [英国与不列颠群岛], [有性世代：_Quercus cerris_。无性世代：_Q. robur & Q. petreae_], [单室绿棕色丘疹状叶虫瘿（孤雌代）；具盘状突起的红色多室坚果虫瘿（两性代）], [Schönrogge et al. (2012) 和 Csóka et al. (2017)],
      [_Neuroterus saltatorius_ (跳跃橡瘿蜂)], [北美洲], [白栎类：_Quercus lobata_（山谷栎）、_Quercus douglasii_（蓝栎）、_Quercus garryana_（俄勒冈栎或加里栎）、_Quercus dumosa_（加州灌木栎）、_Quercus arizonica_（亚利桑那白栎）、_Quercus virginiana_（活栎）], [两性代：不可脱落的簇生虫瘿，虫瘿最初为绿色，成熟时变为褐色；孤雌代：芥末色的小型近球形虫瘿，单室且可从叶片上脱落], [Csóka et al. (2017)],
      [_Plagiotrochus coriaceus_/_Andricus pseudococcus_], [英国与不列颠群岛], [_Quercus ilex_], [单室椭圆形叶瘿], [Schönrogge et al. (2012)],
      [_Plagiotrochus quercuscalis_], [Britain & British Isles and northwest Africa (N); Europe (I); North America (I); South America (I)], [_Quercus ilex_], [Bud gall shoots. Asexual generation: underneath the bark of 2–3 year old twigs], [Hancey and Hancey (2004) 以及 Schönrogge et al. (2012)],
      [_Plagiotrochus australis_], [英国], [_Quercus ilex_], [两性代：叶片中的虫瘿。孤雌代：小枝树皮下的虫瘿], [Schönrogge et al. (2012)],
      [_Plagiotrochus masudai_], [台湾], [_Quercus glauca_], [芽瘿], [],
      [_Trichoteras vaccinifoliae_], [北美洲], [_Quercus chrysolepis_（峡谷活栎）], [带有小红点的栎苹果瘿（30 mm）], [],
      table.cell(colspan: 5, fill: table-group)[#strong[膜翅目：姬小蜂科]],
      [_Epichrysocharis burwelli_], [亚洲；北美洲；南美洲], [桉树属 (_Eucalyptus_)], [叶片上的众多水疱状虫瘿], [Schauff and Garrison (2000)],
      [_Leptocybe invasa_（蓝桉姬小蜂）- 单倍群 1 / 谱系 A], [澳大利亚 (N)；地中海 (I)；东南部欧洲 (I)；亚洲 (I)；南亚 (I)；南美洲 (I)], [桉树属 (_Eucalyptus_)], [叶中脉、叶柄、茎和幼嫩枝条上的圆形粉红色至红色突起], [Csóka et al. (2017), Nugnes et al. 2015, and Dittrich-Schröder et al. 2018, 2020)],
      [_Leptocybe invasa_（蓝桉姬小蜂）- 单倍群 2 / 谱系 B], [澳大利亚 (N)；亚洲 (I)；非洲 (I)；东南亚 (I)], [桉树属 (_Eucalyptus_)], [叶中脉、叶柄、茎和幼嫩枝条上的圆形粉红色至红色突起], [Nugnes et al. (2015) 以及 Dittrich-Schröder et al. (2018, 2020)],
      [_Moona spermophaga_], [澳大利亚 (N)；非洲 (I)；南美洲 (I)], [_Corymbia maculata_（斑桉）], [种子虫瘿], [Kim et al. (2005)],
      [_Ophelimus eucalyptii_（桉树瘿蜂）], [Australia (N); New Zealand (I); Mediterranean (I): Europe (I); Middle East (I) and Africa (I) (I), Asia (I), Europe (I), North America (I)], [桉属。在新西兰：_E. botryoides_、_E. deanei_、_E. grandis_、_E. saligna_、_E. camuldulensis_ 和 _E. globulus_], [Female larvae produce a circular protruding galls on the leaves; male larvae produce a pit gall midrib and young shoots], [Withers et al. (2000) 以及 Raman and Withers (2003)],
      [_Ophelimus migdanorum_], [中国；南美洲 (I)], [桉树属 (_Eucalyptus_)], [叶表面和茎上的水疱状虫瘿], [Molina-Mercader et al. (2019)],
      [_Ophelimus mediterraneus_], [澳大利亚 (N)；欧洲 (I)；地中海 (I)], [桉树属 (_Eucalyptus_)], [叶片表面呈棕色的椭圆形虫瘿], [Borowlec et al. (2018)],
      [_Quadrastichus erythrinae_（刺桐姬小蜂）], [非洲（N：存在一定不确定性）；中国 (I)；北美洲 (I)；南亚 (I)；东南亚 (I)；台湾 (I)], [刺桐属（虎爪树和印度珊瑚树）], [小叶和叶柄上大量微小的绿色球形虫瘿], [Csóka et al. (2017)],
      [_Quadrastichodella nova_], [非洲；欧洲；南美洲；北美洲], [桉树属 (_Eucalyptus_)], [完全发育的花朵和花芽], [Klein et al. (2015)],
      [_Selitrichodes globulus_（蓝桉球瘿蜂）], [澳大利亚 (N)；北美洲 (I)], [_Eucalyptus globulus_（蓝桉）], [枝条上以及有时叶片上的多个小型棕色虫瘿], [La Salle et al. (2009)],
      table.cell(colspan: 5, fill: table-group)[#strong[膜翅目：广肩小蜂科]],
      [_Eurytoma tumoris_], [北美洲], [苏格兰松圣诞树], [顶枝和侧枝], [Smith (1968) 以及 Ciesla (2011)],
      [_Nambouria xanthops_], [New Zealand], [桉树属 (_Eucalyptus_)], [叶片上形状不规则、酷似梳子的虫瘿], [Berry and Withers (2002)],
      table.cell(colspan: 5, fill: table-group)[#strong[膜翅目：叶蜂科]],
      [_Euura shibayanagii_], [Japan], [_Salix japonica_（专性寄生于该种）], [芽瘿呈肿胀外观；茎瘿往往狭窄呈球茎状；颜色从白色、深绿色、红色到红褐色不等], [Ciesla (2011)],
      [_Euura mucronata_], [北非；北美洲；东南亚], [柳属（至少 30 种）], [芽瘿呈肿胀外观；茎瘿往往狭窄呈球茎状；颜色从白色、深绿色、红色到红褐色不等], [Nyman (2002)],
      [_Euura exigue_], [北美洲], [_Salix spp_.（柳属）], [细长的茎瘿], [Bugbee (1970)],
      [_Pontania proxima_（柳红瘿叶蜂）], [澳大利亚；欧洲；印度和北美洲], [_Salix spp_.（柳属）], [显眼、红色、圆形，通常成簇生长在叶片上], [Smith (1968) 以及 Ciesla (2011)],
      table.cell(colspan: 5, fill: table-group)[#strong[鳞翅目：卷蛾科]],
      [箱皮槭小卷蛾（_Proteotera willingana_）], [北美洲], [枫树], [休眠叶芽上的纺锤形虫瘿], [Kearfott (1904)],
      table.hline(stroke: 0.7pt + luma(80)),
    )
}
#let tbl-16-1() = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.7pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.42em)
  set align(left + horizon)
  table(
      columns: (36fr, 12.8fr, 12.8fr, 12.8fr, 12.8fr, 12.8fr,),
      align: (left+horizon, center+horizon, center+horizon, center+horizon, center+horizon, center+horizon,),
      inset: (x: 4pt, y: 2.6pt),
      stroke: none,
      table.hline(stroke: 0.7pt + luma(80)),
      table.header(repeat: true, [#strong[物种]], [#strong[1 年]], [#strong[2 年]], [#strong[3 年]], [#strong[4 年]], [#strong[5 年]]),
      table.hline(stroke: 0.5pt + luma(120)),
      [_Argyresthia conjugella_ _Zeller_], [4873], [135], [20], [], [],
      [_Microgaster politus_ _Marsh_], [891], [155], [1], [42], [],
      [_Megastigmus brevicaudis_ _Ratzeburg_], [1986], [1809], [442], [106], [4],
      [_Torymus aucuparia_ (_Rodzinako_)], [101], [196], [222], [57], [2],
      table.hline(stroke: 0.7pt + luma(80)),
    )
}
#let tbl-17-1() = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.9pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.42em)
  set align(left + horizon)
  table(
      columns: (38fr, 62fr,),
      align: (left+horizon, left+horizon,),
      inset: (x: 4pt, y: 2.6pt),
      stroke: none,
      table.hline(stroke: 0.7pt + luma(80)),
      table.header(repeat: true, [#strong[参数]], [#strong[数值]]),
      table.hline(stroke: 0.5pt + luma(120)),
      [#strong[林分组成]], [>80% Pinus contorta（扭叶松）],
      [#strong[林分年龄]], [60–110 年],
      [#strong[断面积]], [>29.8 m2/ha],
      [#strong[林分密度]], [750–1500 株/公顷 (>7.5 厘米 胸径1)],
      [#strong[平均直径]], [>20 cm dbh],
      [#strong[海拔]], [\<1800 m],
      [#strong[当前受害树木百分比]], [\<10%],
      table.hline(stroke: 0.7pt + luma(80)),
    )
}
#let tbl-20-1() = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.9pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.42em)
  set align(left + horizon)
  table(
      columns: (11fr, 15fr, 17fr, 13fr, 22fr, 22fr,),
      align: (left+horizon, left+horizon, left+horizon, left+horizon, left+horizon, left+horizon,),
      inset: (x: 3pt, y: 2.6pt),
      stroke: none,
      table.hline(stroke: 0.7pt + luma(80)),
      table.header(repeat: true, [#strong[总体途径]], [#strong[育林策略]], [#strong[保留木垂直结构]], [#strong[保留木水平结构]], [#strong[对小蠹虫危害的影响]], [#strong[对食叶害虫危害的影响]]),
      table.hline(stroke: 0.5pt + luma(120)),
      table.cell(colspan: 6, fill: table-group)[#strong[中间抚育作业]],
      [#strong[抵抗力]], [下层疏伐/几何疏伐/低强度计划烧除], [简单：单层郁闭层], [规则], [增加树木大小、活力和韧皮部厚度/若处理前树木活力较低，可能会增加易感性], [降低垂直结构的复杂性，减少通过树冠的扩散；在较低林分密度下树木恢复更快],
      [#strong[抵抗力]], [上层疏伐/冠层疏伐], [简单：单层郁闭层], [规则，假设下层林冠级在林分中均匀分布], [减小树木大小；树木活力和韧皮部厚度减少或保持不变], [可能使小型受压抑树木易受来自保留上层木（如果存在）扩散的影响；在较低林分密度下树木恢复更快],
      [#strong[抵抗力或弹性]], [可变密度疏伐/自由疏伐], [取决于处理前的结构；通常不会改变垂直结构], [斑块状，整个林分中包含空隙和密集区域], [在斑块中增加树木大小、活力和韧皮部厚度；密集区域的易感性没有变化], [由于垂直林冠结构保持不变而无变化；斑块不够大，无法阻止扩散到更新层；在较低林分密度下树木恢复更快],
      table.cell(colspan: 6, fill: table-group)[#strong[更新方法]],
      [#strong[抵抗力]], [皆伐/传统母树作业/种树], [简单：单层郁闭层], [取决于更新方法和格局], [立即减少；随着处理后时间的推移、树木老化和长得更大而增加], [如果母树或保留木在 10 年内被移除，则立即减少；小型皆伐迹地将易受来自相邻林分的再次侵染],
      [#strong[弹性]], [群团母树作业或带保留木的母树作业a], [2个林冠层（带保留木的母树作业）], [斑块状], [如果上层木成簇（活力较低）且留在林分中，则它们仍然易受侵害], [增加新一代林木对来自上层木扩散的易感性],
      [#strong[弹性]], [单株择伐和群团择伐], [多个林冠层], [斑块状，但如果是群团择伐，在群团内可以是规则的], [随林冠层、树木大小以及树木活力增加是否大于具有厚韧皮部的大树上的昆虫压力而变化], [对所有林冠层的扩散具有高度易感性，在低保留密度下可能会减轻；群团不够大，无法阻止扩散到更新层；在较低林分密度下树木恢复更快],
      [#strong[]], [a 也适用于带保留木的皆伐或母树作业], [], [], [], [],
      table.hline(stroke: 0.7pt + luma(80)),
    )
    block(width: 100%, above: 0.35em, below: 0.2em, {
      set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
      set text(size: 7.9pt, fill: luma(58))
      [注：a 也适用于带保留木的皆伐或留种树作业。]
    })
}
#let tbl-23-1() = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.9pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.42em)
  set align(left + horizon)
  table(
      columns: (22fr, 17fr, 14fr, 13fr, 18fr, 16fr,),
      align: (left+horizon, left+horizon, left+horizon, left+horizon, left+horizon, left+horizon,),
      inset: (x: 3pt, y: 2.6pt),
      stroke: none,
      table.hline(stroke: 0.7pt + luma(80)),
      table.header(repeat: true, [#strong[物种]], [#strong[科]], [#strong[入侵地区]], [#strong[原产地]], [#strong[危害类型]], [#strong[参考文献]]),
      table.hline(stroke: 0.5pt + luma(120)),
      [白蜡窄吉丁（_Agrilus planipennis_）], [鞘翅目：吉丁虫科], [北美洲、欧洲俄罗斯], [东亚], [韧皮部取食者，导致树木死亡], [Herms and McCullough 2014],
      [桃红颈天牛（_Aromia bungii_）], [鞘翅目：天牛科], [Japan], [中国], [韧皮部取食者，导致树木死亡], [Xu et al. 2017],
      [云杉树蜂（_Sirex noctilio_）], [膜翅目：树蜂科], [新西兰、澳大利亚、非洲、南美洲、北美洲], [欧洲], [木质部取食者，导致树木死亡], [Slippers et al. 2015],
      [山毛榉绵蚧（_Cryptococcus fagisuga_）], [半翅目：链蚧科], [西欧、北美洲], [高加索山脉地区], [汁液取食（韧皮部），促进病原真菌感染], [Houston 1994],
      [桉树叶象（_Gonipterus scutellatus_）], [鞘翅目：象甲科], [新西兰、欧洲、北美洲、南美洲], [澳大利亚], [叶部取食者，引起落叶], [Paine et al. 2011],
      [七叶树潜叶蛾（_Cameraria ohridella_）], [鳞翅目：细蛾科], [中欧和北欧], [南欧], [潜叶者，落叶], [Straw and Bellett-Travers 2004],
      table.hline(stroke: 0.7pt + luma(80)),
    )
}
#let tbl-23-2() = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.42em)
  set align(left + horizon)
  table(
      columns: (33fr, 34fr, 33fr,),
      align: (left+horizon, left+horizon, left+horizon,),
      inset: (x: 4pt, y: 2.6pt),
      stroke: none,
      table.hline(stroke: 0.7pt + luma(80)),
      table.header(repeat: true, [#strong[途径]], [#strong[昆虫类群]], [#strong[防控方法]]),
      table.hline(stroke: 0.5pt + luma(120)),
      [#strong[木材包括圆木、木质包装材料]], [树皮和穿孔昆虫], [检疫禁令、熏蒸、热处理],
      [#strong[植物包括插条、裸根植物、切花、种子]], [汁液取食昆虫、叶部取食者、汁液取食昆虫、种子和球果昆虫], [检疫禁令、熏蒸],
      [#strong[搭便车——即在非寄主材料（如海运集装箱、机械、汽车）上运输]], [叶部取食昆虫、蚂蚁、黄蜂], [货物蒸汽清洗],
      [#strong[有意引入]], [捕食性和寄生性昆虫、杂草生物防治剂], [生物防治法规、风险分析],
      table.hline(stroke: 0.7pt + luma(80)),
    )
}
#let tbl(id) = {
  let f = (
    "1.1": tbl-1-1,
    "1.2": tbl-1-2,
    "3.1": tbl-3-1,
    "3.2": tbl-3-2,
    "4.1": tbl-4-1,
    "4.2": tbl-4-2,
    "8.1": tbl-8-1,
    "9.1": tbl-9-1,
    "12.1": tbl-12-1,
    "13.1": tbl-13-1,
    "13.2": tbl-13-2,
    "13.3": tbl-13-3,
    "13.4": tbl-13-4,
    "13.5": tbl-13-5,
    "13.6": tbl-13-6,
    "13.7": tbl-13-7,
    "13.8": tbl-13-8,
    "14.1": tbl-14-1,
    "14.2": tbl-14-2,
    "16.1": tbl-16-1,
    "17.1": tbl-17-1,
    "20.1": tbl-20-1,
    "23.1": tbl-23-1,
    "23.2": tbl-23-2,
  )
  if id in f { f.at(id)() } else { [#id] }
}
