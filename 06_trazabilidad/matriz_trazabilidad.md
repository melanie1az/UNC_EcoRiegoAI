# Matriz de trazabilidad y verificaciones

Responsable: Olivares Solorzano, Yover Adan. Revisión: Llanos Cerquin, Melanie Brizeth.
Modelo SysML: `07_sysml/06_Trazabilidad.sysml` (dependencias `TR-UC`, `TR-FL` y `TR-MOE`).

## 1. Matriz de trazabilidad obligatoria

| Stakeholder | Necesidad | Caso de uso | Interacción externa | MoE | Justificación de la relación |
|---|---|---|---|---|---|
| ST-01 | NE-01 | UC-01 | FL-01, FL-02 Observar suelo y clima; FL-05 Ordenar marcha y parada; FL-04 Confirmar caudal; FL-06 Informar la decisión | MOE-01, MOE-02 | UC-01 es el objetivo del agricultor de regar por necesidad. MOE-01 mide si se ahorra agua y MOE-02 si el cultivo se mantiene sin déficit ni exceso: juntas evitan premiar un ahorro que deje al cultivo con sed. |
| ST-01 | NE-02 | UC-02 | FL-01, FL-04 Detectar saturación o falta de caudal; FL-05 Ordenar parada; FL-07 Avisar la causa; FL-08 Confirmar la alerta | MOE-03 | La necesidad es que el riego se detenga a tiempo; UC-02 lo hace y MOE-03 mide ese tiempo. |
| ST-01 | NE-03 | UC-03 | FL-02 Observar temperatura; FL-07 Alerta visual y sonora; FL-08 Confirmar alerta; FL-18 Aviso oficial (por validar) | MOE-04 | UC-03 entrega el aviso y MOE-04 mide que todas las heladas se avisen en 60 s o menos. |
| ST-01 | NE-04 | UC-04 | FL-08 Consultar; FL-06 Recibir el estado | MOE-05 | Conocer el estado solo sirve si el agricultor lo entiende; por eso la MoE mide comprensión y no solo disponibilidad del dato. |
| ST-01, ST-02 | NE-05 | UC-05 | FL-03 Energía solar; FL-16, FL-17 Sincronizar con la red; FL-09 Informar al técnico | MOE-06, MOE-07 | UC-05 mantiene la protección y los registros sin conexión. MOE-07 mide que la parcela siga protegida y MOE-06 que no se pierdan registros. |
| ST-01 | NE-06 | No aplica | No aplica | MOE-12 | El costo no es un objetivo que un actor persiga al usar el sistema, sino una condición sobre todo el sistema: no tiene caso de uso ni interacción propia. Se evalúa con MOE-12. |
| ST-02 | NE-07 | UC-06 | FL-09 Avisar falla; FL-10 Registrar la acción | MOE-08 | El técnico necesita enterarse pronto; MOE-08 mide el tiempo hasta el aviso. |
| ST-03 | NE-08 | UC-07 | FL-11 Enviar parámetros; FL-12 Confirmar y registrar | MOE-09 | La configuración controlada se verifica contando los cambios no autorizados o sin registro. |
| ST-04 | NE-09 | UC-08 | FL-13 Solicitar consumo; FL-14 Recibir reporte; FL-04 Caudal observado | MOE-10 | La junta planifica con el consumo; MOE-10 mide que el consumo reportado sea confiable. |
| ST-05 | NE-10 | UC-08 (actor secundario) | FL-15 Recibir registro verificable | MOE-10 | La autoridad recibe el mismo dato de consumo, con su origen; su confiabilidad se mide con la misma MoE. |
| ST-06 | NE-11 | UC-09 | FL-19 Recibir históricos; FL-20 Entregar modelo | MOE-11 | Fase futura. Los históricos solo sirven para mejorar el modelo si están completos y sin duplicados. |

## 2. Elementos sin correspondencia

| Elemento | Qué le falta | Situación | Explicación |
|---|---|---|---|
| NE-06 Costo asequible | Caso de uso e interacción externa | No aplica | Es una condición de calidad del sistema completo, no una interacción. Queda cubierta solo por MOE-12. |
| EX-05 Servicio meteorológico | Stakeholder y necesidad | No aplica | Es un sistema externo proveedor de información; no tiene una necesidad propia respecto de EcoRiego AI. |
| EX-04 Red de conectividad | Stakeholder y necesidad | No aplica | Es un sistema externo de terceros que transporta registros; no tiene necesidad propia. |
| FL-18 Aviso meteorológico | Confirmación de uso | Pendiente | Su uso depende de validar si se integrarán los avisos oficiales de helada (AV-03). UC-03 funciona sin este flujo. |
| UC-09, FL-19, FL-20, MOE-11 | Implementación en primera fase | Pendiente | Corresponden a la fase futura de mejora del criterio de decisión. Se mantienen en el modelo para no perder su trazabilidad con NE-11. |
| MOE-12 Costo por parcela | Valor final de la meta | Pendiente | La meta de S/ 300 se confirmará con la cotización del kit de energía solar (AV-05). |

## 3. Verificaciones de consistencia

Revisión hecha sobre los archivos de `02_stakeholders_needs/` a `05_moe/` y sobre los seis archivos de `07_sysml/`.

| Verificación | Resultado |
|---|---|
| Cada necesidad tiene un stakeholder declarado en el modelo. | Cumple: NE-01 a NE-11 declaran su `stakeholder`; NE-05 declara dos. |
| Cada stakeholder tiene al menos una necesidad. | Cumple: ST-01 (NE-01 a NE-06), ST-02 (NE-05, NE-07), ST-03 (NE-08), ST-04 (NE-09), ST-05 (NE-10), ST-06 (NE-11). |
| Cada caso de uso satisface al menos una necesidad. | Cumple: dependencias TR-UC01 a TR-UC09. |
| Cada necesidad tiene caso de uso o una explicación. | Cumple: todas menos NE-06, que está explicada en la sección 2. |
| Cada necesidad tiene al menos una MoE. | Cumple: dependencias TR-MOE01 a TR-MOE12 cubren NE-01 a NE-11. |
| Cada flujo de contexto participa en al menos un caso de uso. | Cumple: FL-01 a FL-20 aparecen en TR-FL01 a TR-FL09. |
| Cada actor de un caso de uso existe en el contexto. | Cumple: los actores de UC-01 a UC-09 son partes de `contextoEcoRiego`. |
| El SoI no se descompone en componentes internos. | Cumple: `ecoRiego` solo tiene puertos; no tiene partes internas. |
| Los identificadores de los documentos coinciden con los nombres cortos del modelo. | Cumple: ST, NE, UC, FL, MOE y vistas usan el mismo identificador en Markdown y en SysML. |
| Los diagramas de `08_exportaciones/` corresponden a la versión fuente. | Se verifica en cada Pull Request: quien modifica una vista vuelve a exportarla en el mismo cambio. |

## 4. Cobertura

| Artefacto | Total | Con trazabilidad completa | Pendientes o no aplica |
|---|---|---|---|
| Stakeholders | 6 | 6 | 0 |
| Necesidades | 11 | 10 | 1 no aplica (NE-06 sin caso de uso) |
| Casos de uso | 9 | 9 | 1 de fase futura (UC-09) |
| Flujos de contexto | 20 | 20 | 1 por validar (FL-18) y 2 de fase futura (FL-19, FL-20) |
| MoE | 12 | 12 | 1 meta por confirmar (MOE-12) y 1 de fase futura (MOE-11) |
