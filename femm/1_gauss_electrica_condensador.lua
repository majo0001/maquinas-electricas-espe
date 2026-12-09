-- ============================================================
-- Maquinas Electricas - Ing. Francklin Sanchez
-- Universidad de las Fuerzas Armadas ESPE
-- Texto guia, capitulo 1. Primera ley (Gauss electrica): condensador con vidrio y una capa de aire
-- Programa: FEMM 4.2 (https://www.femm.info)
-- Uso: en FEMM, File > Open Lua Script y elegir este archivo.
--      Los resultados salen en la consola de Lua.
-- ============================================================
-- Condensador con vidrio y una capa de aire (primera ley)
newdocument(1)                                   -- 1 = electrostatica
ei_probdef("millimeters", "planar", 1e-8, 200, 30)   -- profundidad 200 mm
ei_addmaterial("Aire",   1, 1, 0)
ei_addmaterial("Vidrio", 6, 6, 0)
ei_addconductorprop("Alta",   2000, 0, 1)        -- placa superior a 2000 V
ei_addconductorprop("Tierra",    0, 0, 1)        -- placa inferior a 0 V
-- placas (y = 0 e y = 4 mm), interfaz vidrio-aire (y = 3 mm) y bordes
ei_drawline(0,0, 200,0);  ei_drawline(0,4, 200,4);  ei_drawline(0,3, 200,3)
ei_drawline(0,0, 0,4);    ei_drawline(200,0, 200,4)
ei_selectsegment(100,4); ei_setsegmentprop("<None>",0,1,0,0,"Alta");   ei_clearselected()
ei_selectsegment(100,0); ei_setsegmentprop("<None>",0,1,0,0,"Tierra"); ei_clearselected()
ei_drawrectangle(-20,-15, 220,20)                -- zona de malla fina
ei_makeABC(7, 300, 100, 2, 0)                    -- frontera abierta
function bloque(x, y, mat, h)
  ei_addblocklabel(x, y); ei_selectlabel(x, y)
  if h == 0 then ei_setblockprop(mat, 1, 0, 0) else ei_setblockprop(mat, 0, h, 0) end
  ei_clearselected()
end
bloque(6, 1.5, "Vidrio", 0.4);  bloque(6, 3.5, "Aire", 0.25)
bloque(-6, 6, "Aire", 0.5);     bloque(-10, 40, "Aire", 0)
ei_saveas("condensador.fee")
ei_analyze(1);  ei_loadsolution()
-- resultados en el centro de cada capa
V, Dx, Dy, Ex, Ey = eo_getpointvalues(100, 1.5);  print("vidrio: D =", Dy, " E =", Ey)
V, Dx, Dy, Ex, Ey = eo_getpointvalues(100, 3.5);  print("aire:   D =", Dy, " E =", Ey)
V = eo_getpointvalues(100, 3);                    print("V en la interfaz =", V)
v, q = eo_getconductorproperties("Alta");          print("Q =", q, "  C =", q/2000)
-- primera ley: flujo de D por un contorno cerrado que rodea la placa superior
eo_addcontour(-5,3.5); eo_addcontour(205,3.5); eo_addcontour(205,10)
eo_addcontour(-5,10);  eo_addcontour(-5,3.5)
print("flujo de D =", eo_lineintegral(1))
