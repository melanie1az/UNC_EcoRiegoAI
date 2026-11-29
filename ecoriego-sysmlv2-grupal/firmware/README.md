# firmware

Aquí va el código del ESP32 (PlatformIO) y el circuito de Wokwi.

Pendiente:

- Lectura de FC-28, DHT22, LDR y YF-S201 cada 2 s, con validación por rango y filtro de mediana.
- Máquina de estados: Inicializando, Monitoreo, Riego, Emergencia.
- Inferencia del modelo TinyML y regla de respaldo.
- Buffer circular no volátil de 288 registros.
- Cliente MQTT para sincronizar al volver la red.
