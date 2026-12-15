# Plan des salles — MV

- Généré à partir du plan (moodboard + map.af). `MAP_salles.png` : salles assemblées avec les contours du plan par-dessus. `_world.tscn` : scène qui assemble toutes les salles.
- Une case standard du plan = 1 écran (30 × 17 tuiles). Une salle peut regrouper plusieurs cases : elles sont **ouvertes entre elles** (les côtés partagés ne comptent pas). Chaque salle est placée exactement sur ses cases (vérifié).
- **Grille commune** : chaque salle a une origine globale (en tuiles). Une porte est calculée une seule fois pour les 2 salles qu'elle relie (4 tuiles) : `y` = rangée du bas de l'ouverture, `x` = colonne centrale, en coordonnées globales.

Gates : 🔑 clé · ⚡ pierre électrique · 🔥 boule de feu · 🦘 double saut · 🧊 bottes de glace · 🪝 grappin · 🗼 3 tours activées


## 00_dungeon — Donjon magique (hub, violet)
| Salle | Cases | Origine (tuiles) | Taille | Portes | Notes |
|---|---|---|---|---|---|
| 01 | 1 | 272, 225 | 30 × 68 | gauche → water/06 (y=239), droite → dungeon/02 (y=256), gauche → dungeon/12 (y=290), bas → hell/01 (x=287), droite → dungeon/03 (y=239) | Hub vertical (ta salle) · **pierre électrique** · porte des Enfers (🗼 3 tours) |
| 02 | 3 | 306, 231 | 68 × 42 | gauche → dungeon/03 (y=244), droite → dungeon/04 (y=250), bas → hell/11 (x=355), gauche → dungeon/01 (y=256) | Grande salle : case 02 + les 2 cases sans numéro au-dessus/à droite |
| 03 | 1 | 300, 234 | 20 × 14 | droite → dungeon/02 (y=244), gauche → dungeon/01 (y=239) | Fine case collée à la 01 |
| 04 | 1 | 376, 231 | 36 × 23 | haut → dungeon/06 (x=394), gauche → dungeon/02 (y=250), droite → dungeon/05 (y=250) |  |
| 05 | 1 | 415, 231 | 36 × 23 | gauche → dungeon/04 (y=250), droite → forest/01 (y=249) | → forêt : ⚡ pierres électriques |
| 06 | 1 | 376, 207 | 36 × 24 | haut → dungeon/07 (x=394), bas → dungeon/04 (x=394) |  |
| 07 | 1 | 376, 185 | 36 × 23 | droite → dungeon/08 (y=204), bas → dungeon/06 (x=394), gauche → dungeon/09 (y=194) |  |
| 08 | 1 | 413, 185 | 36 × 23 | haut → forest/09 (x=443), gauche → dungeon/07 (y=204) |  |
| 09 | 2 | 345, 175 | 51 × 23 | haut → towers/tower_1 (x=363), gauche → dungeon/10 (y=194), droite → dungeon/07 (y=194) | **Serrure** de la tour 1 (🔑) · + petite case en haut à droite |
| 10 | 1 | 306, 181 | 36 × 23 | droite → dungeon/09 (y=194), gauche → dungeon/11 (y=200) |  |
| 11 | 1 | 262, 190 | 35 × 23 | droite → dungeon/10 (y=200) | **Clé** |
| 12 | 1 | 238, 279 | 36 × 23 | gauche → water/01 (y=297), droite → dungeon/01 (y=290), haut → water/06 (x=246) | → eau/01 : 🧊 bottes de glace |

## 01_water — Zone eau (bleu)
| Salle | Cases | Origine (tuiles) | Taille | Portes | Notes |
|---|---|---|---|---|---|
| 01 | 1 | 102, 281 | 131 × 20 | haut → water/02 (x=110), droite → dungeon/12 (y=297), bas → hell/13 (x=123) |  |
| 02 | 1 | 100, 256 | 35 × 23 | haut → water/04 (x=110), droite → water/03 (y=263), bas → water/01 (x=110) |  |
| 03 | 1 | 137, 243 | 36 × 24 | gauche → water/04 (y=252), gauche → water/02 (y=263) |  |
| 04 | 1 | 100, 233 | 35 × 23 | haut → water/07 (x=129), droite → water/03 (y=252), gauche → water/05 (y=250), bas → water/02 (x=110) |  |
| 07 | 5 | 123, 171 | 113 × 60 | haut → towers/tower_3 (x=226), droite → water/06 (y=227), bas → water/04 (x=129) | Pyramide (5 cases ouvertes) · accès tour 3 (🪝) |
| 06 | 1 | 200, 222 | 64 × 23 | gauche → water/07 (y=227), droite → dungeon/01 (y=239), bas → dungeon/12 (x=246) | **Grappin** |
| 05 | 1 | 61, 231 | 35 × 23 | droite → water/04 (y=250) |  |

