# C4 – Measures of Effectiveness (MoE): medidas de efectividad

Responsable: Olivares Solorzano, Yover Adan. Revisión: Arista Sánchez, Fanuel Benjamín.
Modelo SysML: `07_sysml/05_MedidasEfectividad.sysml` (vista `VW-C4`).

Una MoE evalúa si EcoRiego AI logra el resultado que esperan sus stakeholders. No es la especificación de un componente interno: todas se miden desde fuera del SoI, en la parcela o en lo que el sistema entrega.

## 1. Resultados esperados

| Resultado esperado | Necesidades |
|---|---|
| Se usa menos agua y el cultivo no sufre déficit ni exceso. | NE-01 |
| El riego se detiene a tiempo ante un riesgo. | NE-02 |
| El agricultor se entera a tiempo de las heladas. | NE-03 |
| El agricultor entiende el estado de su parcela. | NE-04 |
| La parcela sigue protegida y los registros no se pierden sin conexión. | NE-05 |
| El técnico se entera pronto de las fallas de medición. | NE-07 |
| Nadie cambia la configuración sin autorización. | NE-08 |
| La junta y la autoridad reciben consumos confiables. | NE-09, NE-10 |
| El equipo dispone de históricos completos (fase futura). | NE-11 |
| El sistema es asequible. | NE-06 |

## 2. Matriz de medidas de efectividad

| ID | Medida de efectividad | Unidad | Criterio objetivo | Necesidad asociada |
|---|---|---|---|---|
| MOE-01 | Ahorro de agua frente al riego por horario | % | ≥ 20 % | NE-01 |
| MOE-02 | Tiempo con humedad del suelo en el rango objetivo (40 % a 80 % para papa) | % del tiempo de campaña | ≥ 90 % | NE-01 |
| MOE-03 | Tiempo hasta que la bomba se detiene ante una condición de riesgo, observado en la parcela | ms | ≤ 500 ms en cada evento | NE-02 |
| MOE-04 | Eventos de helada avisados en 60 s o menos | % de eventos | 100 % | NE-03 |
| MOE-05 | Agricultores que interpretan bien el estado y las alertas | % de participantes | ≥ 80 % | NE-04 |
| MOE-06 | Registros de una desconexión de hasta 24 h que llegan al histórico sin pérdidas ni duplicados | % | 100 % | NE-05 |
| MOE-07 | Disponibilidad de la operación en la parcela | % del tiempo mensual | ≥ 99 % | NE-05 |
| MOE-08 | Tiempo de aviso de una falla de medición al técnico, con conexión disponible | min | ≤ 15 min | NE-07 |
| MOE-09 | Cambios de configuración sin autorización o sin registro | cambios por mes | 0 | NE-08 |
| MOE-10 | Error del consumo reportado frente a una medición de referencia | % | ≤ 10 % | NE-09, NE-10 |
| MOE-11 | Completitud diaria de los históricos, sin duplicados (fase futura) | % | ≥ 99 % | NE-11 |
| MOE-12 | Costo inicial por parcela, con pago mensual cero | S/ por parcela | ≤ S/ 300 | NE-06 |

## 3. Definición operacional y justificación de cada MoE

