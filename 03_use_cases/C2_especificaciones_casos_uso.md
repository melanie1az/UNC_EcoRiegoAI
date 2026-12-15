# C2 – Especificaciones de los casos de uso

Responsable: Gavidia Vargas, Islany Aracely. 

En todos los escenarios el sujeto es EcoRiego AI (el SoI) y solo intervienen actores externos y lo que cruza su frontera (flujos FL de C3). No se describe cómo resuelve el SoI cada paso por dentro.

---

## UC-01 – Mantener la parcela regada según su necesidad

| Campo | Contenido |
|---|---|
| Objetivo | Mantener la parcela regada según lo que el suelo y el cultivo necesitan, sin decidir a ojo ni por horario fijo. |
| Actor principal | Agricultor familiar (ST-01) |
| Actores secundarios | Fuente de agua y bomba (EX-03) |
| Precondiciones | El agricultor dejó su parcela en riego automático. El SoI está configurado con el cultivo y sus umbrales (UC-07). La fuente tiene agua y la bomba responde a las órdenes del SoI. |
| Disparador | El SoI observa que la humedad del suelo bajó del umbral de riego del cultivo. |
| Flujo principal | 1. El SoI recibe de la parcela la humedad del suelo (FL-01) y del ambiente la temperatura, la humedad relativa y la radiación solar (FL-02).<br>2. El SoI determina que la parcela necesita riego y cuánto tiempo regar.<br>3. El SoI envía la orden de marcha a la bomba (FL-05).<br>4. El SoI observa el caudal de la línea (FL-04) y confirma que el agua está llegando.<br>5. Al cumplirse el riego decidido, el SoI envía la orden de parada (FL-05).<br>6. El SoI registra la decisión, el tiempo y el volumen regado.<br>7. El SoI actualiza el estado de la parcela y la última decisión para el agricultor (FL-06). |
| Flujos alternativos | A1. Si la humedad del suelo está sobre el umbral de riego, el SoI no riega y registra la decisión de no regar.<br>A2. Si la medición de humedad del suelo no es confiable, el SoI no riega, registra la falla y avisa al técnico (ver UC-06).<br>A3. Si durante el riego aparece una condición de riesgo, se sigue UC-02.<br>A4. Si no hay conexión a internet, el riego ocurre igual y el registro queda pendiente de sincronizar (ver UC-05). |
| Postcondiciones | La parcela recibió el riego decidido o quedó registrada la razón para no regar. La bomba quedó detenida. |
| Necesidad que satisface | NE-01 |
| Flujos (C3) | FL-01, FL-02, FL-04, FL-05, FL-06 |
| MoE (C4) | MOE-01, MOE-02 |

## UC-02 – Detener el riego ante una condición de riesgo

| Campo | Contenido |
|---|---|
| Objetivo | Que el riego se detenga a tiempo cuando el suelo se satura o deja de llegar agua por la línea, y que el agricultor se entere. |
| Actor principal | Agricultor familiar (ST-01) |
| Actores secundarios | Fuente de agua y bomba (EX-03) |
| Precondiciones | Hay un riego en curso (UC-01). El umbral de saturación está configurado (80 % para papa, AV-02). |
| Disparador | Durante el riego, la humedad del suelo llega al umbral de saturación o el caudal cae por debajo de 1 L/min durante 10 s [1]. |
| Flujo principal | 1. El SoI observa la condición de riesgo en la humedad del suelo (FL-01) o en el caudal (FL-04).<br>2. El SoI envía la orden de parada a la bomba (FL-05); la bomba se detiene en 500 ms o menos desde que apareció la condición.<br>3. El SoI emite una alerta local que indica la causa de la detención (FL-07).<br>4. El SoI registra el evento con la causa, la hora y el volumen regado hasta ese momento.<br>5. El SoI no vuelve a regar por la misma causa hasta que la condición desaparezca. |
| Flujos alternativos | A1. Si la causa es la saturación del suelo, la próxima decisión de riego sigue UC-01 de manera normal.<br>A2. Si la causa es la falta de caudal, el SoI mantiene la alerta hasta que el agricultor la confirme (FL-08), porque puede haber un problema en la fuente o en la bomba.<br>A3. Si el SoI observa caudal cuando no ha dado orden de marcha, emite una alerta de riego no controlado. |
| Postcondiciones | La bomba quedó detenida, el agricultor fue avisado y el evento quedó registrado. |
| Necesidad que satisface | NE-02 |
| Flujos (C3) | FL-01, FL-04, FL-05, FL-07, FL-08 |
| MoE (C4) | MOE-03 |

## UC-03 – Recibir alerta de helada

