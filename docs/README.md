# District 14 documentation

Technická dokumentace aktuální referenční etapy.

## Construction and world

- [Referenční dům a obytná ulice](REFERENCE-HOUSE-AND-STREET.md): naměřené GLB rozměry, vstup, podlaží, schodiště, okna, skla a uliční profil.
- [Architektura světa](WORLD-ARCHITECTURE.md): odpovědnosti modulů, metrický kontrakt a lifecycle scény.
- [Plán řízeného růstu](SETTLEMENT-GROWTH.md): pořadí parcel, ulic a bloků a podmínky pro další rozšíření.
- [Protokol ověření](VERIFICATION-LOG.md): testy, build, deploy a ruční vizuální kontrola.

## Godot remaster

- [Godot Remaster](GODOT-REMASTER.md): samostatný low-poly Godot 4 projekt, jeho rozsah, architektura a hranice ověření.
- Spustitelný projekt: [godot/README.md](../godot/README.md).

## Principy projektu

- jeden dům a jedna ulice jako stavební reference;
- žádné domýšlení rozměrů otvorů nebo dispozic;
- interiér odpovídá skutečné geometrii exteriéru;
- bez interiérového vybavení před schválením konstrukce;
- pouze Free Play / Sandbox.