| ID | Cómo se mide | Periodo | Justificación del criterio |
|---|---|---|---|
| MOE-01 | (volumen de la parcela testigo − volumen de la parcela con EcoRiego AI) ÷ volumen de la parcela testigo × 100. La parcela testigo tiene el mismo cultivo y se riega por horario fijo; el volumen se obtiene del caudal (FL-04). | Por campaña | Meta inicial conservadora. El prototipo mostró que el sistema no riega cuando el suelo no lo necesita [1] y el riego por necesidad reduce el agua aplicada [3]. El valor se ajustará con los datos del piloto. |
| MOE-02 | Tiempo con humedad del suelo entre 40 % y 80 % ÷ tiempo total de la campaña × 100, con las mediciones del SoI contrastadas con un instrumento de referencia. | Por campaña | 40 % es el umbral de riego de la papa usado en el prototipo [1] y 80 % el umbral de saturación definido en el LAB02 [2]. Se acepta un 10 % fuera de rango por lluvias y por el tiempo que el suelo tarda en responder. |
| MOE-03 | En pruebas provocadas en la parcela (se cierra la fuente para que falte caudal o se satura el suelo), un registrador externo marca el instante en que se cumple la condición de riesgo y el instante en que la bomba deja de funcionar. Se mide sin mirar dentro del SoI. | Por evento | El LAB02 fijó 500 ms para actuar ante emergencias (RF-04) [2]. Un tiempo mayor prolonga el encharcamiento o el trabajo en seco de la bomba. |
| MOE-04 | Eventos de helada con aviso en 60 s o menos ÷ eventos de helada × 100. Un evento empieza cuando la temperatura baja de 2 °C y termina cuando sube a 3 °C o más [2]. | Por mes | Una helada no avisada puede dañar todo el cultivo, por eso no se acepta ninguna sin aviso. 60 s es poco frente a la duración de una helada nocturna. |
| MOE-05 | Prueba de uso con agricultores: cada participante lee el estado y dos alertas y explica qué significan. Se cuenta quién acierta en todo. | Una vez, en el piloto | Un 80 % de comprensión es una meta inicial para un público con poca experiencia digital; los errores orientan el rediseño. |
| MOE-06 | Registros sincronizados ÷ registros generados durante la desconexión × 100, y conteo de duplicados en el histórico. Se provocan desconexiones de hasta 24 h. | Por desconexión | El LAB02 definió que el sistema debe soportar al menos 24 h sin conexión sin perder registros [2]. Una pérdida rompe el consumo y el histórico. |
| MOE-07 | Tiempo en que el SoI decide y protege la parcela ÷ tiempo total del mes × 100, con y sin conexión. | Mensual | Igual al requisito de disponibilidad local del LAB02 (RNF-03) [2]. |
| MOE-08 | Tiempo entre que una medición queda marcada como dudosa (o el SoI deja de reportar) y que el aviso está disponible para el técnico. Se provocan fallas en pruebas. | Por falla | El LAB02 previó un registro cada 5 min [2]; 15 min equivale a tres registros: suficiente para confirmar la falla sin dejar al cultivo mucho tiempo sin decisión confiable. |
| MOE-09 | Revisión mensual del registro de configuración: cambios sin autorización o sin registro. | Mensual | Un cambio de umbral no autorizado puede provocar riego excesivo; no se acepta ninguno. |
| MOE-10 | (volumen reportado − volumen de referencia) ÷ volumen de referencia × 100, con un medidor de agua de referencia en la línea. | Por campaña | El LAB02 fija ±10 % de precisión para el caudal (RNF-05) [2]; el consumo reportado no puede ser más preciso que eso. |
| MOE-11 | Registros diarios presentes ÷ registros diarios esperados × 100, y conteo de duplicados. | Diario | Igual a la completitud exigida en el LAB02 (RNF-04) [2]; datos incompletos sesgan el criterio de decisión. |
| MOE-12 | Suma del costo de lo necesario para equipar una parcela (sin bomba ni fuente de agua) y pagos mensuales. | Una vez | El LAB02 estimó S/ 213 por parcela sin el kit de energía solar y sin pago mensual [2]. La meta de S/ 300 deja margen para ese kit; se confirmará con una cotización (AV-05). |

## 4. Distinción entre MoE y especificación técnica

Ninguna de estas medidas dice qué componente usar ni cómo construirlo. Por ejemplo, MOE-03 mide cuánto tarda en detenerse la bomba desde que aparece el riesgo en la parcela, con un registrador externo, y no la velocidad de un microcontrolador o de un relé. En la etapa de Caja Blanca cada MoE se descompondrá en medidas de desempeño (MoP) de los subsistemas.

## 5. Correspondencia con el modelo SysML

Cada MoE es un `requirement def` (`<'MOE-01'>` … `<'MOE-12'>`) que especializa `MedidaEfectividad`, tiene al SoI como `subject` y fija `unidad` y `meta`. El criterio de aceptación es una restricción `require constraint` sobre `valorMedido`, que se registrará en el piloto. La relación de cada MoE con su necesidad está en `06_Trazabilidad.sysml`.

## Referencias

[1] F. B. Arista Sánchez, M. A. Castrejón Bringas, Y. A. Olivares Solorzano y J. D. Rojas Ruitón, «EcoRiego AI: Sistema de riego autónomo offline con TinyML para agricultura sostenible», Tópicos Especiales en Sistemas Inteligentes, Universidad Nacional de Cajamarca, 2026.

[2] M. B. Llanos Cerquin, F. B. Arista Sánchez, I. A. Gavidia Vargas y Y. A. Olivares Solorzano, «Laboratorio 02: Proyecto integrador grupal EcoRiego AI», Sistemas Complejos, Universidad Nacional de Cajamarca, 2026.

[3] R. G. Allen, L. S. Pereira, D. Raes y M. Smith, *Crop Evapotranspiration: Guidelines for Computing Crop Water Requirements*, FAO Irrigation and Drainage Paper 56. Roma, Italia: FAO, 1998.
