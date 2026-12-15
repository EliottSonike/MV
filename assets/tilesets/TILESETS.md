# Tilesets (16×16)

Physique commune : layer 0 = murs pleins (collision_layer 1), layer 1 = plateformes one-way (collision_layer 2).

| Zone | Ressource | Sources |
|---|---|---|
| 00_dungeon | dungeon.tres | 0 murs · 1 props · 2 plateformes · 3 architecture · 4 bg · **5 forgotten** |
| 01_water | water.tres | 0-4 château **bleu** (01_water/castle) · 5 forgotten (bleu) |
| 02_forest | forest.tres | 0 ground_fantasy · 1 ground_mossy · 2 forgotten · 3 plants · 4 bushes · 5 trees · 6 rocks · 7 vines · 8 grass · 9 logs · **10 invisible (mur sans visuel)** |
| 03_towers | towers.tres | 0-4 château **brun** (03_towers/castle) · 5 forgotten (brun) |
| 04_hell | hell.tres | 0-3 château enfers · 4 ground_fantasy · 5 ground_mossy · **6 forgotten (rouge)** |

## Atlas "forgotten" (32×16 tiles, même layout pour toutes les zones)
- Lignes 0-5 : sol herbeux, collines, variantes, mur de pierre → **plein**
- Ligne 6 / 8 (x0-5, x7-9) : haut de murs briques → **plein** ; intérieur sombre x1-4 y9-12, ligne 14 → décor fond
- x11-14 y6-14 : pierre sombre → **fond** (sans collision)
- Planches x16-19 y6 et x17-19 y11 → **one-way**
- Plantes, buissons, braseros, chaîne, rochers → décor
- x19-22 y13 : bloc d'herbe plein, y14-15 eau → décor
- Silhouettes d'arbres blanches → masques à teinter via `modulate`
- Cascade x29-30 → décor

`_commun/` : atlas original non recoloré, template autotile, light_stream.
Sauvegardes des .tres avant ajout : `assets/_sources/backup_avant_ch02/`.

## Forêt « extérieure »
Chaque salle de forêt a : `TileMapLayer` (sol), `Limites` (murs/plafond invisibles, source 10), `Decor` (plantes, buissons, arbres, lianes), `Feuillage` (sprite z 1 : haies latérales + frange de feuilles, `02_forest/rooms/feuillage_XX.png`), `GiantTree`.

## Dungeon Tile Set (source 6 de dungeon.tres / water.tres / towers.tres)
Recoloré par zone (`<zone>/dungeon_set/dungeon_set.png`, original dans `_sources/dungeon_tile_set/`).
- x1-3 y1-3 et x1-3 y5-7 : murs (autotile 3×3) → **plein**
- x5-6 y1-3 : colonne ; x8-13 y1-7 : fond en briques (fenêtre aux yeux, grille ronde) → sans collision
- x1-3 y9-10 : planches → **one-way** ; x5 y9-11 échelle ; tables, panneaux, caisses, clé, coffres, porte, barrières, tonneaux, vases
- chaînes, cage, os, pics (gris / sanglants y14), toiles d'araignée, lames de scie → décor (pas encore de dégâts)

## Cascades / liquides animés (`_commun/cascades/`, dans les 5 tilesets)
Tuiles animées (10 img/s). Une ligne = un liquide ; peindre le bloc entier (3×3 ou 4×4 tuiles), il se répète sans couture.
- `cascades_48` (blocs 3×3) — lignes : 1-4 eau bleue (cascades/remous), 5 lave, 6 sable, 7 eau turquoise, 8 marais, 9 sang, 10 eau sombre
- `cascades_64` (blocs 4×4) — lignes : 1 vagues bleues, 2 turquoise, 3 lave en colonnes, 4 sable, 5 eau profonde, 6 gris/fumée, 7 acide vert (15 img), 8 sang, 9 lave en couches, 10 eau bleue agitée
Aucune collision (décor). Numéro de source : voir la fin de chaque .tres.
