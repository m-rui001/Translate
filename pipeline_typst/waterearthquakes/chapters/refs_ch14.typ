#import "../style.typ": *

#heading(level: 2, numbering: none)[参考文献]

#block(above: 0.6em, below: 0.6em, {
  set par(first-line-indent: 0pt, leading: 0.74em, spacing: 0.42em, justify: true)
  set text(size: 8.8pt)
  let refs = (
    [Beaumont C, Berger J (1975) An analysis of tidal strain observations from the United States of America: I. The laterally homogeneous tide. Bull Seismol Soc Am 65(6):1613–1629],
    [Beresnev IA, Johnson PA (1994) Elastic wave stimulation of oil production: a review of methods and results. Geophysics 59:1000–1017],
    [Beresnev IA, Vigil RD, Li W et al (2005) Elastic waves push organic fluids from reservoir rock. Geophys Res Letters 32:L13303. https://doi.org/10.1029/2005GL023123],
    [Breen S, Zhang Z, Wang CY (2020) Shaking water out of sands: an experimental study. Water Resour Res 56: e2020WR028153. https://doi.org/10.1029/2020WR028153],
    [Brodsky EE, Roeloffs E, Woodcock D et al (2003) A mechanism for sustained water pressure changes induced by distant earthquakes. J Geophys Res 108:2390. https://doi.org/10.1029/2002JB002321],
    [Brodsky EE, Prejean SG (2005) New constraints on mechanisms of remotely triggered seismicity at Long Valley Caldera. J Geophys Res 110:B04302. https://doi.org/10.1029/2004JB003211],
    [Camacho A, Lee JK, Hensen BJ, Braun J (2005) Short-lived orogenic cycles and the eclogitization of cold crust by spasmodic hot fluids. Nature 435(7046):1191–1196],
    [Coussot P (1995) Structural similarity and transition from Newtonian to non-Newtonian behavior for clay-water suspensions. Phys Rev Lett 74:3971–3974],
    [Deng W, Cardenas MB (2013) Dynamics and dislodgment from pore constrictions of a trapped nonwetting droplet stimulated by seismic waves. Water Resour Res 49(7):4206–4218],
    [Elkhoury JE, Brodsky EE, Agnew DC (2006) Seismic waves increase permeability. Nature 411:1135–1138],
    [Elkhoury JE, Niemeijer A, Brodsky EE et al (2011) Laboratory observations of permeability enhancement by fluid pressure oscillation of in-situ fractured rock. J Geophys Res 116:B02311. https://doi.org/10.1029/2010JB007759],
    [Faoro I, Elsworth D, Marone C (2012) Permeability evolution during dynamic stressing of dual permeability media. J Geophys Res 117:B01310. https://doi.org/10.1029/2011JB008635],
    [Harrison JC (1974) Cavity and topography effects on the measurement of tilt and strain. EOS Trans Am Geophys Union 56:1151],
    [Hill DP (2008) Dynamic stresses, coulomb failure, and remote triggering. Bull Seism Soc Am 98:66–92],
    [Hill DP, Prejean SG (2007) Dynamic triggering. In: Schubert G (ed) Treatise on geophysics, vol 4, pp 293–320],
    [Husen S, Taylor R, Smith RB et al (2004) Changes in geyser eruption behavior and remotely triggered seismicity in Yellowstone. National park produced by the 2002 M 7.9 Denali fault earthquake Alaska. Geology 32:537–540],
    [Ingebritsen SE, Rojstaczer SA (1993) Controls on geyser periodicity. Science 262:889–892],
    [Ingebritsen SE, Manning CE (2002) Diffuse fluid flux through orogenic belts: implications for the world ocean. Proc Natl Acad Sci USA 99:9113–9116. https://doi.org/10.1073/pnas.132275699],
    [Ingebritsen SE, Manning CE (2010) Permeability of the continental crust: dynamic variations inferred from seismicity and metamorphism. Geofluids 10:193–205],
    [Johnson CW, Fu Y, Bürgmann R (2017) Seasonal water storage, stress modulation, and California seismicity. Science 356(6343):1161–1164],
    [Koizumi N, Lai WC, Kitagawa Y (2004) Comment on “Coseismic hydrological changes associated with dislocation of the September 21, 1999 Chichi earthquake, Taiwan” by Min Lee et al. Geophys Res Lett 31:L13603. https://doi.org/10.1029/2004GL019897],
    [Li W, Vigil RD, Beresnev IA et al (2005) Vibration-induced mobilization of trapped oil ganglia in porous media: experimental validation of a capillary-physics mechanism. J Colloid Interface Sci 289:193–199],
    [Liu W, Manga M (2009) Changes in permeability caused by dynamic stresses in fractured sandstone. Geophys Res Lett 36:L20307],
    [Lupi M, Geiger S, Graham CM (2011) Numerical simulations of seismicity-induced fluid flow in the Tjörnes Fracture Zone, Iceland. J Geophys Res Solid Earth 116(B7):B07101],
    [Manga M, Wang CY (2007) Earthquake hydrology. In: Schubert G (ed) Treatise on geophysics, vol 4, pp 293–320],
    [Manga M, Rowland JC (2009) Response of Alum Rock springs to the October 30, 2007 earthquake and implications for the origin of increased discharge after earthquakes. Geofluids 9:237–250],
    [Manga M, Beresnev I, Brodsky EE et al (2012) Changes in permeability caused by transient stresses: field observations, experiments, and mechanics. Rev Geophys 50:RG2004. https://doi.org/10.1029/2011RG000382],
    [Manga M, Wang CY, Shirzaei M (2016) Increased stream discharge after the 3 September 2016 Mw 5.8 Pawnee. Okla Earthq Geophys Res Lett 43:11588–11594. https://doi.org/10.1002/2016GL071268],
    [Manning CE, Ingebritsen SE (1999) Permeability of the continental crust: the implications of geothermal data and metamorphic system. Rev Geophys 37:127–150],
    [Micklethwaite S, Cox SF (2004) Fault-segment rupture, aftershock-zone fluid flow, and mineral- ization. Geology 32(9):813–816],
    [Mohr CH, Manga M, Wang CY et al (2015) Shaking water out of soil. Geology 43(3):207–210],
    [Mohr CH, Manga M, Wang CY, at al, (2017) Regional changes in streamflow after a megathrust earthquake. Earth Planet Sci Lett 458:418–428],
    [Mogi K, Mochizuki H, Kurokawa Y (1989) Temperature changes in an artesian spring at Usami in the Izu Peninsula (Japan) and their relation to earthquakes. Tectonophysics 159:95–108],
    [Roberts PM (2005) Laboratory observations of altered porous fluid flow behavior in Berea sandstone induced by low-frequency dynamic stress stimulation. Accoustical Phys 51:S140–S148],
    [Roeloffs EA (1998) Persistent water level changes in a well near Parkfield, California, due to local and distant earthquakes. J Geophys Res 103:869–889],
    [Rojstaczer SA, Ingebritsen SE, Hayba DO (2008) Permeability of continental crust influenced by internal and external forcing. Geofluids 8:128–139],
    [Rudolph ML, Manga M (2010) Mud volcano response to the April 4, 2010 El Mayor-Cucapah earthquake. J Geophys Res 115:B12211. https://doi.org/10.1029/2010JB007737],
    [Shirzaei M, Ellsworth WL, Tiampo KF, González PJ, Manga M (2016) Surface uplift and time- dependent seismic hazard due to fluid injection in eastern Texas. Science 353:1416–1419],
    [Shi Z, Hu X, Wang CY (2020) Hydro-mechanical coupling in the shallow crust—insight from groundwater level and satellite radar imagery in a mining area (in review)],
    [Shih DCF (2009) Storage in confined aquifer: spectral analysis of ground-water responses to seismic Rayleigh waves. J Hydrology 374:83–91],
    [Shmonov VM, Vitovtova VM, Zharikov AV (1999) Experimental study of seismic oscillation effect on rock permeability under high temperature and pressure. Int J Rock Mech Mining Sci 36:405–],
    [Sun X, Xiang Y, Shi Z (2018) Estimating the hydraulic parameters of a confined aquifer based on the response of groundwater levels to seismic Rayleigh waves. Geophys J Int 213:919–930],
    [Sun X, Shi Z, Xiang Y (2020) Frequency dependence of in-situ transmissivity estimation of well- aquifer systems from periodic loadings, Water Resources Research (in press)],
    [Velasco AA, Hernandez S, Parsons T et al (2008) Global ubiquity of dynamic earthquake triggering. Nature Geosci 1:375–379],
    [Wang CY (2007) Liquefaction beyond the near field. Seismo Res Lett 78:512–517],
    [Wang CY, Chia Y (2008) Mechanism of water-level changes during earthquakes: near field versus intermediate field. Geophys Res Lett 35:L12402. https://doi.org/10.1029/2008GL034227],
    [Wang CY and Manga M (2010) Earthquakes and water. Springer, Lecture notes in earth sciences, vol 114, 249pp],
    [Wang CY, Manga M, Wang CH et al (2012) Earthquakes and subsurface temperature changes near an active mountain front. Geology 40:119–122],
    [Wang CY, Wang LP, Manga M et al (2013) Basin-scale transport of heat and fluid induced by earthquakes. Geophys Res Lett 40:3893–3897],
    [Wang CY, Manga M, Shirzaei M et al (2017) Induced seismicity in Oklahoma affects shallow groundwater. Seismol Res Lett 88:956–962],
    [Weaver KC, Arnold R, Holden C et al (2020) A probabilistic model of aquifer susceptibility to earthquake-induced groundwater-level changes. Bull Seismol Soc Am 110:1046–1063],
    [Weingarten M, Ge S (2014) Insights into water level response to seismic waves: a 24 year high- fidelity record of global seismicity at Devils Hole. Geophys Res Lett 41:74–80. https://doi.org/10.1002/2013GL058418],
    [Weis P (2015) The dynamic interplay between saline fluid flow and rock permeability in magmatic- hydrothermal systems. Geofluids 15(1–2):350–371],
    [West M, Sanchez JJ, McNutt SR (2005) Periodically triggered seismicity at Mount Wrangell, Alaska, after the Sumatra earthquake. Science 308:1144–1146],
    [Wong A, Wang CY (2007) Field relations between the spectral composition of ground motion and hydrological effects during the 1999 Chi-Chi (Taiwan) earthquake. J Geophys Res 112:B10305. https://doi.org/10.1029/2006JB004516],
    [Yan R, Woith H, Wang R (2014) Groundwater level changes induced by the 2011 Tohoku earthquake in China mainland. Geophys J Int 199:533–548],
    [Zhang H, Shi Z, Wang G et al (2019a) Large earthquake reshapes the groundwater flow system: Insight from the water-level response to Earth tides and atmospheric pressure in a deep well. Water Resour Res 55:4207–4219. https://doi.org/10.1029/2018WR024608],
    [Zhang Y, Wang CY, Fu LY et al (2019b) Unexpected far-field hydrological response to a great earthquake. Earth Planet Sci Lett 519:202–212],
  )
  grid(
    columns: (2.1em, 1fr), column-gutter: 0.45em, row-gutter: 0.45em,
    ..refs.enumerate().map(pair => {
      let (i, r) = pair
      (align(left + top, [#("[" + str(i + 1) + "]")]), align(left + top, r))
    }).flatten(),
  )
})
