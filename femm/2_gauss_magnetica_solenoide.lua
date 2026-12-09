-- ============================================================
-- Maquinas Electricas - Ing. Francklin Sanchez
-- Universidad de las Fuerzas Armadas ESPE
-- Texto guia, capitulo 1. Segunda ley (Gauss magnetica): por donde sale el flujo de un solenoide
-- Programa: FEMM 4.2 (https://www.femm.info)
-- Uso: en FEMM, File > Open Lua Script y elegir este archivo.
--      Los resultados salen en la consola de Lua.
-- ============================================================
-- Solenoide con nucleo de aire (segunda ley)
newdocument(0)                                   -- 0 = magnetica
mi_probdef(0, "centimeters", "axi", 1e-8, 0, 30) -- axisimetrico: r horizontal, z vertical
mi_addmaterial("Aire",  1, 1, 0, 0, 0,  0, 0, 1, 0, 0, 0)
mi_addmaterial("Cobre", 1, 1, 0, 0, 58, 0, 0, 1, 0, 0, 0)
mi_addcircprop("Bobina", 1.5, 1)                 -- 1,5 A en serie
mi_drawrectangle(2.0,-15, 2.2,15)                -- seccion del devanado
mi_drawline(0,-25, 30,-25); mi_drawline(30,-25, 30,25); mi_drawline(30,25, 0,25)
mi_addboundprop("A=0", 0, 0, 0, 0, 0, 0, 0, 0, 0)
mi_drawline(0,-100, 0,100)                       -- eje de simetria
mi_drawarc(0,-100, 0,100, 180, 1)                -- frontera lejana
mi_selectarcsegment(100,0); mi_setarcsegmentprop(1, "A=0", 0, 0); mi_clearselected()
function bloque(x, y, mat, h, circ, n)
  mi_addblocklabel(x, y); mi_selectlabel(x, y)
  if h == 0 then mi_setblockprop(mat, 1, 0, circ, 0, 0, n)
  else mi_setblockprop(mat, 0, h, circ, 0, 0, n) end
  mi_clearselected()
end
bloque(2.1, 0, "Cobre", 0.1, "Bobina", 600)      -- 600 espiras
bloque(8, 10, "Aire", 0.25, "", 0);  bloque(50, 50, "Aire", 0, "", 0)
mi_saveas("solenoide.fem")
mi_analyze(1);  mi_loadsolution()
A, Br, Bz = mo_getpointvalues(0.001, 0);  print("B en el centro =", Bz)
-- flujo de B a traves de cada parte de la superficie cerrada
function flujo(r1,z1, r2,z2)
  mo_clearcontour(); mo_addcontour(r1,z1); mo_addcontour(r2,z2)
  return mo_lineintegral(0)
end
print("tapa inferior =", flujo(0,0, 1.5,0))
print("cara lateral  =", flujo(1.5,0, 1.5,20))
print("tapa superior =", flujo(1.5,20, 0,20))
mo_clearcontour()
mo_addcontour(0,0); mo_addcontour(1.5,0); mo_addcontour(1.5,20); mo_addcontour(0,20)
print("superficie cerrada =", mo_lineintegral(0))
