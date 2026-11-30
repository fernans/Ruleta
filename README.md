# Ruleta

Ruleta is a full-screen prize wheel built with ActionScript 3 and Adobe Flash Professional CS5. `config.xml` defines the number of wheel zones, the wheel image, the prize blocks and the available spins; the compiled `Ruleta.swf` (or the Windows standalone projector `Ruleta.exe`) animates the wheel and selects prizes from the keyboard.

> **This project is shared ONLY for educational purposes. Its use, direct or derived, for professional or economic purposes is not permitted.**

For security reasons, some parts of the project may have been edited or removed.

## Requirements / How to run

- ActionScript 3 sources (`Ruleta.as`, `boton.as`) and the Flash authoring file `Ruleta.fla`, created with Adobe Flash Professional CS5; the published output is `Ruleta.swf`.
- Runtime: Adobe Flash Player or the included Windows standalone projector (`Ruleta.exe`). The HTML wrapper in `Ruleta.html` targets a 1920x1080 full-screen stage.
- Keep `config.xml` and `rueda.png` next to the SWF. Edit `zonas`, `url`, `tiradas max`, `casillas` and `bloques` in `config.xml` to configure zones, wheel artwork, spin count and prize distribution.
- Controls: `Space` spins and picks a prize from the remaining list, `R` reloads `config.xml`, `Enter` toggles the debug HUD, `0` resets the pointer, and `1`-`6` move the wheel to fixed zone positions.
- No install step is needed for the projector: run `Ruleta.exe`, or serve `Ruleta.html` together with `Ruleta.swf`, `config.xml` and `rueda.png` in a Flash-enabled browser.
- Design sources and reference images are in `docs/` (`*.psd`, `*.jpg`, `*.png`). The duplicate `Ruleta_export/` folder and `Ruleta_export.zip` are self-export build copies and are excluded from publication.
- URLs and metadata embedded in the Adobe/Flash files belong to Adobe/Macromedia or are standard XML namespaces and were kept as third-party references.

## Disclaimer

The software is provided "as is", without warranty of any kind. No liability is accepted for errors, losses or damages resulting from its use.

> **AI training**: the use of the content of this repository (code, assets, documentation) to train or fine-tune machine learning models or AI systems is expressly **not permitted**. All of the repository is licensed under CC-BY-NC-4.0 (see the `LICENSE` file).

---

# Ruleta

Ruleta es una ruleta de premios a pantalla completa creada con ActionScript 3 y Adobe Flash Professional CS5. `config.xml` define el número de zonas de la rueda, la imagen de la ruleta, los bloques de premios y el número de tiradas disponibles; el `Ruleta.swf` compilado (o el proyector independiente de Windows `Ruleta.exe`) anima la rueda y selecciona premios mediante el teclado.

> **Este proyecto se comparte SOLO con valor educativo. No está permitido su uso (directo o derivado) para fines profesionales o económicos.**

Por motivos de seguridad, es posible que algunas partes del proyecto se encuentren editadas o eliminadas.

## Requisitos / Cómo ejecutar

- Fuentes en ActionScript 3 (`Ruleta.as`, `boton.as`) y archivo de autoría Flash `Ruleta.fla`, creado con Adobe Flash Professional CS5; el resultado publicado es `Ruleta.swf`.
- Entorno de ejecución: Adobe Flash Player o el proyector independiente de Windows incluido (`Ruleta.exe`). El envoltorio HTML `Ruleta.html` apunta a una pantalla completa de 1920x1080.
- Mantén `config.xml` y `rueda.png` junto al SWF. Edita `zonas`, `url`, `tiradas max`, `casillas` y `bloques` en `config.xml` para configurar las zonas, la imagen de la rueda, el número de tiradas y la distribución de premios.
- Controles: `Espacio` gira la ruleta y elige un premio de la lista restante, `R` recarga `config.xml`, `Enter` muestra u oculta el HUD de depuración, `0` reinicia la flecha y `1`-`6` colocan la rueda en posiciones fijas.
- El proyector no requiere instalación: ejecuta `Ruleta.exe`, o sirve `Ruleta.html` junto con `Ruleta.swf`, `config.xml` y `rueda.png` en un navegador compatible con Flash.
- Las fuentes de diseño y las imágenes de referencia están en `docs/` (`*.psd`, `*.jpg`, `*.png`). La carpeta duplicada `Ruleta_export/` y `Ruleta_export.zip` son copias de exportación del propio proyecto y se excluyen de la publicación.
- Las URL y los metadatos incrustados en los archivos de Adobe/Flash pertenecen a Adobe/Macromedia o son espacios de nombres XML estándar y se conservaron como referencias de terceros.

## Aviso

El software se proporciona «tal cual», sin ningún tipo de garantía. No se acepta responsabilidad por errores, pérdidas o daños derivados de su uso.

> **Entrenamiento de IA**: no se permite expresamente el uso del contenido de este repositorio (código, recursos, documentación) para entrenar o ajustar (*fine-tune*) modelos de aprendizaje automático o sistemas de IA. Todo el repositorio se publica con licencia CC-BY-NC-4.0 (ver el archivo `LICENSE`).
