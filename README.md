# Media Organizer

Organise une collection de films et de séries stockée sur disque : scan des
dossiers, récupération automatique des affiches, synopsis et genres via TMDB,
tri, lecteur vidéo intégré et sous-titres cherchés en ligne.

Quatre onglets : **Films**, **Séries**, **Jeunesse** et **Découvrir**.

Un seul code source Flutter produit l'application Windows (`.exe`) et
Android (`.apk`). La compilation est faite par GitHub Actions.

## Clé TMDB

C'est la source principale, et la seule qui rende titres et synopsis
directement en français. Elle est gratuite :

1. Créer un compte sur themoviedb.org
2. Paramètres → API → demander une clé, usage personnel
3. La coller dans Réglages → Métadonnées, ou suivre le lien proposé

Sans elle, seule TVmaze répond, et uniquement pour les séries.

## L'onglet Jeunesse

Un titre y est classé automatiquement quand il relève de l'animation ou du
familial **et** que sa classification d'âge est tous publics. Les deux
conditions comptent : beaucoup de films d'animation ne sont pas destinés aux
enfants. Chaque fiche permet de corriger ce classement à la main, et ce choix
n'est jamais écrasé par une mise à jour de la fiche.

## Films ou séries

Le scan décide d'après les fichiers : un fichier isolé sans numéro d'épisode
est un film, le reste est une série. La fiche permet de corriger.

## Compiler

Pousser le dossier sur GitHub, l'onglet Actions fait le reste. Les artefacts
`MediaOrganizer-Android` et `MediaOrganizer-Windows` apparaissent en bas de
la page du run.

## Confidentialité

Les vidéos ne quittent jamais l'appareil. Seuls les titres sont envoyés à
TMDB, à TVmaze et, si tu l'actives, à l'assistant IA.
