# Lumina Studio

Programa gratis para Windows que sirve para **diseñar** pantallas táctiles con LVGL, **programar** la placa y **grabarla**, todo en el mismo lugar. Hecho por Curi.

![Editor de Lumina Studio con un panel de máquina](imagenes/editor.png)

[![Crea tu plugin o herramienta y compártelo: entrar a la comunidad](imagenes/comunidad.png)](https://github.com/Curi6054/lumina-comunidad)

## Video

[![Ver el video de Lumina Studio en YouTube](imagenes/video.jpg)](https://youtu.be/6e7w3Sx9y-g)

Todo el programa explicado en menos de 4 minutos: [verlo en YouTube](https://youtu.be/6e7w3Sx9y-g).

**[Guía paso a paso](GUIA.md):** cómo instalarlo, para qué sirve cada herramienta y cómo usarla.

**[Comunidad](#comunidad):** informa un problema, propón una idea o da tu opinión.

**[Plugins y herramientas](https://github.com/Curi6054/lumina-comunidad):** descarga los de la comunidad o conecta Lumina Studio con Claude. También puedes hacer los tuyos: mira [qué puedes crear](https://github.com/Curi6054/lumina-comunidad/blob/main/QUE_PUEDES_CREAR.md).

## Descargar

| | Liviana | Completa |
|---|---|---|
| Descarga | unos 160 MB | unos 2 a 3 GB |
| ESP-IDF (para programar placas ESP32) | lo instalas desde la app cuando lo necesites | queda instalado de una vez |
| Para quién | quienes diseñan o usan Arduino y Python | quienes van a programar placas ESP32 |
| Tiempo aproximado | unos minutos | 15 a 40 minutos |
| Espacio libre | 1 GB | 15 GB |
| Instalador | [Instalar_Lumina_Studio_liviana.bat](https://github.com/Curi6054/lumina-studio/blob/main/liviana/Instalar_Lumina_Studio_liviana.bat) | [Instalar_Lumina_Studio_completa.bat](https://github.com/Curi6054/lumina-studio/blob/main/completa/Instalar_Lumina_Studio_completa.bat) |

1. Abre el enlace del instalador y presiona el botón de la flecha hacia abajo (**Download raw file**), arriba a la derecha del código.
2. Haz doble clic en el archivo. Windows puede avisar que no conoce al autor, porque el programa no tiene firma digital: «Más información» → «Ejecutar de todas formas».
3. Se instala en `Descargas\Lumina_Studio` y se abre solo. No pide permisos de administrador.

La versión completa descarga ESP-IDF directamente de Espressif, con su instalador oficial. Windows puede pedir permiso para instalar Git o Python si te faltan.

El instalador revisa que cada archivo llegue completo. Funciona en Windows 10 (1803 o más nuevo) y Windows 11 de 64 bits.

## Actualizar

En **Ayuda → Buscar actualizaciones**. Desde la 0.7.2 la app descarga la versión nueva de aquí (unos 13 MB) y se reinicia sola; tus proyectos no se tocan.

**¿Tienes una versión anterior a la 0.7.2?** Sigue la guía para [actualizar una versión antigua](ACTUALIZAR.md): es un solo archivo y no hace falta el instalador.

## Qué hace

- **Diseño:** botones, gráficos, medidores, animaciones, temas, íconos y fuentes con tildes, con vista previa dibujada por LVGL 9.3.
- **Programa:** C, C++, Arduino, Python (MicroPython), Rust, Go (TinyGo) y PlatformIO; compilar, grabar y monitor serie con gráfico.
- **62 placas y pantallas:** ESP32, ESP8266, Arduino, Raspberry Pi, Pico, STM32, Teensy y micro:bit.
- **ESP32-CAM:** video en vivo por USB, fotos y grabación.
- **Idiomas:** español, inglés, portugués y francés.

La placa probada a fondo es la Guition JC-ESP32P4-M3-DEV. Otras placas y lenguajes todavía se están probando: si algo falla, cuéntalo en la [comunidad](#comunidad).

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
| 🐞 **Informar un problema** | [Abrir el formulario](https://github.com/Curi6054/lumina-studio/issues/new?template=1-problema.yml) |
| 💡 **Proponer una idea** | [Abrir el formulario](https://github.com/Curi6054/lumina-studio/issues/new?template=2-idea.yml) |
| 💬 **Dar mi opinión, preguntar o mostrar mi proyecto** | [Entrar al foro](https://github.com/Curi6054/lumina-studio/discussions) |
| 🔎 **Ver si alguien ya lo informó** | [Lista de problemas e ideas](https://github.com/Curi6054/lumina-studio/issues) |

Necesitas una cuenta de GitHub, que es [gratis](https://github.com/signup). Todo lo que escribas es público: no pongas contraseñas, claves de Wi-Fi ni datos personales, y no subas respaldos `.bin` de tu placa.

## Apoyar

Lumina Studio es gratis. Si te sirve, puedes dejarle una propina a Curi:

**[☕ Apoyar en Ko-fi](https://ko-fi.com/curi6054)**

La propina es voluntaria: el programa funciona igual para todos. También ayudas compartiendo esta página, dejando una estrella ⭐ arriba a la derecha o contando en la [comunidad](#comunidad) qué placa probaste y cómo te fue.

## Licencia

**Gratis para usar, todos los derechos reservados.** Copyright © 2026 Curi. Tus diseños y el código que genera el programa son tuyos, incluso para vender. No se puede vender Lumina Studio, publicar versiones modificadas ni usar su código o su nombre en otro programa sin permiso. El texto completo está en [LICENSE](LICENSE); las versiones anteriores a la 0.8.0 conservan la licencia MIT.

LVGL, ESP-IDF, Electron, Arduino CLI, MicroPython y los demás proyectos que usa son independientes y tienen su propia licencia.
