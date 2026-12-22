#import "../style.typ": *

#heading(level: 2, numbering: none)[参考文献]

#block(above: 0.6em, below: 0.6em, {
  set par(first-line-indent: 0pt, leading: 0.74em, spacing: 0.42em, justify: true)
  set text(size: 8.8pt)
  let refs = (
    [Baker ET, Fox CG, Cowen JP (1999) In situ observations of the onset of hydrothermal discharge during the 1998 submarine eruption of Axial volcano, Juan de Fuca Ridge. Geophys Res Lett 26:3445–3448],
    [Cox SC, Menzies CD, Sutherland R et al (2015) Changes in hot spring temperature and hydrogeology of the Alpine Fault hanging wall, New Zealand, induced by distal South Island earthquakes. Geofluids 15:216–239. https://doi.org/10.1111/gfl.12093],
    [Davis EE, Wang K, Thomson RE et al (2001) An episode of seafloor spreading and associated plate deformation inferred from crustal fluid pressure transients. J Geophy Res 106:21953–21963],
    [Dziak RP, Chadwick WW, Fox CG et al (2003) Hydrothermal temperature changes at the southern Juan de Fuca Ridge associated with M-w 6.2 Blanc transform earthquake. Geology 31:119–122],
    [Forster C, Smith L (1989) The influence of groundwater flow on thermal regime in mountainous terrain: a model study. J Geophys Res 97:9439–9451],
    [Fulton PM, Brodsky EE, Kano Y et al (2013) Low coseismic friction on the Tohoku-Oki fault determined from temperature measurements. Science 342:1214–1217. https://doi.org/10.1126/ science.1243641],
    [Fulton PM, Brodsky EE (2016) In situ observations of earthquake-driven fluid pulses within the Japan Trench plate boundary fault zone. Geology 44:851–854],
    [Garven G, Ge S, Person MA et al (1993) Genesis of stratabound ore deposits in the midcontinent basins of North America. 1. The role of regional groundwater flow. Am J Sci 293:497–568],
    [He A, Singh RP (2019) Groundwater level response to the Wenchuan earthquake of May 2008, Geomatics. Nat Hazards Risk 10:336–352. https://doi.org/10.1080/19475705.2018],
    [He A, Singh RP (2020) Coseismic groundwater temperature response associated with the Wenchuan earthquake. Pure Appl Geophys 177:109–120],
    [Hosono T, Yamada C, Shibata T et al (2019) Coseismic groundwater drawdown along crustal ruptures during the 2016 Mw 7.0 Kumamoto earthquake. Water Resour Res 55:5891–5903. https://doi.org/10.1029/2019WR024871],
    [Hwang WT, Wang C-Y (1993) Sequential thrusting model for mountain building: constraints from geology and heat flow from Taiwan. J Geophys Res 98:9963–9973. https://doi.org/10.1029/92J B02861],
    [Johnson HP, Hutnak M, Dziak RP et al (2000) Earthquake-induced changes in a hydrothermal system on the Juan de Fuca mid-ocean ridge. Nature 407:174–177],
    [Johnson HP, Dziak RP, Fisher CR et al (2001) Impact of earthquakes on hydrothermal systems may be far reaching. EOS Trans Am Geophys Union 82:233–236],
    [Johnson HP, Baross JA, Bjorklund TA (2006) On sampling the upper crustal reservoir of the NE Pacific Ocean. Geofluid 6:251–271],
    [King CY, Basler D, Presser TS et al (1994) In search of earthquake-related chemical changes along the Hayward fault. Appl Geochem 9:83–91],
    [Koizumi N, Minote S, Tanaka T et al (2019) Hydrological changes after the 2016 Kumamoto earthquake, Japan. Earth Planet Space 71:128. https://doi.org/10.1186/s40623-019-1110-y],
    [Lee SH, Lee JM, Yoon H et al (2020) Groundwater impacts from the M5.8 earthquake in Korea as determined by integrated monitoring systems. Groundwater. https://doi.org/10.1111/gwat.12993],
    [Ma Z, Fu Z, Zhang Y et al (1990) Earthquake prediction: nine major earthquakes in China (1966– 1976). Seismological Press, Beijing, p 332 (in Chinese)],
    [Manga M, Rowland JC (2009) Response of Alum Rock springs to the October 30, 2007 Alum Rock earthquake and implications for the origin of increased discharge after earthquakes. Geofluids 9:237–250],
    [Manga M, Beresnev I, Brodsky EE et al (2012) Changes in permeability caused by transient stresses: field observations, experiments, and mechanisms. Rev Geophys 50:RG2004],
    [Miyakoshi A, Taniguchi M, Ide K et al (2020) Identification of changes in subsurface temperature and groundwater flow after the 2016 Kumamoto earthquake using long-term well temperature- depth profiles. J Hydrol 582. https://doi.org/10.1016/j.jhydrol.2019.124530],
    [Mogi K, Mochizuki H, Kurokawa Y (1989) Temperature changes in an artesian spring at Usami in the Izu Peninsula (Japan) and their relation to earthquakes. Tectonophysics 159:95–108],
    [Pinson F, Gregoire O, Quintard M et al (2007) Modeling of turbulent heat transfer and thermal dispersion for flows in flat plate heat exchangers. Int J Heat Mass Transf 50:1500–1515],
    [Sato T, Sakai R, Furuya K et al (2000) Coseismic spring flow changes associated with the 1995 Kobe earthquake. Geophys Res Lett 27:1219–1222],
    [Shi Y, Cao J, Ma L et al (2007) Teleseismic coseismic well temperature changes and their interpretation. Acta Seismol Sin 29:265–273 (in Chinese with English abstract)],
    [Sohn RA, Fornari DJ, Von Damm KL et al (1998) Seismic and hydrothermal evidence of a cracking event on the East Pacific Rise near 98509N. Nature 396:159–161],
    [Sohn RA, Hildebrand JA, Webb SC (1999) A microearthquake survey of the high-temperature vent fields on the volcanically active East Pacific Rise (98 509 N). J Geophys Res 104:25367–25378],
    [Tyan CL, Chang YM, Lin WK et al (1996) The brief introduction to the groundwater hydrology of Choshui River Alluvial fan. In: Conference on groundwater and hydrology of the Choshui River Alluvial Fan, Taiwan. Water Resources Bureau 207–221 (in Chinese)],
    [Wang CY, Wang CH, Manga M (2004) Coseismic release of water from mountains: evidence from the 1999 (Mw = 7.5) Chi-Chi, Taiwan, earthquake. Geology 32:769–772],
    [Wang CY, Manga M (2010a) Earthquakes and water. Lect Notes Earth Sci 114:235],
    [Wang CY, Manga M (2010b) Hydrologic responses to earthquakes and a general metric. Geofluids 10:206–216],
    [Wang CY, Manga M, Wang CH, Chen CH (2012) Earthquakes and subsurface temperature changes near an active mountain front. Geology 40:119–122],
    [Wang CY, Wang LP, Manga M, Wang CH (2013) Basin-scale transport of heat and fluid induced by earthquakes. Geophys Res Lett 40:3893–3897. https://doi.org/10.1002/grl.50738],
  )
  grid(
    columns: (2.1em, 1fr), column-gutter: 0.45em, row-gutter: 0.45em,
    ..refs.enumerate().map(pair => {
      let (i, r) = pair
      (align(left + top, [#("[" + str(i + 1) + "]")]), align(left + top, r))
    }).flatten(),
  )
})
