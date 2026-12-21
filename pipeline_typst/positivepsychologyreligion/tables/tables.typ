// ============================================================
// 《积极心理学、宗教与灵性手册》表格（依据原书表 1.1、1.2、8.1、10.1、10.2 重建）
// ============================================================
#import "../template.typ": *

#let tbl(hdrs, rows, widths: auto, size: 7.3pt, alignments: left, header-rows: 1) = {
  set text(size: size)
  set par(first-line-indent: 0pt, justify: false, leading: 0.52em, spacing: 0.28em)
  table(
    columns: widths,
    align: alignments,
    inset: (x: 2.8pt, y: 2.6pt),
    stroke: (x: none, y: 0.42pt + luma(185)),
    table.hline(stroke: 0.85pt + c-main-d),
    ..hdrs,
    table.hline(stroke: 0.5pt + c-main),
    ..rows,
    table.hline(stroke: 0.85pt + c-main-d),
  )
}

#let note11() = [#emph[注：]; R/S = 宗教/灵性。条目检索自 PsycINFO，使用的检索词为：aDE “Positive Psychology,” bDE “Virtue,” cDE “Happiness,” dDE “Well-Being,” eDE “Religion,” fDE “Spirituality,” gDE “Faith.” 所有检索仅使用“排除学位论文”（excludes dissertations）这一限定条件，并将来源类型限定为“学术期刊”（academic journals）或“书籍”（books）；\# 截至2020年12月31日]
#let note12() = [#emph[注：]; IF = 影响因子，源自 #emph[2019 Journal Citation Reports];（Clarivate Analytics, 2020）]
#let note81() = [#emph[注：]; 检索结果基于2021年1月4日开展的一系列 PsycINFO 检索，限定条件为：出版年份“2000—2020”、出版类型“同行评审期刊”（Peer Reviewed Journal）、研究方法“实证研究”（Empirical Study）以及“同行评审”（Peer Reviewed）。PP 检索使用检索词 “DE (Positive Psychology) OR (Virtue) OR (Happiness) OR (Well Being)”，PoRS 检索使用检索词 “DE (Religion) OR (Spirituality) OR (Faith)”。对于每一项方法学特征，研究数量均依据 PsycINFO 数据库对研究方法的分类来确定；因此，所标注的每个百分比均应视为近似值]


