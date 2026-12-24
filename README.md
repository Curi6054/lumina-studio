# PanelGlint

Programa gratis para Windows que sirve para **diseñar** pantallas táctiles con LVGL, **programar** la placa y **grabarla**, todo en el mismo lugar. Hecho por Curi.

> Antes se llamaba **Lumina Studio**. Es el mismo programa: si ya lo tienes, entra a **Ayuda → Buscar actualizaciones**. Tus proyectos no se tocan.

![Editor de PanelGlint con un panel de máquina](imagenes/editor.png)

[![Crea tu plugin o herramienta y compártelo: entrar a la comunidad](imagenes/comunidad.png)](https://github.com/Curi6054/panelglint-comunidad)

## Lo nuevo

- **¿Tu placa no tiene pantalla?** Diseña un panel y míralo en el computador, con los datos que manda la placa por USB. También puedes mandarle órdenes. [Cómo se hace](GUIA.md#panel-en-el-pc-para-placas-sin-pantalla)
- **Cámara en más placas:** ESP32-CAM, Freenove ESP32-WROVER, ESP-EYE y M5Stack Camera. PanelGlint busca sola cuál tienes, y el computador limpia y agranda la imagen. [Ver los pasos](GUIA.md#9-cámara-esp32-cam)
- **La pantalla se actualiza sola** con los datos de tu programa, gráficos incluidos.

![Panel en el PC con los datos de una placa](imagenes/guia/panel_pc.png)

## Video

[![Ver el video de PanelGlint en YouTube](imagenes/video-panelglint.jpg)](https://youtu.be/xMyPIOxsbZk)

**[Todas las funciones, explicadas](https://youtu.be/xMyPIOxsbZk):** 5 minutos, con capítulos y subtítulos en pantalla. También hay una [presentación de 1 minuto](https://youtu.be/LXooNRnbaD0), sin sonido.

### En una placa real

[![PanelGlint en vivo en una placa ESP32-P4](imagenes/placa-real.jpg)](https://youtu.be/CP1JpSF5cAY)

Cada cambio que haces en el PC aparece en la placa por el cable USB, sin compilar: [verlo funcionando](https://youtu.be/CP1JpSF5cAY) (36 segundos). La placa del video es la Guition JC-ESP32P4-M3-DEV, la única con «En vivo» por ahora.

**[¿Qué es una ESP32?](QUE_ES_UNA_ESP32.md):** si partes de cero, aquí está explicado qué es, sus modelos y en qué se diferencia de Arduino y Raspberry Pi.

**[Guía paso a paso](GUIA.md):** cómo instalarlo, para qué sirve cada herramienta y cómo usarla.

**[Comunidad](#comunidad):** informa un problema, propón una idea o da tu opinión.

**[Plugins y herramientas](https://github.com/Curi6054/panelglint-comunidad):** descarga los de la comunidad o conecta PanelGlint con Claude. También puedes hacer los tuyos: mira [qué puedes crear](https://github.com/Curi6054/panelglint-comunidad/blob/main/QUE_PUEDES_CREAR.md).

## Descargar

| | Liviana | Completa |
|---|---|---|
| Descarga | unos 160 MB | unos 2 a 3 GB |
| ESP-IDF (para programar placas ESP32) | lo instalas desde la app cuando lo necesites | queda instalado de una vez |
| Para quién | quienes diseñan o usan Arduino y Python | quienes van a programar placas ESP32 |
| Tiempo aproximado | unos minutos | 15 a 40 minutos |
| Espacio libre | 1 GB | 15 GB |
| Instalador | [Instalar_PanelGlint_liviana.bat](https://github.com/Curi6054/panelglint/blob/main/liviana/Instalar_PanelGlint_liviana.bat) | [Instalar_PanelGlint_completa.bat](https://github.com/Curi6054/panelglint/blob/main/completa/Instalar_PanelGlint_completa.bat) |

1. Abre el enlace del instalador y presiona el botón de la flecha hacia abajo (**Download raw file**), arriba a la derecha del código.
2. Haz doble clic en el archivo. Windows puede avisar que no conoce al autor, porque el programa no tiene firma digital: «Más información» → «Ejecutar de todas formas».
3. Se instala en `Descargas\PanelGlint` y se abre solo. No pide permisos de administrador.

La versión completa descarga ESP-IDF directamente de Espressif, con su instalador oficial. Windows puede pedir permiso para instalar Git o Python si te faltan.

El instalador revisa que cada archivo llegue completo. Funciona en Windows 10 (1803 o más nuevo) y Windows 11 de 64 bits.

## Actualizar

En **Ayuda → Buscar actualizaciones**. Desde la 0.7.2 la app descarga la versión nueva de aquí (unos 13 MB) y se reinicia sola; tus proyectos no se tocan.

**¿Tienes una versión anterior a la 0.7.2?** Sigue la guía para [actualizar una versión antigua](ACTUALIZAR.md): es un solo archivo y no hace falta el instalador.

## Qué hace

- **Diseño:** botones, gráficos, medidores, animaciones, temas, íconos y fuentes con tildes, con vista previa dibujada por LVGL 9.3.
- **Datos:** enlaza un valor de tu programa a un texto, un medidor o un gráfico, y la pantalla se actualiza sola.
- **Panel en el PC:** ¿tu placa no tiene pantalla? Mira sus datos y mándale órdenes desde el computador, por USB.
- **Programa:** C, C++, Arduino, Python (MicroPython), Rust, Go (TinyGo) y PlatformIO; compilar, grabar y monitor serie con gráfico.
- **67 placas y pantallas:** ESP32, ESP8266, Arduino, Raspberry Pi, Pico, STM32, Teensy y micro:bit.
- **Cámara:** video en vivo por USB con la ESP32-CAM, la Freenove ESP32-WROVER y otras, con fotos, grabación y mejora de imagen en el PC.
- **Idiomas:** español, inglés, portugués y francés.

La placa probada a fondo es la Guition JC-ESP32P4-M3-DEV. Otras placas y lenguajes todavía se están probando: si algo falla, cuéntalo en la [comunidad](#comunidad).

### ¿Tienes una de estas placas? Ayuda a probarlas

La versión 0.9.3 agrega cuatro placas Guition. Compilan sin errores, pero todavía nadie las ha probado en la placa real:

| Placa | Pantalla | Chip |
|---|---|---|
| JC4880P443 | 4,3", 480 × 800 | ESP32-P4 |
| JC1060P470 | 7", 1024 × 600 | ESP32-P4 |
| JC8012P4A1 (panel V2) | 10,1", 800 × 1280 | ESP32-P4 |
| ESP32-4848S040 | 4", 480 × 480 | ESP32-S3 |

Si tienes una, cuéntanos en el [foro](https://github.com/Curi6054/panelglint/discussions) si se ve la imagen y si responde el táctil. Antes, [respalda lo que tenga](GUIA.md#respaldar-una-placa): grabar un programa lo reemplaza.

Más ayuda en la [guía paso a paso](GUIA.md) y en el [historial de versiones](CHANGELOG.md).

## Plantillas incluidas

| Panel de máquina | Termostato |
|---|---|
| ![Panel de máquina](imagenes/plantillas/maquina.png) | ![Termostato](imagenes/plantillas/termostato.png) |

| Reloj y clima | Ajustes |
|---|---|
| ![Reloj y clima](imagenes/plantillas/reloj.png) | ![Ajustes](imagenes/plantillas/ajustes.png) |

| Inicio de sesión | Alarmas |
|---|---|
| ![Inicio de sesión](imagenes/plantillas/acceso.png) | ![Alarmas](imagenes/plantillas/maquina-2.png) |

## Carpetas

| Carpeta | Contenido |
|---|---|
| `liviana` | Instalador y archivos de la versión liviana |
| `completa` | Instalador de la versión completa, que también instala ESP-IDF |
| `actualizaciones` | La última versión, que descarga la app |

## Comunidad

Tu opinión ayuda a decidir qué se arregla y qué se agrega. Elige según lo que quieras contar:

| Quiero… | Entra aquí |
|---|---|
| 🐞 **Informar un problema** | [Abrir el formulario](https://github.com/Curi6054/panelglint/issues/new?template=1-problema.yml) |
| 💡 **Proponer una idea** | [Abrir el formulario](https://github.com/Curi6054/panelglint/issues/new?template=2-idea.yml) |
| 💬 **Dar mi opinión, preguntar o mostrar mi proyecto** | [Entrar al foro](https://github.com/Curi6054/panelglint/discussions) |
| 🔎 **Ver si alguien ya lo informó** | [Lista de problemas e ideas](https://github.com/Curi6054/panelglint/issues) |

Necesitas una cuenta de GitHub, que es [gratis](https://github.com/signup). Todo lo que escribas es público: no pongas contraseñas, claves de Wi-Fi ni datos personales, y no subas respaldos `.bin` de tu placa.

## Apoyar

PanelGlint es gratis. Si te sirve, puedes dejarle una propina a Curi:

**[☕ Apoyar en Ko-fi](https://ko-fi.com/curi6054)**

La propina es voluntaria: el programa funciona igual para todos. También ayudas compartiendo esta página, dejando una estrella ⭐ arriba a la derecha o contando en la [comunidad](#comunidad) qué placa probaste y cómo te fue.

## Licencia

**Gratis para usar, todos los derechos reservados.** Copyright © 2026 Curi. Tus diseños y el código que genera el programa son tuyos, incluso para vender. No se puede vender PanelGlint, publicar versiones modificadas ni usar su código o su nombre en otro programa sin permiso. El texto completo está en [LICENSE](LICENSE); las versiones anteriores a la 0.8.0 conservan la licencia MIT.

LVGL, ESP-IDF, Electron, Arduino CLI, MicroPython y los demás proyectos que usa son independientes y tienen su propia licencia.
