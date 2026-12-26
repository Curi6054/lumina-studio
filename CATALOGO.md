# Placas y piezas del simulador

**71 placas y 157 piezas**, cada una con su modelo en 3D y su foto en 2D. 139 piezas funcionan en la simulación. Las otras 18 se pueden conectar y el revisor cuida su voltaje, pero el simulador todavía no lee sus datos: están marcadas con 🔌.

[Descargar PanelGlint gratis](README.md#descargar) · [Cómo se usa el simulador](GUIA.md#simulador-prueba-tu-circuito-sin-quemar-nada)

## Piezas

![Las 157 piezas del simulador](imagenes/guia/catalogo-piezas.jpg)

### Básicas (24)

Diodo 1N4007 · LED · Resistencia · Botón · Potenciómetro · Interruptor magnético (reed) · Interruptor deslizante · Microinterruptor con palanca (fin de carrera) · Interruptores DIP (4 llaves) · Termistor suelto (NTC de 10 kΩ) · LED RGB de 4 patas · Barra de 10 LED · Display de 7 segmentos, 1 dígito · Display de 7 segmentos, 4 dígitos · Transistor 2N2222 · Transistor BC547 · Transistor Darlington TIP120 · Registro 74HC595 · Más pines por I2C: MCP23017 · Condensador cerámico · Condensador electrolítico · Bobina (inductor) de 100 µH · Diodo Zener de 5,1 V · LED infrarrojo (emisor)

### Sensores (59)

Sensor de movimiento HC-SR501 · Temperatura y humedad DHT11 · Temperatura y humedad DHT22 · Sensor de distancia HC-SR04 · Fotocelda (LDR suelta) · Humedad de la tierra · Sensor de luz digital HW-072 · Sensor de obstáculos HW-201 · Joystick · Presión y temperatura BMP280 · Gas y humo MQ-2 · Calidad del aire MQ-135 · Sensor de lluvia · Nivel de agua HW-038 · Sensor de fuego KY-026 · Sensor de sonido KY-037 · Sensor de vibración SW-420 · Sensor de inclinación KY-020 · Sensor de imán (Hall) KY-003 · Sensor de imán con dos salidas KY-024 · Botón táctil TTP223 · Perilla giratoria (encoder) KY-040 · Teclado de 16 teclas (4 × 4) · Teclado de 12 teclas (4 × 3) · Acelerómetro y giroscopio MPU6050 · Distancia por láser VL53L0X · Distancia infrarroja Sharp GP2Y0A21 · Distancia a prueba de agua JSN-SR04T · Radar de movimiento RCWL-0516 · Sensor de corriente ACS712 · Temperatura DS18B20 · Temperatura LM35 · Temperatura TMP36 · Módulo con termistor NTC · Sensor de luz BH1750 · Sensor de color TCS34725 · Receptor de control remoto KY-022 · Balanza: HX711 con celda de 5 kg · Reloj DS3231 · Reloj DS1307 · Sensor de pulso KY-039 · Pulso y oxígeno MAX30102 · Señal del corazón (ECG) AD8232 · GPS NEO-6M 🔌 · CO₂ SCD40 · Temperatura y humedad AHT20 · Temperatura, humedad y presión BME280 · Temperatura y humedad SHT31 · Calidad del aire SGP30 · Calidad del aire ENS160 + AHT21 · Medidor de voltaje y corriente INA219 · Lector de tarjetas RFID RC522 · Seguidor de línea TCRT5000 · Lector de huellas AS608 🔌 · Micrófono digital I2S INMP441 🔌 · Micrófono con amplificador MAX4466 · Radar de presencia HLK-LD2410C · Medidor de agua YF-S201 · Sonda de temperatura DS18B20 (a prueba de agua)

### Mueven o encienden (36)

Módulo de 1 relé · Módulo de 2 relés · Módulo de 4 relés · Relé suelto (sin módulo) · Servomotor SG90 · Motor DC de juguete · Controlador de motor DRV8833 · Controlador de motor TB6612 · Controlador de motor L298N · Zumbador activo · Tira de 8 luces WS2812B · Anillo de 16 luces WS2812B · Matriz de 8 × 8 luces WS2812B · Módulo LED RGB KY-016 · Semáforo de 3 luces · Motor paso a paso 28BYJ-48 con ULN2003 · Motor paso a paso NEMA 17 · Controlador paso a paso A4988 · Controlador paso a paso DRV8825 · Controlador paso a paso TMC2209 · Servomotor grande MG996R · Servo de giro continuo (360°) · Controlador de 16 servos PCA9685 · Bomba de agua chica (3 a 6 V) · Ventilador de 5 V · Motor de vibración (moneda) · Solenoide de 12 V · Zumbador pasivo KY-006 · Parlante de 8 Ω 🔌 · Amplificador PAM8403 🔌 · Amplificador I2S MAX98357A 🔌 · Reproductor MP3 DFPlayer Mini 🔌 · Relé de estado sólido SSR-25 DA (lado de control) · Módulo MOSFET IRF520 · Más pines por I2C: PCF8574 · Selector de 16 canales CD74HC4067

### Pantallas (12)

Pantalla LCD de texto I2C · Pantalla OLED I2C · Reloj de 4 dígitos TM1637 · Matriz de 8 × 8 LED MAX7219 · Matriz de 32 × 8 LED (4 MAX7219) · Pantalla en colores de 1,8" ST7735 · Pantalla en colores de 1,3" ST7789 · Pantalla en colores de 2" ST7789 · Pantalla en colores de 2,4" ILI9341 táctil · Pantalla en colores de 2,8" ILI9341 táctil · Pantalla redonda de 1,28" GC9A01 · Tinta electrónica de 2,9"

### Comunicación (12)

Repartidor de I2C TCA9548A · Lector de tarjeta microSD 🔌 · Radio nRF24L01 🔌 · Bluetooth HC-05 🔌 · Bluetooth HC-06 🔌 · Bluetooth de bajo consumo HM-10 🔌 · Radio LoRa SX1278 (Ra-02) con adaptador 🔌 · Wi-Fi ESP-01 (ESP8266) 🔌 · Celular GSM SIM800L 🔌 · Red por cable W5500 Lite 🔌 · Cable largo RS-485 (MAX485) 🔌 · Bus CAN (MCP2515) 🔌

### Energía y conexiones (14)

Protoboard · Pilas · Conversor de nivel · Regulador de 3,3 V AMS1117 · Regulador de 5 V LM7805 · Fuente para protoboard MB102 · Bajador de voltaje LM2596 · Elevador de voltaje MT3608 · Cargador de litio TP4056 con protección · Batería 18650 con portapilas · Batería LiPo de 3,7 V · Panel solar chico (6 V, 1 W) · Bornera de 2 tornillos · Adaptador de enchufe redondo a bornera

Algunas piezas se simulan con límites: por ejemplo, los condensadores se tratan como ya cargados y el zumbador se ve pero no se escucha. La ficha de cada pieza lo dice.

## Placas

![Las 71 placas del simulador](imagenes/guia/catalogo-placas.jpg)

### Sin pantalla (34)

ESP32 DevKit · Arduino UNO · Raspberry Pi Pico · Raspberry Pi Pico W · Raspberry Pi Pico 2 · Raspberry Pi Pico 2 W · ESP32-S3 DevKitC-1 · ESP32-S2 Saola-1 · ESP32-C3 DevKitM-1 · ESP32-C5 DevKitC-1 · ESP32-C6 DevKitC-1 · ESP32-H2 DevKitM-1 · ESP32-P4 Function EV Board · ESP32-CAM · ESP32-WROVER con cámara · XIAO ESP32-S3 · XIAO ESP32-C3 · ESP32 DevKitC (38 pines) · ESP32-C3 Super Mini · ESP32-S3 Zero · XIAO ESP32-C6 · NodeMCU ESP8266 · Wemos D1 mini · Arduino Nano · Arduino Mega 2560 · Arduino Leonardo · Pro Micro (5 V) · Arduino UNO R4 WiFi · Arduino Nano 33 BLE · STM32 Blue Pill · STM32 Black Pill · STM32 Nucleo F401RE · Teensy 4.1 · BBC micro:bit v2

### Con su pantalla (37)

En el vidrio se ve una imagen de la pantalla inicial de tu proyecto.

Guition JC-ESP32P4-M3-DEV · Guition JC4880P443 · Guition JC1060P470 · Guition JC8012P4A1 · ESP32-P4-Function-EV-Board · M5Stack Tab5 · Waveshare ESP32-P4-NANO · Waveshare P4-Touch-LCD-4.3 · Waveshare P4-Touch-LCD-4B · Waveshare P4-Touch-LCD-5 · Waveshare P4-Touch-LCD-7B · Waveshare P4-Touch-LCD-3.5 · Guition ESP32-4848S040 ⚪ · ESP32-S3-BOX-3 · ESP32-S3-LCD-EV-Board-2 ⚪ · ESP32-S3-EYE ⚪ · M5Stack CoreS3 · M5Stack Dial · Waveshare S3-Touch-LCD-4.3C · Waveshare S3-Touch-LCD-4 · Waveshare S3-Touch-LCD-4B · Waveshare S3-Touch-LCD-1.69 · Waveshare S3-Touch-AMOLED-1.8 ⚪ · Waveshare S3-Touch-AMOLED-1.75 · VIEWE UEDX80480043E-WB-A · BigTreeTech Panda Touch ⚪ · LilyGO T-Display-S3 · M5Stack Core2 · M5Stack Core (Basic) · ESP-WROVER-KIT · Elecrow CrowPanel 2,4" ⚪ · Sunton 2432S028 (CYD) · ESP32-C3-LCDkit · Raspberry Pi + pantalla de 7" · Raspberry Pi + Touch Display 2 · Raspberry Pi + pantalla HDMI · Arduino GIGA R1 + pantalla

- ⚪ Se ve, pero sin pines para conectar: la placa no los deja libres, o no encontramos una fuente que confirme su orden.

Las placas ESP32, ESP8266 y Raspberry Pi Pico corren Arduino y MicroPython. Las Arduino, STM32 y Teensy corren Arduino. La micro:bit corre MicroPython y Arduino, y las Raspberry Pi con pantalla, Python. Al simular, las que traen pantalla la encienden.

Los modelos están hechos con las fichas y la documentación de los fabricantes, y no todos se han comparado con la pieza real. Si tienes una y ves algo distinto, [cuéntalo en el foro](https://github.com/Curi6054/panelglint/discussions). Los nombres de placas y piezas pertenecen a sus dueños.
