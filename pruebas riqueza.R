
patata <- Datos_año %>%
  select(name, year)

patata2 <- patata %>% 
  group_by(name, year)


riq <- patata %>%
  group_by(year) %>% 
  count(name)

riq2 <- riq %>% 
  select(year, name)

riq3 <- riq2 %>% 
  mutate(as.factor(year))

riq_fin <- riq3 %>% 
  group_by(year) %>% 
  count(as.factor(year))

riq_final <- riq_fin %>% 
  select(year, n)


##Riqueza cada año

riq_92 <- patata %>%
  filter(year == "1992") %>% 
  count(name)
  
riq_93 <- patata %>% 
  filter(year == "1993") %>% 
  count(name)

riq_94 <-patata %>% 
  filter(year == "1994") %>% 
  count(name)

riq_95 <- patata %>% 
  filter(year == "1995") %>% 
  count(name)

riq_96 <- patata %>% 
  filter(year == "1996") %>% 
  count(name)

riq_97 <- patata %>% 
  filter(year == "1997") %>% 
  count(name)

riq_98 <- patata %>% 
  filter(year == "1998") %>% 
  count(name)

riq_99 <- patata %>% 
  filter(year == "1999") %>% 
  count(name)

riq_00 <- patata %>% 
  filter(year == "2000") %>% 
  count(name)

riq_01 <- patata %>% 
  filter(year == "2001") %>% 
  count(name)

riq_02 <- patata %>% 
  filter(year == "2002") %>% 
  count(name)

riq_03 <- patata %>% 
  filter(year == "2003") %>% 
  count(name)

riq_04 <- patata %>% 
  filter(year == "2004") %>% 
  count(name)

riq_05 <- patata %>% 
  filter(year == "2005") %>% 
  count(name)

riq_06 <- patata %>% 
  filter(year == "2006") %>% 
  count(name)

riq_07 <- patata %>% 
  filter(year == "2007") %>% 
  count(name)

riq_08 <- patata %>% 
  filter(year == "2008") %>% 
  count(name)

riq_09 <- patata %>% 
  filter(year == "2009") %>% 
  count(name)












