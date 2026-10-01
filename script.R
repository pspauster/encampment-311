library(tidyverse)
library(mapview)
library(sf)
library(leaflet)
library(webshot)

recent_calls <- read_csv("https://data.cityofnewyork.us/resource/erm2-nwe9.csv?$where=complaint_type=='Encampment'")

filtered <- recent_calls %>% 
  filter(location != "Subway")

map <- filtered %>% st_as_sf(coords = c("longitude", "latitude"), crs=4326) %>% 
  st_transform(4326) %>%  
  leaflet() %>% 
  addProviderTiles(providers$Esri.WorldGrayCanvas) %>% 
  addCircleMarkers(radius = 2,
                   label = ~as.character(created_date))

mapshot(map, "last1000_encampment_calls.html")
