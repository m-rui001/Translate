#import "../template.typ": *
// 第 3 章章末注释
#block(above: 1.1em, below: 0.3em)[
  #set par(first-line-indent: 0pt)
  #text(size: 12.5pt, weight: "bold", fill: c-accent)[注　释]
]
#block(width: 100%, above: 0.5em)[
#notes(
  [Roemmich et al. (2019).],
  [National Centers for Environmental Prediction (NCEP), https://psl.noaa.gov/data/gridded/data.ncep.reanalysis2.html.],
  [PAGES2k Consortium (2017), PAGES2k Consortium (2019).],
  [Kaufman et al. (2020).],
  [Voosen, P. (2024). 人类世已死，人类世万岁：专家组否决了反映人类影响的地质时间划分提案，但这一概念仍将延续。《科学》，https://doi.org/10.1126/science.z3wcw7b。],
  [Buizert et al. 2015a, Buizert et al. 2015b, Dlugokencky & Tans (2016), Fröhlich (2009), Garcia-Munoz et al. (1975), Knudsen et al. (2008), Köhler et al. (2017a), Köhler et al. (2017b), MacFarling-Meure et al. (2006), Marcott et al. (2014), Masarik & Beer (2009), Mitchell et al. (2013), Mitchell et al. (2011), Rubino et al. (2019), Rubino et al. (2013), Sigl et al. (2016), Sigl et al. (2015), Steinhilber et al. (2009), Steinhilber et al. (2012), Usoskin et al. (2014), NOAA Paleoclimatology Program, National Centers for Environmental Information, accessed 2019. https://www.ncdc.noaa.gov/paleo-search/study/25830.],
  [Parker, D.E., Folland, C.K., Bevan, A., Ward, M.N., Jackson, M. & Maskell, K. (1995a). Marine surface data for analysis of climatic fluctuations on interannual to century timescales. In Martinson, D.G., et al. (Eds.), \*Natural Climate Variability on Decade-to-Century Time Scales\*, 241–250 and color figures on 222–228, National Academies Press; Rayner, N.A., Horton, E.B., Parker, D.E., Folland, C. K., & Hackett, R.B., (1996). Version 2.2 of the global sea ice and sea-surface temperature dataset, 1903–1994, \*Climate Research Technical Note CRTN74,\* Hadley Centre; Rayner, A., Parker, D.E., Horton, E.B., Folland, C.K., Alexander, L.V., Rowell, D.P., Kent, E.C., & Kaplan, A., (2003). Global analyses of sea-surface temperature, sea ice, and night marine air temperature since the late nineteenth century, \*Journal of Geophysical Research 108\* (D14), 4407. https://doi.org/10.1029/2002JD002670.],
  [美国国家气象局（2023 年 6 月 10 日访问）。ENSO 遥相关. National Weather Service. NOAA. https://www.weather.gov/fwd/teleconnections。公有领域。],
  [NOAA’s Pacific Marine Environmental Laboratory, https://www.pmel.noaa.gov/elnino/animations-graphics.],
  [NASA’s visualization studio, https://svs.gsfc.nasa.gov/search/?chunk=0&studio=svs&series=31.],
  [HadCrut4.3 dataset, Met Office Hadley Centre observations datasets, accessed 2019. https://www.metoffice.gov.uk/hadobs/hadcrut4/, HADISST1 dataset, Met Office Hadley Centre observations datasets, accessed 2019. https://www.metoffice.gov.uk/hadobs/hadisst/data/download.html, HADISST2 dataset, Met Office Hadley Centre observations datasets, accessed 2019. https://www.metoffice.gov.uk/hadobs/hadsst2/, HADISST2 dataset, Met Office Hadley Centre observations datasets, accessed 2019.https://www.metoffice.gov.uk/hadobs/hadsst3/, Huang et al. (2017a), Huang et al. (2017b), International Comprehensive Ocean Atmosphere Data Set (ICOADS), accessed 2019, Kennedy et al. (2011), Menne et al. (2018), NOAAGlobalTemp V5 dataset, accessed 2019, Smith et al. (2008), Woodruff et al. (2011), Zhang et al. (2019), Zhang, H.-M., Huang, B., Lawrimore, J., Menne, M., Smith, T.M., NOAA Global Surface Temperature Dataset (NOAAGlobalTemp), Version 4.0 \[indicate subset used\], NOAA National Centers for Environmental Information.],
  [Walsh, J. E., Chapman, W.L., Fetterer, F., & Stewart, S., (2019). Gridded Monthly Sea Ice Extent and Concentration, 1850 Onward, Version 2, Boulder, Colorado USA, NSIDC: National Snow and Ice Data Center. https://nsidc.org/data/g10010; Walsh, J. E., Chapman, W.L., & Fetterer, F., (2015, updated 2016). Gridded Monthly Sea Ice Extent and Concentration, 1850 Onward, Version 1, Boulder, Colorado USA, NSIDC: National Snow and Ice Data Center. https://nsidc.org/data/g10010/versions/1.],
  [除上面提供的 Walsh et al. (2019) 和 Walsh et al. (2015) 外，既往海冰变率还可见：Fetterer, F., Knowles, K., Meier, W.N., Savoie, M., & Windnagel, A.K. (2017). Sea Ice Index, Version 3. Boulder, Colorado USA. NSIDC: National Snow and Ice Data Center……],
  [美国政府全球变化研究计划（2023 年 6 月 10 日访问）。海平面上升. U.S. Global Change Research Program, https://www.globalchange.gov/browse/indicators/global-sea-level-rise，来自 EPA, 2022……],
  [Lindsay, R., (2022). Climate Change: Global Sea Level. Climate.gov. https://www.climate.gov/news-features/understanding-climate/climate-change-global-sea-level.],
  [今天大约有 20 万条冰川（估计随定义而异），覆盖超过 726×10^{3} 平方千米；若全部融化，将导致不到 0.5 米海平面上升。今天有两个冰盖——格陵兰冰盖和南极冰盖——分别覆盖约 1.7×10^{6} 和 14×10^{6} 平方千米。以每年吉吨（1 Gt = 10 亿 [1×10^{9}] 吨）计量的冰川陆冰质量融化，对全球海洋面积 361×10^{6} 平方千米，可换算为每年毫米海平面上升：约 360 Gt 融冰产生 1 毫米全球海平面上升。作为把冰盖质量平衡损失与观测海平面上升联系起来的例子，总贡献……],
  [见 Felis (2020).],
  [\*Data sources\*: Brohan et al. (2006), Kerr (2000), Mann et al. (2009), Mann (2008), Mantua et al. (1997).],
  [Tierney et al. (2015).],
  [McKay and Kaufman (2014).],
  [Kinnard et al. (2011), de Vernal et al. (2008), Fisher et al. (2006), Grumet et al. (2001), Jones et al. (2009), Jacoby et al. (1982), Masse’ et al. (2008), Macias-Fauria et al. (2010), Polyak et al. (2010).],
  [冰川均衡调整是冰盖融化后陆地持续的垂直运动。曾被冰盖覆盖的陆地上隆（或反弹）；曾位于前冰盖边缘之外的陆地下沉。一个很好的类比是从软沙发起身：你坐着时体重把沙发垫压下（如同冰盖对下伏陆地），并在你坐处周围形成鼓起区域（如同冰盖旁陆地）。当你起身时，沙发需要时间恢复原状；冰盖融化后陆地也需要时间调整。],
  [Grinsted et al. (2009), Hay (2015), Jevrejeva et al. (2009), Kemp et al. (2011), Kopp et al. (2016), Lambeck et al. (2004), Lambeck et al. (2014), Mann et al. (2019), Marcott et al. (2013), Masson-Delmotte et al. (2013), PAGES 2k Consortium (2013), Sivan et al. (2004), Woodroffe et al. (2012).],
  [Kemp et al. (2011).],
  [Kemp et al. (2011).],
)
]