| Campo | Contenido |
|---|---|
| Objetivo | Recibir un aviso oportuno, visual y sonoro, cuando hay condición de helada en la parcela, para proteger el cultivo. |
| Actor principal | Agricultor familiar (ST-01) |
| Actores secundarios | Servicio meteorológico (EX-05), por validar (AV-03) |
| Precondiciones | El SoI está operando en la parcela. |
| Disparador | La temperatura del aire en la parcela baja de 2 °C [1]. |
| Flujo principal | 1. El SoI recibe la temperatura del aire de la parcela (FL-02).<br>2. El SoI detecta la condición de helada.<br>3. El SoI emite una alerta local visual y sonora (FL-07) en 60 s o menos.<br>4. El SoI registra el inicio del evento.<br>5. El agricultor confirma que recibió la alerta (FL-08).<br>6. Cuando la temperatura sube a 3 °C o más, el SoI termina la alerta y registra el fin del evento. |
| Flujos alternativos | A1. Si el agricultor no confirma la alerta, el SoI la mantiene activa mientras dure la condición.<br>A2. Si se valida el uso del servicio meteorológico (AV-03), el SoI recibe su aviso de helada para la zona (FL-18) y lo comunica al agricultor como aviso preventivo antes de que la temperatura baje en la parcela. |
| Postcondiciones | El agricultor fue avisado y el evento de helada quedó registrado con su inicio y su fin. |
| Necesidad que satisface | NE-03 |
| Flujos (C3) | FL-02, FL-07, FL-08, FL-18 |
| MoE (C4) | MOE-04 |

## UC-04 – Consultar el estado de la parcela

| Campo | Contenido |
|---|---|
| Objetivo | Conocer el estado actual de la parcela, la última decisión de riego y las alertas, en la parcela o a distancia. |
| Actor principal | Agricultor familiar (ST-01) |
| Actores secundarios | — |
| Precondiciones | El SoI está operando y tiene mediciones recientes. |
| Disparador | El agricultor quiere saber cómo está su parcela. |
| Flujo principal | 1. El agricultor consulta el estado (FL-08), en la parcela o a distancia.<br>2. El SoI entrega la humedad del suelo, la temperatura, la humedad relativa, la última decisión de riego, el volumen regado del día y las alertas activas, con la hora de cada dato (FL-06).<br>3. El agricultor revisa la información. |
| Flujos alternativos | A1. Si el SoI no tiene mediciones recientes de la parcela, muestra el último estado disponible e indica su hora, sin presentarlo como actual.<br>A2. Si una medición no es confiable, el SoI la muestra marcada como dudosa. |
| Postcondiciones | El agricultor conoce el estado de su parcela. La consulta no cambia la operación del riego. |
| Necesidad que satisface | NE-04 |
| Flujos (C3) | FL-06, FL-08 |
| MoE (C4) | MOE-05 |

## UC-05 – Mantener la continuidad de los registros sin conexión

| Campo | Contenido |
|---|---|
| Objetivo | Verificar que, durante y después de una desconexión, la parcela siguió protegida y los registros quedaron completos y sin duplicados. |
| Actor principal | Técnico de campo (ST-02) |
| Actores secundarios | Red de conectividad (EX-04) |
| Precondiciones | El SoI opera con energía solar (FL-03). La red de conectividad está caída o es intermitente. |
| Disparador | El SoI pierde la conexión (FL-17 indica que no hay conexión). |
| Flujo principal | 1. El SoI detecta que no hay conexión.<br>2. El SoI sigue decidiendo, regando y avisando en la parcela (UC-01 a UC-03).<br>3. El SoI conserva cada registro generado, al menos 24 h de registros.<br>4. Al volver la conexión (FL-17), el SoI envía los registros pendientes en orden cronológico (FL-16).<br>5. La red confirma la recepción (FL-17) y el SoI marca esos registros como sincronizados.<br>6. El SoI informa al técnico la duración de la desconexión y los registros sincronizados (FL-09). |
| Flujos alternativos | A1. Si la desconexión supera la capacidad de conservación, el SoI conserva los registros más recientes e informa al técnico cuántos se perdieron (FL-09).<br>A2. Si la confirmación de recepción no llega, el SoI vuelve a enviar los registros sin duplicarlos en el histórico. |
| Postcondiciones | La parcela estuvo protegida durante la desconexión y el histórico quedó completo, sin duplicados. |
| Necesidad que satisface | NE-05 |
| Flujos (C3) | FL-03, FL-09, FL-16, FL-17 |
| MoE (C4) | MOE-06, MOE-07 |

## UC-06 – Supervisar el funcionamiento y la calidad de las mediciones

| Campo | Contenido |
|---|---|
| Objetivo | Detectar mediciones dudosas o ausencia de reportes y registrar la acción de mantenimiento o calibración realizada. |
| Actor principal | Técnico de campo (ST-02) |
| Actores secundarios | — |
| Precondiciones | El técnico está autorizado para la parcela. |
| Disparador | El SoI marca una medición como dudosa o deja de reportar dentro del tiempo esperado. |
| Flujo principal | 1. El SoI entrega al técnico el aviso con la parcela, la variable afectada, el tipo de problema y la hora (FL-09).<br>2. El técnico revisa la parcela.<br>3. El técnico registra en el SoI la acción realizada: calibración, verificación o reemplazo (FL-10).<br>4. El SoI confirma que las mediciones volvieron a ser confiables y cierra el aviso (FL-09). |
| Flujos alternativos | A1. Si después de la acción la medición sigue dudosa, el aviso queda abierto y el SoI mantiene la decisión segura de no regar por esa variable (UC-01, A2).<br>A2. Si el técnico consulta el estado general sin aviso previo, el SoI le entrega el estado operativo de la parcela (FL-09). |
| Postcondiciones | La falla quedó corregida o sigue abierta, y la acción quedó registrada. |
| Necesidad que satisface | NE-07 |
| Flujos (C3) | FL-09, FL-10 |
| MoE (C4) | MOE-08 |

