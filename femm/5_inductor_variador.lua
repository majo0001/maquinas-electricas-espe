-- ============================================================
-- Maquinas Electricas - Ing. Francklin Sanchez
-- Universidad de las Fuerzas Armadas ESPE
-- Texto guia, capitulo 1. Elementos finitos: el inductor del variador simulado en FEMM
-- Programa: FEMM 4.2 (https://www.femm.info)
-- Uso: en FEMM, File > Open Lua Script y elegir este archivo.
--      Los resultados salen en la consola de Lua.
-- ============================================================
-- Inductor del variador (ejemplo de entrehierro del capitulo 1)
g  = 0.063     -- entrehierro [cm]
hg = 0.01      -- tamano de la malla en el entrehierro [cm]
ha = 0.15      -- malla en la ventana y en la bobina [cm]
hc = 0.4       -- malla en el hierro [cm]
R  = 40        -- radio de la frontera exterior [cm]
newdocument(0)
mi_probdef(0, "centimeters", "planar", 1e-8, 5, 30)    -- profundidad 5 cm
mi_addmaterial("Aire",   1, 1, 0, 0, 0,  0, 0, 1, 0, 0, 0)
mi_addmaterial("Hierro", 3000, 3000, 0, 0, 0, 0, 0, 1, 0, 0, 0)
mi_addmaterial("Cobre",  1, 1, 0, 0, 58, 0, 0, 1, 0, 0, 0)
mi_addcircprop("Bobina", 20, 1)                       -- 20 A
mi_drawrectangle(0,0, 12.5,12.5)                      -- contorno del nucleo
mi_drawrectangle(5,5, 7.5,7.5)                        -- ventana
yc = 6.25                                             -- entrehierro en la columna derecha
mi_drawline(7.5,yc-g/2, 12.5,yc-g/2);  mi_drawline(7.5,yc+g/2, 12.5,yc+g/2)
mi_drawrectangle(5.1,5.2, 5.9,7.3)                    -- lado de la bobina en la ventana
mi_drawrectangle(-0.9,5.2, -0.1,7.3)                  -- lado de la bobina por fuera
mi_addboundprop("A=0", 0, 0, 0, 0, 0, 0, 0, 0, 0)
mi_drawarc(6.25+R,6.25, 6.25-R,6.25, 180, 2);  mi_drawarc(6.25-R,6.25, 6.25+R,6.25, 180, 2)
mi_selectarcsegment(6.25,6.25+R); mi_selectarcsegment(6.25,6.25-R)
mi_setarcsegmentprop(2, "A=0", 0, 0); mi_clearselected()
function bloque(x, y, mat, h, circ, n)
  mi_addblocklabel(x, y); mi_selectlabel(x, y)
  if h == 0 then mi_setblockprop(mat, 1, 0, circ, 0, 0, n)
  else mi_setblockprop(mat, 0, h, circ, 0, 0, n) end
  mi_clearselected()
end
bloque(2.5, 2.5, "Hierro", hc, "", 0)
bloque(10, yc, "Aire", hg, "", 0)                     -- entrehierro
bloque(6.6, 5.6, "Aire", ha, "", 0)                   -- ventana
bloque(5.5, 6.25, "Cobre", ha, "Bobina", 34)          -- ida: +34 espiras
bloque(-0.5, 6.25, "Cobre", ha, "Bobina", -34)        -- vuelta: -34 espiras
bloque(-2.5, 10, "Aire", 0, "", 0)                    -- aire exterior
mi_saveas("inductor.fem")
mi_analyze(1);  mi_loadsolution()
i, v, lambda = mo_getcircuitproperties("Bobina")
print("lambda =", lambda, "  L =", lambda/i)
A, Bx, By = mo_getpointvalues(2.5, 6.25);  print("B en la columna =", sqrt(Bx*Bx+By*By))
A, Bx, By = mo_getpointvalues(10, yc);     print("B en el entrehierro =", sqrt(Bx*Bx+By*By))
-- cuarta ley por la trayectoria media y caida de FMM en el entrehierro
mo_addcontour(2.5,2.5);  mo_addcontour(10,2.5)
mo_addcontour(10,yc-g/2); mo_addcontour(10,yc+g/2)   -- bordes del entrehierro
mo_addcontour(10,10);    mo_addcontour(2.5,10);  mo_addcontour(2.5,2.5)
print("circulacion de H =", mo_lineintegral(1))
mo_clearcontour(); mo_addcontour(10,yc-g/2); mo_addcontour(10,yc+g/2)
print("H.l en el entrehierro =", mo_lineintegral(1))
-- flujo por la columna izquierda y por el entrehierro
mo_clearcontour(); mo_addcontour(0,6.25); mo_addcontour(5,6.25)
print("flujo en la columna =", mo_lineintegral(0))
mo_clearcontour(); mo_addcontour(7.5,yc); mo_addcontour(12.5,yc)
print("flujo en el entrehierro =", mo_lineintegral(0))
