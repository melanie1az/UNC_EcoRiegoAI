# C3 – System Context: contexto del sistema

Responsable: Arista Sánchez, Fanuel Benjamín. Revisión: Gavidia Vargas, Islany Aracely.
Modelo SysML: `07_sysml/04_ContextoSistema.sysml`, parte `contextoEcoRiego` y vista `VW-C3` (diagrama de interconexión).

## 1. Límite del sistema

EcoRiego AI se representa como una sola entidad delimitada (`ecoRiego : EcoRiegoAI`). Todo lo que necesita para observar, decidir, avisar, ordenar la marcha o parada de la bomba y conservar el histórico queda dentro de la frontera, sin descomponerlo. La frontera se define por lo que la atraviesa: 20 flujos de información, materia o energía (FL-01 a FL-20) que pasan por 11 puertos lógicos del SoI.

## 2. Elementos dentro y fuera del sistema

| Elemento | Dentro / fuera | Tipo | Justificación |
|---|---|---|---|
| EcoRiego AI | Dentro | Sistema de interés | Es lo que se diseña y de lo que el equipo responde. Su interior no se detalla en esta etapa. |
| Parcela y cultivo (EX-01) | Fuera | Entorno físico | El SoI observa la humedad del suelo, pero el suelo y el cultivo existen sin él y no son parte del diseño. |
| Ambiente atmosférico (EX-02) | Fuera | Entorno físico | Temperatura, humedad relativa y radiación solar son condiciones que el SoI observa y no controla; también es la fuente de la energía solar. |
| Fuente de agua y bomba (EX-03) | Fuera | Sistema externo | Pertenecen al agricultor y existen antes del SoI. El SoI ordena la marcha o la parada y observa el caudal, pero no diseña ni posee la infraestructura hidráulica [1]. |
| Red de conectividad (EX-04) | Fuera | Sistema externo | Servicio de terceros, intermitente en zona rural. El SoI la usa como medio para transmitir sus registros y entregar información a distancia, pero no depende de ella para decidir ni para proteger la parcela. |
| Servicio meteorológico (EX-05) | Fuera | Sistema externo | Entidad del Estado (SENAMHI) con sus propios avisos. Su uso como entrada está por validar (AV-03). |
| Agricultor familiar (ST-01) | Fuera | Actor humano | Usuario del sistema; recibe el estado y las alertas y consulta. |
| Técnico de campo (ST-02) | Fuera | Actor humano | Mantiene el sistema; su trabajo ocurre fuera de la frontera. |
| Administrador (ST-03) | Fuera | Actor humano | Configura el sistema desde fuera. |
| Junta de usuarios de riego (ST-04) | Fuera | Organización | Usa el consumo reportado para sus propias decisiones. |
| Autoridad Local del Agua (ST-05) | Fuera | Organización | Recibe registros cuando los solicita. |
| Equipo de desarrollo (ST-06) | Fuera | Actor humano | Mejora el criterio de decisión fuera del SoI (fase futura). |

## 3. Interfaces (puertos lógicos del SoI)

| Puerto del SoI | Interfaz | Entidad externa | Entra al SoI | Sale del SoI |
|---|---|---|---|---|
| pParcela | InterfazParcela | Parcela y cultivo | Humedad del suelo | — |
| pAmbiente | InterfazAmbiente | Ambiente atmosférico | Condiciones atmosféricas; energía solar | — |
| pBomba | InterfazBomba | Fuente de agua y bomba | Caudal de riego | Orden de marcha o parada |
| pAgricultor | InterfazAgricultor | Agricultor familiar | Consulta y confirmación | Estado de la parcela; alerta local |
| pTecnico | InterfazTecnico | Técnico de campo | Acción de mantenimiento | Estado operativo |
| pAdministrador | InterfazAdministrador | Administrador | Parámetros de operación | Registro de configuración |
| pJunta | InterfazJunta | Junta de usuarios | Solicitud de consumo | Reporte de consumo |
| pAutoridad | InterfazAutoridad | Autoridad Local del Agua | — | Registro de volumen verificable |
| pRed | InterfazRed | Red de conectividad | Estado de conexión | Registros para sincronizar |
| pMeteorologia | InterfazMeteorologia | Servicio meteorológico | Aviso meteorológico (por validar) | — |
| pEquipo | InterfazEquipoDesarrollo | Equipo de desarrollo | Criterio de decisión actualizado (futuro) | Históricos limpios (futuro) |

Los puertos son lógicos: indican qué cruza la frontera, no por qué dispositivo, pantalla o protocolo. Esa decisión corresponde a la etapa de Caja Blanca.

## 4. Flujos de información, materia y energía