## UC-07 – Configurar los parámetros de operación

| Campo | Contenido |
|---|---|
| Objetivo | Configurar el cultivo y los umbrales de operación de una parcela de forma autorizada y con registro de cada cambio. |
| Actor principal | Administrador de la plataforma (ST-03) |
| Actores secundarios | — |
| Precondiciones | El administrador está autorizado. La parcela está registrada. |
| Disparador | Se instala una parcela nueva o cambia el cultivo o la etapa del cultivo. |
| Flujo principal | 1. El administrador envía el cultivo, los umbrales de riego y de saturación y los datos de la parcela (FL-11).<br>2. El SoI verifica que el administrador esté autorizado y que los valores estén dentro de los rangos permitidos.<br>3. El SoI aplica los nuevos parámetros.<br>4. El SoI confirma el cambio y registra quién lo hizo, cuándo y qué valores cambiaron (FL-12). |
| Flujos alternativos | A1. Si los valores están fuera de rango, el SoI rechaza el cambio, mantiene los parámetros vigentes e informa el motivo (FL-12).<br>A2. Si el SoI no puede aplicar el cambio en ese momento, lo deja pendiente, sigue con los parámetros vigentes y avisa al administrador cuando el cambio se aplique (FL-12). |
| Postcondiciones | La parcela opera con parámetros autorizados y el cambio quedó registrado. |
| Necesidad que satisface | NE-08 |
| Flujos (C3) | FL-11, FL-12 |
| MoE (C4) | MOE-09 |

## UC-08 – Consultar el consumo de agua por parcela

| Campo | Contenido |
|---|---|
| Objetivo | Obtener el consumo de agua por parcela y periodo para planificar turnos y, cuando se solicite, entregarlo como registro verificable. |
| Actor principal | Junta de usuarios de riego (ST-04) |
| Actores secundarios | Autoridad Local del Agua (ST-05) |
| Precondiciones | Existen registros de caudal (FL-04) del periodo. El agricultor autorizó compartir su consumo (AV-04). |
| Disparador | La junta necesita planificar los turnos del próximo periodo. |
| Flujo principal | 1. La junta solicita el consumo indicando parcelas y periodo (FL-13).<br>2. El SoI verifica que la junta tenga autorización para esas parcelas.<br>3. El SoI entrega el volumen usado por parcela y periodo, con la cobertura de datos de cada parcela (FL-14).<br>4. La junta revisa el reporte. |
| Flujos alternativos | A1. Si falta información de una parcela en el periodo, el reporte lo indica y no completa valores de forma ficticia.<br>A2. Si la Autoridad Local del Agua solicita registros, el SoI entrega el volumen usado con fecha, parcela y origen del dato (FL-15). |
| Postcondiciones | La junta tiene el consumo por parcela. La consulta no cambia los registros originales. |
| Necesidad que satisface | NE-09, NE-10 |
| Flujos (C3) | FL-04, FL-13, FL-14, FL-15 |
| MoE (C4) | MOE-10 |

## UC-09 – Obtener históricos para mejorar el criterio de decisión (fase futura)

| Campo | Contenido |
|---|---|
| Objetivo | Obtener históricos de campo limpios para mejorar el criterio de decisión y entregar al SoI el criterio actualizado. |
| Actor principal | Equipo de desarrollo (ST-06) |
| Actores secundarios | — |
| Precondiciones | Hay históricos de al menos una campaña. El equipo está autorizado. |
| Disparador | El equipo programa una mejora del criterio de decisión. |
| Flujo principal | 1. El SoI entrega los históricos completos y sin duplicados (FL-19).<br>2. El equipo prepara una nueva versión del criterio de decisión fuera del SoI.<br>3. El equipo entrega la nueva versión autorizada (FL-20).<br>4. El SoI la acepta solo si está autorizada y registra la versión en uso. |
| Flujos alternativos | A1. Si la nueva versión no está autorizada, el SoI la rechaza y sigue con la versión vigente. |
| Postcondiciones | El SoI decide con la versión vigente o con la nueva versión autorizada, y queda registrada cuál usa. |
| Necesidad que satisface | NE-11 |
| Flujos (C3) | FL-19, FL-20 |
| MoE (C4) | MOE-11 |

## Referencias

[1] M. B. Llanos Cerquin, F. B. Arista Sánchez, I. A. Gavidia Vargas y Y. A. Olivares Solorzano, «Laboratorio 02: Proyecto integrador grupal EcoRiego AI», Sistemas Complejos, Universidad Nacional de Cajamarca, 2026.
