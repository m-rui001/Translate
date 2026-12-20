#import "../template.typ": *
// 第 10 章章末注释
#block(above: 1.1em, below: 0.3em)[
  #set par(first-line-indent: 0pt)
  #text(size: 12.5pt, weight: "bold", fill: c-accent)[注　释]
]
#block(width: 100%, above: 0.5em)[
#notes(
  [概念图基于以下类似表示：Merritts et al. (1998)；以及 Commonwealth Science Industrial Research Organization（2023 年 5 月 26 日访问）。《Climate Change Australia》。Commonwealth Science Industrial Research Organization。https://www.climatechangeinaustralia.gov.au/en/learning-support/climate-models/theory-and-physics/。],
  [封闭系统不与外部环境交换物质。],
  [焦耳每开尔文每摩尔是每单位物质量每温度增量的能量单位。],
  [修改自 Wikimedia Commons，2012。https://commons.wikimedia.org/wiki/File:Global_Climate_Model.png。公有领域，基于 NOAA 的一幅图。气候系统插图来自 Kopp……],
  [“被销毁”的水汽变成液态水，并加入液态水总量，因此各种形式水的总质量仍守恒。质量从一种形式转移到另一种形式，但没有水真正被销毁（或完全消失）。],
  [引自 IPCC (2007) 图 1–4。https://archive.ipcc.ch/publications_and_data/ar4/wg1/en/figure-1-4.html。IPCC 原图完整图注：IPCC 评估报告中使用的各代气候模式地理分辨率特征：FAR（IPCC, 1990）、SAR（IPCC, 1996）、TAR（IPCC, 2001a）和 AR4（2007）。上图显示这些全球模式后续各代如何逐渐更高分辨率刻画北欧。这些图示代表短期气候模拟所用最详细水平分辨率。FAR 之后 IPCC 评估报告引用的百年模拟通常以上一代分辨率运行。大气和海洋模式的垂直分辨率均非如此。],
  [National Oceanic and Atmospheric Administration (NOAA) (accessed 2023, May 25). GAEA. NOAA. https://www.noaa.gov/organization/information-technology/gaea.],
  [The Comet Program. (n.d., accessed, 2023, May 25). UCAR. https://www.meted.ucar.edu/nwp/climate_models/media_gallery.php.],
  [零（0）开尔文为 –273 °C，即 –460 °F。以下网站可用于温度单位换算（https://www.convert-me.com/en/convert/temperature/）和温度增量单位换算（https://www.convert-me.com/en/convert/temperature-inc/）。],
  [USGCRP (2017). Figure 4.3. https://science2017.globalchange.gov/. 公有领域.],
  [引自 IPCC (2021a) 图 SPM.1b。IPCC 原图完整图注：过去 170 年全球地表温度变化（黑线），相对于 1850–1900 年并作年平均，与耦合模式比较计划第六阶段（CMIP6）气候模式模拟（见专栏 SPM.1）对人为和自然驱动（棕色）以及仅自然驱动（太阳和火山活动，绿色）的温度响应比较。彩色实线显示多模式平均，彩色阴影显示模拟的“很可能”范围。],
  [关于该模式的更多信息见芝加哥大学 GEOCARB 地质碳循环（2023 年 5 月 25 日访问），http://climatemodels.uchicago.edu/geocarb/geocarb.doc.html。],
  [National Academies (2002).],
  [图来自 Williams, R.S., & Ferrigno, J.G. (2016). State of the Earth’s Cryosphere at the Beginning of the 21st Century: Glaciers, Global Snow Cover, Floating Ice, and Permafrost and Periglacial Environments, USGS Professional Paper 1386–A, Chapter A-2, Fig. 35. https://pubs.usgs.gov/pp/p1386a/gallery2-fig35.html。公有领域。],
  [Stocker and Wright (1991).],
  [Wunsch (2007).],
  [Firestone et al. (2007).],
  [Renssen et al. (2015).],
  [引自 Bock et al. (2020) 图 2。知识共享许可。],
  [IPCC (2013) 图 9.7。原图完整图注：CMIP5 模式性能相对误差度量，基于历史试验计算的全球季节循环气候态（1980–2005）。行和列分别代表单个变量和模式。误差度量是时空均方根误差（RMSE）；对每个变量分别处理，通过用所有模式结果的中位误差归一化结果，表示为相对误差（Gleckler et al., 2008）。例如数值 0.20 表示某模式 RMSE 比该变量 CMIP5 中位误差大 20%，而 –0.20 表示误差比中位误差小 20%。无颜色（白色）表示……],
  [集合一般有两种类型：多模式集合（MME）和扰动参数（或物理）集合（PPE）。MME 由许多不同模式的模拟生成。有时特定 MME 的所有成员被平等对待，这可能有问题，因为一些气候模式共享模式组分，因而彼此比与其他模式更相似。更常见的是使用统计技术给不同气候模式分配不同权重，创建加权 MME 以减少共享偏差冗余。MME 使我们能检查与气候模式不同构造和结构有关的不确定性。与 MME 不同，PPE 由单个气候模式的多次运行生成。每次运行……],
  [引自 Bock et al. (2020) 图 1c。知识共享许可。],
  [引自 Bock et al. (2020) 图 3a 和 3b。知识共享许可。],
  [引自 Bock et al. (2020) 图 4a 和 4b。知识共享许可。],
  [Meinshausen et al. (2020).],
  [引自 Wikimedia Commons（2023 年 8 月 1 日访问）。21 世纪各 SSP 下的大气 CO₂ 浓度。https://en.wikipedia.org/wiki/Shared_Socioeconomic_Pathways\#/media/File:Atmospheric_CO%E2%82%82_concentrations_by_SSP_across_the_21st_century.svg。知识共享署名—相同方式共享 4.0 国际许可。修改自 Meinshausen et al. (2020)。],
  [引自 IPCC (2021b) 图 4.19。IPCC 原图图注：年平均地表温度的中期和长期变化。显示 2041–2060 和 2081–2100 相对于 1995–2014 年年平均近地表气温（°C）多模式平均变化的预估空间格局，上图为 SSP1-2.6，下图为 SSP3-7.0。地图右上角标明所用模式数量。无叠加表示变化稳健且可能源于内部变率的区域，即至少 66% 模式显示变化大于内部变率阈值（见 4.2.6 节），且至少 80% 模式在变化符号上一致。斜线表示无变化或无可信显著变化的区域……],
  [引自 IPCC (2021b) 图 4.24。IPCC 原图图注：季节平均降水的长期变化。显示 2081–2100 相对于 1995–2014 年多模式平均降水变化（%）的预估空间格局，上图为 12–1–2 月（DJF），下图为 6–7–8 月（JJA），左图为 SSP1-2.6，右图为 SSP3-7.0。地图右上角标明所用模式数量。无叠加表示变化稳健且可能源于内部变率的区域，即至少 66% 模式显示变化大于内部变率阈值（4.2.6 节），且至少 80% 模式在变化符号上一致。斜线表示无变化……],
  [引自 IPCC (2021b) 图 4.2c。图 4.2c 的 IPCC 原图图注：9 月北极海冰面积，9 月平均。曲线显示 CMIP6 模拟平均，SSP1-2.6 和 SSP3-7.0 曲线周围阴影显示 5–95% 范围，顶部附近数字显示所用模式模拟数量。结果来自浓度驱动模拟。],
  [IPCC (2021c)。另见完整 AR6 报告：IPCC (2023)。],
  [IPCC (2021c)。另见完整 AR6 报告：IPCC (2023)。],
  [引自 IPCC (2021d) 技术摘要专栏 TS.4a 图 1。IPCC 专栏 TS.4a 图 1 原图注 \[https://www.ipcc.ch/report/ar6/wg1/figures/technical-summary/box-ts-4-figure-1/\]：1900 至 2150 年全球平均海平面变化，观测（1900–2018）以及 SSP 情景下预估（2000–2150），相对于 1995–2014 基线。实线显示中位预估。阴影区域显示 SSP1-2.6 和 SSP3-7.0 的“可能”范围。点线和虚线分别显示 SSP5-8.5 的第 83 和第 95 百分位低置信度预估。右侧柱显示 2150 年 SSP1-1.9、SSP1-2.6、SSP2-4.5、SSP3-7.0 和 SSP5-8.5 的“可能”范围。浅色阴影粗/细柱显示 2150 年 SSP1-2.6 和 SSP5-8.5 的第 17–83/5–95 百分位“低置信度”范围，……],
  [Wu (2012).],
  [Wu (2012).],
)
]
