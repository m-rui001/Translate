#import "../template.typ": *
#refs-heading()
#let refs = (
  [Aday, L., & Cornelius, L. J. (2006). _Designing and conducting health surveys_ (3rd ed.). San Francisco: Jossey-Bass.],
  [Boutwell, B. B., Beaver, K. M., & Barnes, J. C. (2014). The Association of Parent-Reported Lead Exposure with language skills and externalizing behavioral problems in children. _Journal of Geography & Natural Disasters, 4_(2). doi:10.4172/2167-0587.1000124.],
  [Carlson, B. L. (2008). Fragile families & child wellbeing study: Methodology for constructing mother, father, and couple weights for core telephone public survey data waves 1–4. http://www.fragilefamilies.princeton.edu/documentation/core/weights/const\_ffwgts.pdf. Accessed 14 Feb 2015.],
  [Center for Research on Child Wellbeing. (2008a). Fragile families & child wellbeing study: A brief guide to using the mother, father, and couple replicate weights for core telephone surveys waves 1–4. Princeton University Bendheim-Thoman Center for Research on Child Wellbeing. http://www.fragilefamilies.princeton.edu/documentation/core/weights/\_vti\_cnf/using\_ffwgts\_rev0709.pdf. Accessed 14 Feb 2015.],
  [Center for Research on Child Wellbeing. (2008b). Fragile families & child wellbeing study: Methodology for constructing mother, father, and couple weights for core telephone public survey data waves 1–4. Princeton University Bendheim-Thoman Center for Research on Child Wellbeing. http://www.fragilefamilies.princeton.edu/documentation/core/weights/const\_ffwgts.pdf. Accessed 10 Mar 2015.],
  [Center for Research on Child Wellbeing. (2009a). Fragile families and child wellbeing study restricted use data. http://www.fragilefamilies.princeton.edu/restricted.asp. Princeton University Bendheim-Thoman Center for Research on Child Wellbeing. Accessed 1 Feb 2015.],
  [Center for Research on Child Wellbeing. (2009b). Map of items included in four waves of the fragile families telephone interview. http://www.fragilefamilies.princeton.edu/documentation/core/coreFFqmap.pdf. Princeton University Bendheim-Thoman Center for Research on Child Wellbeing. Accessed 1 Feb 2015.],
  [Center for Research on Child Wellbeing. (2009c). Guide to accessing the fragile families contract data. http://www.fragilefamilies.princeton.edu/documents/restricted\_agreement.pdf. Princeton University Bendheim-Thoman Center for Research on Child Wellbeing. Accessed 16 Feb 2015.],
  [Center for Research on Child Wellbeing. (2011). Data user’s guide for the nine-year follow-up wave of the fragile families and child wellbeing study. http://www.fragilefamilies.princeton.edu/documentation/year9/year9wave\_ff\_public.pdf. Princeton University Bendheim-Thoman Center for Research on Child Wellbeing. Accessed 1 Feb 2015.],
  [Center for Research on Child Wellbeing. (2013). _Genetic component of the fragile families and child wellbeing study: Year 9 DNA file_. Princeton: Bendheim-Thoman Center for Research on Child Wellbeing.],
  [Center for Research on Child Wellbeing. (2015). Fragile families genetic component/DNA restricted use data appendage documentation: 9-year follow-up wave. http://www.fragilefamilies.princeton.edu/documentation/collaborative/genetic/ff\_gen\_9y\_pub1.pdf. Princeton University Bendheim-Thoman Center for Research on Child Wellbeing. Accessed 30 June 2015.],
  [Cherlin, A., Frogner, B., Ribar, D., & Moffitt, R. (2009). Welfare reform in the mid-2000s: How African American and Hispanic families in three cities are faring. _Annals of the American Academy of Political and Social Sciences, 621_, 178–201.],
  [Corman, H., Noonan, K., & Reichman, N. E. (2014). Effects of infant health on family food insecurity: Evidence from two US birth cohort studies. _Social Science & Medicine, 123_, 18–25.],
  [Elder, G. H., Jr. (1985). Perspectives on the life course. In G. H. Elder Jr. (Ed.), _Life course dynamics: Trajectories and transitions. 1968–1980_ (pp. 23–49). Ithaca: Cornell University Press.],
  [Flanagan, K. D., & West, J. (2004). Children born in 2001: First results from the base year of the Early Childhood Longitudinal Study, Birth Cohort (ECLS-B). http://nces.ed.gov/pubSearch/pubsinfo.asp?pubid=2005036. National Center for Education Statistics. Accessed 14 Feb 2015.],
  [Garfinkel, I., McLanahan, S. S., & Hanson, T. L. (1998). A patchwork portrait of non-resident fathers. In I. Garfinkel, S. S. McLanahan, D. Meyer, & J. Seltzer (Eds.), _Fathers under fire: The revolution in child support enforcement_ (pp. 31–60). New York: Russell Sage Foundation.],
  [Geller, A. (2011). Testimony to the New York City Council Committees on General Welfare, Youth Services, Public Safety, Fire and Criminal Justice Services. New York, NY. April 13, 2011.],
  [Graber, J. A., & Brooks-Gunn, J. (1996). Transitions and turning points: Navigating the passage from childhood through adolescence. _Developmental Psychology, 32_(4), 768–776.],
  [Halfon, N., & Forrest, C. B. (2017). The emerging theoretical framework of life course health development. In N. Halfon, C. B. Forrest, R. M. Lerner, & E. Faustman (Eds.), _Handbook of life course health-development science_. Cham: Springer.],
  [Heckman, J. J. (2006). Skill formation and the economics of investing in disadvantaged children. _Science, 312_(5782), 1900–1902.],
  [Holt, E. W., Theall, K. P., & Rabito, F. A. (2013). Individual, housing, and neighborhood correlates of asthma among young urban children. _Journal of Urban Health, 90_(1), 116–129.],
  [Jackson, M., McLanahan, S., & Kiernan, K. (2012). Nativity differences in mothers’ health behaviors a cross-national and longitudinal lens. _The Annals of the American Academy of Political and Social Science, 643_(1), 192–218.],
  [Kimbro, R. T., Brooks-Gunn, J., & McLanahan, S. (2007). Racial and ethnic differentials in overweight and obesity among 3-year-old children. _American Journal of Public Health, 97_(2), 298–305. doi:10.2105/AJPH.2005.080812.],
  [Massey, D. S., & Sampson, R. J. (2009). Introduction: Moynihan Redux: Legacies and Lessons. _Annals of the American Academy of Political and Social Sciences, 621_, 6–27.],
  [McLanahan, S. S. (2009). Fragile families and the reproduction of poverty. _Annals of the American Academy of Political and Social Sciences, 621_, 111–131.],
  [McLanahan, S. S., Garfinkel, I., Mincy, R. B., & Donahue, E. (2010). Introducing the issue. _Future of Children, 20_(2), 3–16.],
  [McLanahan, S. S. (2011). Family instability and complexity after a nonmarital birth: Outcomes for children in fragile families. In M. J. Carlson & P. England (Eds.), _Social class and changing families in an unequal America_ (pp. 108–133). Stanford, CA: Stanford University Press.],
  [McLanahan, S. S., & Sandefur, G. (1994). _Growing up with a single parent: What hurts, what helps_. Cambridge, MA: Harvard University Press.],
  [Mitchell, C., Hobcraft, J., McLanahan, S. S., Siegel, S. R., Berg, A., Brooks-Gunn, J., Garfinkel, I., & Notterman, D. (2014). Social disadvantage, genetic sensitivity, and children’s telomere length. _Proceedings of the National Academy of Sciences, 111_(16), 5944–5949.],
  [Moynihan, D. P. (1965). _The negro family: The case for national action_. Washington, DC: Office of Policy Planning and Research. U.S. Department of Labor.],
  [National Research Council and Institute of Medicine. (2004). _Children’s health, the nation’s wealth: Assessing and improving child health._ Committee on Evaluation of Children’s Health. Board on Children, Youth, and Families, Division of Behavioral and Social Sciences and Education. Washington, DC: The National Academies Press.],
  [Pilkauskas, N. V. (2014). Breastfeeding initiation and duration in coresident grandparent, mother and infant households. _Maternal and Child Health Journal, 18_(8), 1955–1963.],
  [Pilkauskas, N. P., Currie, J. M., & Garfinkel, I. (2012). The great recession, public transfers, and material hardship. _Social Service Review, 86_(3), 401–427.],
  [Razza, R., Martin, A., & Brooks-Gunn, J. (Forthcoming). Are approaches to learning in Kindergarten associated with academic and social competence similarly? _Child & Youth Care Forum._ doi: 10.1007/s10566-015-9307-0.],
  [Reichman, N. E., & Nepomnyaschy, L. (2008). Maternal pre-pregnancy obesity and diagnosis of asthma in offspring at age 3 years. _Maternal and Child Health Journal, 12_, 725–733.],
  [Reichman, N. E., & Teitler, J. O. (2006). Paternal age as a risk factor for low birthweight. _American Journal of Public Health, 96_(5), 862–866. doi:10.2105/AJPH.2005.066324.],
  [Reichman, N. E., Teitler, J. O., Garfinkel, I., & McLanahan, S. S. (2001). Fragile families: Sample and design. _Children and Youth Services Review, 23_(4/5), 303–326.],
  [Rigby, E., Ryan, R. M., & Brooks-Gunn, J. (2007). Child care quality in different state policy contexts. _Journal of Policy Analysis and Management, 26_(4), 887–908.],
  [Sampson, R. J., & Laub, J. H. (1990). Crime and deviance over the life course: The salience of adult social bonds. _American Sociological Review, 55_(5), 766–779.],
  [Smulian, J., Teitler, J., Nepomnyaschy, L., Anath, C., & Reichman, N. (2005). Intrapartum fever and newborn complications. _American Journal of Obstetrics and Gynecology, 193_(6), S193. doi:10.1016/j.ajog.2005.10.782.],
  [Shonkoff, J. P., & Phillips, D. A. (2000). _From neurons to neighborhoods: The science of early child development_. Washington, DC: National Academy Press.],
  [Sorensen, E., Simms, D. R., Mincy, R. Jones, B., Johnson, J., Garrison, P. J., & Garfinkel, I. (2002). _Recommendations on TANF reauthorization from the strengthening fragile families initiative._ Statement before the U.S. House of Representatives Ways and Means Committee, Subcommittee on Human Resources. http://www.urban.org/publications/900508.html. Accessed 18 Dec 2014.],
  [Suglia, S. F., Solnick, S., & Hemenway, D. (2013). Soft drinks consumption is associated with behavior problems in 5-year-olds. _The Journal of Pediatrics, 163_(5), 1323–1328.],
  [United States Department of Education. (2014). Programs: Improving Basic Programs Offered by Local Educational Agencies (Title I, Part A). http://www2.ed.gov/programs/titleiparta/index.html. Accessed 31 Jan 2014.],
  [Wechsler, D. (1981). _Wechsler adult intelligence scale – Revised (WAIS-R manual)_. New York: Harcourt Brace Jovanovich, for the Psychological Corporation.],
  [Wilson, W. J. (1988). _The truly disadvantaged_. Cambridge, MA: Harvard University Press.],
)
#[
#set par(first-line-indent: 0pt, leading: 0.74em, spacing: 0.3em, justify: false)
#grid(columns: (auto, 1fr), column-gutter: 0.45em, row-gutter: 0.42em,
  ..range(refs.len()).map(i => (
    [#text(size: 9.3pt, fill: luma(70), weight: "bold")[[#(i + 1)]]],
    [#text(size: 9.3pt, refs.at(i))]
  )).flatten()
)
]
