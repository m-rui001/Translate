#import "../template.typ": *



#set page(flipped: true, margin: (inside: 1.6cm, outside: 1.4cm, top: 1.7cm, bottom: 1.5cm))

#chapter-title[附录 B　土壤网络与资源]

#author-line[Yvonne Shih]

#tbl("tB1", "表B1 土壤监测与长期试验网络", block(width: 100%)[
#table(
  columns: (1.15fr, 0.5fr, 1.05fr, 0.8fr, 1.55fr, 1.85fr, 0.6fr, 1.35fr),
  stroke: (x: 0.45pt + luma(120), y: 0.45pt + luma(120)),
  inset: 3pt,
  table.hline(stroke: 0.8pt + luma(70)),
  table.header(
    [#text(weight: "bold", size: 7.4pt, "名称")], [#text(weight: "bold", size: 7.4pt, "章节")], [#text(weight: "bold", size: 7.4pt, "赞助方a")], [#text(weight: "bold", size: 7.4pt, "范围")], [#text(weight: "bold", size: 7.4pt, "目的")], [#text(weight: "bold", size: 7.4pt, "参数：实测、模拟、制图或记录于数据库的")], [#text(weight: "bold", size: 7.4pt, "起始年份")], [#text(weight: "bold", size: 7.4pt, "网址")],
  ),
  table.hline(stroke: 0.6pt + luma(70)),
  [#text(size: 7.4pt, "气候参考网络（CRN）")], [#text(size: 7.4pt, "3")], [#text(size: 7.4pt, "NOAA国家环境信息中心")], [#text(size: 7.4pt, "国家尺度，多介质")], [#text(size: 7.4pt, "“提供连续的气候观测序列，以监测国家气候趋势并支持气候影响研究。”")], [#text(size: 7.4pt, "测量温度、降水、风速、土壤状况等")], [#text(size: 7.4pt, "2008")], [#text(size: 7.4pt, "https://www.ncdc.noaa. gov/crn/")],
  [#text(size: 7.4pt, "森林土壤扰动监测规程（FSDMP）")], [#text(size: 7.4pt, "9")], [#text(size: 7.4pt, "美国农业部林务局")], [#text(size: 7.4pt, "国家尺度，仅土壤")], [#text(size: 7.4pt, "“监测森林样地在导致地表扰动的管理活动前后的物理属性，这些属性可能影响样地的恢复力与长期可持续性。”")], [#text(size: 7.4pt, "监测地表覆盖、车辙、压实和片状结构的属性")], [#text(size: 7.4pt, "2009")], [#text(size: 7.4pt, "https://www.fs.usda.gov/ treesearch/pubs/34427")],
  [#text(size: 7.4pt, "森林资源清查与分析/森林健康监测（FIA/FHM）土壤状况指标")], [#text(size: 7.4pt, "1, 2, 9")], [#text(size: 7.4pt, "美国农业部林务局")], [#text(size: 7.4pt, "国家尺度，多介质")], [#text(size: 7.4pt, "“收集关于侵蚀、压实以及重要土壤物理和化学性质的数据。”")], [#text(size: 7.4pt, "测定化学和物理性质，包括养分信息，如交换性阳离子（如钙、镁、钾和磷）的数量；pH值；碳和氮；重金属等有毒物质；以及容重（单位体积土壤的重量）")], [#text(size: 7.4pt, "1930s")], [#text(size: 7.4pt, "https://www.fia.fs.fed.us/ library/brochures/docs/ Forest Health _ _ Indicators.pdf")],
  [#text(size: 7.4pt, "综合森林研究（IFS）")], [#text(size: 7.4pt, "4")], [#text(size: 7.4pt, "电力研究所")], [#text(size: 7.4pt, "国际性、多介质")], [#text(size: 7.4pt, "评估大气沉降对森林生态系统养分循环的影响")], [#text(size: 7.4pt, "监测沉降和养分循环，尤其是重要的输入、输出和内部通量")], [#text(size: 7.4pt, "1970")], [#text(size: 7.4pt, "N/A")],
  [#text(size: 7.4pt, "长期生态研究（LTER）网络")], [#text(size: 7.4pt, "9")], [#text(size: 7.4pt, "国家科学基金会（NSF）")], [#text(size: 7.4pt, "国家级")], [#text(size: 7.4pt, "“为科学界、政策制定者和社会提供保护和管护国家生态系统及其生物多样性与其所提供的服务所需的知识和预测性理解。”")], [#text(size: 7.4pt, "在这些活的实验室中，林务局科学家不仅做出发现，还向合作者和利益相关方展示研究成果")], [#text(size: 7.4pt, "1980")], [#text(size: 7.4pt, "https://lternet.edu/")],
  [#text(size: 7.4pt, "长期土壤生产力（LTSP）实验")], [#text(size: 7.4pt, "1, 2, 5, 8")], [#text(size: 7.4pt, "美国农业部林务局")], [#text(size: 7.4pt, "国家尺度，多介质")], [#text(size: 7.4pt, "“以核心实验为中心。”")], [#text(size: 7.4pt, "“调控样地有机质、土壤孔隙度和植物群落的复杂性。”")], [#text(size: 7.4pt, "1989")], [#text(size: 7.4pt, "https://www.fs.fed.us/ psw/topics/forest mgmt/ _ ltsp/")],
  [#text(size: 7.4pt, "卢基约长期生态研究网络林冠修剪实验（CTE）")], [#text(size: 7.4pt, "加勒比地区")], [#text(size: 7.4pt, "美国国家科学基金会（NSF）、波多黎各大学环境科学系，以及美国农业部林务局国际热带林业研究所")], [#text(size: 7.4pt, "国际性、多介质")], [#text(size: 7.4pt, "“研究自然干扰和人为干扰对卢基约山脉热带森林和溪流的长期影响。”")], [#text(size: 7.4pt, "“来自不同学科背景的卢基约科学家对森林的物理环境、生物体和化学循环开展长期观测。”")], [#text(size: 7.4pt, "1980")], [#text(size: 7.4pt, "https://luq.lter.network/")],
  table.hline(stroke: 0.8pt + luma(70)),
)
], extra: none, notes: (), breakable: true)

#pagebreak()

#tbl("tB1", "表B1 土壤监测与长期试验网络（续）", block(width: 100%)[
#table(
  columns: (1.15fr, 0.5fr, 1.05fr, 0.8fr, 1.55fr, 1.85fr, 0.6fr, 1.35fr),
  stroke: (x: 0.45pt + luma(120), y: 0.45pt + luma(120)),
  inset: 3pt,
  table.hline(stroke: 0.8pt + luma(70)),
  table.header(
    [#text(weight: "bold", size: 7.4pt, "名称")], [#text(weight: "bold", size: 7.4pt, "章节")], [#text(weight: "bold", size: 7.4pt, "赞助方a")], [#text(weight: "bold", size: 7.4pt, "范围")], [#text(weight: "bold", size: 7.4pt, "目的")], [#text(weight: "bold", size: 7.4pt, "参数：实测、模拟、制图或记录于数据库的")], [#text(weight: "bold", size: 7.4pt, "起始年份")], [#text(weight: "bold", size: 7.4pt, "网址")],
  ),
  table.hline(stroke: 0.6pt + luma(70)),
  [#text(size: 7.4pt, "国家大气沉降计划（NADP）")], [#text(size: 7.4pt, "")], [#text(size: 7.4pt, "美国各州农业试验站")], [#text(size: 7.4pt, "国家尺度，多介质")], [#text(size: 7.4pt, "测量大气沉降并研究其对环境的影响。")], [#text(size: 7.4pt, "监测湿沉降和干沉降中酸、养分、汞和盐基阳离子的浓度")], [#text(size: 7.4pt, "1977")], [#text(size: 7.4pt, "http://nadp.slh.wisc.edu/")],
  [#text(size: 7.4pt, "国家生态观测网络（NEON）")], [#text(size: 7.4pt, "1, 4, 9")], [#text(size: 7.4pt, "美国国家科学基金会（NSF）和巴特尔研究所（Battelle）")], [#text(size: 7.4pt, "国家尺度，多介质")], [#text(size: 7.4pt, "“收集并提供开放数据，以表征和量化美国各地复杂且快速变化的生态过程。”")], [#text(size: 7.4pt, "收集并处理“表征植物、动物、土壤、养分、淡水和大气的数据”。")], [#text(size: 7.4pt, "2011")], [#text(size: 7.4pt, "https://www.neonscience.org/")],
  [#text(size: 7.4pt, "国家公园管理局清查与监测网络")], [#text(size: 7.4pt, "9")], [#text(size: 7.4pt, "国家公园管理局")], [#text(size: 7.4pt, "国家尺度，多介质")], [#text(size: 7.4pt, "了解“公园及其周边自然资源的范围”以及“这些资源的长期状况如何”。")], [#text(size: 7.4pt, "收集并分析特定公园自然资源的信息——能够指示公园整体生物健康状况的植物、动物和生态系统")], [#text(size: 7.4pt, "1990")], [#text(size: 7.4pt, "https://www.nps.gov/im/ index.htm")],
  [#text(size: 7.4pt, "自然资源保护局[NRCS]自然资源清查")], [#text(size: 7.4pt, "9")], [#text(size: 7.4pt, "美国农业部 NRCS")], [#text(size: 7.4pt, "国家尺度，多介质")], [#text(size: 7.4pt, "收集关于土壤、水及相关自然资源的状况、条件和趋势的当前信息。")], [#text(size: 7.4pt, "获取关于土壤、水及相关自然资源的状况、条件和趋势的当前信息，包括扩展的生态关注事项；基质层推断、温度、比湿、风分量、辐射和地表气压")], [#text(size: 7.4pt, "1977")], [#text(size: 7.4pt, "https://www.nrcs.usda. gov/wps/portal/nrcs/ main/national/technical/ nra/nri/")],
  [#text(size: 7.4pt, "国家土壤水分网络")], [#text(size: 7.4pt, "3")], [#text(size: 7.4pt, "美国农业部、NOAA、NIDIS、USGS、俄亥俄州立大学、德克萨斯农工大学")], [#text(size: 7.4pt, "国家尺度，仅土壤")], [#text(size: 7.4pt, "“利用土壤水分的原位测量以及 NRCS SSURGO 土壤特征和 PRISM 数据，开发高分辨率格网化土壤水分产品。”")], [#text(size: 7.4pt, "“从 NASMD 站点收集每日土壤水分观测数据。”")], [#text(size: 7.4pt, "2013")], [#text(size: 7.4pt, "http:// nationalsoilmoisture. com/")],
  [#text(size: 7.4pt, "远程自动气象站（RAWS）")], [#text(size: 7.4pt, "3")], [#text(size: 7.4pt, "美国农业部林务局和土地管理局")], [#text(size: 7.4pt, "国家尺度，多介质")], [#text(size: 7.4pt, "监测天气和火险，以便火灾管理人员能够“利用这些数据预测火灾行为并监测可燃物；资源管理人员可以利用这些数据监测环境条件。”")], [#text(size: 7.4pt, "收集、存储并转发天气数据，“例如监测空气质量、评定火险等级，以及为研究应用提供信息。”")], [#text(size: 7.4pt, "20世纪70年代中期")], [#text(size: 7.4pt, "https://raws.nifc.gov/")],
  [#text(size: 7.4pt, "土壤气候分析网络（SCAN）")], [#text(size: 7.4pt, "3")], [#text(size: 7.4pt, "美国农业部自然资源保护局与美国国家水气候中心")], [#text(size: 7.4pt, "国家尺度，仅土壤")], [#text(size: 7.4pt, "为自然资源评估和保护活动提供数据支持。SCAN系统重点关注农业区域。")], [#text(size: 7.4pt, "监测多个深度的土壤含水量、气温、相对湿度、太阳辐射、风速和风向、液态降水以及气压")], [#text(size: 7.4pt, "1991")], [#text(size: 7.4pt, "https://www.wcc.nrcs.usda.gov/scan/")],
  table.hline(stroke: 0.8pt + luma(70)),
)
], extra: none, notes: (), breakable: true)

#pagebreak()

#tbl("tB1", "表B1 土壤监测与长期试验网络（续）", block(width: 100%)[
#table(
  columns: (1.15fr, 0.5fr, 1.05fr, 0.8fr, 1.55fr, 1.85fr, 0.6fr, 1.35fr),
  stroke: (x: 0.45pt + luma(120), y: 0.45pt + luma(120)),
  inset: 3pt,
  table.hline(stroke: 0.8pt + luma(70)),
  table.header(
    [#text(weight: "bold", size: 7.4pt, "名称")], [#text(weight: "bold", size: 7.4pt, "章节")], [#text(weight: "bold", size: 7.4pt, "赞助方a")], [#text(weight: "bold", size: 7.4pt, "范围")], [#text(weight: "bold", size: 7.4pt, "目的")], [#text(weight: "bold", size: 7.4pt, "参数：实测、模拟、制图或记录于数据库的")], [#text(weight: "bold", size: 7.4pt, "起始年份")], [#text(weight: "bold", size: 7.4pt, "网址")],
  ),
  table.hline(stroke: 0.6pt + luma(70)),
  [#text(size: 7.4pt, "土壤水分主动被动（SMAP）")], [#text(size: 7.4pt, "3，阿拉斯加州")], [#text(size: 7.4pt, "美国国家航空航天局（NASA）")], [#text(size: 7.4pt, "国家尺度，仅土壤")], [#text(size: 7.4pt, "“增进对联系水、能量和碳循环过程的理解，并扩展天气和气候预测模型的能力。”")], [#text(size: 7.4pt, "测量地表土壤水分和冻融状态，以及表层土壤中的含水量")], [#text(size: 7.4pt, "2015")], [#text(size: 7.4pt, "https://smap.jpl.nasa. gov/")],
  [#text(size: 7.4pt, "雪情遥测（SNOTEL）")], [#text(size: 7.4pt, "3")], [#text(size: 7.4pt, "美国农业部自然资源保护局与美国国家水气候中心")], [#text(size: 7.4pt, "国家尺度，多介质")], [#text(size: 7.4pt, "用于预测年度水资源供应、预报洪水以及开展一般气候研究。")], [#text(size: 7.4pt, "测量雪水含量、累积降水量和气温。部分站点还测量雪深、土壤水分和温度、风速、太阳辐射、湿度和大气压。")], [#text(size: 7.4pt, "20世纪60年代中期")], [#text(size: 7.4pt, "https://www.wcc.nrcs.usda.gov/snow/")],
  [#text(size: 7.4pt, "热带对气候改变响应实验（TRACE）")], [#text(size: 7.4pt, "加勒比地区")], [#text(size: 7.4pt, "美国农业部林务局国际热带林业研究所、美国能源部、USGS、NSF国家关键带观测计划、密歇根理工大学、卢基约长期生态研究网络")], [#text(size: 7.4pt, "区域，多介质")], [#text(size: 7.4pt, "“评估温度升高对热带森林生态系统的影响。”")], [#text(size: 7.4pt, "“测量气候变化的潜在影响——尤其是温度升高——对土壤结构、碳循环和植物生理的影响。”")], [#text(size: 7.4pt, "2016")], [#text(size: 7.4pt, "https://www.forestwarming.org/")],
  [#text(size: 7.4pt, "网络土壤调查（WSS）")], [#text(size: 7.4pt, "1，9，加勒比地区")], [#text(size: 7.4pt, "美国农业部 NRCS")], [#text(size: 7.4pt, "国家尺度，仅土壤")], [#text(size: 7.4pt, "提供“由国家合作土壤调查产生的土壤数据和信息”。")], [#text(size: 7.4pt, "测量土壤表格数据、土壤边界颜色和厚度、土壤标注大小，并提供专题地图。")], [#text(size: 7.4pt, "2005")], [#text(size: 7.4pt, "https://websoilsurvey.sc.egov.usda.gov/App/ HomePage.htm")],
  table.hline(stroke: 0.8pt + luma(70)),
)
], extra: none, notes: (), breakable: true)

#tbl-note[a 其他缩写：NASMD 北美土壤水分数据库，NIDIS 国家综合干旱信息系统，NOAA 美国国家海洋和大气管理局，USGS 美国地质调查局]

#pagebreak()

#tbl("tB2", "表B2 土壤制图、建模以及数据库归档与访问", block(width: 100%)[
#table(
  columns: (1.15fr, 0.55fr, 1.05fr, 0.8fr, 1.55fr, 1.85fr, 0.6fr, 1.35fr),
  stroke: (x: 0.45pt + luma(120), y: 0.45pt + luma(120)),
  inset: 3pt,
  table.hline(stroke: 0.8pt + luma(70)),
  table.header(
    [#text(weight: "bold", size: 7.4pt, "名称")], [#text(weight: "bold", size: 7.4pt, "章节")], [#text(weight: "bold", size: 7.4pt, "资助方")], [#text(weight: "bold", size: 7.4pt, "范围")], [#text(weight: "bold", size: 7.4pt, "目的")], [#text(weight: "bold", size: 7.4pt, "测量、建模、制图或存储在数据库中的参数")], [#text(weight: "bold", size: 7.4pt, "起始年份")], [#text(weight: "bold", size: 7.4pt, "网址")],
  ),
  table.hline(stroke: 0.6pt + luma(70)),
  [#text(size: 7.4pt, "数字土壤制图（DSM）")], [#text(size: 7.4pt, "9")], [#text(size: 7.4pt, "美国农业部自然资源保护局（NRCS）")], [#text(size: 7.4pt, "国际，仅限土壤")], [#text(size: 7.4pt, "利用地理空间技术进行土壤制图，并利用统计算法根据点位数据预测土壤类别或属性。")], [#text(size: 7.4pt, "估算土壤类别（如土壤系列）和土壤属性（如土壤有机质）的空间分布。")], [#text(size: 7.4pt, "20世纪晚期")], [#text(size: 7.4pt, "https://www.nrcs.usda.gov/ wps/portal/nrcs/detail/soils/ survey/ geo/%3Fcid=stelprdb1254424")],
  [#text(size: 7.4pt, "通过重采样分类树进行土壤制图单元的解聚与协调（DSMART）")], [#text(size: 7.4pt, "9")], [#text(size: 7.4pt, "新西兰土壤与景观研究部")], [#text(size: 7.4pt, "国际，仅限土壤")], [#text(size: 7.4pt, "估算各个土壤类别出现的概率。")], [#text(size: 7.4pt, "对遗留土壤图的多边形进行采样，并利用分类树生成潜在土壤类别分布的若干次实现")], [#text(size: 7.4pt, "2014")], [#text(size: 7.4pt, "https://meetingorganizer.copernicus.org/EGU2015/ EGU2015-10962-1.pdf")],
  [#text(size: 7.4pt, "ESRI ArcGIS 土壤推理引擎（ArcSIE®）")], [#text(size: 7.4pt, "9")], [#text(size: 7.4pt, "美国农业部 NRCS")], [#text(size: 7.4pt, "国家尺度，仅土壤")], [#text(size: 7.4pt, "为野外土壤科学家设计，用于实施基于知识的栅格土壤制图。")], [#text(size: 7.4pt, "实施“基于规则的推理和基于案例的推理，以促进土壤-景观模型的构建并执行自动模糊土壤推理。”")], [#text(size: 7.4pt, "2010")], [#text(size: 7.4pt, "http://www.arcsie.com/index. htm")],
  [#text(size: 7.4pt, "林务局实验林系统")], [#text(size: 7.4pt, "9")], [#text(size: 7.4pt, "美国农业部林务局")], [#text(size: 7.4pt, "国家尺度，多介质")], [#text(size: 7.4pt, "提供“关于美国各地自然和受管理森林及牧区生态系统环境变化的丰富记录与知识。”")], [#text(size: 7.4pt, "测量并记录气候、森林动态、水文、生态系统组分以及森林和溪流生态系统。")], [#text(size: 7.4pt, "1908")], [#text(size: 7.4pt, "https://www.fs.fed.us/research/ efr/")],
  [#text(size: 7.4pt, "国际土壤碳网络（ISCN）")], [#text(size: 7.4pt, "1, 2, 9")], [#text(size: 7.4pt, "美国农业部（林务局、NRCS、国家食品与农业研究所）、美国地质调查局、劳伦斯伯克利国家实验室")], [#text(size: 7.4pt, "国际，仅限土壤")], [#text(size: 7.4pt, "“促进数据共享、汇集数据库、识别并填补数据覆盖缺口的基于科学的网络”，并使“在景观、气候、土地利用和生物变量背景下对土壤碳进行空间显式评估”成为可能。")], [#text(size: 7.4pt, "测量与土壤碳相互关联的过程，以进一步研究“土壤提供食物、纤维、养分、水以及在土地、大气和陆地水体之间保持平衡的能力。”")], [#text(size: 7.4pt, "2012")], [#text(size: 7.4pt, "https://iscn.fluxdata.org/")],
  table.hline(stroke: 0.8pt + luma(70)),
)
], extra: none, notes: (), breakable: true)

#pagebreak()

#tbl("tB2", "表B2 土壤制图、建模以及数据库归档与访问（续）", block(width: 100%)[
#table(
  columns: (1.15fr, 0.55fr, 1.05fr, 0.8fr, 1.55fr, 1.85fr, 0.6fr, 1.35fr),
  stroke: (x: 0.45pt + luma(120), y: 0.45pt + luma(120)),
  inset: 3pt,
  table.hline(stroke: 0.8pt + luma(70)),
  table.header(
    [#text(weight: "bold", size: 7.4pt, "名称")], [#text(weight: "bold", size: 7.4pt, "章节")], [#text(weight: "bold", size: 7.4pt, "资助方")], [#text(weight: "bold", size: 7.4pt, "范围")], [#text(weight: "bold", size: 7.4pt, "目的")], [#text(weight: "bold", size: 7.4pt, "测量、建模、制图或存储在数据库中的参数")], [#text(weight: "bold", size: 7.4pt, "起始年份")], [#text(weight: "bold", size: 7.4pt, "网址")],
  ),
  table.hline(stroke: 0.6pt + luma(70)),
  [#text(size: 7.4pt, "栅格化土壤调查地理（gSSURGO）数据库")], [#text(size: 7.4pt, "2, 9")], [#text(size: 7.4pt, "美国农业部自然资源保护局")], [#text(size: 7.4pt, "国家尺度，仅土壤")], [#text(size: 7.4pt, "“栅格化SURGO（gSSURGO）与标准的USDA-NRCS土壤调查地理（SSURGO）数据库产品类似，但采用环境系统研究所公司（ESRI®）文件地理数据库的格式。可以按州甚至美国本土（CONUS）分块提供这些数据。gSSURGO包含SSURGO中的所有原始土壤属性表。”")], [#text(size: 7.4pt, "“表格数据表示土壤属性，源自国家土壤信息系统（NASIS）中存储的属性与特征。”部分数据指标包括土壤有机碳、有效水储量、国家商品作物生产力指数、商品作物根区深度、根区深度内的有效水储量、易旱土壤景观以及潜在湿地土壤景观。")], [#text(size: 7.4pt, "N/A")], [#text(size: 7.4pt, "https://www.nrcs.usda.gov/ wps/portal/nrcs/detail/soils/ survey/ geo/?cid=nrcs142p2 053628 _")],
  [#text(size: 7.4pt, "主要土地资源区土壤数据连接再相关（SDJR）计划")], [#text(size: 7.4pt, "加勒比地区")], [#text(size: 7.4pt, "美国农业部 NRCS")], [#text(size: 7.4pt, "国家尺度，仅土壤")], [#text(size: 7.4pt, "通过数据协调过程，在属性数据库内创建连续且连接的覆盖范围。")], [#text(size: 7.4pt, "使用当前土壤信息与数据（SSURGO），并使用当前土壤分布的矢量描绘进行解聚。")], [#text(size: 7.4pt, "2012")], [#text(size: 7.4pt, "https://efotg.sc.egov.usda.gov/ references/public/WI/ SDJR Harmonizing Info _ _ _ Sheet.pdf")],
  [#text(size: 7.4pt, "国家生态单元分级框架")], [#text(size: 7.4pt, "9，大平原")], [#text(size: 7.4pt, "美国农业部林务局")], [#text(size: 7.4pt, "国家尺度，多介质")], [#text(size: 7.4pt, "它“是一个区域化、分类和制图系统，用于将地球划分为生态潜力日益均一的、逐渐更小的区域。”")], [#text(size: 7.4pt, "度量“那些直接影响或间接表达能量、水分和养分梯度（这些梯度调节生态系统的结构与功能）的生物和环境因素的组合。这些因素包括气候、地貌、水、土壤、空气、水文和潜在自然群落。”")], [#text(size: 7.4pt, "1993")], [#text(size: 7.4pt, "https://www.fs.fed.us/land/ pubs/ecoregions/intro.html")],
  [#text(size: 7.4pt, "国家土壤信息系统（NASIS）")], [#text(size: 7.4pt, "N/A")], [#text(size: 7.4pt, "美国农业部 NRCS")], [#text(size: 7.4pt, "国家尺度，仅土壤")], [#text(size: 7.4pt, "提供“满足广泛需求的动态土壤信息资源”。")], [#text(size: 7.4pt, "采集土壤单个土体描述和土壤样品，以分析土壤物理和化学性质；并创建和维护制图单元信息。")], [#text(size: 7.4pt, "2017")], [#text(size: 7.4pt, "https://www.nrcs.usda.gov/ wps/portal/nrcs/detail/soils/ survey/tools/?cid=nrcs1 42p2 053552 _")],
  [#text(size: 7.4pt, "北美陆面数据同化系统（NLDAS-2）")], [#text(size: 7.4pt, "3")], [#text(size: 7.4pt, "美国国家大气研究中心，美国国家科学基金会")], [#text(size: 7.4pt, "国家尺度，多介质")], [#text(size: 7.4pt, "“利用现有最佳观测和模型输出，构建质量控制、空间和时间一致的陆面模型（LSM）数据集，以支持建模活动。”")], [#text(size: 7.4pt, "数据集提供逐小时、逐日、逐月和气候时间尺度，测量总降水量、潜在蒸发量、总对流降水量和对流有效位能。")], [#text(size: 7.4pt, "1970")], [#text(size: 7.4pt, "https://climatedataguide.ucar. edu/climate-data/ nldas-north-american-land- data-assimilation-system")],
  table.hline(stroke: 0.8pt + luma(70)),
)
], extra: none, notes: (), breakable: true)

#pagebreak()

#tbl("tB2", "表B2 土壤制图、建模以及数据库归档与访问（续）", block(width: 100%)[
#table(
  columns: (1.15fr, 0.55fr, 1.05fr, 0.8fr, 1.55fr, 1.85fr, 0.6fr, 1.35fr),
  stroke: (x: 0.45pt + luma(120), y: 0.45pt + luma(120)),
  inset: 3pt,
  table.hline(stroke: 0.8pt + luma(70)),
  table.header(
    [#text(weight: "bold", size: 7.4pt, "名称")], [#text(weight: "bold", size: 7.4pt, "章节")], [#text(weight: "bold", size: 7.4pt, "资助方")], [#text(weight: "bold", size: 7.4pt, "范围")], [#text(weight: "bold", size: 7.4pt, "目的")], [#text(weight: "bold", size: 7.4pt, "测量、建模、制图或存储在数据库中的参数")], [#text(weight: "bold", size: 7.4pt, "起始年份")], [#text(weight: "bold", size: 7.4pt, "网址")],
  ),
  table.hline(stroke: 0.6pt + luma(70)),
  [#text(size: 7.4pt, "快速碳评估（RaCA）")], [#text(size: 7.4pt, "2")], [#text(size: 7.4pt, "美国农业部自然资源保护局土壤科学处")], [#text(size: 7.4pt, "国家尺度，仅土壤")], [#text(size: 7.4pt, "“对美国不同土地覆盖下以及尽可能不同农业管理方式下的土壤碳储量数量与分布进行统计上可靠的定量估算；提供数据以支持与土地利用变化、农业管理、保护措施和气候变化相关的土壤碳变化模型模拟；为美国提供科学上和统计上站得住脚的土壤碳储量清单”")], [#text(size: 7.4pt, "“在每个样点测量了土壤形态和景观特征，并从每个地点收集了有限的植被和农业管理信息。”估算了碳储量的数量与分布以及土壤碳变化。")], [#text(size: 7.4pt, "2010")], [#text(size: 7.4pt, "https://www.nrcs.usda.gov/ wps/portal/nrcs/detail/soils/sur vey/?cid=nrcs142p2 054164 _")],
  [#text(size: 7.4pt, "河岸带生态系统管理模型（REMM）")], [#text(size: 7.4pt, "6")], [#text(size: 7.4pt, "美国农业部农业研究局")], [#text(size: 7.4pt, "国家尺度，多介质")], [#text(size: 7.4pt, "“一种可帮助量化不同立地条件下河岸缓冲带水质效益的建模工具。”")], [#text(size: 7.4pt, "测量“地表与地下水文；泥沙输移与沉积；碳、氮、磷的输移、去除与循环；以及植被生长。”")], [#text(size: 7.4pt, "1999")], [#text(size: 7.4pt, "https://www.ars.usda.gov/IS/ np/RiparianEcosystem/ REMMpub.pdf")],
  [#text(size: 7.4pt, "土壤数据查看器（SDV）")], [#text(size: 7.4pt, "9")], [#text(size: 7.4pt, "美国农业部 NRCS")], [#text(size: 7.4pt, "国家尺度，仅土壤")], [#text(size: 7.4pt, "使用户能够“创建基于土壤的专题地图”。")], [#text(size: 7.4pt, "测量从网络土壤调查（WSS）收集的土壤表格数据和空间数据。")], [#text(size: 7.4pt, "N/A")], [#text(size: 7.4pt, "https://www.nrcs.usda.gov/ wps/portal/nrcs/detailfull/ soils/survey/ geo/?cid=nrcs142p2 053620 _")],
  [#text(size: 7.4pt, "土壤调查地理（SSURGO）数据库")], [#text(size: 7.4pt, "1、3、9，大平原")], [#text(size: 7.4pt, "美国农业部 NRCS")], [#text(size: 7.4pt, "国家尺度，仅土壤")], [#text(size: 7.4pt, "提供“由国家合作土壤调查收集的土壤信息”。“信息可以表格或地图形式显示。”")], [#text(size: 7.4pt, "实地踏勘土地并观察土壤。地图单元描述具有独特性质、解释和生产力特征的土壤及其他组成成分。")], [#text(size: 7.4pt, "1990s")], [#text(size: 7.4pt, "https://www.nrcs.usda.gov/ wps/portal/nrcs/detail/soils/sur vey/?cid=nrcs142p2 053627 _")],
  [#text(size: 7.4pt, "土壤与水评估工具（SWAT）")], [#text(size: 7.4pt, "6")], [#text(size: 7.4pt, "美国农业部农业研究局和得克萨斯A&M农业生命研究机构")], [#text(size: 7.4pt, "国际，仅限土壤")], [#text(size: 7.4pt, "“SWAT是一个从小流域到流域尺度的模型，用于模拟地表水和地下水的质与量，并预测土地利用、土地管理措施和气候变化的环境影响。”")], [#text(size: 7.4pt, "测量天气、地表径流、回归流、渗漏、蒸散发、输水损失、池塘与水库蓄水、作物生长与灌溉、地下水流、河段汇流演算、养分与农药负荷以及调水。")], [#text(size: 7.4pt, "20世纪90年代初")], [#text(size: 7.4pt, "https://swat.tamu.edu/")],
  [#text(size: 7.4pt, "SoilGrids1km")], [#text(size: 7.4pt, "9")], [#text(size: 7.4pt, "ISRICa–世界土壤信息与非洲土壤信息服务（AfSIS）项目")], [#text(size: 7.4pt, "国际，仅限土壤")], [#text(size: 7.4pt, "对选定的土壤属性进行空间预测。")], [#text(size: 7.4pt, "测量土壤有机碳、土壤pH、砂粒、粉粒和黏粒含量、容重、阳离子交换量、粗碎屑、土壤有机碳储量、基岩深度、世界土壤资源参比基础土壤组以及美国农业部土壤系统分类亚纲。")], [#text(size: 7.4pt, "2014")], [#text(size: 7.4pt, "http://soilgrids.org")],
  table.hline(stroke: 0.8pt + luma(70)),
)
], extra: none, notes: (), breakable: true)

#pagebreak()

#tbl("tB2", "表B2 土壤制图、建模以及数据库归档与访问（续）", block(width: 100%)[
#table(
  columns: (1.15fr, 0.55fr, 1.05fr, 0.8fr, 1.55fr, 1.85fr, 0.6fr, 1.35fr),
  stroke: (x: 0.45pt + luma(120), y: 0.45pt + luma(120)),
  inset: 3pt,
  table.hline(stroke: 0.8pt + luma(70)),
  table.header(
    [#text(weight: "bold", size: 7.4pt, "名称")], [#text(weight: "bold", size: 7.4pt, "章节")], [#text(weight: "bold", size: 7.4pt, "资助方")], [#text(weight: "bold", size: 7.4pt, "范围")], [#text(weight: "bold", size: 7.4pt, "目的")], [#text(weight: "bold", size: 7.4pt, "测量、建模、制图或存储在数据库中的参数")], [#text(weight: "bold", size: 7.4pt, "起始年份")], [#text(weight: "bold", size: 7.4pt, "网址")],
  ),
  table.hline(stroke: 0.6pt + luma(70)),
  [#text(size: 7.4pt, "州土壤地理（STATSGO和STATSGO2）数据库")], [#text(size: 7.4pt, "1, 9")], [#text(size: 7.4pt, "美国农业部 NRCS")], [#text(size: 7.4pt, "国家尺度，仅土壤")], [#text(size: 7.4pt, "“制图精度水平旨在用于涵盖州、区域和多州范围的广泛规划与管理用途。”")], [#text(size: 7.4pt, "测量土壤区和非土壤区的地质、地形、植被和气候。")], [#text(size: 7.4pt, "1994")], [#text(size: 7.4pt, "https://www.nrcs.usda.gov/ wps/portal/nrcs/detail/soils/ survey/ geo/?cid=nrcs142p2 053629 _")],
  [#text(size: 7.4pt, "陆地生态单元调查（TEUI）")], [#text(size: 7.4pt, "9，西南部")], [#text(size: 7.4pt, "美国农业部林务局")], [#text(size: 7.4pt, "国家尺度，多介质")], [#text(size: 7.4pt, "“一个在不同空间尺度上对生态系统类型进行分类并绘制生态单元图的系统。”")], [#text(size: 7.4pt, "测量“在地质、气候、土壤、水文和植被等重要生态因子方面存在差异的土地区域”之间的差异。")], [#text(size: 7.4pt, "2005")], [#text(size: 7.4pt, "https://www.fs.fed.us/soils/ teui.shtml")],
  [#text(size: 7.4pt, "Soil2026倡议")], [#text(size: 7.4pt, "2，阿拉斯加")], [#text(size: 7.4pt, "美国农业部 NRCS")], [#text(size: 7.4pt, "国家尺度，仅土壤")], [#text(size: 7.4pt, "依据土壤调查计划的目标“‘使土壤调查与不断变化的需求保持相关性’”开展数据土壤制图")], [#text(size: 7.4pt, "测定成土因素（气候、生物、母质、地形和时间），并基于土壤景观方法进行直接测定。")], [#text(size: 7.4pt, "N/A")], [#text(size: 7.4pt, "https://www.nrcs.usda.gov/ wps/portal/nrcs/detail/soils/res earch/?cid=nrcseprd1321708")],
  [#text(size: 7.4pt, "美国全球变化研究计划（USGCRP）")], [#text(size: 7.4pt, "1")], [#text(size: 7.4pt, "国家科学技术委员会环境、自然资源与可持续性委员会")], [#text(size: 7.4pt, "国际性、多介质")], [#text(size: 7.4pt, "“协助本国和世界理解、评估、预测和应对人类引起及自然发生的全球变化过程。”")], [#text(size: 7.4pt, "观测和测定气候、臭氧层和土地覆盖的短期与长期变化。")], [#text(size: 7.4pt, "1989")], [#text(size: 7.4pt, "https://www.globalchange. gov/about")],
  table.hline(stroke: 0.8pt + luma(70)),
)
], extra: none, notes: (), breakable: true)

#tbl-note[a 国际土壤参比与信息中心]

#pagebreak()

#tbl("tB3", "表B3 面向学生、社区和政策制定者的土壤教育与推广网络", block(width: 100%)[
#table(
  columns: (1.15fr, 0.55fr, 1.05fr, 0.8fr, 1.55fr, 1.85fr, 0.6fr, 1.35fr),
  stroke: (x: 0.45pt + luma(120), y: 0.45pt + luma(120)),
  inset: 3pt,
  table.hline(stroke: 0.8pt + luma(70)),
  table.header(
    [#text(weight: "bold", size: 7.4pt, "名称")], [#text(weight: "bold", size: 7.4pt, "章节")], [#text(weight: "bold", size: 7.4pt, "资助方")], [#text(weight: "bold", size: 7.4pt, "范围")], [#text(weight: "bold", size: 7.4pt, "目的")], [#text(weight: "bold", size: 7.4pt, "测定、建模、制图或存储在数据库中的参数")], [#text(weight: "bold", size: 7.4pt, "起始年份")], [#text(weight: "bold", size: 7.4pt, "网站")],
  ),
  table.hline(stroke: 0.6pt + luma(70)),
  [#text(size: 7.4pt, "“千分之四”倡议")], [#text(size: 7.4pt, "2")], [#text(size: 7.4pt, "CGIARa系统组织")], [#text(size: 7.4pt, "国际性、多介质")], [#text(size: 7.4pt, "“证明农业、特别是农业土壤，能够在粮食安全与气候变化方面发挥关键作用。”")], [#text(size: 7.4pt, "鼓励利益相关方通过“适应当地环境、社会和经济条件的做法，如生态农业、农林复合、保护性农业或景观管理”来实施土壤碳储存行动。")], [#text(size: 7.4pt, "2015")], [#text(size: 7.4pt, "https://www.4p1000.org/")],
  [#text(size: 7.4pt, "可食校园项目")], [#text(size: 7.4pt, "7")], [#text(size: 7.4pt, "加利福尼亚州伯克利的马丁·路德·金初中")], [#text(size: 7.4pt, "地方性、多媒体")], [#text(size: 7.4pt, "“为学前班至高中建立并共享一套全国性的可食教育课程。”")], [#text(size: 7.4pt, "通过将“一英亩教学花园和一个专用厨房教室与面向全体学生教授的科学及人文课程相衔接”，向“整个学校社区展示可食教育课程与教学法”。")], [#text(size: 7.4pt, "1995")], [#text(size: 7.4pt, "https://edibleschoolyard. org/berkeley")],
  [#text(size: 7.4pt, "百元钞票计划")], [#text(size: 7.4pt, "7")], [#text(size: 7.4pt, "Fundred")], [#text(size: 7.4pt, "国家尺度，多介质")], [#text(size: 7.4pt, "一项集体艺术项目，旨在唤起人们对土壤铅危害的认识，以及投资于改善人类健康与土壤的解决方案的重要性。")], [#text(size: 7.4pt, "通过个人绘画来衡量成效；儿童和家庭可以创作钞票，呼吁无铅的未来。")], [#text(size: 7.4pt, "2006")], [#text(size: 7.4pt, "https://fundred.org/")],
  [#text(size: 7.4pt, "国家合作土壤调查（NCSS）")], [#text(size: 7.4pt, "1、2、9、加勒比、西南、夏威夷")], [#text(size: 7.4pt, "美国农业部自然资源保护局")], [#text(size: 7.4pt, "国家尺度，仅土壤")], [#text(size: 7.4pt, "该计划“致力于合作开展土壤信息的调查、清查、记录、分类、解译、传播与出版工作”。")], [#text(size: 7.4pt, "涉及用于采集、管理和呈现土壤属性、格局与响应信息的技术。还涉及生态立地清查、培训、协调研究与业务运行的测量。")], [#text(size: 7.4pt, "1896")], [#text(size: 7.4pt, "https://www.nrcs.usda. gov/wps/portal/nrcs/ main/soils/survey/ partnership/ncss/")],
  [#text(size: 7.4pt, "锡斯特斯地区可燃物削减项目（SAFRP）")], [#text(size: 7.4pt, "8")], [#text(size: 7.4pt, "美国农业部林务局")], [#text(size: 7.4pt, "地方性、多媒体")], [#text(size: 7.4pt, "“改善森林健康，在该地区提供安全的逃生路线，降低该地区住宅和建筑物的风险，降低森林生态系统组分发生异常野火的风险，提高针叶林分抵御频繁火灾的可持续性，并提升消防员安全。”")], [#text(size: 7.4pt, "测量疏伐树木、机械处理灌木和计划烧除对森林健康与消防安全的影响。")], [#text(size: 7.4pt, "2008")], [#text(size: 7.4pt, "https://data.ecosystem- management.org/ nepaweb/nepa project _ _ exp.php?project=7800")],
  table.hline(stroke: 0.8pt + luma(70)),
)
], extra: none, notes: (), breakable: true)

#pagebreak()

#tbl("tB3", "表B3 面向学生、社区和政策制定者的土壤教育与推广网络（续）", block(width: 100%)[
#table(
  columns: (1.15fr, 0.55fr, 1.05fr, 0.8fr, 1.55fr, 1.85fr, 0.6fr, 1.35fr),
  stroke: (x: 0.45pt + luma(120), y: 0.45pt + luma(120)),
  inset: 3pt,
  table.hline(stroke: 0.8pt + luma(70)),
  table.header(
    [#text(weight: "bold", size: 7.4pt, "名称")], [#text(weight: "bold", size: 7.4pt, "章节")], [#text(weight: "bold", size: 7.4pt, "资助方")], [#text(weight: "bold", size: 7.4pt, "范围")], [#text(weight: "bold", size: 7.4pt, "目的")], [#text(weight: "bold", size: 7.4pt, "测定、建模、制图或存储在数据库中的参数")], [#text(weight: "bold", size: 7.4pt, "起始年份")], [#text(weight: "bold", size: 7.4pt, "网站")],
  ),
  table.hline(stroke: 0.6pt + luma(70)),
  [#text(size: 7.4pt, "土壤与水资源综合模型（SWIM）")], [#text(size: 7.4pt, "6")], [#text(size: 7.4pt, "波茨坦气候影响研究所")], [#text(size: 7.4pt, "国际，仅限土壤")], [#text(size: 7.4pt, "“研究气候与土地利用变化在区域尺度上的影响，该尺度是影响显现且适应措施实施的尺度。”")], [#text(size: 7.4pt, "在中尺度上测量相互关联的过程，如径流生成、植物与作物生长、养分与碳循环以及侵蚀。它提供多种模型输出，如河流流量、作物产量以及养分浓度和负荷。")], [#text(size: 7.4pt, "2000")], [#text(size: 7.4pt, "https://www.pik- potsdam.de/research/ climate-impacts-and- vulnerabilities/models/ swim/swim-description")],
  [#text(size: 7.4pt, "土壤健康研究所")], [#text(size: 7.4pt, "2")], [#text(size: 7.4pt, "塞缪尔·罗伯茨·诺贝尔基金会与农场基金会")], [#text(size: 7.4pt, "国家尺度，仅土壤")], [#text(size: 7.4pt, "“通过科学研究与进步，保障并增强土壤的活力与生产力”")], [#text(size: 7.4pt, "测量“提高生产力、韧性和环境质量的关键土壤过程”；并“识别研究与推广方面的差距”。")], [#text(size: 7.4pt, "2013")], [#text(size: 7.4pt, "https://soilhealthinstitute. org/")],
  [#text(size: 7.4pt, "东南部树木研究与教育试验地（SETRES）")], [#text(size: 7.4pt, "1")], [#text(size: 7.4pt, "美国农业部林务局、北卡罗来纳州立大学、杜克大学以及北卡罗来纳州立森林营养合作社成员公司")], [#text(size: 7.4pt, "区域，多介质")], [#text(size: 7.4pt, "“理解并模拟使火炬松能够响应‘全球变化’的机制。”")], [#text(size: 7.4pt, "在随机试验设计中测量养分和水分有效性，其中裂区效应为CO 2施肥。")], [#text(size: 7.4pt, "N/A")], [#text(size: 7.4pt, "https://www.srs.fs.usda. gov/sifg/research/ productivity/setres.html")],
  [#text(size: 7.4pt, "南方森林未来项目")], [#text(size: 7.4pt, "东南部")], [#text(size: 7.4pt, "美国农业部林务局南方研究站")], [#text(size: 7.4pt, "区域，多介质")], [#text(size: 7.4pt, "预测2010年至2060年间南方森林在各种情景下的变化。")], [#text(size: 7.4pt, "测量美国农业部林务局在南部13个州各地举行的公众会议上所确定的关切事项。")], [#text(size: 7.4pt, "2011")], [#text(size: 7.4pt, "https://www.srs.fs.usda. gov/futures/")],
  table.hline(stroke: 0.8pt + luma(70)),
)
], extra: none, notes: (), breakable: true)

#tbl-note[a 国际农业研究磋商组织]
