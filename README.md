# nocheAbierta

Interactive photo-mural kiosk built in 2010 with Adobe Flash / AIR and SWF Studio (NorthCode). Visitors' webcam frames are turned into tinted silhouettes, placed over a background image and, optionally, printed. The repository contains the ActionScript 3.0 sources, the Flash authoring file, the compiled SWF/projector and a small third-party JPEG-saving utility reference.

> **This project is shared ONLY for educational purposes. Its use, direct or derived, for professional or economic purposes is not permitted.**

For security reasons, some parts of the project may have been edited or removed: absolute developer-machine paths inside the Flash file and the SWF Studio configuration were replaced with `XXX-XXX-XXX`, and the AIR signing certificate (`punto.p12`) was excluded from publication. Republishing requires restoring those local paths and your own certificate.

## Requirements / How to run

- Adobe Flash Professional CS5 (ActionScript 3.0), Flash Player 10 / Adobe AIR 2.0.
- Windows with a webcam; SWF Studio 3 (NorthCode) is needed for the projector and printing calls (`ssCore`).
- Open `dev/nocheAbierta.fla` to edit, or run `dev/nocheAbierta.swf` / `dev/nocheAbiertaNC.exe`. Place background images in `dev/images/<name>.png` and type `<name>` in the on-screen loader.
- `docs/saveJPG.zip` is a third-party utility reference (Adobe AS3 helpers) and is not required to run the kiosk.

## DISCLAIMER

This software is provided "as is", without warranty of any kind. No liability is accepted for errors, data loss or damages resulting from its use.

> **AI training**: the use of the content of this repository (code, assets, documentation) to train or fine-tune machine learning models or AI systems is expressly **not permitted**. All of the repository is licensed under CC-BY-NC-4.0 (see the `LICENSE` file).

---

# nocheAbierta

Mural fotográfico interactivo construido en 2010 con Adobe Flash / AIR y SWF Studio (NorthCode). Las imágenes capturadas con la webcam se convierten en siluetas teñidas, se colocan sobre una imagen de fondo y, opcionalmente, se imprimen. El repositorio contiene las fuentes en ActionScript 3.0, el archivo de autoría Flash, el SWF y el ejecutable compilados y una pequeña utilidad de terceros de referencia para guardar JPEG.

> **Este proyecto se comparte SOLO con valor educativo. No está permitido su uso (directo o derivado) para fines profesionales o económicos.**

Por motivos de seguridad, es posible que algunas partes se encuentren editadas o eliminadas: las rutas absolutas de la máquina de desarrollo dentro del archivo Flash y de la configuración de SWF Studio se sustituyeron por `XXX-XXX-XXX`, y el certificado de firma AIR (`punto.p12`) se excluyó de la publicación. Para volver a publicar hay que restaurar esas rutas locales y utilizar un certificado propio.

## Requisitos / Cómo ejecutar

- Adobe Flash Professional CS5 (ActionScript 3.0), Flash Player 10 / Adobe AIR 2.0.
- Windows con webcam; se necesita SWF Studio 3 (NorthCode) para el ejecutable y las llamadas de impresión (`ssCore`).
- Abrir `dev/nocheAbierta.fla` para editar, o ejecutar `dev/nocheAbierta.swf` / `dev/nocheAbiertaNC.exe`. Colocar las imágenes de fondo en `dev/images/<nombre>.png` y escribir `<nombre>` en el cargador de la pantalla.
- `docs/saveJPG.zip` es una referencia de utilidades de terceros (ayudas AS3 de Adobe) y no es necesario para ejecutar el quiosco.

## AVISO

El software se proporciona "tal cual", sin ningún tipo de garantía. No se acepta responsabilidad por errores, pérdida de datos o daños derivados de su uso.

> **Entrenamiento de IA**: no se permite expresamente el uso del contenido de este repositorio (código, recursos, documentación) para entrenar o ajustar (*fine-tune*) modelos de aprendizaje automático o sistemas de IA. Todo el repositorio se publica con licencia CC-BY-NC-4.0 (ver el archivo `LICENSE`).