#let tab11() = {
  set text(size: 6.9pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.48em, spacing: 0.2em)
  table(
    columns: (1.25cm, 1.3cm, 1.25cm, 1.5cm, 1.7cm, 1.35cm, 1.45cm, 1.55cm, 1.35cm, 1.75cm),
    align: center + horizon,
    inset: (x: 2pt, y: 2.05pt),
    stroke: (x: none, y: 0.3pt + luma(190)),
    table.hline(stroke: 0.8pt + c-main-d),
    table.header(
      th(rowspan: 2)[年份], th(colspan: 4)[积极心理学（#emph[n]; = 48,623）], th(colspan: 3)[宗教/灵性心理学（#emph[n]; = 26,192）], th(rowspan: 2)[总计], th(rowspan: 2)[两者兼有（%）],
      th[积极心理学], th[美德], th[幸福], th[幸福感], th[宗教], th[灵性], th[信仰], th[], th[],
    ),
    table.hline(stroke: 0.45pt + c-main),
  th[1998], td[0], td[2], td[64], td[399], td[180], td[176], td[11], td[792], td[10 (1.3)],
  th[1999], td[0], td[4], td[137], td[831], td[346], td[380], td[26], td[1,616], td[27 (1.7)],
  th[2000], td[10], td[10], td[259], td[1,413], td[572], td[664], td[46], td[2,756], td[56 (2.0)],
  th[2001], td[29], td[14], td[379], td[2,038], td[823], td[968], td[63], td[3,979], td[79 (2.0)],
  th[2002], td[101], td[24], td[523], td[2,893], td[1,141], td[1,339], td[93], td[5,529], td[134 (2.4)],
  th[2003], td[183], td[36], td[668], td[3,780], td[1,551], td[1,777], td[125], td[7,318], td[178 (2.4)],
  th[2004], td[341], td[42], td[821], td[4,780], td[2,010], td[2,277], td[175], td[9,436], td[226 (2.4)],
  th[2005], td[413], td[58], td[1,018], td[5,817], td[2,584], td[2,927], td[225], td[11,734], td[281 (2.4)],
  th[2006], td[534], td[66], td[1,241], td[7,235], td[3,379], td[3,728], td[293], td[14,783], td[359 (2.4)],
  th[2007], td[675], td[91], td[1,527], td[8,685], td[4,140], td[4,510], td[369], td[17,953], td[439 (2.4)],
  th[2008], td[835], td[114], td[1,856], td[10,268], td[4,889], td[5,280], td[432], td[21,214], td[518 (2.4)],
  th[2009], td[1,066], td[136], td[2,215], td[11,908], td[5,710], td[6,074], td[501], td[24,692], td[609 (2.5)],
  th[2010], td[1,271], td[198], td[2,600], td[13,707], td[6,493], td[6,822], td[586], td[28,337], td[689 (2.4)],
  th[2011], td[1,539], td[274], td[3,031], td[15,668], td[7,328], td[7,668], td[729], td[32,321], td[815 (2.5)],
  th[2012], td[1,787], td[385], td[3,458], td[17,876], td[8,238], td[8,641], td[935], td[36,760], td[945 (2.6)],
  th[2013], td[2,167], td[529], td[4,071], td[20,681], td[9,165], td[9,617], td[1,139], td[42,018], td[1,066 (2.5)],
  th[2014], td[2,601], td[700], td[4,623], td[23,494], td[10,200], td[10,529], td[1,352], td[47,359], td[1,205 (2.5)],
  th[2015], td[2,956], td[877], td[5,121], td[26,236], td[11,069], td[11,347], td[1,597], td[52,367], td[1,325 (2.5)],
  th[2016], td[3,318], td[952], td[5,637], td[29,148], td[11,783], td[12,053], td[1,687], td[57,133], td[1,403 (2.5)],
  th[2017], td[3,634], td[1,050], td[6,048], td[31,921], td[12,510], td[12,786], td[1,734], td[61,702], td[1,529 (2.5)],
  th[2018], td[3,963], td[1,160], td[6,461], td[34,658], td[13,232], td[13,469], td[1,816], td[66,190], td[1,630 (2.5)],
  th[2019], td[4,197], td[1,247], td[6,929], td[37,474], td[13,789], td[14,115], td[1,910], td[70,542], td[1,722 (2.4)],
  th[2020\#], td[4,297], td[1,295], td[7,144], td[39,157], td[14,111], td[14,477], td[1,962], td[73,032], td[1,783 (2.4)],
    table.hline(stroke: 0.8pt + c-main-d),
  )
}


#let tab12() = {
  set text(size: 6.95pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.45em, spacing: 0.16em)
  table(
    columns: (5.45cm, 1.35cm, 1.55cm, 2.25cm, 2.25cm, 2.55cm),
    align: (left + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
    inset: (x: 2.1pt, y: 1.75pt),
    stroke: (x: none, y: 0.28pt + luma(192)),
    table.hline(stroke: 0.8pt + c-main-d),
    table.header(
      th[期刊], th[2年影响因子], th[论文总数], th[PP 论文], th[PoRS 论文], th[PP + PoRS 论文],
    ),
    table.hline(stroke: 0.45pt + c-main),
  th[Psychological Bulletin], td[20.838], td[1,122], td[38 (3.4)], td[5 (0.4)], td[0 (0.0)],
  th[Annual Review of Psychology], td[18.111], td[573], td[15 (2.6)], td[8 (1.4)], td[2 (0.3)],
  th[Personality and Social Psychology Review], td[12.321], td[453], td[19 (4.2)], td[9 (2.0)], td[2 (0.4)],
  th[Clinical Psychology Review], td[10.255], td[1,480], td[26 (1.8)], td[4 (0.3)], td[0 (0.0)],
  th[Perspectives on Psychological Science], td[8.275], td[1,008], td[46 (4.6)], td[6 (0.6)], td[0 (0.0)],
  th[American Psychologist], td[6.536], td[4,094], td[141 (3.4)], td[30 (0.7)], td[1 (0.0)],
  th[Journal of Personality and Social Psychology], td[6.315], td[3,423], td[218 (6.4)], td[37 (1.1)], td[2 (0.1)],
  th[Journal of Applied Psychology], td[5.818], td[2,471], td[80 (3.2)], td[0 (0.0)], td[0 (0.0)],
  th[Psychological Science], td[5.367], td[4,153], td[151 (3.6)], td[20 (0.5)], td[0 (0.0)],
  th[Current Directions in Psychological Science], td[5.110], td[1,548], td[46 (3.0)], td[9 (0.6)], td[1 (0.1)],
  th[Child Development], td[4.891], td[3,290], td[66 (2.0)], td[14 (0.4)], td[0 (0.0)],
  th[Journal of Consulting and Clinical Psychology], td[4.632], td[2,481], td[28 (1.1)], td[8 (0.3)], td[1 (0.0)],
  th[Journal of Counseling Psychology], td[3.697], td[1,290], td[80 (6.2)], td[17 (1.3)], td[4 (0.3)],
  th[Journal of Personality], td[3.667], td[1,311], td[95 (7.2)], td[25 (1.9)], td[2 (0.2)],
  th[Journal of Clinical Child and Adolescent Psychology], td[3.656], td[1,693], td[9 (0.5)], td[0 (0.0)], td[0 (0.0)],
  th[Journal of Experimental Psychology: General], td[3.169], td[1,718], td[38 (2.2)], td[8 (0.5)], td[0 (0.0)],
  th[Health Psychology], td[3.052], td[2,502], td[80 (3.2)], td[16 (0.6)], td[2 (0.1)],
  th[Personality and Social Psychology Bulletin], td[2.961], td[2,898], td[158 (5.5)], td[28 (1.0)], td[3 (0.1)],
  th[PLoS ONE], td[2.740], td[13,035], td[292 (2.2)], td[40 (0.3)], td[5 (0.0)],
  th[Attachment & Human Development], td[2.656], td[741], td[12 (1.6)], td[3 (0.4)], td[0 (0.0)],
  th[Psychological Trauma], td[2.595], td[1,233], td[31 (2.5)], td[25 (2.0)], td[2 (0.2)],
  th[Counseling Psychologist], td[2.263], td[1,078], td[52 (4.8)], td[19 (1.8)], td[2 (0.2)],
  th[Journal of Clinical Psychology], td[2.138], td[2,805], td[59 (2.1)], td[56 (2.0)], td[2 (0.1)],
  th[#strong[Total (% of total)]], td[#strong[]], td[#strong[56,400]], td[#strong[1,780 (3.2)]], td[#strong[387 (0.7)]], td[#strong[31 (0.1)]],
  th[Journal of Positive Psychology (2006–2020)], td[3.819], td[889], td[–], td[35 (3.9)], td[35 (3.9)],
  th[Psychology of Religion and Spirituality (2009–2020)], td[2.367], td[522], td[69 (13.2)], td[–], td[69 (13.2)],

    table.hline(stroke: 0.8pt + c-main-d),
  )
}


#let tab81() = {
  set text(size: 7.1pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.5em, spacing: 0.22em)
  table(
    columns: (3.05cm, 1.72cm, 1.35cm, 1.55cm, 1.35cm, 1.6cm, 1.35cm, 1.55cm, 1.35cm),
    align: (left + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
    inset: (x: 2.4pt, y: 2.3pt),
    stroke: (x: none, y: 0.34pt + luma(190)),
    table.hline(stroke: 0.8pt + c-main-d),
    table.header(
      th(rowspan: 2)[方法学特征], th(colspan: 2)[实证论文总数（#emph[N]; = 1,664,896）], th(colspan: 2)[PP 论文（#emph[N]; = 28,915）], th(colspan: 2)[PoRS 论文（#emph[N]; = 10,555）], th(colspan: 2)[PP 与 PoRS 论文（#emph[N]; = 986）],
      th[n], th[%], th[n], th[%], th[n], th[%], th[n], th[%],
    ),
    table.hline(stroke: 0.45pt + c-main),
  th[定量研究], td[1,381,133], td[83.0], td[24,422], td[84.5], td[7,494], td[71.0], td[826], td[83.8],
  th[定性研究], td[184,222], td[11.1], td[3,747], td[13.0], td[2,963], td[28.1], td[139], td[14.1],
  th[混合方法研究], td[43,371], td[2.6], td[1,005], td[3.5], td[513], td[4.9], td[36], td[3.7],
  th[纵向设计], td[141,469], td[8.5], td[3,205], td[11.1], td[711], td[6.7], td[68], td[6.9],
  th[横断面设计], td[1,523,427], td[91.5], td[25,710], td[88.9], td[9,844], td[93.3], td[918], td[93.1],
  th[实验研究], td[97,599], td[5.9], td[1,182], td[4.1], td[231], td[2.2], td[24], td[2.4],
  th[实地研究], td[18,164], td[1.1], td[263], td[0.9], td[164], td[1.6], td[4], td[0.4],

    table.hline(stroke: 0.8pt + c-main-d),
  )
}


#let tab101() = {
  set par(first-line-indent: 0pt, justify: true, leading: 0.64em, spacing: 0.34em)
  table(
    columns: (3.25cm, 13.4cm),
    align: (left + top, left + top),
    inset: (x: 5pt, y: 6pt),
    stroke: (x: none, y: 0.38pt + luma(185)),
    table.hline(stroke: 0.8pt + c-main-d),
  th[积极心理学与基督教#emph[能够];合作的理由], td[#block(above: 0em, below: 0.36em)[1. 积极心理学与基督教都关注帮助人们寻找目标、过上富有意义的生活。] #block(above: 0em, below: 0.36em)[2. 积极心理学与基督教在主题内容上存在重叠（例如美德发展、对全人类的怜悯）。] #block(above: 0em, below: 0.36em)[3. 积极心理学与基督教都认同，人应当如何度过最美好的人生存在理想范本，其中许多理想包含善待他人的重要成分（例如怜悯、爱、宽恕）。]],
  th[积极心理学与基督教#emph[应当];合作的理由], td[#block(above: 0em, below: 0.36em)[1. 将积极心理学的研究与实践同基督徒生活相联系，可能使积极心理学获得更广泛的受众。如果一些基督徒觉得自己的世界观未得到认可，他们可能会对积极心理学干预持怀疑态度。] #block(above: 0em, below: 0.36em)[2. 一种缺乏价值取向的积极心理学可能不足以激励人们追求幸福感、健康与美德。如果积极心理学领域对基督教传统、价值观和教义更加开放，可能会有更多人愿意投入积极心理学。] #block(above: 0em, below: 0.36em)[3. 积极心理学可以借助基督教传统构建理论模型，用以解释人们为何会参与积极心理学的研究与实践，从而从基督教中获益。] #block(above: 0em, below: 0.36em)[4. 积极心理学与基督教之间的合作关系，可帮助世界上约1/3的人口获得切实可行的策略，以追求既符合其世界观、又关照其特定宗教信仰的美德发展。]],

    table.hline(stroke: 0.8pt + c-main-d),
  )
}


#let tab102() = {
  set par(first-line-indent: 0pt, justify: true, leading: 0.66em, spacing: 0.34em)
  table(
    columns: (2.65cm, 6.95cm, 6.85cm),
    align: (left + top, left + top, left + top),
    inset: (x: 5pt, y: 6pt),
    stroke: (x: none, y: 0.38pt + luma(185)),
    table.hline(stroke: 0.8pt + c-main-d),
    table.header(
      th[], th[积极心理学], th[基督教],
    ),
    table.hline(stroke: 0.48pt + c-main),
    th(rowspan: 3)[幸福感与健康], td[同时强调享乐幸福感与实现幸福感], td[重视实现幸福感，认为它源自与上帝的牢固关系],
    td[实现幸福感通过美德的培养与追求而获得；美德通常被作为个体层面的特质加以探讨], td[美德在与上帝的关系中同时发展；上帝被视为美德发展的催化剂],
    td[追求幸福感与健康的动机，建立在这样一种观念之上：人最好能够蓬勃发展，而不仅仅是生存（Keyes & Haidt, 2003）], td[追求幸福感与健康的动机，建立在追求灵性发展与基督徒生活理想之上],
    table.hline(stroke: 0.36pt + luma(190)),
    th(rowspan: 2)[美德], td[美德清单源自宗教传统与古代哲学（Peterson & Seligman, 2004）], td[美德由上帝规定（例如圣灵的果子；信、望、爱三大神学美德；Beck & Haugen, 2013），作为应当追求的价值],
    td[美德被视为（大体上）彼此无关的品格特质，它们可能共同促进积极结果，也可能并非如此], td[美德被视为相互关联的构念，具有广泛的应用与意义（例如，爱包含利他、怜悯、宽恕等其他美德）],
    table.hline(stroke: 0.8pt + c-main-d),
  )
}
