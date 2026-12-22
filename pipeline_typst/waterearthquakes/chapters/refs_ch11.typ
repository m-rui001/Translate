#import "../style.typ": *

#heading(level: 2, numbering: none)[参考文献]

#block(above: 0.6em, below: 0.6em, {
  set par(first-line-indent: 0pt, leading: 0.74em, spacing: 0.42em, justify: true)
  set text(size: 8.8pt)
  let refs = (
    [Ambraseys NN (1988) Engineering seismology. Earthq Eng Struct Dyn 17:1–105],
    [Bachrach R, Nur A, Agnon A (2001) Liquefaction and dynamic poroelasticity in soft sediments. J Geophys Res 106:13515–13526],
    [Berrill JB, Davis RO (1985) Energy dissipation and seismic liquefaction in sands: revised model. Soils Found 25:106–118],
    [Brodsky EE, Roeloffs E, Woodcock D et al (2003) A mechanism for sustained water pressure changes induced by distant earthquakes. J Geophys Res 108(108):2390. https://doi.org/10.1029/2002JB002321],
    [Cox SC, van Ballegooy Sjoerd, Rutter HK, Harte DS, Holden C, Gulley AK, Lacrosse V, Manga M (2021) Can artesian groundwater and earthquake-induced aquifer leakage exacerbate the manifestation of liquefaction?. Eng Geo 281:105982],
    [Dief HM (2000) Evaluating the liquefaction potential of soils by the energy method in the centrifuge. PhD dissertation, Case Western Reserve University, Cleveland, OH],
    [Dobry R, Ladd RS, Yokel FY et al (1982) Prediction of pore water pressure buildup and liquefaction of sands during earthquakes by the cyclic strain method. National Bureau of Standards Building Science Series 138, National Bureau of Standards and Technology, Gaithersburg, MD, 150 pp],
    [Figueroa JL, Saada AS, Liang L, Dahisaria NM (1994) Evaluation of soil liquefaction by energy principles. J Geotech Eng ASCE 120:1554–1569],
    [Galli P (2000) New empirical relationships between magnitude and distance for liquefaction. Tectonophysics 324:169–187],
    [Ghosh B, Madabhushi SPG (2003) A numerical investigation into effects of single and multiple frequency earthquake motions. Soil Dyn Earthq Eng 23:691–704],
    [Green RA, Mitchell JK (2004) Energy-based evaluation and remediation of liquefiable soils. In: Yegian M, Kavazanjian E (eds) Geotechnical engineering for transportation projects. ASCE geotechnical special publication, no 126, vol 2, pp 1961–1970],
    [Hazirbaba K, Rathje EM (2004) A comparison between in situ and laboratory measurements of pore water pressure generation. In: 13th world conference on earthquake engineering, paper no 1220, Vancouver],
    [Holzer TL, Tinsley JC, Hank TC (1989) Dynamics of liquefaction during the 1987 Superstition Hills, California, earthquake. Science 244:56–59],
    [Holzer TL, Youd TL (2007) Liquefaction, ground oscillation, and soil deformation at the Wildlife Array, California. Bull Seis Soc Am 97:961–976],
    [Hsu CC, Vucetic M (2004) Volumetric threshold shear strain for cyclic settlement. J Geotech Geoenviron Eng 130:58–70],
    [Hsu CC, Vucetic M (2006) Threshold shear strain for cyclic pore-water pressure in cohesive soils. J Geotech Geoenviron Eng 132:1325–1335],
    [Kokusho T (2007) Liquefaction strengths of poorly-graded and well-graded granular soils inves- tigated by lab tests. In: Pitilakis KD (ed) Earthquake geotechnical engineering. Springer, Dordrecht],
    [Kostadinov MV, Towhata I (2002) Assessment of liquefaction-inducing peak ground velocity and frequency of horizontal ground shaking at onset of phenomenon. Soil Dyn Earthq Eng 22:309–322],
    [Kuribayashi E, Tatsuoka F (1975) Brief review of liquefaction during earthquakes in Japan. Soils Found 15:81–92],
    [Law KT, Cao YL, He GN (1990) An energy approach for assessing seismic liquefaction potential. Can Geotech J 27:320–329],
    [Liang L, Figueroa JL, Saada AS (1995) Liquefaction under random loading: Unit energy approach. J Geotech Eng 121:776–781],
    [Liu-Zeng J, Wang P, Zhang Z et al (2017) Liquefaction in western Sichuan basin during the 2008 Mw7.9 Wenchuan earthquake, China. Tectonophysics 694:214–238. https://doi.org/10.1016/j. tecto.2016.11.001],
    [Marinatos SN (1960) Helice: A submerged town of classical Greece. Archaeology 13:186–193],
    [Midorikawa S, Wakamatsu K (1988) Intensity of earthquake ground motion at liquefied sites. Soils Found 28:73–84],
    [National Research Council (1985) Liquefaction of soils during earthquakes. National Academies Press, Washington, DC],
    [National Research Council (2016) State of the art and practice in the assessment of earthquake- induced soil liquefaction and its consequences. National Academies Press, Washington, DC. https://doi.org/10.17226/23474],
    [Nemat-Nasser S, Shokooh A (1979) A unified approach for densification and liquefaction of cohesionless sands in cyclic loading. Can Geotech J 16:659–678],
    [Obermeir SF (1989) The new Madrid earthquakes: an engineering-geologic interpretation of relic liquefaction features. US Geol Surv Prof Pap 1336-B, 114 pp],
    [Papadopoulos GA, Lefkopulos G (1993) Magnitude-distance relations for liquefaction in soil from earthquakes. Bull Seism Soc Am 83: 925–938],
    [Pitilakis KD (2007) Earthquake geotechnical engineering. Springer, Dordrecht],
    [Popescu R (2002) Finite element assessment of the effects of seismic loading rate on soil liquefaction. Can Geotech J 29:331–334],
    [Roeloffs EA (1998) Persistent water level changes in a well near Parkfield, California, due to local and distant earthquakes. J Geophys Res 103:869–889],
    [Seed HB (1968) Landslides during earthquakes due to soil liquefaction. J Soil Mech Found Div 94:1055–1122],
    [Seed HB, Lee KL (1966) Liquefaction of saturated sands during cyclic loading. J Soil Mech Found Div 92:105–134],
    [Seed HB, Idriss IM (1967) Analysis of soil liquefaction: Niigata earthquake. J Soil Mech Found Div 93:83–108],
    [Seed HB, Idriss IM (1971) Simplified procedure for evaluating soil liquefaction potential. J Soil Mech Found Div 97:1249–1273],
    [Sumita I, Manga M (2008) Suspension rheology under oscillatory shear and its geophysical implications. Earth Planet Sci Lett 269:467–476],
    [Terzaghi K (1925) Erdbaummechanic. Franz Deuticke, Vienna],
    [Terzaghi K, Peck RB, Mesri G (1996) Soil mechanics in engineering practice. Wiley, New York],
    [Tuttle MP, Schweig ES (1996) Recognizing and dating prehistoric liquefaction features: lessons learned in the New Madrid seismic zone, central United States. J Geophys Res 101:6171–6178],
    [van Ballegooy S, Malan P, Lacrosse V et al (2014) Assessment of liquefaction-induced land damage for residential Christchurch. Earthq Spectra 30:31–55],
    [Vucetic M (1994) Cyclic threshold of shear strains in soils. J Geotech Eng 120:2208–2228],
    [Wang C-Y (2007) Liquefaction beyond the near field. Seismo Res Lett 78:512–517],
    [Wang C-Y, Chia Y (2008) Mechanism of water level changes during earthquakes: near field versus intermediate field. Geophys Res Lett 35:L12402. https://doi.org/10.1029/2008GL034227],
    [Wang C-Y, Dreger DS, Wang C-H et al (2003) Field relations among coseismic ground motion, water level change, and liquefaction for the 1999 Chi-Chi (Mw = 7.5) earthquake, Taiwan. Geophys Res Lett 30:1890. https://doi.org/10.1029/2003gl017601],
    [Wang C-Y, Wong A, Dreger DS, Manga M (2006) Liquefaction limit during earthquakes and underground explosions—implications on ground-motion attenuation. Bull Seis Soc Am 96:355–],
    [Wells DL, Coppersmith KJ (1994) New empirical relationships among magnitude, rupture length, rupture width, rupture area, and surface displacement. Bull Seis Soc Am 84:974–1002],
    [Wong A, Wang C-Y (2007) Field relations between the spectral composition of ground motion and hydrological effects during the 1999 Chi-Chi (Taiwan) earthquake. J Geophys Res 112:B10305. https://doi.org/10.1029/2006JB004516],
    [Yoshimi Y, Oh-Oka H (1975) Influence of degree of shear stress reversal on the liquefaction potential of saturated sand. Soils Found (Japan) 15:27–40],
    [Youd TL (1972) Compaction of sands by repeated shear straining. J Soil Mech Found Div Am Soc Civ Eng 98:709–725],
    [Youd TL, Harp EL, Keefer DK, Wilson RC (1985) The Borah Peak, Idaho, earthquake of October 28, 1983—liquefaction. Earthq Spectra 2:71–89],
    [Youd TL, Carter BL (2005) Influence of soil softening and liquefaction on spectral acceleration. J Geotech Geoenviron Eng 131:811–825],
    [Zeghal M, Elgamal AW (1994) Analysis of site liquefaction using earthquake records. J Geotech Eng 120(6):996–1017],
  )
  grid(
    columns: (2.1em, 1fr), column-gutter: 0.45em, row-gutter: 0.45em,
    ..refs.enumerate().map(pair => {
      let (i, r) = pair
      (align(left + top, [#("[" + str(i + 1) + "]")]), align(left + top, r))
    }).flatten(),
  )
})
