#import "../style.typ": *

#heading(level: 2, numbering: none)[参考文献]

#block(above: 0.6em, below: 0.6em, {
  set par(first-line-indent: 0pt, leading: 0.74em, spacing: 0.42em, justify: true)
  set text(size: 8.8pt)
  let refs = (
    [Angelier J, Chu HT, Lee JC et al (2000) Geologic knowledge and seismic risk mitigation: insight from the Chi-Chi earthquake Chi-Chi earthquake (1999) Taiwan. In: Lo CH, Liao WI (eds) Proceedings of international workshop on annual commemoration of Chi-Chi earthquake, Science Aspect, pp 13–24],
    [Breen S, Zhang Z, Wang CY (2020) Shaking water out of sands: an experimental study. Water Resour Res 56: e2020WR028153],
    [Brodsky EE, Roeloffs E, Woodcock D et al (2003) A mechanism for sustained groundwater pressure changes induced by distant earthquakes. J Geophys Res 108(B8):2390. https://doi.org/10.1029/2002JB002321],
    [Brown KM, Tryon MD, DeShon HR (2005) Correlated transient fluid pulsing and seismic tremor in the Costa Rica subduction zone. Earth Planet Sci Lett 238:189–203],
    [Carson B, Screaton EJ (1998) Fluid flow in accretionary prisms: evidence for focused, time-variable discharge. Rev Geophys 36:329–352],
    [Charmoille A, Fabbri O, Mudry J (2005) Post-seismic permeability change in a shallow fractured aquifer following a ML 5.1 earthquake (Fourbanne karst aquifer, Jura outermost thrust unit, eastern France). Geophys Res Lett 32:L18406. https://doi.org/10.1029/2005GL023859],
    [Claesson L, Skelton A, Graham C, Dietl C, Mörth M, Torssander P, Kockum I (2004) Hydrogeo- chemical changes before and after a major earthquake. Geology 32:641–644],
    [Claesson L, Skelton A, Graham C et al (2007) The timescale and mechanisms of fault sealing and water-rock interaction after an earthquake. Geofluids 7:427–440],
    [Elkhoury JE, Brodsky EE, Agnew DC (2006) Seismic waves increase permeability. Nature 411:1135–1138],
    [Fetter CW (2001) Applied hydrogeology, 4th edn. Prentice Hall, New Jersey],
    [Fleeger GM, Goode DJ, Buckwalter TF et al (1999) Hydrologic effects of the Pymatuning earthquake of September 25, 1998, in northwestern Pennsylvania, US Geological Survey Water-Resources Investigation Reports 99-4170],
    [Hartmann J (2006) Long-term seismotectonic influence on the hydrochemical composition of a spring located at Koryaksky-Volcano, Kamchatka: deduced from aggregated earthquake information. Int J Earth Sci 95:649–664. https://doi.org/10.1007/s00531-005-0055-5],
    [Hosono T, Hartmann J, Louvat P et al (2018) Earthquake-induced structural deformations enhance long-term solute fluxes from active volcanic systems. Sci Rep 8:14809. https://doi.org/10.1038/ s41598-018-32735-1],
    [Hosono T, Yamada C, Shibata T et al (2019) Coseismic groundwater drawdown along crustal ruptures during the 2016 Mw 7.0 Kumamoto earthquake. Water Resour Res 55:5891–5903. https://doi.org/10.1029/2019WR024871],
    [Hosono T, Yamada C, Manga M, Wang CY, Tanimizu M (2020) Stable isotopes show that earthquakes enhance permeability and release water from mountains. Nat Commun 11:1–9],
    [Husen S, Kissling E (2001) Postseismic fluid flow after the large subduction earthquake of Antofagasta, Chile. Geology 29:847–850],
    [Ichiyanagi K, Imatsu M, Ide K et al (2020) Effects on fluvial discharges of the 2016 Kumamoto earthquakes, Japan. J Hydrol 583:124600. https://doi.org/10.1016/j.jhydrol.2020.124600],
    [Kagabu M, Ide K, Hosono T et al (2020) Describing coseismic groundwater level rise using tank model in volcanic aquifers, Kumamoto, southern Japan. J Hydrol 582:124464. https://doi.org/10.1016/j.jhydrol.2019.124464],
    [Koizumi N, Minote S, Tanaka T et al (2019) Hydrological changes after the 2016 Kumamoto earthquake, Japan. Earth Planet Space 71:128. https://doi.org/10.1186/s40623-019-1110-y],
    [Lee CT, Kelson KI, Kang KH (2000) Hanging wall deformation and its effect on buildings and structures as learned from the Chelungpu faulting in the 1999 Chi-Chi Taiwan earth-quake. In: Liao WI (ed) Lo CH. Proceedings of international workshop on annual commemoration of Chi-Chi earthquake, Science Aspect, pp 93–104],
    [Lee JC, Chu HT, Angelier J et al (2002) Geometry and structure of northern rupture surface ruptures of the 1999 Mw = 7.6 Chi-Chi Taiwan earthquake: influence from inherited fold belt structures. J Struct Geol 24:173–192],
    [Lin WY (2000) Unstable groundwater supply after the big earthquake, Taiwan. United Daily (in Chinese)],
    [Manga M (2001) Origin of postseismic streamflow changes inferred from baseflow recession and magnitude-distance relation. Geophys Res Lett 28:2133–2136],
    [Manga M, Brodsky EE, Boone M (2003) Response of streamflow to multiple earthquakes and implications for the origin of postseismic discharge changes. Geophys Res Lett 30(5):1214. https://doi.org/10.1029/2002GL016618],
    [Manga M, Rowland JC (2009) Response of alum rock springs to the October 30, 2007 earthquake and implication for increased discharge after earthquakes. Geofluids 9:237–250],
    [Manga M, Wang CY, Shirzaei M (2016) Increased stream discharge after the 3 September 2016 Mw 5.8 Pawnee, Oklahoma earthquake. Geophys Res Lett 43:11588–11594. https://doi.org/10.1002/2016GL071268],
    [Mogi K, Mochizuki H, Kurokawa Y (1989) Temperature changes in an artesian spring at Usami in the Izu Peninsula (Japan) and their relation to earthquakes. Tectonophysics 159:95–108],
    [Mohr CH, Manga M, Wang CY, Kirchner JW, Bronstert A (2015) Shaking water out of soil. Geology 43:207–210. https://doi.org/10.1130/G36261.1],
    [Mohr CH, Manga M, Wang CY, Korup O (2017) Regional changes in streamflow after a megathrust earthquake. Earth Planet Sci Lett 458:418–428. https://doi.org/10.1016/j.epsl.2016.11.013],
    [Montgomery DR, Manga M (2003) Streamflow and water well responses to earthquakes. Science 300:2047–2049],
    [Montgomery DR, Greenberg HM, Smith DT (2003) Streamflow response to the Nisqually earthquake. Earth Planet Sci Lett 209:19–28],
    [Muir-Wood R, King GCP (1993) Hydrological signatures of earthquake strain. J Geophys Res 98:22035–22068],
    [Papadopoulos GA, Lefkopoulos G (1993) Magnitude–distance relations for liquefaction in soil from earthquakes. Bull Seismol Soc Am 83:925–938],
    [Roeloffs EA (1998) Persistent water level changes in a well near Parkfield, California, due to local and distant earthquakes. J Geophys Res 103:869–889],
    [Rojstaczer S, Wolf S (1992) Permeability changes associated with large earthquakes: an example from Loma Prieta, California, 10/17/89 earthquake. Geology 20:211–214],
    [Rojstaczer S, Wolf S, Michel R (1995) Permeability enhancement in the shallow crust as a cause of earthquake-induced hydrological changes. Nature 373:237–239],
    [Sato T, Sakai R, Furuya K et al (2000) Coseismic spring flow changes associated with the 1995 Kobe earthquake. Geophys Res Lett 27:1219–1222],
    [Sibson RH, Rowland JV (2003) Stress, fluid pressure and structural permeability in seismogenic crust, North Island, New Zealand. Geophys J Int 154:584–594],
    [Sorey ML, Clark MD (1981) Changes in the discharge characteristics of thermal springs and fumaroles in the Long Valley caldera, California, resulting from earthquakes on May 25–27, 1980. US Geological Survey Open-File Report 81–203],
    [Tokunaga T (1999) Modeling of earthquake induced hydrological changes and possible permeability enhancement due to the 17 January 1995 Kobe earthquake, Japan. J Hydrol 223:221–229],
    [Townend J (1997) Subducting a sponge; minimum estimates of the fluid budget of the Hikurangi Margin accretionary prism. Geol Soc NZ Newslett 112:14–16],
    [Wakita H (1975) Water wells as possible indicators of tectonic strain. Science 189:553–555],
    [Wang CY (2007) Liquefaction beyond the near field. Seismo Res Lett 78: 512-517],
    [Wang CY, Cheng LH, Chin CV et al (2001) Coseismic hydrologic response of an alluvial fan to the 1999 Chi-Chi earthquake (1999), Taiwan. Geology 29:831–834],
    [Wang CY, Wang CH, Manga M (2004a) Coseismic release of water from mountains: evidence from the 1999 (Mw = 7.5) Chi-Chi, Taiwan, earthquake. Geology 32:769–772],
    [Wang CY, Manga M, Dreger D (2004b) Streamflow increase due to rupturing of hydrothermal reser- voirs: evidence from the 2003 San Simeon earthquake (2003), California, earthquake. Geophys Res Lett 31:L10502. https://doi.org/10.1029/2004GL020124],
    [Wang CY, Manga M (2010) Hydrologic responses to earthquakes and a general metric. Geofluids 10:206–216],
    [Wang CY, Liao X, Wang LP (2016) Large earthquakes create vertical permeability by breaching aquitards. Water Resour Res 52:5923–5937. https://doi.org/10.1002/2016WR018893],
    [Wang CY, Manga M (2015) New streams and springs after the 2014 Mw 6.0 South Napa earthquake. Nature Communications 6:7597. https://doi.org/10.1038/ncomms8597Water Resource Bureau (2000) Report and analysis of changes in surface and ground water due to the 9/21 Chi-Chi Earthquake: Taipei. Water Resource Bureau, Ministry of Economic Affairs, Taiwan (in Chinese), 37 p with 4 appendices],
    [Yan HR (2001) Water problems in the Yuanlin Mountains: Changes in groundwater after the Chi-Chi earthquake (1999), Taiwan. Chinese Daily (in Chinese)],
  )
  grid(
    columns: (2.1em, 1fr), column-gutter: 0.45em, row-gutter: 0.45em,
    ..refs.enumerate().map(pair => {
      let (i, r) = pair
      (align(left + top, [#("[" + str(i + 1) + "]")]), align(left + top, r))
    }).flatten(),
  )
})
