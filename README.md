# Máquinas Eléctricas · Herramientas interactivas

Simulaciones en HTML para la asignatura de Máquinas Eléctricas
(Universidad de las Fuerzas Armadas ESPE, Ingeniería Electrónica y Automatización).

**Autor de las herramientas:** Ing. Francklin Sánchez

## Herramientas

| Unidad | Tema | Nombre del HTML | Carpeta |
|---|---|---|---|
| 1 | Tema 1.2.6 · Separación de pérdidas en el núcleo | Core Loss Separation Lab | `perdidas-nucleo/` |
| 1 | Capítulo 1 · Leyes de Maxwell y elementos finitos | Scripts de FEMM (5 archivos `.lua`) | `femm/` |
| 1 | Transformadores trifásicos · Grupos vectoriales | Transformer vector group simulator | `grupos-vectoriales/` |
| 2 | Clase 15 · Inductancia y fuerza en un émbolo | Plunger Inductance and Force | `fuerza-embolo/` |
| 2 | Clase 17 · Campo magnético giratorio | Rotating Field Lab | `campo-giratorio/` |

Cada herramienta es un archivo `index.html` dentro de su carpeta. La dirección
pública de cada una no debe cambiar nunca, porque se cita en el texto guía y en
códigos QR impresos.

## Publicar en GitHub Pages

1. Crear una cuenta en <https://github.com> (de preferencia de la carrera o del docente).
2. **New repository** → nombre `maquinas-electricas-espe` → **Public** → **Create repository**.
3. **Add file → Upload files** → arrastrar el contenido de esta carpeta
   (`index.html`, `README.md`, `.nojekyll`, `.zenodo.json` y todas las carpetas) → **Commit changes**.
4. **Settings → Pages** → *Source: Deploy from a branch* → *Branch: main*, carpeta `/ (root)` → **Save**.
5. En uno o dos minutos la página queda en
   `https://USUARIO.github.io/maquinas-electricas-espe/`, y cada herramienta en
   `https://USUARIO.github.io/maquinas-electricas-espe/NOMBRE-DE-CARPETA/`.

Para corregir una herramienta: abrir su `index.html` en GitHub, editarlo (o subir
la versión nueva encima) y guardar. La dirección no cambia.

## Copia permanente en Zenodo

1. Entrar a <https://zenodo.org> con la misma cuenta de GitHub.
2. En **GitHub** (menú de la cuenta), activar el interruptor de este repositorio.
3. En GitHub, crear una **Release** (por ejemplo `v1.0`).
4. Zenodo guarda una copia de esa versión y le asigna un DOI permanente.
   Los datos (título, autor, licencia, palabras clave) los toma del archivo
   `.zenodo.json`; revisarlos antes de crear la Release.
   Copiar el DOI en la página de inicio (`index.html`) y en este README.

## Cómo citar

Sánchez, F. ([año]). *Herramientas interactivas de Máquinas Eléctricas* (versión 1.0).
Zenodo. DOI: [pendiente].

## Notas

- Las herramientas cargan las fuentes tipográficas desde Google Fonts. Si algún
  día no estuvieran disponibles, se usan las fuentes del sistema y todo sigue
  funcionando.
- `.nojekyll` evita que GitHub procese los archivos; no borrarlo.
- Licencia: CC BY 4.0 propuesta en `.zenodo.json` (confirmar con el autor antes de publicar en Zenodo).