## 02_forest — Zone forêt (vert)
| Salle | Cases | Origine (tuiles) | Taille | Portes | Notes |
|---|---|---|---|---|---|
| 01 | 1 | 456, 233 | 132 × 20 | haut → forest/07 (x=537), droite → forest/02 (y=238), gauche → dungeon/05 (y=249) |  |
| 02 | 1 | 592, 219 | 36 × 23 | haut → forest/03 (x=599), gauche → forest/01 (y=238) |  |
| 03 | 1 | 569, 196 | 36 × 23 | droite → forest/04 (y=202), bas → forest/02 (x=599) |  |
| 04 | 1 | 608, 183 | 35 × 23 | haut → forest/05 (x=614), gauche → forest/03 (y=202), bas → hell/12 (x=637) | → Enfers/12 : 🔥 boule de feu |
| 05 | 1 | 585, 161 | 35 × 23 | haut → forest/06 (x=594), bas → forest/04 (x=614) |  |
| 06 | 1 | 567, 138 | 36 × 23 | gauche → forest/07 (y=157), bas → forest/05 (x=594), haut → towers/tower_2 (x=579) |  |
| 07 | 1 | 529, 148 | 35 × 23 | haut → forest/10 (x=536), droite → forest/06 (y=157), gauche → forest/08 (y=167), bas → forest/01 (x=537) |  |
| 08 | 1 | 491, 163 | 35 × 23 | droite → forest/07 (y=167), gauche → forest/09 (y=180) | **Double saut** |
| 09 | 1 | 437, 161 | 50 × 23 | droite → forest/08 (y=180), bas → dungeon/08 (x=443) | → donjon/08 : 🦘 double saut |
| 10 | 1 | 509, 125 | 35 × 22 | haut → forest/11 (x=517), bas → forest/07 (x=536) |  |
| 11 | 1 | 500, 102 | 35 × 23 | haut → forest/12 (x=527), bas → forest/10 (x=517) |  |
| 12 | 1 | 516, 64 | 22 × 38 | bas → forest/11 (x=527) |  |

## 03_towers — Tours magiques (brun)
| Salle | Cases | Origine (tuiles) | Taille | Portes | Notes |
|---|---|---|---|---|---|
| tower_1 | 1 | 353, 110 | 21 × 39 | bas → dungeon/09 (x=363) | Boss 1 → **boule de feu** |
| tower_2 | 2 | 568, 64 | 21 × 78 | bas → forest/06 (x=579) | Boss 2 → **bottes de glace** · tour + base verte · 🦘 |
| tower_3 | 1 | 215, 132 | 21 × 40 | bas → water/07 (x=226) | Boss 3 → **objet** |

## 04_hell — Enfers (rouge)
| Salle | Cases | Origine (tuiles) | Taille | Portes | Notes |
|---|---|---|---|---|---|
| 01 | 1 | 271, 387 | 35 × 38 | haut → dungeon/01 (x=287), gauche → hell/10 (y=420), droite → hell/02 (y=420) | Entrée principale (🗼 3 tours) |
| 02 | 1 | 315, 401 | 36 × 23 | droite → hell/03 (y=411), gauche → hell/01 (y=420) |  |
| 03 | 1 | 353, 392 | 36 × 23 | gauche → hell/02 (y=411), bas → hell/04 (x=381) |  |
| 04 | 1 | 366, 415 | 36 × 23 | haut → hell/03 (x=381), bas → hell/05 (x=374) |  |
| 05 | 1 | 347, 438 | 35 × 22 | haut → hell/04 (x=374), gauche → hell/06 (y=456) |  |
| 06 | 1 | 309, 447 | 35 × 23 | gauche → hell/08 (y=454), droite → hell/05 (y=456), bas → hell/07 (x=327) |  |
| 07 | 1 | 298, 469 | 35 × 23 | haut → hell/06 (x=327) | Cul-de-sac |
| 08 | 1 | 264, 435 | 36 × 23 | gauche → hell/09 (y=443), droite → hell/06 (y=454) |  |
| 09 | 1 | 227, 424 | 35 × 23 | haut → hell/10 (x=244), droite → hell/08 (y=443) |  |
| 10 | 1 | 232, 401 | 35 × 23 | droite → hell/01 (y=420), bas → hell/09 (x=244) |  |
| 11 | 1 | 337, 338 | 36 × 23 | haut → dungeon/02 (x=355) | Aperçu depuis donjon/02 |
| 12 | 1 | 611, 289 | 36 × 23 | haut → forest/04 (x=637) | Aperçu depuis forêt/04 |
| 13 | 1 | 106, 367 | 35 × 23 | haut → water/01 (x=123) | Aperçu depuis eau/01 |

## Notes
- Ta salle 01 fait 30 tuiles de large (sa case sur le plan en fait 13) : tout ce qui est à droite de sa colonne sur le plan est décalé de 6 tuiles vers la droite pour ne pas la chevaucher. Tout le reste correspond exactement au plan.
- Les liaisons longues du plan (donjon/01 → Enfers/01, eau/01 → Enfers/13, forêt/04 → Enfers/12, donjon/02 → Enfers/11) sont alignées en colonne ; les salles restent éloignées comme sur le plan.

## Transitions entre salles
- Chaque porte a un nœud `LevelTransition` nommé `to_<zone>_<salle>` (ex. `to_dungeon_02`, `to_water_06`, `to_towers_tower_1`, `to_hell_11`).
- `target_area_name` = le nom de la transition jumelle dans la salle d'arrivée (`to_<salle de départ>`) : chaque porte a sa jumelle, vérifié automatiquement.
- Position : bas de l'ouverture pour les portes gauche/droite (`size = 4`), bord haut/bas de la scène pour les portes du plafond/du sol.
- Chaque salle a un `LevelBounds` à sa taille exacte (bords de la scène).
- `to_hell_01` dans donjon/01 est posée mais inaccessible tant que le sol n'est pas ouvert (verrou des 3 tours).
- Liste complète : `assets/_sources/transitions_spec.json`.
