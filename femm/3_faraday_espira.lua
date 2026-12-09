-- ============================================================
-- Maquinas Electricas - Ing. Francklin Sanchez
-- Universidad de las Fuerzas Armadas ESPE
-- Texto guia, capitulo 1. Tercera ley (Faraday): tension inducida en una espira junto a un conductor
-- Programa: FEMM 4.2 (https://www.femm.info)
-- Uso: en FEMM, File > Open Lua Script y elegir este archivo.
--      Los resultados salen en la consola de Lua.
-- ============================================================
-- Espira junto a un conductor con corriente alterna (tercera ley)
newdocument(0)
mi_probdef(60, "centimeters", "planar", 1e-8, 50, 30)  -- 60 Hz, profundidad 50 cm
mi_addmaterial("Aire",  1, 1, 0, 0, 0,  0, 0, 1, 0, 0, 0)
mi_addmaterial("Cobre", 1, 1, 0, 0, 58, 0, 0, 1, 0, 0, 0)
mi_addcircprop("Linea",  141.421356, 1)          -- amplitud: 100 A eficaces
mi_addcircprop("Espira", 0, 1)                   -- espira abierta: corriente 0
mi_addboundprop("A=0", 0, 0, 0, 0, 0, 0, 0, 0, 0)
function circulo(x, r)
  mi_drawarc(x+r,0, x-r,0, 180, 1); mi_drawarc(x-r,0, x+r,0, 180, 1)
end
circulo(0, 0.2); circulo(5, 0.1); circulo(15, 0.1); circulo(0, 50)
mi_selectarcsegment(0,50); mi_selectarcsegment(0,-50)
mi_setarcsegmentprop(1, "A=0", 0, 0); mi_clearselected()
mi_drawrectangle(-6,-10, 28,10)                  -- zona de malla fina
function bloque(x, y, mat, h, circ, n)
  mi_addblocklabel(x, y); mi_selectlabel(x, y)
  if h == 0 then mi_setblockprop(mat, 1, 0, circ, 0, 0, n)
  else mi_setblockprop(mat, 0, h, circ, 0, 0, n) end
  mi_clearselected()
end
bloque(0, 0, "Cobre", 0.04, "Linea", 1)
bloque(5, 0, "Cobre", 0.03, "Espira", 1)         -- lado de ida
bloque(15, 0, "Cobre", 0.03, "Espira", -1)       -- lado de vuelta
bloque(10, 4, "Aire", 0.2, "", 0);  bloque(30, 30, "Aire", 0, "", 0)
mi_saveas("espira.fem")
mi_analyze(1);  mi_loadsolution()
i, v, lambda = mo_getcircuitproperties("Espira")
print("flujo concatenado (amplitud) =", abs(lambda))
print("tension en la espira: Re =", re(v), " Im =", im(v), " |V| =", abs(v))
A, Bx, By = mo_getpointvalues(10, 0);  print("B a 10 cm (amplitud) =", abs(By))
