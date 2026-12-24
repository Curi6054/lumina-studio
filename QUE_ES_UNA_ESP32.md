# ¿Qué es una ESP32? Y en qué se diferencia de Arduino y Raspberry Pi

Esta página es para quien parte de cero. No necesitas saber de electrónica ni de programación.

**La respuesta corta:** una ESP32 es un computador muy pequeño y barato, con Wi-Fi y Bluetooth, que hace una sola tarea sin parar: medir, encender, avisar o mostrar algo. Tú le escribes el programa.

## Contenido

1. [Qué es una ESP32](#qué-es-una-esp32)
2. [Chip, módulo y placa](#chip-módulo-y-placa)
3. [La familia ESP32](#la-familia-esp32)
4. [Arduino y Raspberry Pi](#arduino-y-raspberry-pi)
5. [Cuál te conviene](#cuál-te-conviene)
6. [Qué se puede hacer](#qué-se-puede-hacer)
7. [Cómo se programa](#cómo-se-programa)
8. [Qué comprar para empezar](#qué-comprar-para-empezar)
9. [Cuidados para no quemarla](#cuidados-para-no-quemarla)
10. [Palabras que vas a escuchar](#palabras-que-vas-a-escuchar)

---

## Qué es una ESP32

Es un **microcontrolador**: un chip que trae procesador, memoria y conexiones para sensores y motores. Lo fabrica la empresa **Espressif**. Hay uno parecido dentro de muchos enchufes inteligentes, ampolletas Wi-Fi, termostatos y juguetes.

| Un computador | Una ESP32 |
|---|---|
| Hace muchas cosas a la vez | Hace la tarea que le programaste |
| Tiene Windows, macOS o Linux | No tiene un sistema como esos: corre tu programa |
| Demora en encender | Parte casi al instante |
| Usa teclado, mouse y monitor | Usa sensores, botones, luces, motores y pantallas chicas |

Se hizo popular porque es barata, trae **Wi-Fi y Bluetooth** incluidos y hay miles de ejemplos en internet.

## Chip, módulo y placa

La misma ESP32 se vende en tres formatos. Para aprender, elige la **placa**.

| Formato | Qué es | Para quién |
|---|---|---|
| **Chip** | La pieza negra sola | Fábricas |
| **Módulo** | El chip con memoria y antena, bajo una tapa metálica. Se llama, por ejemplo, ESP32-WROOM o ESP32-WROVER | Quienes diseñan sus propios circuitos |
| **Placa de desarrollo** | El módulo ya montado, con conexión USB, botones y pines | **Para empezar** |

Y hay placas de varios tipos:

- **Común (DevKit):** solo pines. Le conectas lo que quieras.
- **Con pantalla táctil:** para paneles y controles.
- **Con cámara:** como la ESP32-CAM o la Freenove ESP32-WROVER.
- **Muy pequeñas:** como la XIAO o la Super Mini, para proyectos que van dentro de algo.

## La familia ESP32

«ESP32» es el nombre del primer chip y también el de toda la familia. A diciembre de 2026, Espressif tiene **14 modelos** en su página. No necesitas aprenderlos todos: los más usados para empezar son la **ESP32**, la **S3** y la **C3**.

| Modelo | Wi-Fi | Bluetooth | Destaca por |
|---|---|---|---|
| **ESP32** | Sí | Clásico y bajo consumo | La original y la que tiene más ejemplos |
| **ESP32-S2** | Sí | No | Puede actuar como teclado o mouse USB |
| **ESP32-S3** | Sí | Bajo consumo | Pantallas, cámara y voz. La más equilibrada |
| **ESP32-C2** | Sí | Bajo consumo | Muy económica, para productos simples |
| **ESP32-C3** | Sí | Bajo consumo | Pequeña y barata. Buena para empezar |
| **ESP32-C5** | Sí, de 2,4 y 5 GHz | Bajo consumo | Wi-Fi 6 en las dos bandas, Zigbee y Thread |
| **ESP32-C6** | Sí | Bajo consumo | Wi-Fi 6, Zigbee y Thread, para casa inteligente |
| **ESP32-C61** | Sí | Bajo consumo | Wi-Fi 6 más económico |
| **ESP32-H2** | No | Bajo consumo | Zigbee y Thread con poca energía |
| **ESP32-H4** | No | Bajo consumo | Como la H2, con dos núcleos |
| **ESP32-H21** | No | Bajo consumo | Zigbee y Thread, para aparatos a batería |
| **ESP32-P4** | No | No | La más potente para pantallas grandes, cámara y video. Muchas placas le suman otro chip para el Wi-Fi |
| **ESP32-S31** | Sí | Clásico y bajo consumo | Muy nueva: Wi-Fi 6, Zigbee y Thread |
| **ESP32-E22** | Sí, de 2,4, 5 y 6 GHz | Clásico y bajo consumo | Agrega conexión a otro procesador |

La H4, la H21, la S31 y la E22 son recientes: todavía hay pocas placas y pocos ejemplos.

**¿Y las letras?** A grandes rasgos: **S** es más potencia, **C** es económica y conectada, **H** es bajo consumo sin Wi-Fi y **P** es alto rendimiento.

**¿Y la ESP8266?** Es la anterior a la ESP32. Tiene Wi-Fi, pero no Bluetooth. Todavía se usa en placas como la NodeMCU y la D1 mini, pero para un proyecto nuevo conviene una ESP32.

## Arduino y Raspberry Pi

La gente los compara, pero no son lo mismo.

**Arduino** es una marca de placas y también el programa gratuito para programarlas. Nació para enseñar, y por eso es la forma más conocida de empezar. Lo que confunde es que **una ESP32 también se puede programar con Arduino**.

- **UNO R3:** la clásica, con un chip ATmega328P. Simple y resistente, sin Wi-Fi.
- **Mega 2560:** como la UNO, con muchos más pines.
- **UNO R4 WiFi:** más moderna. El Wi-Fi se lo da una ESP32-S3 que trae adentro.
- **Nano ESP32:** una placa Arduino hecha con una ESP32-S3.
- **UNO Q:** mezcla un computador con Linux y un microcontrolador en la misma placa.

**Raspberry Pi** son dos cosas distintas con el mismo nombre:

- **Raspberry Pi (5, 4, Zero 2 W…):** un **computador completo** con Linux. Le conectas monitor, teclado e internet.
- **Raspberry Pi Pico y Pico 2:** un **microcontrolador**, parecido a una ESP32. Las que terminan en **W** tienen Wi-Fi.

| | ESP32 | Arduino UNO R3 | Raspberry Pi Pico 2 W | Raspberry Pi 5 |
|---|---|---|---|---|
| Qué es | Microcontrolador | Microcontrolador | Microcontrolador | Computador |
| Wi-Fi | Casi todas | No | Sí | Sí |
| Sistema | Tu programa | Tu programa | Tu programa | Linux |
| Se apaga | Desenchufando | Desenchufando | Desenchufando | Hay que apagarla antes, como un PC |
| Fuerte en | Aparatos conectados | Aprender electrónica | Aprender con Python | Servidores, video, programas grandes |

También se combinan: por ejemplo, varias ESP32 miden la temperatura de cada pieza y una Raspberry Pi guarda los datos.

## Cuál te conviene

```mermaid
flowchart TD
    A[¿Qué quieres hacer?] --> B[Navegar, un servidor o programas de Linux]
    A --> C[Controlar sensores, luces o motores]
    B --> R[Raspberry Pi 5, 4 o Zero 2 W]
    C --> D{¿Necesitas Wi-Fi<br/>o Bluetooth?}
    D -->|No, quiero aprender electrónica| U[Arduino UNO]
    D -->|Sí| E{¿Lleva pantalla<br/>o cámara?}
    E -->|No| F[ESP32 común o ESP32-C3]
    E -->|Pantalla chica o cámara| G[ESP32-S3]
    E -->|Pantalla grande o video| H[ESP32-P4]
```

Si no sabes por cuál partir, una **ESP32 común** es una apuesta segura: es barata y casi todos los tutoriales la usan.

## Qué se puede hacer

- **Fácil:** encender una luz desde el celular, medir temperatura y humedad, un timbre que avisa.
- **Intermedio:** riego automático, un panel con pantalla táctil, una cámara para mirar la impresora 3D.
- **Avanzado:** un robot, una alarma con varios sensores, una máquina con su propio tablero.

## Cómo se programa

Conectas la placa al computador con un cable USB, escribes el programa y lo grabas. La placa lo recuerda aunque la desenchufes.

| Lenguaje | Para quién |
|---|---|
| **Python (MicroPython)** | El más simple: pruebas al instante |
| **Arduino (C++)** | El que tiene más ejemplos |
| **C con ESP-IDF** | El oficial de Espressif: el más completo y el más difícil |

Así se enciende una luz cada un segundo en Python:

```python
from machine import Pin
import time

led = Pin(2, Pin.OUT)      # en muchas ESP32 la luz está en el pin 2
while True:
    led.value(1); time.sleep(1)
    led.value(0); time.sleep(1)
```

Con **PanelGlint** puedes usar los tres, además de diseñar la pantalla sin escribir código. Si tu placa no tiene pantalla, puedes ver sus datos en el computador. Sigue con [tu primer programa](GUIA.md#4-tu-primer-programa) o con [tu primera pantalla](GUIA.md#3-tu-primera-pantalla).

## Qué comprar para empezar

1. Una placa **ESP32 DevKit** común. Si quieres pantalla, busca una que ya la traiga puesta.
2. Un cable USB **de datos**. Algunos cables solo cargan, y el computador no ve la placa.
3. Una protoboard y cables, para conectar sin soldar.
4. Unos LED con resistencias de 220 o 330 ohm, un botón y un sensor de temperatura.

Antes de comprar una pantalla o una placa especial, revisa si está en el catálogo de PanelGlint: trae 67 placas.

## Cuidados para no quemarla

- **Los pines de la ESP32 trabajan a 3,3 V.** No les conectes 5 V directo. Un Arduino UNO sí usa 5 V, así que ojo al unirlos.
- **No conectes motores directo a un pin.** Usa un controlador (driver) y una fuente aparte.
- **Desconecta la energía antes de cambiar cables.**
- **Nada de 220 V si no sabes trabajar con electricidad.** Para lámparas o electrodomésticos, usa un enchufe inteligente ya hecho o pide ayuda a un electricista.

## Palabras que vas a escuchar

| Palabra | Qué significa |
|---|---|
| **Pin o GPIO** | Cada patita donde conectas algo |
| **Firmware** | El programa que está grabado en la placa |
| **Grabar o flashear** | Pasar tu programa a la placa |
| **Flash** | La memoria donde queda el programa |
| **PSRAM** | Memoria extra para imágenes y pantallas |
| **Monitor serie** | La ventana donde lees lo que escribe la placa |
| **LVGL** | La biblioteca que dibuja botones y medidores en pantallas chicas |
| **BOOT y RESET (o EN)** | Botones para grabar y para reiniciar |
| **Zigbee, Thread** | Redes de bajo consumo para casa inteligente |

---

**¿Te quedó una duda?** Pregunta en el [foro](https://github.com/Curi6054/panelglint/discussions): ninguna pregunta es demasiado básica.

**Fuentes:** [Espressif: lista de chips](https://www.espressif.com/en/products/socs) · [Arduino: placas](https://www.arduino.cc/en/hardware) · [Arduino UNO Q](https://www.arduino.cc/product-uno-q) · [Raspberry Pi: sus series explicadas](https://www.raspberrypi.com/news/raspberry-pi-product-series-explained/) · [Comparación de chips ESP32, Random Nerd Tutorials](https://randomnerdtutorials.com/esp32-chip-guide/). Revisado el 24 de diciembre de 2026.

*ESP32 es una marca de Espressif, Arduino de Arduino y Raspberry Pi de Raspberry Pi Ltd. PanelGlint es independiente y no está asociado con ellas.*
