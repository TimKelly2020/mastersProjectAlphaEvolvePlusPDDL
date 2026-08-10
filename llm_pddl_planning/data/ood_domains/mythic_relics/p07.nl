You are tasked with transporting mythical relics using mythical creatures such as wyrms and gryphons in a fantasy-themed logistics domain.

Initially:
- There are six relics: myth_obj11, myth_obj12, myth_obj13, myth_obj21, myth_obj22, and myth_obj23.
- There are two wyrms: myth_tru1 and myth_tru2.
- There are two kingdoms: myth_cit1 and myth_cit2, each with their sanctums and aeries.
- The sanctums are myth_pos1, myth_apt1, myth_pos2, and myth_apt2.
- The aeries are myth_apt1 and myth_apt2.
- There is one gryphon: myth_apn1, which is at myth_apt1.
- Wyrm myth_tru1 is at sanctum myth_pos1, along with relics myth_obj11, myth_obj12, and myth_obj13.
- Wyrm myth_tru2 is at sanctum myth_pos2, along with relics myth_obj21, myth_obj22, and myth_obj23.
- Sanctum myth_pos1 and aerie myth_apt1 are in kingdom myth_cit1.
- Sanctum myth_pos2 and aerie myth_apt2 are in kingdom myth_cit2.

Your goal is to achieve the following configuration:
- Relic myth_obj12 should be at aerie myth_apt2.
- Relic myth_obj23 should be at aerie myth_apt1.
- Relic myth_obj21 should be at aerie myth_apt2.
- Relic myth_obj22 should remain at sanctum myth_pos2.
- Relic myth_obj13 should be moved to sanctum myth_pos2.
- Relic myth_obj11 should be at aerie myth_apt2.

To accomplish this, you can bind relics to wyrms, load relics onto gryphons, unbind relics from wyrms, unload relics from gryphons, move wyrms between sanctums within the same kingdom, and fly gryphons between aeries.