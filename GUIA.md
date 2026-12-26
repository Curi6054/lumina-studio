# Guía de PanelGlint

Esta guía explica cómo instalar PanelGlint, para qué sirve cada herramienta y cómo usarla. No necesitas experiencia previa.

**¿Nunca has usado una placa?** Parte por [qué es una ESP32](QUE_ES_UNA_ESP32.md).

**¿Prefieres verlo?** Aquí está el [video de toda la app](https://youtu.be/4xSwswV3ZC0), de 5 minutos, dividido en capítulos.

**¿Tienes poco tiempo?** Haz la [instalación](#1-instalar), después [tu primera pantalla](#3-tu-primera-pantalla) y, si tienes una placa, [tu primer programa](#4-tu-primer-programa).

## Contenido

1. [Instalar](#1-instalar)
2. [Conocer el programa](#2-conocer-el-programa)
3. [Tu primera pantalla](#3-tu-primera-pantalla)
4. [Tu primer programa](#4-tu-primer-programa)
5. [Plantillas](#5-plantillas)
6. [Herramientas de Diseño](#6-herramientas-de-diseño)
7. [Herramientas de Programa](#7-herramientas-de-programa)
8. [Ver el diseño en la placa: En vivo](#8-ver-el-diseño-en-la-placa-en-vivo)
9. [Cámara ESP32-CAM](#9-cámara-esp32-cam)
10. [Guardar, exportar y actualizar](#10-guardar-exportar-y-actualizar)
11. [Atajos de teclado](#11-atajos-de-teclado)
12. [Problemas comunes](#12-problemas-comunes)

---

## 1. Instalar

### Qué necesitas

- Windows 10 (versión 1803 o más nueva) o Windows 11, de 64 bits.
- Internet durante la instalación.
- Para programar una placa: un cable USB **de datos**. Algunos cables solo cargan y el PC no ve la placa.

### Elige una versión

| | Liviana | Completa |
|---|---|---|
| Para quién | Quieres diseñar, o usar Arduino o Python | Vas a programar placas ESP32 en C o C++ |
| Descarga | unos 160 MB | unos 2 a 3 GB |
| Tiempo aproximado | unos minutos | 15 a 40 minutos |
| Espacio libre | 1 GB | 15 GB |

Las dos traen el mismo programa. La completa además instala **ESP-IDF**, las herramientas oficiales de Espressif para las placas ESP32. Si dudas, elige la liviana: puedes instalar ESP-IDF después, desde el mismo programa.

### Pasos

1. Abre la página del instalador que elegiste:
   - [Instalador de la versión liviana](https://github.com/Curi6054/panelglint/blob/main/liviana/Instalar_PanelGlint_liviana.bat)
   - [Instalador de la versión completa](https://github.com/Curi6054/panelglint/blob/main/completa/Instalar_PanelGlint_completa.bat)
2. Arriba a la derecha del código, presiona el botón de la flecha hacia abajo (**Download raw file**). Se descarga un archivo terminado en `.bat`.
3. Haz doble clic en el archivo descargado.
4. Si Windows muestra «Windows protegió su PC», presiona **Más información** y luego **Ejecutar de todas formas**. Aparece porque el programa no tiene firma digital. Descárgalo solo desde esta página.
5. Se abre una ventana negra que muestra el avance. **No la cierres.** Si Windows pide permiso para instalar Git o Python (solo en la completa), acéptalo.
6. Cuando diga «Listo», PanelGlint se abre solo y queda un ícono en el escritorio.

No pide permisos de administrador para instalar el programa. Todo queda en `Descargas\PanelGlint`:

| Carpeta | Qué hay |
|---|---|
| `Programa` | PanelGlint |
| `Proyectos` | Tus proyectos. **Es la carpeta que debes respaldar** |
| `Documentacion` | Guía rápida e historial de versiones |
| `Instalador` | Archivos de actualización |

> No muevas ni borres la carpeta `PanelGlint`: el programa funciona desde ahí.

**Si se corta internet**, abre otra vez el mismo instalador. Revisa lo que ya descargó y sigue con lo que falta.

---

## 2. Conocer el programa

Al abrirlo aparece la pantalla de inicio. Se usa en tres pasos.

![Pantalla de inicio](imagenes/guia/inicio.png)

1. **¿Qué quieres hacer?**
   - **Diseñar pantalla:** armas lo que se verá en una pantalla táctil.
   - **Programar código:** escribes el programa de una placa, con o sin pantalla.
   - **Usar la ESP32-CAM:** ves la cámara en directo por USB.
2. **Placa o pantalla:** presiona **Cambiar** y elige la tuya entre 66.
3. **Empezar con:** elige una plantilla, o el lenguaje si vas a programar.

A la derecha quedan tus **proyectos recientes**. El idioma se cambia arriba, al centro, o en el menú **Idioma**: español, inglés, portugués o francés.

### Elegir la placa

![Catálogo de placas](imagenes/guia/elegir-placa.png)

Busca por nombre, fabricante o resolución. Cada placa tiene una etiqueta:

- **Probada:** compilada y probada en la placa real.
- **Falta probarla:** compila, pero todavía nadie la ha probado en la placa real. Si tienes una, cuéntanos en el [foro](https://github.com/Curi6054/panelglint/discussions) cómo te fue.
- **Paquete oficial:** la pantalla y el táctil los configura el paquete del fabricante, que se descarga al compilar.
- **Comunidad:** el paquete lo mantiene la comunidad.

Si la tuya no está, usa **Otra placa** para programar, o una pantalla **Genérica** con su misma resolución para diseñar.

### Las tres pestañas

Arriba, al centro, cambias entre **Diseño**, **Programa** y **Cámara**. Son partes del mismo proyecto.

![Editor](imagenes/editor.png)

| Zona | Para qué sirve |
|---|---|
| Izquierda, arriba | Objetos, pantallas, imágenes, fuentes y colores del proyecto |
| Izquierda, abajo | **Widgets**: los objetos que puedes agregar |
| Centro | El **lienzo**: tu pantalla, tal como se verá en la placa |
| Derecha | El **Inspector**: cambia el objeto que tengas seleccionado |
| Abajo | Medidas, zoom y dónde está guardado el proyecto |

**¿Un panel te queda chico?** Arrastra su borde. Con doble clic en el borde vuelve al tamaño original.

---

## 3. Tu primera pantalla

Vas a hacer dos pantallas y un botón que pasa de una a la otra. No necesitas una placa.

1. En el inicio elige **Diseñar pantalla**, la plantilla **En blanco** y presiona **Crear y diseñar**. El proyecto se guarda solo en `Proyectos`, y también cada cambio que hagas.
2. En **Widgets**, arrastra una **Etiqueta** al lienzo. A la derecha, en **Propiedades**, cambia su texto por `Hola`.
3. Arrastra un **Botón** debajo de la etiqueta y cambia su texto por `Siguiente`.
4. Arriba a la izquierda abre **Pantallas** y presiona **Nueva pantalla**. Pon ahí otra etiqueta que diga `Segunda pantalla`.
5. En **Pantallas**, vuelve a la primera y haz clic en el botón.
6. A la derecha abre **Eventos** y presiona **Agregar evento**. Déjalo en **Al hacer clic**.
7. En **+ Agregar acción…** elige **Cambiar de pantalla** y en **Ir a** elige la segunda pantalla.
8. Presiona **Play** (o F5) y haz clic en tu botón: cambia de pantalla.
9. Presiona **Detener** para seguir editando. No hace falta guardar: se guarda solo.

Así se ve un botón con su evento:

![Evento de un botón](imagenes/guia/inspector-eventos.png)

---

## 4. Tu primer programa

La forma más simple de empezar es **Python**, porque pruebas el código al instante. Necesitas una placa ESP32, ESP8266 o Raspberry Pi Pico.

1. En el inicio elige **Programar código**.
2. Presiona **Cambiar** y elige tu placa. En **Lenguaje** elige **Python**.

   ![Elegir placa y lenguaje](imagenes/guia/inicio-programar.png)

3. Presiona **Crear y programar**. El programa se abre listo para escribir.
4. Conecta la placa con el cable USB.
5. Presiona **Instalar MicroPython**. Se hace una sola vez por placa y **borra el programa que tenga**.
6. En `main.py` escribe:

   ```python
   import time

   for i in range(20):
       print("contador:", i)
       time.sleep(0.5)
   ```

7. Presiona **Ejecutar**. Abajo, en **Salida**, aparece lo que imprime la placa.
8. Si te gusta el resultado, presiona **Guardar en la placa**: desde ahora el programa parte solo al encenderla.

Con **Gráfico**, los números que imprime la placa se dibujan en directo:

![Programa en Python con gráfico](imagenes/guia/python-grafico.png)

---

## 5. Plantillas

Son pantallas listas para partir. Las eliges en el inicio y puedes cambiar todo.

**Panel de máquina:** velocidad, nivel, botones de partir y detener, producción y una segunda pantalla con las alarmas.

| Principal | Alarmas |
|---|---|
| ![Panel de máquina](imagenes/plantillas/maquina.png) | ![Alarmas](imagenes/plantillas/maquina-2.png) |

**Termostato y Reloj con clima:**

| Termostato | Reloj y clima |
|---|---|
| ![Termostato](imagenes/plantillas/termostato.png) | ![Reloj y clima](imagenes/plantillas/reloj.png) |

**Ajustes e Inicio de sesión:**

| Ajustes | Inicio de sesión |
|---|---|
| ![Ajustes](imagenes/plantillas/ajustes.png) | ![Inicio de sesión](imagenes/plantillas/acceso.png) |

Los valores son de ejemplo. Para mostrar datos reales, como la temperatura de un sensor, se cambian desde tu programa ([ver cómo](#cambiar-la-pantalla-desde-tu-código)).

---

## 6. Herramientas de Diseño

### Widgets

Arrástralos al lienzo, o haz doble clic para ponerlos al centro.

| Grupo | Widgets |
|---|---|
| Básicos | Etiqueta, Botón, Panel, Contenedor, Pestañas, Imagen, Área de texto, Línea |
| Controles | Interruptor, Casilla, Deslizador, Desplegable, Rodillo, Selector numérico, Teclado, Botón con imagen, Arco, Botonera |
| Indicadores | Barra, Gráfico, LED, Indicador de carga, Medidor |
| Datos | Lista, Tabla, Código QR, Calendario |

Si sueltas un objeto encima de un **Panel**, un **Contenedor** o un **Botón**, queda adentro y se mueve con él.

### Jerarquía

Es la lista de todos los objetos de la pantalla. Úsala para seleccionar algo que está tapado. Al pasar el mouse por un objeto aparecen botones para **ocultarlo**, **bloquearlo** (para no moverlo sin querer) o **borrarlo**.

### Pantallas

![Panel Pantallas](imagenes/guia/panel-pantallas.png)

Aquí agregas, duplicas o borras pantallas. La casita marca la **pantalla inicial**, la que aparece al encender la placa. También puedes excluir una pantalla del código exportado.

### Recursos: imágenes, íconos y fuentes

![Panel Recursos](imagenes/guia/panel-recursos.png)

- **PNG o JPG:** agrega tus imágenes, de hasta 1 megapíxel. Después pon un widget **Imagen** y elígela en el Inspector.
- **Íconos:** más de 2.000 íconos gratis. Elige tamaño, color y grosor, y haz clic en el que quieras. Se busca en español o en inglés.

  ![Biblioteca de íconos](imagenes/guia/iconos.png)

- **Fuentes:** agrega Montserrat o tu propio archivo TTF u OTF, con el tamaño que necesites. Marca **Fuente de todo el proyecto** para usarla en todos los textos.

### Colores

![Panel Colores](imagenes/guia/panel-colores.png)

- **Paletas listas:** ocho combinaciones que pintan todo el proyecto con un clic, con tema oscuro y claro.
- **Colores del proyecto:** un color que usas en muchos objetos. Si lo cambias aquí, cambia en todos.
- **Temas:** cada color puede tener un valor distinto por tema, por ejemplo claro y oscuro.

### Datos: la pantalla se actualiza sola

Un **dato** es un valor con nombre, como «temperatura». Lo enlazas a uno o varios objetos y, cuando tu programa lo cambia, la pantalla se actualiza sola. Desde la versión 0.10.0.

![Un dato enlazado a un medidor y a un texto](imagenes/guia/datos.png)

1. Selecciona un objeto y, en el inspector, busca **Dato enlazado → Crear uno nuevo**.
2. En la pestaña **Datos**, cámbiale el nombre y elige el tipo.
3. Selecciona otros objetos y enlázalos al mismo dato. En los textos puedes agregar algo antes o después, como « °C».
4. Mueve **Probar** para ver el cambio, también en la placa con **En vivo**.
5. Copia la línea que aparece bajo el dato y pégala en tu programa:

```c
void app_bucle(void)          /* cada 100 ms */
{
    float t = leer_sensor();  /* tu función */
    ui_set_temperatura(t);
}
```

| Tipo de dato | Objetos que lo muestran |
|---|---|
| Número entero o con decimales | Etiqueta, barra, medidor con aguja, arco, deslizador, selector numérico y gráfico |
| Número entero | También desplegable y rodillo: el número es la opción elegida, desde 0 |
| Sí o no | Etiqueta, interruptor, casilla y LED |
| Texto (hasta 63 letras; las que llevan tilde cuentan doble) | Etiqueta y área de texto |

No hace falta usar `lumina_bloquear()`. Si alguien mueve un deslizador, elige una opción o escribe en un área de texto con un dato, los demás objetos cambian también. Tu programa lee el valor con `ui_get_temperatura()`. Para un texto, le pasas dónde guardarlo:

```c
char nombre[64];
if (ui_get_operador(nombre, sizeof(nombre))) printf("%s\n", nombre);
```

Todo eso también funciona en **Play** y con **En vivo**. En la placa necesitas el visor 0.6.0: si tienes uno anterior, la app te avisa para que lo actualices.

**Gráficos.** Selecciona el gráfico y, en **Dato enlazado**, elige un dato para cada serie. En **Cada (ms)** decides cada cuánto se agrega un punto. Con 60 puntos y 1000 ms, por ejemplo, muestra el último minuto. Si son muchos puntos, apaga **Marcar puntos** para ver solo la línea.

**Botones que cambian un dato.** En **Eventos**, agrega la acción **Cambiar un dato**. Puede poner un valor, sumar o restar, o alternar entre sí y no. Así haces un botón «+10» o «Marcha / Paro» sin escribir código.

### Panel en el PC, para placas sin pantalla

Si tu placa no tiene pantalla, el panel se ve en el computador. Los datos llegan por el cable USB o por Wi-Fi, sin internet. Desde la versión 0.12.0.

![Un panel en el computador con los datos de la placa](imagenes/guia/panel_pc.png)

1. Crea un proyecto y elige tu placa, por ejemplo «ESP32 DevKit».
2. Presiona la pestaña **Panel en el PC**. Aparece un panel de ejemplo ya armado, que puedes cambiar como cualquier diseño.
3. En la pestaña **Programa**, presiona **Compilar y grabar**. El programa de ejemplo ya conversa con el panel (desde la 0.12.1).
4. Vuelve a **Panel en el PC** y presiona **Abrir panel**. La temperatura inventada se dibuja sola, y el interruptor «motor» enciende el LED de la placa.

Para mandar tus propios datos, escribe por USB el nombre del dato, dos puntos y el valor. Puedes mandar varios en una línea:

```
temperatura:23.5,humedad:40
```

La velocidad del panel debe ser la misma que usa tu programa.

Lo que mueves en el panel le llega a la placa igual, por ejemplo `motor:1`. En **Qué escribir en la placa** hay ejemplos para copiar en Arduino, C y MicroPython.

Si la placa manda un dato que no está en tu panel, aparece un botón para crearlo. Si se suelta el cable, el panel se vuelve a conectar solo.

**Sin cable, por Wi-Fi** (desde la 0.13.0, en programas nuevos en C y C++). Con el cable puesto, abre **Configurar Wi-Fi** y escribe tu red. Después elige **Wi-Fi** en vez de **Cable USB**. Tus programas de versiones anteriores siguen funcionando por cable.

### Tu panel en Node-RED

Node-RED es un programa gratis para armar tableros web y unir aparatos. PanelGlint convierte tu panel en un tablero de Node-RED. Desde la versión 0.13.0.

![El panel convertido en un tablero de Node-RED](imagenes/guia/node-red.png)

1. Abre tu panel y presiona **Node-RED**.
2. Presiona **Copiar el código**.
3. En Node-RED instala `@flowfuse/node-red-dashboard`, importa el código y presiona **Instanciar** (en inglés, *Deploy*).
4. Para ver los datos en vivo, activa **Compartir los datos con el Node-RED de este PC**. La placa sigue conectada a PanelGlint, y lo que tocas en el tablero le llega.

También puedes ver y editar el tablero sin salir de PanelGlint. Queda parecido, no idéntico, porque Node-RED acomoda los objetos en una cuadrícula.

**El código lleva una clave de tu PC.** Si se lo pasas a alguien, usa después **Cambiar la clave**.

Con una placa que sí tiene pantalla, ábrelo desde **Herramientas → Panel en el PC**.

### Inspector

Tiene tres pestañas y siempre muestra el objeto seleccionado.

**Propiedades:** nombre, posición, tamaño y los datos propios de cada objeto, como el mínimo y el máximo de un medidor. El **nombre** importa: es el que usarás en tu código, con `ui_` adelante.

![Propiedades](imagenes/guia/diseno-seleccion.png)

**Estilo:** colores, bordes, sombras, texto y espacios.

![Estilo](imagenes/guia/inspector-estilo.png)

- **Parte:** qué trozo del objeto cambias. Por ejemplo, el fondo o la aguja de un medidor.
- **Estado:** cuándo se aplica. Con **Presionado** cambias cómo se ve un botón mientras lo tocan.
- **Estilos listos:** doce diseños para aplicar con un clic.

**Eventos:** lo que pasa cuando alguien toca o cambia el objeto. Eliges **cuándo** (al hacer clic, al cambiar el valor, al cargar la pantalla…) y **qué hace**: cambiar de pantalla, mostrar u ocultar, poner un valor en una etiqueta, reproducir una animación, cambiar el tema o llamar a una función tuya.

### Animaciones

![Animaciones](imagenes/guia/animaciones.png)

1. Selecciona un objeto y presiona **Animaciones** en la barra.
2. Presiona **Nueva animación** y elige qué cambia: opacidad, posición, tamaño, escala o rotación.
3. Pon cuánto **dura** y, si quieres, una **espera** antes de partir.
4. Presiona **Probar**.
5. Para que ocurra en la placa, agrega a un evento la acción **Reproducir una animación**.

### Play y LVGL real

- **Play** (F5) prueba la pantalla: los botones y eventos funcionan como en la placa.
- **LVGL real** dibuja la vista con la misma biblioteca que usa la placa. Conviene dejarlo encendido.

### Ajustes del proyecto

En **Archivo → Ajustes del proyecto** cambias el nombre, la resolución, la placa y el tema.

![Ajustes del proyecto](imagenes/guia/ajustes-proyecto.png)

---

## 7. Herramientas de Programa

![Pestaña Programa](imagenes/guia/programa.png)

La primera vez que entras, la carpeta del código se crea sola junto a tu proyecto. Escribe y listo: se guarda solo. Para usar otro lenguaje, presiona el primer botón.

| Botón | Qué hace |
|---|---|
| Lenguaje (primer botón) | Cambia de lenguaje. Cada uno tiene su carpeta y no pierdes nada al cambiar |
| **Compilar** (Ctrl+R) | Revisa y prepara el programa, sin tocar la placa |
| **Grabar en la placa** | Pasa a la placa lo último que compilaste |
| **Compilar y grabar** (Ctrl+U) | Hace las dos cosas |
| **Monitor** | Muestra lo que imprime la placa y te deja escribirle |
| **Bibliotecas** | Agrega código de otras personas: sensores, Wi-Fi, pantallas… |
| **Fragmentos** | Inserta trozos de código listos |
| **Placa** | Identifica, respalda, restaura o borra la placa |
| **ESP-IDF** | Instala las herramientas para ESP32 y muestra si están listas |

**¿Demora la primera vez?** En C y C++ se compila también todo ESP-IDF, y puede tardar varios minutos. Desde la versión 0.14.0, PanelGlint adelanta ese trabajo mientras escribes, y un proyecto nuevo aprovecha lo que ya compilaste en otros parecidos. Se apaga en **Herramientas**.

Si hay un error, aparece en rojo en **Salida**. Haz clic en él y te lleva a la línea.

> **Grabar reemplaza el programa que tenga la placa.** Si quieres conservarlo, haz antes un respaldo con el botón **Placa**.

### Qué lenguaje elegir

![Lenguajes](imagenes/guia/lenguajes.png)

| Lenguaje | Cuándo conviene | Instalación |
|---|---|---|
| Python (MicroPython) | Estás aprendiendo o quieres probar rápido | Automática |
| C++ de Arduino | Ya conoces Arduino o usas una placa Arduino | Automática |
| C o C++ | Quieres mostrar en la placa la pantalla que diseñaste | Automática |
| PlatformIO, Rust o Go | Ya trabajas con ellos | Aparte: el botón **Comandos** dice de dónde |
| Otro lenguaje | Tienes tus propias herramientas | Escribes tú los comandos |

La app muestra solo los que sirven para tu placa. La etiqueta **Usa tu diseño** indica cuáles muestran la pantalla que dibujaste.

### Instalar ESP-IDF

Hace falta solo para C y C++ en placas ESP32. La versión completa ya lo trae instalado.

1. Presiona **Instalar ESP-IDF**, arriba a la derecha.
2. Presiona otra vez **Instalar ESP-IDF** en la ventana y acepta.
3. Espera entre 15 y 40 minutos. Se hace una sola vez.

![Herramientas de compilación](imagenes/guia/herramientas.png)

### Cambiar la pantalla desde tu código

La forma más simple son los [datos](#datos-la-pantalla-se-actualiza-sola): una línea por valor y sin bloquear la pantalla. Lo que sigue sirve para todo lo demás.

En C, tu código va en `main/app.c`. Ya trae dos funciones:

- `app_inicio()` corre una vez, al encender.
- `app_bucle()` corre cada 100 milisegundos.

Para cambiar algo de la pantalla, usa el nombre del objeto con `ui_` adelante, entre `lumina_bloquear()` y `lumina_soltar()`:

```c
lumina_bloquear();
lv_label_set_text(ui_Etiqueta1, "Hola");
lumina_soltar();
```

El diseño se exporta solo cada vez que compilas.

### Bibliotecas y fragmentos

**Bibliotecas:** escribe lo que buscas, por ejemplo `dht22`, y presiona **Agregar**. En C se descargan la próxima vez que compilas.

![Bibliotecas](imagenes/guia/bibliotecas.png)

**Fragmentos:** pon el cursor donde quieres el código, elige un fragmento y presiona **Insertar**. Lee su descripción, porque algunos reemplazan una función completa.

![Fragmentos](imagenes/guia/fragmentos.png)

### Sensores y módulos

Marca las piezas que tienes y PanelGlint hace el resto: elige pines que no chocan en tu placa, te muestra cómo conectar cada cable y arma un programa que las usa todas a la vez. Desde la versión 0.13.0.

![Cómo se conecta cada cable](imagenes/guia/sensores-conectar.png)

1. Entra a **Programa → Sensores y módulos**.
2. Toca tus piezas, o empieza con un proyecto listo: **alarma de movimiento**, **estación de temperatura** o **servo con joystick**.
3. Conecta los cables siguiendo el dibujo y la tabla, **con el USB desconectado**.
4. Presiona **Crear el programa**, grábalo en la placa y abre **Panel en el PC** para ver los valores y mover los mandos.

![El panel con los valores de los sensores](imagenes/guia/sensores-panel.png)

Funciona en Arduino, Python (MicroPython) y C con ESP-IDF, según tu placa, sin instalar bibliotecas. Incluye sensores de movimiento, temperatura, luz, obstáculos y distancia, joystick, relés, servo y más.

Si agregas o quitas piezas, revisa otra vez la tabla: los pines pueden cambiar.

> [!WARNING]
> Usa solo baja tensión. No conectes los relés a la red eléctrica de tu casa. Los motores necesitan un controlador y su propia fuente: nunca los conectes directo a la placa.

**Probado con piezas reales** en una ESP32 DevKit: temperatura y humedad DHT11 (HW-481), luz (HW-072), obstáculos (HW-201) y movimiento (HC-SR501). Las demás se probaron en simulación.

### Pantallas pequeñas: LCD de texto y OLED

Para las pantallas que se conectan con cables a la placa. Desde la versión 0.13.0.

| OLED de 0,96" | LCD de 16 × 2 |
|---|---|
| ![OLED real con el diseño](imagenes/guia/oled-real.jpg) | ![LCD real con el diseño](imagenes/guia/lcd-real.jpg) |

1. Con una placa sin pantalla, presiona la pestaña **Pantallas pequeñas** y elige **LCD de texto** u **OLED**.
2. Elige tu modelo. En las LCD el número suele venir impreso atrás: 1602 son 16 letras en 2 filas. Las OLED se miden de esquina a esquina.
3. Escribe o dibuja lo que quieres ver. Entre llaves van los datos que cambian, como `{temperatura}`.
4. Conecta los cables que te muestra, con el USB desconectado.
5. Presiona **Crear el programa** y grábalo.

- **¿La LCD muestra cuadros o nada?** Gira con un destornillador el potenciómetro azul de atrás: es el contraste.
- **¿Se ve muy débil?** Esas pantallas están hechas para 5 V. Con una placa de 3,3 V, como la ESP32, usa un conversor de nivel. El dibujo de la app lo muestra.

Están probadas en piezas reales la OLED de 0,96" (SSD1306, por I2C) y la LCD 1602 con adaptador I2C. Los demás modelos se probaron en simulación.

### Simulador: prueba tu circuito sin quemar nada

Desde la versión 0.13.0.

| En 2D | En 3D |
|---|---|
| ![Simulador en 2D](imagenes/guia/luces-2d.jpg) | ![Simulador en 3D](imagenes/guia/luces-3d.jpg) |

**¿Prefieres verlo?** Aquí está el [video del simulador](https://youtu.be/xS50xuVkCek), de 2 minutos y medio.

**La forma más rápida:** en el inicio, presiona **Simular un circuito**. Entras directo, sin crear un proyecto. Tu circuito queda guardado en tu computador, y con **Guardar como proyecto** lo conviertes en uno. Desde la versión 0.16.0; desde la 0.17.1, tu programa también se va con el proyecto, listo para la placa.

![El botón Simular un circuito en el inicio](imagenes/guia/inicio.jpg)

Con el circuito de un proyecto:

1. Entra a **Programa → Simulador**. PanelGlint arma el circuito con las piezas y pantallas pequeñas de tu proyecto, o puedes empezar con un ejemplo.
2. Presiona **Simular** y usa el joystick, los botones y los sensores: verás moverse el servo, encender los LED y cambiar la pantalla.
3. El revisor te avisa si algo dañaría una pieza y cómo arreglarlo.

Corre programas en MicroPython para ESP32 y Raspberry Pi Pico. Desde la versión 0.15.1 también corre los de Arduino, y desde la 0.17.0 sus 71 placas corren programas, sin compilarlos ni instalar nada: elige **Mi programa** y presiona **Simular**.

![Un programa de Arduino en la ESP32 del simulador](imagenes/guia/arduino-esp32.jpg)

Incluye versiones propias de más de 60 bibliotecas: DHT, Servo, LCD I2C, OLED y TFT de Adafruit, NeoPixel, FastLED, Keypad, AccelStepper, BME280, MPU6050, RTClib, MFRC522, U8g2 y más. Si hay un error, te dice cuál es y en qué línea. Todavía no corre programas con tareas de FreeRTOS, sueño profundo o bibliotecas como SD: en esos casos te avisa. Que un programa funcione aquí no asegura que compile en la placa.

Si tu programa está en otro lenguaje, prueba el circuito con uno equivalente en MicroPython.

En 3D, desde la versión 0.14.0, cada placa y cada pieza tiene su propio modelo: arrastra para girar la mesa y usa la rueda para acercarte.

![Placa ESP32, sensores, joystick, relés y servo del simulador 3D](imagenes/guia/piezas-3d.jpg)

#### Las pantallas se encienden

🧪 En prueba, desde la versión 0.17.0. Presiona **Simular** y se enciende la pantalla de la placa, en 2D y en 3D.

| Tu diseño en 3D | Las demás pantallas |
|---|---|
| ![Placa con su pantalla encendida en 3D](imagenes/guia/pantalla-encendida-3d.jpg) | ![Pantallas redondas, de números, matrices y tinta electrónica](imagenes/guia/pantallas-encendidas.jpg) |

- **Tócala con el mouse.** Los botones y deslizadores de tu diseño responden.
- **Une los datos:** si tu programa imprime `grados:23.5`, cambia el dato «grados» de tu diseño. Cuando mueves un control, el programa recibe una línea igual.
- **Dibuja desde el programa** con TFT_eSPI, M5Unified o la biblioteca de la Arduino GIGA. Si en la placa de verdad esa biblioteca no sirve, te avisa.
- **Edítala:** «Editar la pantalla» te lleva al diseño, y «Volver al simulador» te trae de vuelta. En las de números, matrices, colores y tinta, haz clic en la pieza, escribe lo que debe mostrar y presiona **Crear el programa**.
- **micro:bit y UNO R4:** dibuja con clics las luces de la placa. Los botones de la micro:bit también se aprietan.

En la placa de verdad, tu diseño lo muestra el programa en C, C++ o Arduino que crea PanelGlint. Un programa en Python o MicroPython lo enciende solo en el simulador.

#### micro:bit y Raspberry Pi

🧪 En prueba: funcionan en el simulador, pero todavía no las hemos probado con las placas en la mano. Si tienes una, [cuéntanos cómo te fue](https://github.com/Curi6054/panelglint/discussions).

- **micro:bit v2:** MicroPython con su módulo `microbit`, o Arduino.
- **Raspberry Pi:** Python con `gpiozero`, `RPi.GPIO`, `smbus`, `spidev` y `RPLCD`. El archivo LEEME de tu programa explica cómo pasarlo a la Raspberry.

#### Placas y piezas

Desde la versión 0.16.0 hay [71 placas y 157 piezas](CATALOGO.md). Escribe en el buscador lo que necesitas: «temperatura», «luz», «motor»… Las más usadas están primero. Si el simulador todavía no lee los datos de una pieza, su ficha lo dice.

![Las piezas del simulador](imagenes/guia/catalogo-piezas.jpg)

No simula Wi-Fi, Bluetooth, radios, sonido, cámara, microSD; en las pantallas sueltas en colores, tampoco el toque. Es una ayuda, no una garantía: revisa los cables antes de enchufar.

### Protoboard y cables ordenados

Desde la versión 0.15.1. La protoboard es la base con hoyos donde se enchufan las piezas sin soldar. Tus piezas llegan puestas en una, con la energía y la tierra marcadas, y los cables se acomodan solos.

| En 2D | En 3D |
|---|---|
| ![Circuito en protoboard en 2D](imagenes/guia/protoboard-2d.jpg) | ![Circuito en protoboard en 3D](imagenes/guia/protoboard-3d.jpg) |

- **Los 5 hoyos de cada columna están unidos por dentro.** Lo que enchufas en la misma columna queda conectado. Pasa el mouse por un hoyo y verás cuáles son.
- **Las líneas largas son los rieles:** reparten la energía (+) y la tierra (GND).
- **¿A dónde va este cable?** Pasa el mouse por un cable o una pieza y se ilumina el camino. Con la tecla **C** los recorres uno por uno.
- **Ordenar** acomoda los cables, y **Ordenar en protoboard** también las piezas. Las conexiones no cambian y puedes deshacer con Ctrl + Z.

![El camino de los cables de un sensor](imagenes/guia/cable-a-donde-va.jpg)

### Lecciones: aprende desde cero

Desde la versión 0.15.0. Cinco circuitos cortos dentro del simulador. No necesitas una placa, y tu proyecto no se toca.

| Las cinco lecciones | Un paso en 2D |
|---|---|
| ![Lista de lecciones](imagenes/guia/lecciones.jpg) | ![Un paso de la lección en 2D](imagenes/guia/leccion-2d.jpg) |

1. En el inicio, presiona **¿Nunca has usado una placa?**, o entra a **Simulador → Lecciones**.
2. Haz lo que dice cada paso. La mesa te muestra la pieza y dónde va el cable, en 2D o 3D.
3. Presiona **Revisar**. Si algo está mal, te dice qué cambiar. También puedes usar **Saltar este paso**: lo deja armado.
4. Al final, **Probar en tu placa** te da la lista de piezas, las conexiones y el programa.

Puedes salir cuando quieras: el avance queda guardado. Las lecciones usan una ESP32 DevKit y Python (MicroPython).

### ¿Por qué no funciona?

En el simulador, presiona **¿Por qué no funciona?**. Te muestra una causa a la vez, empezando por lo que podría dañar una pieza: 5 V en un pin de 3,3 V, un LED sin resistencia, un cable que no coincide con el programa, un LED al revés o un error del código.

![El cable y el programa no usan el mismo pin](imagenes/guia/por-que-no-funciona.jpg)

**Lista antes de enchufar** te entrega todas las conexiones, con la fila y la columna de la protoboard, para imprimirlas o copiarlas.

![Lista antes de enchufar](imagenes/guia/lista-antes-de-enchufar.jpg)

### Monitor y gráfico

1. Conecta la placa y presiona **Monitor**.
2. Si ves símbolos raros, cambia la **velocidad**: debe ser la misma de `Serial.begin()` en tu programa.
3. Presiona **Gráfico** para dibujar los números. Funciona si tu programa imprime así: `temperatura:21.5,humedad:40`.
4. En el gráfico puedes pausar, ocultar una serie o guardar los datos en un archivo CSV para Excel.

### Respaldar una placa

Sirve para ESP32 y ESP8266.

![Herramientas de la placa](imagenes/guia/placa.png)

1. Presiona **Placa** y luego **Respaldar**.
2. Espera sin desconectar el cable. Con 16 MB tarda unos 4 minutos.
3. Guarda el archivo `.bin` en un lugar seguro: puede contener la clave de tu Wi-Fi, así que no lo compartas.

Para volver atrás usa **Restaurar un respaldo** y elige ese archivo. **Borrar todo** deja la placa vacía y no se puede deshacer.

### Plugins

En **Herramientas → Plugins** agregas fragmentos, plantillas, bibliotecas recomendadas y paletas hechas por otras personas. Solo traen datos: no ejecutan programas en tu PC.

![Plugins](imagenes/guia/plugins.png)

Desde la versión 0.8.2, **Ver catálogo** muestra los plugins de la [comunidad](https://github.com/Curi6054/panelglint-comunidad) y los instala con un botón. También puedes crear los tuyos desde esa misma ventana: [cómo crear y compartir un plugin](https://github.com/Curi6054/panelglint-comunidad/blob/main/CREAR_PLUGINS.md).

### Conexión con Claude

Con la herramienta gratuita [PanelGlint para Claude](https://github.com/Curi6054/panelglint-comunidad/tree/main/herramientas/panelglint-para-claude), Claude puede ver la app, diseñar pantallas y escribir el programa contigo. Funciona solo cuando la activas en **Herramientas → Activar conexión con Claude**.

---

## 8. Ver el diseño en la placa: En vivo

**En vivo** muestra tu diseño en la placa mientras lo editas, sin compilar. Por ahora funciona solo con la placa **Guition JC-ESP32P4**. Con otras placas usa **Compilar y grabar**.

![En vivo](imagenes/guia/en-vivo.png)

1. Conecta la placa y presiona **En vivo**.
2. La primera vez, presiona **Cargar visor en la placa**. **Reemplaza el programa que tenga**, así que respáldala antes si te importa.
3. Presiona **Conectar la placa** y edita: cada cambio aparece en la placa.
4. Con **Guardar en la placa**, el diseño queda fijo aunque desconectes el PC.

Las funciones que escribes en C no corren en vivo.

---

## 9. Cámara ESP32-CAM

![Pestaña Cámara](imagenes/guia/camara-inicio.png)

1. En el inicio elige **Usar la ESP32-CAM** y presiona **Abrir la cámara**.
2. Conecta la placa al PC. La ESP32-CAM necesita su base USB; otras, como la Freenove ESP32-WROVER, traen el USB en la misma placa.
3. La primera vez, presiona **Cargar firmware de cámara**. Reemplaza el programa que tenga.
4. Presiona **Conectar la cámara**. El video viaja por el cable, sin internet. También puede ir [por Wi-Fi](#cámara-por-wi-fi).

| Botón | Qué hace |
|---|---|
| **Foto** | Guarda lo que ves |
| **Foto en alta** | Toma una foto a 1600 × 1200 |
| **Grabar video** | Graba hasta que presiones **Detener** |

**Mejorar imagen.** El computador quita el ruido del video, lo agranda al doble y le da nitidez. La placa no trabaja más. Elige **Suave**, **Fuerte** o **Apagado**. Sirve para **Foto** y **Grabar video**, no para **Foto en alta**. No inventa detalles: limpia y afina lo que llega.

**Los ajustes se recuerdan.** El espejo, el tamaño, el brillo y los demás vuelven solos cada vez que conectas la misma cámara.

- **¿Se ve lento?** Baja el tamaño a 320 × 240 o sube la compresión.
- **¿La imagen sale como en un espejo o de cabeza?** Marca **Espejo** o **Al revés**, en «Orientación».
- **¿Va a menos de 10 cuadros por segundo?** Algunas cámaras, como la GC0308, no comprimen la imagen y lo hace la placa. Con poca luz también van más lento. En esas cámaras el tamaño máximo es 640 × 480.
- **¿No entra en modo de carga?** Mantén presionado IO0, presiona RST y suelta IO0.
- **¿No aparece la imagen?** Desconecta el USB, abre el seguro negro del conector, mete bien el cable plano y cierra el seguro.

No dejes el flash al máximo mucho rato, porque se calienta.

### Cámara por Wi-Fi

Desde la versión 0.13.0. La placa puede quedar en un cargador de celular, lejos del computador.

| La placa en un cargador | El video en el computador |
|---|---|
| ![La placa con cámara en un cargador de celular](imagenes/guia/camara-cargador.jpg) | ![La cámara en directo por Wi-Fi](imagenes/guia/camara-wifi.png) |

1. Conéctala una vez con el cable, abre la sección **Wi-Fi** del panel derecho y escribe tu red y su clave. Las placas ESP32 usan redes de 2,4 GHz.
2. En la barra, cambia **USB** por **Wi-Fi** y presiona **Conectar la cámara**.
3. Ahora puedes desenchufarla del computador y ponerla en un cargador.

**¿Se ve a saltos?** Desde la versión 0.14.0, en las cámaras que no comprimen la imagen, elige la **Prioridad**: **Equilibrada**, **Fluidez** (más cuadros, menos detalle) o **Calidad**. Necesita el firmware de cámara 1.3.0, que es nuevo y todavía se está probando en placas reales: cuéntanos en el [foro](https://github.com/Curi6054/panelglint/discussions) cómo te fue.

Solo puede entrar el computador con que la configuraste. El video no va cifrado: úsalo en tu propia red. Si vuelves a cargar el firmware de cámara, hay que escribir el Wi-Fi otra vez.

### Fotos en la microSD

Desde la versión 0.13.0, si tu placa trae ranura. En **Tarjeta microSD** puedes guardar una foto, verlas, bajarlas y borrarlas. Con **Guardar fotos sola** toma una cada cierto tiempo aunque el computador esté apagado. PanelGlint nunca formatea la tarjeta.

### No sé qué placa con cámara tengo

No importa: carga el mismo firmware de cámara y PanelGlint la busca.

1. El firmware prueba, uno por uno, los pines de cada placa que conoce: **ESP32-CAM (AI-Thinker)**, **Freenove ESP32-WROVER**, **ESP-EYE** y dos **M5Stack Camera**.
2. Cuando la cámara contesta, se queda con esos pines.
3. Al conectar, en el panel derecho, sección **Conexión**, aparece «Cámara encontrada» con la cámara y la placa.

Si ninguna contesta, puede ser el cable plano, la cámara, o una placa con otros pines. En ese caso, cuéntalo en el [foro](https://github.com/Curi6054/panelglint/discussions) con una foto de la placa por los dos lados.

Está probado en una Freenove ESP32-WROVER v3.0. Las demás usan los pines que publica el fabricante y falta probarlas.

**¿Y si la placa no tiene cámara?** Presiona **No sé qué placa tengo** (desde la versión 0.13.0):

1. Conecta la placa por USB y presiona **Leer la placa**. No borra nada: solo se reinicia.
2. PanelGlint junta las pistas que entrega: el adaptador USB, el chip y la memoria. Si quieres, también prueba qué cámara contesta; eso sí reemplaza el programa que tiene.
3. Te sugiere qué placas calzan y por qué. Compara con el nombre impreso y presiona **Usar esta placa**.

Es una sugerencia, porque el modelo exacto no viene guardado en la placa: dos marcas pueden usar el mismo chip con los pines conectados de otra forma.

---

## 10. Guardar, exportar y actualizar

**Guardar.** Los proyectos nuevos se crean solos en `Descargas\PanelGlint\Proyectos` (o en `Descargas\Lumina_Studio\Proyectos` si lo instalaste antes de la 0.9.0). Desde la versión 0.8.3, el diseño y el código se guardan solos un segundo después de cada cambio.

Si quieres cambiar algo, está en el menú **Archivo**:

| Opción | Para qué sirve |
|---|---|
| Guardar como… | Hace una copia del proyecto, con su programa, en otra carpeta |
| Guardado automático | Lo apaga o lo enciende. Apagado, guardas con **Ctrl+S** |
| Abrir la carpeta del proyecto | Muestra tus archivos en el Explorador |
| Usar otra carpeta para el programa… | Trabaja con código que ya tienes en otro lugar |
| Exportar en otra carpeta… | Elige dónde queda el código C del diseño |

**Exportar el código.** Solo hace falta si vas a usar el diseño en un proyecto de ESP-IDF tuyo. Presiona **Exportar código** y sigue los pasos que aparecen. Queda en una carpeta junto a tu proyecto.

![Código exportado](imagenes/guia/exportar.png)

### Compartir un proyecto

Desde la versión 0.15.0, en **Archivo → Compartir proyecto…**. Guarda el diseño, el circuito, las imágenes y el programa en un solo archivo `.panelglint`.

![Compartir proyecto](imagenes/guia/compartir.jpg)

Si algo de tu código parece una clave, te muestra la línea y la cambia solo en el archivo que vas a mandar. Reconoce las claves más comunes, no todas: revisa tu código antes de compartir.

**Para abrir uno**, usa **Archivo → Abrir…**, haz doble clic en el archivo o arrástralo a la ventana. Queda en una carpeta nueva. PanelGlint no compila ni graba el programa hasta que confirmes que lo leíste: lo escribió otra persona.

### Importar de otros programas

Presiona **Importar…** en el inicio o en el menú **Archivo**, o arrastra el archivo a la ventana. PanelGlint reconoce de qué programa viene. Wokwi, desde la versión 0.15.0; los demás, desde la 0.15.1.

| Programa | Qué archivo elegir | Qué llega |
|---|---|---|
| Wokwi | el `.zip` del proyecto, o su `diagram.json` | circuito y programa; con el `diagram.json` solo, el circuito |
| Velxio | el `.vlx` | circuito y programa |
| Fritzing | el `.fzz` | lo dibujado en la vista de protoboard, y el programa si lo guardaste ahí |
| Tinkercad | el `.brd` y el `.ino`, juntos | piezas, conexiones y código, pero no el orden del dibujo |
| Arduino IDE | el `.ino`, o la carpeta del programa | el programa |
| MicroPython | el `.py` | el programa |
| PlatformIO | el `platformio.ini`, o la carpeta del proyecto | el programa y su placa |
| EEZ Studio | el `.eez-project` | las pantallas LVGL |
| SquareLine Studio | el `.spj`, dentro de su carpeta | las pantallas LVGL, con sus imágenes y fuentes |

1. Elige el archivo. Antes de crear nada, verás qué se trajo y qué no.
2. Presiona **Crear el proyecto**.
3. Abre el **Simulador** para ver el circuito.

![Resumen de lo que se trajo de Wokwi](imagenes/guia/importar-wokwi.jpg)

Con un programa suelto de Arduino o MicroPython, PanelGlint puede armar el circuito si entiende todos sus pines. Compáralo con el tuyo antes de conectar. No todas las piezas de esos programas existen aquí: las que faltan aparecen en la lista.

Es una función nueva: si un archivo no llega bien, cuéntalo en el [foro](https://github.com/Curi6054/panelglint/discussions). Esos programas son independientes de PanelGlint, y sus nombres pertenecen a sus dueños.

### Actualizar y desinstalar

**Actualizar.** Ve a **Ayuda → Buscar actualizaciones**. La app descarga la versión nueva y se reinicia sola. Tus proyectos no se tocan. Si tu versión es anterior a la 0.7.2, sigue [esta guía](ACTUALIZAR.md).

**Desinstalar.** Copia antes tu carpeta `Proyectos` a otro lugar. Después cierra el programa y borra `Descargas\PanelGlint` y el ícono del escritorio. ESP-IDF queda aparte, en `C:\Espressif`.

---

## 11. Atajos de teclado

| Atajo | Qué hace |
|---|---|
| Ctrl+S / Ctrl+Shift+S | Guardar / Guardar como |
| Ctrl+O | Abrir |
| Ctrl+Z / Ctrl+Y | Deshacer / rehacer |
| Ctrl+C / Ctrl+V / Ctrl+D | Copiar / pegar / duplicar |
| Supr | Borrar lo seleccionado |
| Flechas | Mover 1 píxel (con Shift, 10) |
| Alt al arrastrar | Mover sin que se pegue a las guías |
| Ctrl + rueda | Acercar o alejar |
| Rueda del medio, o Alt + arrastrar | Desplazar el lienzo |
| F5 | Play |
| Ctrl+E | Exportar código |
| Ctrl+R / Ctrl+U | En Programa: compilar o ejecutar / grabar |
| Ctrl+F / Ctrl+Shift+F | En Programa: buscar en el archivo / en todos |

---

## 12. Problemas comunes

| Problema | Qué hacer |
|---|---|
| El instalador dice que PanelGlint está abierto | Ciérralo y vuelve a abrir el instalador |
| Compilar falla y tu carpeta tiene tildes, ñ o paréntesis | Actualiza a la 0.15.0 o más nueva |
| «No se pudo conectar con GitHub» | Revisa tu internet. En algunas redes de trabajo o estudio está bloqueado |
| El instalador completo terminó, pero falta ESP-IDF | Abre otra vez el mismo instalador, o usa **Programa → Instalar ESP-IDF** |
| No aparece la placa | Prueba otro cable USB que sea de datos y otro puerto. Si sigue igual, instala el controlador de su adaptador, normalmente CH340 o CP210x |
| El puerto está ocupado | Cierra Arduino IDE u otro programa que use la placa |
| La placa no entra en modo de carga | Mantén BOOT, presiona RESET y suelta BOOT. Prueba de nuevo |
| El monitor muestra símbolos raros | Cambia la velocidad del monitor |
| Con una fuente tuya, las tildes salen como cuadrados | En **Recursos**, revisa que sus **Rangos** incluyan `0xA0-0xFF`, o usa Montserrat |
| Una ventana falla | Presiona **Volver al programa**; tu proyecto sigue abierto |

¿Tu problema no está aquí? [Infórmalo con este formulario](https://github.com/Curi6054/panelglint/issues/new?template=1-problema.yml): di qué placa tienes, qué hiciste y qué mensaje apareció. No subas respaldos `.bin` ni claves de Wi-Fi.

---

¿Te sirvió PanelGlint? Puedes [apoyar a Curi en Ko-fi](https://ko-fi.com/curi6054). Es voluntario: el programa es gratis.
