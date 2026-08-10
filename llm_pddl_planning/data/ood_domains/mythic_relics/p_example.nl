You are tasked with transporting mythical relics using mythical creatures such as wyrms and gryphons in a fantasy-themed logistics domain.

Initially:
- There are 15 relics: myth_obj11, myth_obj12, myth_obj13, myth_obj21, myth_obj22, myth_obj23, myth_obj31, myth_obj32, myth_obj33, myth_obj41, myth_obj42, myth_obj43, myth_obj51, myth_obj52, and myth_obj53.
- There are 5 wyrms: myth_tru1, myth_tru2, myth_tru3, myth_tru4, and myth_tru5.
- There are 5 kingdoms, each with a corresponding sanctum and aerie: myth_cit1 with myth_pos1 and myth_apt1, myth_cit2 with myth_pos2 and myth_apt2, myth_cit3 with myth_pos3 and myth_apt3, myth_cit4 with myth_pos4 and myth_apt4, and myth_cit5 with myth_pos5 and myth_apt5.
- There are 2 gryphons: myth_apn1 and myth_apn2.
- Gryphon myth_apn1 is at sanctum myth_apt2, and gryphon myth_apn2 is at sanctum myth_apt1.
- Wyrm myth_tru1 is at sanctum myth_pos1 with relics myth_obj11, myth_obj12, and myth_obj13.
- Wyrm myth_tru2 is at sanctum myth_pos2 with relics myth_obj21, myth_obj22, and myth_obj23.
- Wyrm myth_tru3 is at sanctum myth_pos3 with relics myth_obj31, myth_obj32, and myth_obj33.
- Wyrm myth_tru4 is at sanctum myth_pos4 with relics myth_obj41, myth_obj42, and myth_obj43.
- Wyrm myth_tru5 is at sanctum myth_pos5 with relics myth_obj51, myth_obj52, and myth_obj53.
- Each sanctum and aerie is within its corresponding kingdom, e.g., myth_pos1 and myth_apt1 are within myth_cit1.

Your goal is to achieve the following configuration:
- Relic myth_obj31 is at sanctum myth_apt4.
- Relic myth_obj22 is at sanctum myth_apt2.
- Relic myth_obj42 is at sanctum myth_apt4.
- Relic myth_obj53 is at sanctum myth_apt3.
- Relic myth_obj12 remains at sanctum myth_pos1.
- Relic myth_obj32 is at sanctum myth_apt1.
- Relic myth_obj43 is at sanctum myth_apt3.
- Relic myth_obj52 is at sanctum myth_apt1.
- Relic myth_obj51 is at sanctum myth_apt3.
- Relic myth_obj21 is at sanctum myth_apt4.
- Relic myth_obj11 is at sanctum myth_pos3.
- Relic myth_obj23 is at sanctum myth_pos4.
- Relic myth_obj33 is at sanctum myth_pos3.
- Relic myth_obj13 is at sanctum myth_apt3.
- Relic myth_obj41 is at sanctum myth_pos1.

To accomplish these goals, you can bind relics to wyrms, load relics onto gryphons, unbind relics from wyrms, unload relics from gryphons, move wyrms between sanctums within the same kingdom, and fly gryphons between aeries.