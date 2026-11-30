# EcoRiego AI

Proyecto integrador grupal del curso de Sistemas Complejos (Universidad Nacional de Cajamarca), Laboratorio_02.

EcoRiego AI es un sistema de riego para parcelas de agricultura familiar en Cajamarca. Un ESP32 en cada parcela mide humedad del suelo, temperatura, humedad relativa, luminosidad y caudal de riego, y decide cuánto regar con un modelo TinyML. Ante emergencias (suelo saturado, caudal nulo o helada) el ESP32 corta la bomba o activa la alarma en menos de 500 ms, sin depender del servidor. Funciona sin internet: guarda los registros en un buffer y los envía al servidor cuando vuelve la red. El servidor guarda el histórico y alimenta un módulo de IA opcional que reentrena el modelo y avisa de heladas.

## Equipo

| Integrante | Rol |
|---|---|
| Llanos Cerquin, Melanie Brizeth | Líder de Sistemas y Requisitos |
| Arista Sánchez, Fanuel Benjamín | Especialista en Hardware y Borde (Edge) |
| Gavidia Vargas, Islany Aracely | Especialista en Redes, IoT y Persistencia |
| Olivares Solorzano, Yover Adan | Especialista en Visualización, Verificación e IA |

## Estructura del repositorio

```
docs/       informe técnico de la propuesta (Informe_EcoRiego_AI.pdf y .docx)
model/      modelo SysML v2 (ecoriego_arquitectura.sysml)
firmware/   código del ESP32 y simulación en Wokwi
cloud/      backend, base de datos y módulo de IA
```

Informe técnico: [docs/Informe_EcoRiego_AI.pdf](docs/Informe_EcoRiego_AI.pdf)

## Modelo SysML v2

El archivo `model/ecoriego_arquitectura.sysml` describe la arquitectura en 7 subsistemas, igual que en el informe:

1. Adquisición de datos (FC-28, DHT22, LDR, YF-S201)
2. Procesamiento local (ESP32 con TinyML)
3. Comunicación (MQTT sobre Wi-Fi)
4. Almacenamiento (backend en Python con PostgreSQL)
5. Visualización (LCD en la parcela y dashboard web)
6. Alertas y actuación (relé, baliza y buzzer)
7. Analítica e IA (opcional, multiplicidad [0..1])

Además tiene el subsistema de energía solar (panel y batería), que alimenta a S2, y los 8 requisitos funcionales y 6 no funcionales del informe.

Para abrirlo:

1. Instalar VS Code y la extensión Syside (con la licencia que entregó el docente).
2. Abrir esta carpeta en VS Code y abrir `model/ecoriego_arquitectura.sysml`.
3. Revisar la pestaña Problemas (Ctrl + Shift + M): no debe haber errores ni advertencias.
4. Los diagramas están definidos como vistas (`Vista_1_...` hasta `Vista_7_...`) y se pueden abrir desde Syside.

## Estado

- [x] Informe técnico de la propuesta
- [x] Modelo estructural en SysML v2
- [ ] Circuito en Wokwi y firmware del ESP32
- [ ] Backend, base de datos y API REST
- [ ] Módulo de IA (opcional)
