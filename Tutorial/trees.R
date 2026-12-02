library(tidyverse)
library(ggplot2)
library(ggtree)

typhimurium<-read.tree("typhimurium.nwk")

ggtree(typhimurium,layout="fan")+
  annotate("text",x=0.0005,y=80,label="P",col="black",size=5)+
  annotate("text",x=0.0005,y=620,label="N",col="black",size=5)+
  geom_treescale(fontsize = 0,width=0.0001,x=-0.0007,offset=45)+
  annotate("text", x = -0.0005,
           y = 0, size=3,label = "10^-4",
           parse = TRUE, vjust = -0.2)+
  theme(plot.margin=grid::unit(c(0,0,0,0), "mm"))

ggsave("typhimurium.eps",width=3.5,height=3.5,dpi=300,device=cairo_ps)


typhi<-read.tree("typhi.nwk")

ggtree(typhi,layout="fan")+
  annotate("text",x=0.0009,y=40,label="P",col="black",size=4)+
  annotate("text",x=0.0009,y=160,label="N",col="black",size=4)+
  geom_treescale(fontsize = 0,width=0.0001,
                 x=-0.002,offset=45)+
  annotate("text", x = -0.0018,
           y = 0, size=3,label = "10^-4",
           parse = TRUE, vjust = -0.2)+
  theme(plot.margin=grid::unit(c(0,0,0,0), "mm"))
ggsave("typhi.eps",width=3.5,height=3.5,dpi=300,device=cairo_ps)
