# Reglas del Portafolio (jsr-mario-portafolio)

## Modificación del Curriculum Vitae (CV)
- **Sincronización Obligatoria de Binarios:** Cada vez que se modifique `cv/cv.tex`, es obligatorio compilar el documento y actualizar **ambas** copias del PDF antes de hacer commit:
  1. `cv/cv.pdf` (copia en el directorio de fuentes LaTeX).
  2. `me/JuanSosa_CV.pdf` (archivo servido en producción por Nginx para el botón de descarga del portafolio).
- **Prohibido dejar el PDF desactualizado:** Ningún PR o rama de cambio de CV puede cerrarse o fusionarse sin incluir los dos archivos PDF recompilados.
- **Sin Guiones Largos:** Prohibido usar em-dashes o en-dashes (`---` o `--`) en el contenido de `cv/cv.tex`. Usar comas, parentesis o guion corto simple (`-`).
- **Compilación en 1 solo paso:** No realizar pruebas exploratorias de compiladores. Ejecutar directamente:
  ```bash
  ./cv/compile.sh
  ```
  Este script compila con LaTeX (`cv-builder`), actualiza ambos binarios y limpia archivos temporales de forma automática.
- **Flujo Git y Producción:**
  - Todo cambio se realiza en una rama de característica (`feat/...`, `fix/...`).
  - Subir la rama al remoto con `git push -u origin <rama>`.
  - **Prohibido auto-aprobar o fusionar PRs:** El agente solo debe hacer push de la rama, abrir el PR (`gh pr create`) y regresar a `main`. Nunca ejecutar `gh pr merge` ni aprobar PRs; la revision y fusion en GitHub las realiza exclusivamente el usuario.
  - Regresar siempre a `main` tras subir los cambios (`git checkout main`).
