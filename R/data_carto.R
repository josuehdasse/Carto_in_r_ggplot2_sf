# Chargement des données couches essentiels au bon fonctionnement du projet

prefectures <- st_read("../data/carto/Frontieres Administratives/Adm1/RCA_adm1.shp")
sous_prefectures <- st_read("../data/carto/Frontieres Administratives/Adm2/RCA_adm2.shp")
communes <- st_read("../data/carto/Frontieres Administratives/Adm3/RCA_adm3.shp")
aeroports <- st_read("../data/carto/Frontieres Administratives/Adm3/RCA_adm3.shp")

points_eaux <- st_read("../data/carto/points_d'eaux/points_d'eaux.shp")
rivieres <- st_read("../data/carto/Rivieres/RCA_Rivieres.shp")
routes <- st_read("../data/carto/Routes/RCA_Routes.shp")
villes_villages <- st_read("../data/carto/Villages et villes/RCA_villes.shp")

# Données des pays (inclus dans R)
pays_monde <- countries50

# options sur les pages
options_pages <- list(
  a4 = list(
    min_taille = 210,
    max_taille = 297
  ),
  a6 = list(
    min_taille = 105,
    max_taille = 148
  ),
  a5 = list(
    min_taille = 148,
    max_taille = 210
  ),
  a3 = list(
    min_taille = 297,
    max_taille = 420
  ),
  a2 = list(
    min_taille = 420,
    max_taille = 594
  ),
  a1 = list(
    min_taille = 594,
    max_taille = 841
  ),
  a0 = list(
    min_taille = 841,
    max_taille = 1189
  ),
  b6 = list(
    min_taille = 125,
    max_taille = 176
  ),
  b5 = list(
    min_taille = 176,
    max_taille = 250
  ),
  b4 = list(
    min_taille = 250,
    max_taille = 353
  ),
  b3 = list(
    min_taille = 353,
    max_taille = 500
  ),
  b2 = list(
    min_taille = 500,
    max_taille = 707
  ),
  b1 = list(
    min_taille = 707,
    max_taille = 1000
  ),
  b0 = list(
    min_taille = 1000,
    max_taille = 1414
  ),
  legal = list(
    min_taille = 215,
    max_taille = 355
  ),
  letter = list(
    min_taille = 215,
    max_taille = 279
  ),
  ainsi_a = list(
    min_taille = 215.400,
    max_taille = 279.900
  ),
  ainsi_b = list(
    min_taille = 279.400,
    max_taille = 431.800
  ),
  ainsi_c = list(
    min_taille = 431.800,
    max_taille = 558.800
  ),
  ainsi_d = list(
    min_taille = 558.800,
    max_taille = 863.600
  ),
  ainsi_e = list(
    min_taille = 863.600,
    max_taille = 1117.600
  ),
  arch_a = list(
    min_taille = 228.600,
    max_taille = 304.800
  ),
  arch_b = list(
    min_taille = 304.800,
    max_taille = 457.200
  ),
  arch_c = list(
    min_taille = 457.200,
    max_taille = 609.600
  ),
  arch_d = list(
    min_taille = 609.600,
    max_taille = 914.400
  ),
  arch_e = list(
    min_taille = 914.400,
    max_taille = 1219.200
  ),
  arch_e1 = list(
    min_taille = 762,
    max_taille = 1066.800
  ),
  arch_e2 = list(
    min_taille = 660.800,
    max_taille = 965.600
  ),
  arch_e3 = list(
    min_taille = 686.800,
    max_taille = 991.600
  ),
  format_16_9 = list(
    min_taille = 91.440,
    max_taille = 162.560
  ),
  format_16_10 = list(
    min_taille = 67.733,
    max_taille = 103.373
  ),
  format_4_3 = list(
    min_taille = 65.024,
    max_taille = 86.699
  )
)



# Liste des modes de fusion des couches
liste_mode_fusion <- list(
  # Standards
  "Normal" = "over",
  "Produit" = "multiply",
  "Ecran" = "screen",
  "Superposition" = "overlay",
  "Assombrir" = "darken",
  "Eclaircir" = "lighten",
  "Densité de couleur -" = "color_dodge",
  "Densité de couleur +" = "color_burn",
  "Lumière crue" = "hard_light",
  "Lumière tamisée" = "soft_light",
  "Différence" = "difference",
  "Exclusion" = "exclusion",

  # basés sur le HSL
  "Teinte" = "hue",
  "Saturation" = "saturation",
  "Couleur" = "color",
  "luminosité" = "luminosity",

  # modes avancées (moins courants)
  "Au dessus" = "atop",
  "Destination dans" = "dest_in",
  "Destination hors" = "dest_out",
  "Effacer" = "clear",
  "Source" = "source",
  "Dans" = "in",
  "Hors" = "out",
  "Ou exclusif" = "xor",
  "Addition" = "add",
  "Saturer" = "saturate"
)
