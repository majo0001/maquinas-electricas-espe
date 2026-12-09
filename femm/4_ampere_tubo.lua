-- ============================================================
-- Maquinas Electricas - Ing. Francklin Sanchez
-- Universidad de las Fuerzas Armadas ESPE
-- Texto guia, capitulo 1. Cuarta ley (Ampere): campo de un tubo conductor
-- Programa: FEMM 4.2 (https://www.femm.info)
-- Uso: en FEMM, File > Open Lua Script y elegir este archivo.
--      Los resultados salen en la consola de Lua.
-- ============================================================
-- Tubo de cobre con corriente continua (cuarta ley)
newdocument(0)
mi_probdef(0, "centimeters", "planar", 1e-8, 100, 30)  -- 1 m de tubo
mi_addmaterial("Aire",  1, 1, 0, 0, 0,  0, 0, 1, 0, 0, 0)
mi_addmaterial("Cobre", 1, 1, 0, 0, 58, 0, 0, 1, 0, 0, 0)
mi_addcircprop("Tubo", 1200, 1)                  -- 1200 A
mi_addboundprop("A=0", 0, 0, 0, 0, 0, 0, 0, 0, 0)
function circulo(r)
  mi_drawarc(r,0, -r,0, 180, 1); mi_drawarc(-r,0, r,0, 180, 1)
end
circulo(1.5); circulo(2.0); circulo(30)
mi_selectarcsegment(0,30); mi_selectarcsegment(0,-30)
mi_setarcsegmentprop(1, "A=0", 0, 0); mi_clearselected()
function bloque(x, y, mat, h, circ, n)
  mi_addblocklabel(x, y); mi_selectlabel(x, y)
  mi_setblockprop(mat, 0, h, circ, 0, 0, n); mi_clearselected()
end
bloque(0, 0, "Aire", 0.2, "", 0)                 -- hueco del tubo
bloque(1.237, 1.237, "Cobre", 0.08, "Tubo", 1)   -- pared del tubo
bloque(2.6, -2.0, "Aire", 0.3, "", 0)            -- aire exterior
mi_saveas("tubo.fem")
mi_analyze(1);  mi_loadsolution()
radios = {1.0, 1.75, 2.5, 4.0}
for k = 1, 4 do
  r = radios[k]
  A, Bx, By, s, e, Hx, Hy = mo_getpointvalues(r*0.7071068, r*0.7071068)
  print("r =", r, " H =", sqrt(Hx*Hx + Hy*Hy), " B =", sqrt(Bx*Bx + By*By))
end
-- cuarta ley: circulacion de H en circunferencias de radio r
for k = 2, 4 do
  r = radios[k]
  mo_clearcontour(); mo_addcontour(r,0); mo_addcontour(-r,0)
  mo_bendcontour(180,1); mo_addcontour(r,0); mo_bendcontour(180,1)
  print("r =", r, "  circulacion de H =", mo_lineintegral(1))
end
