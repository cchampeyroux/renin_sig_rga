############################
# Projet : indicateurs du risque RGA - Seine-et-Marne (77)
############################

install.packages(c("ggspatial"))
install.packages("prettymapr")

# 0. Packages
library(sf)
library(ggplot2)
library(dplyr)
library(units)
library(tidyr)
library(ggspatial)

# Chargement des données
communes <- st_read("ENPC/RENIN/projet_rga_sig/data/communes-dile-de-france-au-01-janvier.shp")
rga      <- st_make_valid(st_read("ENPC/RENIN/projet_rga_sig/data/AleaRG_2025_77_L93.shp"))
batiments <- st_read("ENPC/RENIN/projet_rga_sig/data/BATIMENT.shp")

# Reprojection en Lambert 93
communes <- st_transform(communes, 2154)
rga      <- st_transform(rga, 2154)
batiments <- st_transform(batiments, 2154)


# Couper au département 77
communes <- communes %>% filter(numdep == "77")
rga      <- st_crop(rga, st_bbox(communes))

# Aire de chaque commune
communes$aire_totale <- st_area(communes)

# Intersection RGA et communes
intersection <- st_intersection(communes %>% select(insee, nomcom, aire_totale), rga)
intersection$aire_rga <- st_area(intersection)

# Indicateur 1 : proportion de surface dans la commune exposée
prop_exposee <- intersection %>%
  st_drop_geometry() %>%
  group_by(insee) %>%
  summarise(aire_rga_totale = sum(aire_rga)) %>%
  na.omit()

communes <- communes %>%
  left_join(prop_exposee, by = "insee") %>%
  mutate(
    aire_rga_totale = if_else(is.na(aire_rga_totale), set_units(0, m^2), aire_rga_totale),
    prop_exposee = as.numeric(aire_rga_totale / aire_totale) * 100
  )

# Carte 1 : proportion exposée par commune
ggplot() +
  geom_sf(data = communes, aes(fill = prop_exposee), color = "white", size = 0.1) +
  scale_fill_gradientn(
    colours = c("white", "orange", "red"),
    name = "% surface exposée"
  ) +
  labs(title = "Part de la surface communale exposée au RGA en Seine-et-Marne (77)") +
  coord_sf(datum = st_crs(communes)) +
  theme_minimal()

#part criticité par commune en moyenne
mean(communes$prop_exposee) 



# Indicateur 2 : criticité par commune (aléa fort et très fort)
criticite <- intersection %>%
  st_drop_geometry() %>%
  mutate(fort = niveau %in% c(3, 4)) %>%
  group_by(insee) %>%
  summarise(
    aire_rga_totale = sum(aire_rga),
    aire_forte      = sum(aire_rga[fort == TRUE])
  ) %>%
  mutate(prop_criticite = as.numeric(aire_forte / aire_rga_totale) * 100)

communes <- communes %>% left_join(criticite %>% select(insee, prop_criticite), by = "insee")

# Carte 2 : criticité par commune
ggplot() +
  geom_sf(data = communes, aes(fill = prop_criticite), color = "white", size = 0.1) +
  scale_fill_gradientn(
    colours = c("white", "#fc8d59", "#d73027"),
    name = "% aléa fort/très fort",
    na.value = "grey90"
  ) +
  labs(title = "Criticité RGA par commune en Seine-et-Marne (77)") +
  coord_sf(datum = st_crs(communes)) +
  theme_minimal()

#part criticité par commune en moyenne
mean(communes$prop_criticite) 




# Indicateur 3 : lié aux bâtiments 

#Garder juste Champs sur Marne sinon trop long
champs <- communes %>%
  filter(insee == 77083)

batiments_champs <- st_intersection(batiments, champs)
rga_champs <- st_intersection(rga, champs)

#Garder juste zones fort et très fort
rga_forte_champs <- rga_champs %>%
  filter(niveau %in% c(3,4))


batiments_champs$en_rga_forte <-
  lengths(st_intersects(batiments_champs, rga_forte_champs)) > 0

#part bati exposé
mean(batiments_champs$en_rga_forte) * 100


# Carte 3 : bati exposé à Champs


ggplot() +
  annotation_map_tile(type = "osm", zoom = 15) +
  geom_sf(data = champs, fill = NA, color = "black") +
  geom_sf(data = rga_forte_champs, fill = "red", alpha = 0.3, color = NA) +
  geom_sf(
    data = batiments_champs,
    aes(color = en_rga_forte),
    size = 0.5
  ) +
  scale_color_manual(
    values = c("FALSE" = "grey60", "TRUE" = "black"),
    name = "Bâtiment exposé"
  ) +
  labs(
    title = "Exposition des bâtiments au RGA",
    subtitle = "Champs-sur-Marne"
  ) +
  theme_minimal()
