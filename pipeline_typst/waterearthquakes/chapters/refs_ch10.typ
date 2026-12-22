#import "../style.typ": *

#heading(level: 2, numbering: none)[参考文献]

#block(above: 0.6em, below: 0.6em, {
  set par(first-line-indent: 0pt, leading: 0.74em, spacing: 0.42em, justify: true)
  set text(size: 8.8pt)
  let refs = (
    [Adelstein E, Tran A, Munoz-Saez C, Shteinberg A, Manga M (2014) Geyser preplay and eruption in a laboratory model with a bubble trap. J Volcanol Geotherm Res 285:129–135],
    [Ardid A, Vera E, Kelly C, Manga M, Munoz-Saez C, Maksymowicz A, Ortega-Culaciati F (2019) Geometry of geyser plumbing inferred from ground deformation. J Geophys Res Solid Earth 124:1072–1083. https://doi.org/10.1029/2018JB016454],
    [Belousov A, Belousova M, Nechayev A (2013) Video observations inside conduits of erupting geysers in Kamchatka, Russia, and their geological framework: implications for the geyser mechanism. Geologyy 41:387–390],
    [Bryan TS (2005) Geysers: what they are and how they work, 2nd edn. Mountain Press Publishing,],
    [Dobson PF, Kneafsey TJ, Hulen J, Simmons A (2003) Porosity, permeability, and fluid flow in the Yellowstone geothermal system, Wyoming. J Volcanol Geotherm Res 123:313–324],
    [Eibl EPS, Hainzl S, Vesely NIK et al (2020) Eruption interval monitoring at Strokkur Geyser, Iceland. Geophys Res Lett 47:e2019GL085266. https://doi.org/10.1029/2019GL085266],
    [Gouveia FJ, Friedmann SJ (2006) Timing and prediction of CO2 eruptions form Crystal Geyser, Utah.https://doi.org/10.2172/897988],
    [Hurwitz S et al (2020) Yellowstone’s Old Faithful Geyser shut down by a severe thirteenth century drought. Geophys. Res. Lett. 47, e2020GL089871.],
    [Hurwitz S, Kumar A, Taylor R, Heasler H (2008) Climate-induced variations of geyser periodicity in Yellowstone National Park, USA. Geology 36:451–454],
    [Hurwitz S, Sohn RA, Luttrell K, Manga M (2014) Triggering and modulation of geyser eruptions in Yellowstone National Park by earthquakes, earth tides, and weather. J Geophys Res Solid Earth 119:1718–1737],
    [Hurwitz S, Clor LE, McCleskey RB, Nordstrom DK, Hunt AG, Evans WC (2016) Dissolved gases in hydrothermal and geyser eruptions at Yellowstone. Geology 44:235–238],
    [Hurwitz S, Manga M (2017) The fascinating and complex dynamics of geyser eruptions. Ann. Rev Earth Planet Sci 45:31–59.https://doi.org/10.1146/annurev-earth-063016-015605],
    [Husen S, Taylor R, Smith RB, Heasler H (2004) Changes in geyser eruption behavior and remotely triggered seismicity in Yellowstone National Park induced by the 2002 M 7.9 Denali fault earthquake. Geology 32:537–540],
    [Hutchinson RA (1985) Hydrothermal changes in the upper Geyser Basin, Yellowstone National Park, after the 1983 Borah Peak, Idaho, earthquake. In Stein RS, Bucknam RC, USGS Open File Report 85-0290A:612–624],
    [Hutchinson RA, Westphal JA, Kieffer SW (1997) In situ observations of Old Faithful Geyser. Geology 25:875–878],
    [Ingebritsen SE, Rojstaczer S (1993) Controls of geyser periodicity. Science 262:889–892],
    [Ingebritsen SE, Rojstaczer S (1996) Geyser periodicity and the response of geysers to deformation. J Geophys Res 101:21891–21905],
    [Ingebritsen SE, Sanford WE, Neuzil C (2006) Groundwater in geologic processes, 2nd edn. Cambridge Univ Press, 341 pp],
    [Karlstrom L, Hurwitz S, Sohn R, Vandemeulebrouck J, Murphy F, Rudolph ML et al (2013) Erup- tions at Lone Star Geyser, Yellowstone National Park, USA: 1. Energetics and eruption dynamics. J Geophys Res Solid Earth 118:4048–4062. https://doi.org/10.1002/jgrb.50251],
    [Kieffer SW (1989) Geologic nozzles. Rev Geophys 27:3–38],
    [Ladd B, Ryan MC (2016) Can CO2 trigger a thermal geyser eruption? Geology 44:307–310],
    [Lloyd BF (1975) Geology of Whakarewarewa hot springs. Wellington NZ Government Printing],
    [Manga M, Brodsky EE (2006) Seismic triggering of eruptions in the far-field: volcanoes and geysers. Ann Rev Earth Planet Sci 34:263–291],
    [Marler GD (1964) Effects of the Hebgen Lake earthquake of August 27, 1959, on the hot spring of the Firehole Geysers basins, Yellowstone National Park. US Geol Surv Prof Paper 435-Q:185–197],
    [Munoz-Saez C, Manga M, Hurwitz S, Rudolph ML, Namiki A, Wang CY et al (2015a) Dynamics within geyser conduits, and sensitivity to environmental perturbations: insights from a periodic geyser in the El Tatio geyser field, Atacama Desert, Chile. J Volcanol Geoth Res 292:41–55. https://doi.org/10.1016/j.jvolgeores.2015.01.002],
    [Munoz-Saez C, Namiki A, Manga M (2015b) Geyser eruption intervals and interactions: examples from el Tatio, Atacama, Chile. J Geophys Res Solid Earth 120:7490–7507. https://doi.org/10.1002/2015JB012364],
    [Nicholl MW, Wheatcraft SW, Tyler SW (1994) Is old faithful a strange attractor? J Geophys Res 99:4495–4503],
    [Reed MH et al. (2021) The 2018 reawakening and eruption dynamics of Steamboat Geyser, the world’s tallest active geyser. Proc Nat Acad Sci 118: e2020943118],
    [Rinehart JS (1972a) Fluctuations in geyser activity caused by variations in Earth tidal forces, barometric pressure, and tectonic stress. J Geophys Res 77:342–350],
    [Rinehart JS (1972b) 18.6 year tide regulates geyser activity. Science 177:346–347],
    [Rinehart JS, Murphy A (1969) Observations on pre- and post-earthquake performance of old faithful Geyser. J Geophys Res 74:574–575],
    [Rojstaczer S, Galloway DL, Ingebritsen SE, Rubin DM (2003) Variability in geyser eruptive timing and its causes: Yellowstone National Park. Geophys Res Lett 30:1953. https://doi.org/10.1029/2003GL-17853],
    [Rudolph ML, Manga M, Hurwitz S, Johnston M, Karlstrom L, Wang CY et al (2012) Mechanics of old faithful Geyser, Calistoga, California. Geophys Res Lett 39:L24308. https://doi.org/10.1029/2012GL054012],
    [Sin-Mei Wu, Kevin M. Ward, Jamie Farrell, Fan-Chi Lin, Marianne Karplus, Robert B. Smith (2017) Anatomy of Old Faithful From Subsurface Seismic Imaging of the Yellowstone Upper Geyser Basin. Geophysical Research Letters 44 (20):10,240-10,247],
    [Silver PG, Valette-Silver NJ (1992) Detection of hydrothermal precursors to large Northern California earthquakes. Science 257:1363–1368. https://doi.org/10.1126/science.257.5075.1363],
    [Steinberg GS, Merzhanov AG, Steinberg AS (1982a) Geyser process: theory, modeling and field experiment, Part 2. A laboratory models of a geyser. Mod Geol 8:61–74],
    [Steinberg GS, Merzhanov AG, Steinberg AS (1982b) Geyser process: theory, modeling and field experiment, Part 3. On metastability of water in geysers. Mod Geol 8:75–78],
    [Steinberg GS, Merzhanov AG, Steinberg AS (1982c) Geyser process: theory, modeling and field experiment, Part 4. On seismic influence on geyser regime. Mod Geol 8:79–86],
    [Shteinberg AS (1999) An experimental study of geyser eruption periodicity. Doklady Phys 44:305–],
    [Vandemeulebrouck J, Roux P, Cros E (2013) The plumbing of old faithful Geyser revealed by hydrothermal tremor. Geophys Res Lett 40:1989–1993. https://doi.org/10.1002/grl.50422],
    [Vandemeulebrouck J, Sohn RA, Rudolph ML, Hurwitz S, Manga M, Johnston MJ et al (2014) Eruptions at Lone Star Geyser, Yellowstone National Park, USA: 2. Constraints on subsurface dynamics. J Geophys Res Solid Earth 119:8688–8707. https://doi.org/10.1002/2014JB011526],
    [White DE (1967) Some principles of geyser activity, mainly from Steamboat Springs, Nevada. Am J Sci 265:641–684],
    [Wicks CW, Dzurisin D, Lowenstern JB, Svarc J (2020) Magma intrusion and volatile ascent beneath Norris Geyser Basin, Yellowstone National Park. J Geophys Res 125:e2019JB018208. 10.1029/],
  )
  grid(
    columns: (2.1em, 1fr), column-gutter: 0.45em, row-gutter: 0.45em,
    ..refs.enumerate().map(pair => {
      let (i, r) = pair
      (align(left + top, [#("[" + str(i + 1) + "]")]), align(left + top, r))
    }).flatten(),
  )
})
