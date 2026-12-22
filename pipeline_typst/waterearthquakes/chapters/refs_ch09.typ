#import "../style.typ": *

#heading(level: 2, numbering: none)[参考文献]

#block(above: 0.6em, below: 0.6em, {
  set par(first-line-indent: 0pt, leading: 0.74em, spacing: 0.42em, justify: true)
  set text(size: 8.8pt)
  let refs = (
    [Andrén M, Stockmann G, Skelton A (2016) Coupling between mineral reactions, chemical changes in groundwater and earthquakes in Iceland. J Geophys Res Solid Earth 121:2315–2337. https:// doi.org/10.1002/2015JB012614],
    [Chamberlain CP, Poage MA (2000) Reconstructing the paleotopography of mountain belts from isotopic composition of authigenic minerals. Geology 28:115–118],
    [Chang JC (1983) A review of channel shift on Choshui alluvial fan. Geographical Studies (7), 85–100, Department of Geography, National Taiwan Normal University (in Chinese)],
    [Claesson L, Skelton A, Graham C et al (2004) Hydrogeochemical changes before and after a major earthquake. Geology 32:641–644],
    [Claesson L, Skelton A, Graham C et al (2007) The timescale and mechanisms of fault sealing and water-rock interaction after an earthquake. Geofluids 7:427–440],
    [Coplen TB, Kendall C (2000) Stable hydrogen and oxygen isotope ratios for selected sites of the U.S. Geological Survey’s NASQAN and benchmark surface-water networks. USGS Open-file Report 00-160],
    [Forrest MJ et al (2013) Hydrothermal contamination of public supply wells in Napa and Sonoma Valleys, California. Appl Geochem 33:25–40],
    [Hosono T, Hartmann J, Louvat P (2018) Earthquake-induced structural deformations enhance long- term solute fluxes from active volcanic systems. Sci Rep 8:14809],
    [Hosono T, Yamada C, Shibata T et al (2019) Coseismic groundwater drawdown along crustal ruptures during the 2016 Mw 7.0 Kumamoto earthquake. Water Resour Res 55:5891–5903],
    [Hosono K, Masaki Y (2020) Post-seismic hydrochemical changes in regional groundwater flow systems in response to the 2016 Mw7.0 Kumamoto earthquake. J Hydrol 580. https://doi.org/10.1016/j.jhydrol.2019.124340],
    [Hosono K, Yamada C, Manga M et al (2020a) Stable isotopes show that earthquakes enhance permeability and release water from mountians. Nat Commun 11:1–9. https://doi.org/10.1038/ s41467-020-16604-y],
    [Hosono K, Saltalippi C, Jean JS (2020b) Coeismic hydro-environmental changes: insights from recent earthquakes. J Hydrol 585. https://doi.org/10.1016/j.jhydrol.2020.124799],
    [Ide K, Hosono T, Kagabu M et al (2020) Changes of groundwater flow systems after the 2016 Mw7.0 Kummoto earthquake deduced by stable isotopic and CFC-12 compositions of natural springs. J Hydrol 583. https://doi.org/10.1016/j.jhydrol.2020.124551],
    [Ingebritsen SE, Sanford WE, Neuzil CE (2006) Groundwater in geologic processes, 2nd edn. Cambridge University Press, New York],
    [Ingraham NL, Caldwell EA (1999) Influence of weather on the stable isotopic ratios of wines: tools for weather/climate reconstruction? J Geophys Res 104:2185–2194],
    [Kaown D, Koh DC, Kim H et al (2019) Evaluating the responses of alluvial and bedrock aquifers to earthquakes (M L 5.1 and M L 5.8) using hydrological and environmental tracer data. Hydrol J 27(6):2011–2025],
    [Kim J, Lee J, Petitta M et al (2019) Groundwater system responses to the 2016 ML 5.8 Gyeongju earthquake, South Korea. J Hydrol 576:150–163],
    [Koizumi N, Minote S, Tanaka T et al (2019) Hydrological changes after the 2016 Kumamoto earthquake, Japan. Earth Planet Space 71:128. https://doi.org/10.1186/s40623-019-1110-y],
    [Lee SH, Lee JM, Yoon H et al (2020) Groundwater impacts from the M5. 8 Earthquake in Korea as determined by integrated monitoring systems. Ground Water. https://doi.org/10.1111/gwat.],
    [Muir-Wood R, King GCP (1993) Hydrological signatures of earthquake strain. J Geophys Res 98:22035–22068],
    [Nakagawa K, Yu ZQ, Berndtsson R et al (2020) Temporal characteristics of groundwater chemistry affected by the 2016 Kumamoto earthquake using self-organizing maps. J Hydrol 582. https:// doi.org/10.1016/j.jhydrol.2019.124519],
    [Phillips OM (1991) Flow and reactions in permeable rocks. Cambridge University Press, Cambridge],
    [Rojstaczer S, Wolf S (1992) Permeability changes associated with large earthquakes: an example from Loma Prieta, California, 10/17/89 earthquake. Geology 20:211–214],
    [Rojstaczer S, Wolf S, Michel R (1995) Permeability enhancement in the shallow crust as a cause of earthquake-induced hydrological changes. Nature 373:237–239],
    [Rosen MR, Binda G, Archer C et al (2018) Mechanisms of earthquake-induced chemical and fluid transport to carbonate groundwater springs after earthquakes. Water Resour Res 54:5225–5244. https://doi.org/10.1029/2017WR022097],
    [Shi Z, Zhang H, Wang G (2020) Groundwater trace elements change induced by M5.0 earthquake in Yunnan. J Hydrol 581. https://doi.org/10.1016/j.jhydrol.2019.124424],
    [Skelton A, Andrén M, Kristmannsdóttir H et al (2014) Changes in groundwater chemistry before two consecutive earthquakes in Iceland. Nat Geosci 7(10):752–756],
    [Skelton A, Liljedahl-Claesson L, Wästeby N et al (2019) Hydrochemical changes before and after earthquakes based on long-term measurements of multiple parameters at two sites in northern Iceland—a review. J Geophys Res Solid Earth 124:2702–2720. https://doi.org/10.1029/2018jb],
    [Tyan CL, Chang YM, Lin WK et al (1996) The brief introduction to the groundwater hydrology of Choshui River Alluvial fan. In: Conference on groundwater and hydrology of the Choshui River Alluvial Fan, Taiwan, Water Resources Bureau, pp 207–221 (in Chinese)],
    [Wang CH, Wang CY, Kuo CH et al (2005) Some isotopic and hydrological changes associated with the 1999 Chi-Chi earthquake, Taiwan. Island Arc 14:37–54],
    [Wang CY (2007) Liquefaction beyond the near field. Seismol Res Lett 78(5):512–517],
    [Wang CY, Manga M (2015) New streams and springs after the 2014 Mw 6.0 South Napa earthquake. Nat Commun 6:7597. https://doi.org/10.1038/ncomms8597],
    [Wang CY, Cheng LH, Chin CV et al (2001) Coseismic hydrologic response of an alluvial fan to the],
    [Wang CY, Wang LP, Manga M et al (2013) Basin-scale transport of heat and fluid induced by earthquakes. Geophys Res Lett 40(15):3893–3897],
    [Wang CY, Liao X, Wang LP et al (2016) Large earthquakes create vertical permeability by breaching aquitards. Water Resour Res 52:5923–5937. https://doi.org/10.1002/2016WR01889],
  )
  grid(
    columns: (2.1em, 1fr), column-gutter: 0.45em, row-gutter: 0.45em,
    ..refs.enumerate().map(pair => {
      let (i, r) = pair
      (align(left + top, [#("[" + str(i + 1) + "]")]), align(left + top, r))
    }).flatten(),
  )
})
