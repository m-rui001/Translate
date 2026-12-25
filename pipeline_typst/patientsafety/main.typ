#show "…": it => text(font: "Noto Serif SC", it)
#import "cover_b2.typ": b2cover-page
#import "template.typ": *
#show: book

#b2cover-page()
#title-page()

#set page(numbering: "i")
#counter(page).update(1)
#toc-page()

#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/00_front.typ"

#include "chapters/01_intro.typ"
#include "chapters/02_riskmanager.typ"
#include "chapters/03_humanerror.typ"
#include "chapters/04_future.typ"
#include "chapters/05_safercare.typ"
#include "chapters/06_patients.typ"
#include "chapters/07_hfe_residents.typ"
#include "chapters/08_world.typ"
#include "chapters/09_infection.typ"
#include "chapters/10_journey.typ"
#include "chapters/11_investigation.typ"
#include "chapters/12_impsci.typ"
#include "chapters/13_icu.typ"
#include "chapters/14_surgery.typ"
#include "chapters/15_emergency.typ"
#include "chapters/16_obstetric.typ"
#include "chapters/17_internal.typ"
#include "chapters/18_oncology.typ"
#include "chapters/19_ortho.typ"
#include "chapters/20_mental.typ"
#include "chapters/21_pediatrics.typ"
#include "chapters/22_radiology.typ"
#include "chapters/23_organ.typ"
#include "chapters/24_lab.typ"
#include "chapters/25_ophthalmology.typ"
#include "chapters/26_primarycare.typ"
#include "chapters/27_complexity.typ"
#include "chapters/28_workflow.typ"
#include "chapters/29_shiftwork.typ"
#include "chapters/30_nontehnical.typ"
#include "chapters/31_medication.typ"
#include "chapters/32_digital.typ"
#include "chapters/33_jocs.typ"
#include "chapters/34_covid.typ"