| ID | Origen | Destino | Naturaleza | Contenido | Casos de uso | Estado |
|---|---|---|---|---|---|---|
| FL-01 | Parcela y cultivo | EcoRiego AI | Información sobre materia | Humedad del suelo (%) | UC-01, UC-02 | Primera fase |
| FL-02 | Ambiente atmosférico | EcoRiego AI | Información | Temperatura (°C), humedad relativa (%) y radiación solar | UC-01, UC-03 | Primera fase |
| FL-03 | Ambiente atmosférico | EcoRiego AI | Energía | Energía solar disponible en la parcela | UC-05 | Primera fase |
| FL-04 | Fuente de agua y bomba | EcoRiego AI | Materia observada | Caudal de agua en la línea de riego (L/min) | UC-01, UC-02, UC-08 | Primera fase |
| FL-05 | EcoRiego AI | Fuente de agua y bomba | Información (señal de mando) | Orden de marcha o de parada de la bomba | UC-01, UC-02 | Primera fase |
| FL-06 | EcoRiego AI | Agricultor | Información | Variables actuales, última decisión, volumen regado y alertas activas | UC-01, UC-04 | Primera fase |
| FL-07 | EcoRiego AI | Agricultor | Información (señal luminosa y sonora) | Alerta de helada o de detención por riesgo | UC-02, UC-03 | Primera fase |
| FL-08 | Agricultor | EcoRiego AI | Información | Consulta del estado y confirmación de alertas | UC-02, UC-03, UC-04 | Primera fase |
| FL-09 | EcoRiego AI | Técnico de campo | Información | Estado operativo, avisos de medición dudosa y registros pendientes | UC-05, UC-06 | Primera fase |
| FL-10 | Técnico de campo | EcoRiego AI | Información | Calibración, verificación o reemplazo realizado | UC-06 | Primera fase |
| FL-11 | Administrador | EcoRiego AI | Información | Cultivo, umbrales y datos de la parcela | UC-07 | Primera fase |
| FL-12 | EcoRiego AI | Administrador | Información | Confirmación y registro de cada cambio | UC-07 | Primera fase |
| FL-13 | Junta de usuarios | EcoRiego AI | Información | Parcelas y periodo del consumo solicitado | UC-08 | Primera fase |
| FL-14 | EcoRiego AI | Junta de usuarios | Información | Volumen usado por parcela y periodo | UC-08 | Primera fase |
| FL-15 | EcoRiego AI | Autoridad Local del Agua | Información | Volumen usado con fecha, parcela y origen del dato | UC-08 | Primera fase; bajo solicitud |
| FL-16 | EcoRiego AI | Red de conectividad | Información | Registros que el SoI transmite a través de la red | UC-05 | Primera fase |
| FL-17 | Red de conectividad | EcoRiego AI | Información | Disponibilidad de la red y confirmación de entrega | UC-05 | Primera fase |
| FL-18 | Servicio meteorológico | EcoRiego AI | Información | Aviso oficial de helada para la zona | UC-03 | Por validar (AV-03) |
| FL-19 | EcoRiego AI | Equipo de desarrollo | Información | Históricos completos y sin duplicados | UC-09 | Fase futura |
| FL-20 | Equipo de desarrollo | EcoRiego AI | Información | Nueva versión autorizada del criterio de decisión | UC-09 | Fase futura |

## 5. Decisiones de modelado

1. **La bomba queda fuera del SoI.** En el LAB02 se definió que el sistema controla la orden de la bomba, no la infraestructura hidráulica [1]. Por eso el SoI solo entrega la orden (FL-05) y observa el caudal (FL-04).
2. **El agua no atraviesa el SoI.** El agua va de la fuente a la parcela por la línea del agricultor; el SoI la observa como caudal. Se clasifica como «materia observada» para dejar claro que el SoI no la transforma.
3. **La energía solar es una entrada del entorno.** El SoI opera sin red eléctrica (NE-05); por eso la energía (FL-03) viene del ambiente y no de un sistema externo de suministro. La orden a la bomba (FL-05) es información: una señal de mando; la energía que mueve la bomba no pasa por el SoI.
4. **El servicio meteorológico y el equipo de desarrollo se incluyen aunque sus flujos no sean de primera fase,** para que el contexto muestre la evolución prevista y la trazabilidad marque esos flujos como pendientes.

## 6. Correspondencia con el modelo SysML

Cada contenido de flujo es un `item def`; cada interfaz, un `port def` con la dirección vista desde el SoI (`in` hacia el SoI, `out` desde el SoI). En `contextoEcoRiego`, el SoI `ecoRiego` tiene sus 11 puertos y cada entidad externa tiene el puerto conjugado `pSoI : ~Interfaz…`. Los flujos son `flow <'FL-xx'>` entre esos puertos. La vista `VW-C3` (`Views::asInterconnectionDiagram`) muestra el diagrama de contexto.

## Referencias

[1] M. B. Llanos Cerquin, F. B. Arista Sánchez, I. A. Gavidia Vargas y Y. A. Olivares Solorzano, «Laboratorio 02: Proyecto integrador grupal EcoRiego AI», Sistemas Complejos, Universidad Nacional de Cajamarca, 2026.
