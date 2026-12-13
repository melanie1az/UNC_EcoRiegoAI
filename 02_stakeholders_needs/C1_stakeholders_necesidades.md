# C1 – Stakeholder Needs: stakeholders y necesidades

## 1. Identificación y clasificación de stakeholders

Criterios de clasificación:

- **Interno / externo:** interno si pertenece a la organización que instala y opera EcoRiego AI; externo si no.
- **Primario / secundario:** primario si interactúa directamente con el sistema y recibe su resultado; secundario si se ve afectado o lo supervisa sin operarlo.

| ID | Stakeholder | Interno / externo | Tipo | Relación con el sistema | Fuente |
|---|---|---|---|---|---|
| ST-01 | Agricultor familiar | Externo | Primario | Dueño de la parcela y usuario principal. Recibe el riego, las alertas y el estado de su parcela. | Prototipo [1], LAB02 [2] |
| ST-02 | Técnico de campo | Interno | Primario | Instala, calibra y mantiene el sistema en la parcela. | LAB02 [2], riesgo R-01 |
| ST-03 | Administrador de la plataforma | Interno | Primario | Configura parcelas, cultivos y umbrales, y controla quién puede cambiarlos. | LAB02 [2] |
| ST-04 | Junta de usuarios de riego | Externo | Secundario | Asigna los turnos de agua en la microcuenca; usa el consumo por parcela. | LAB02, sistema de sistemas [2]; Ley 29338 [4] |
| ST-05 | Autoridad Local del Agua (ALA, órgano de la ANA) | Externo | Secundario (regulador) | Supervisa el uso del agua; puede pedir registros del volumen usado. | Ley 29338 [4] |
| ST-06 | Equipo de desarrollo de EcoRiego AI | Interno | Secundario | Mejora el criterio de decisión de riego con datos de campo (fase futura). | Prototipo [1], LAB02 [2] |

El servicio meteorológico nacional (SENAMHI) y la red de conectividad son **sistemas externos**, no stakeholders: entregan o transportan información, pero no tienen una necesidad propia respecto del sistema. Se modelan en el contexto (C3).

## 2. Matriz de stakeholders y necesidades

| ID | Stakeholder | Tipo | Necesidad | Prioridad | Justificación |
|---|---|---|---|---|---|
| NE-01 | ST-01 Agricultor familiar | Primario | Regar la parcela según lo que el suelo y el cultivo necesitan, sin decidir a ojo ni por un horario fijo. | Alta | El riego manual o por temporizador desperdicia agua o deja al cultivo con déficit [1], [3]. Es el propósito central del sistema. |
| NE-02 | ST-01 Agricultor familiar | Primario | Que el riego se detenga a tiempo si el suelo ya está saturado o si deja de llegar agua por la línea de riego. | Alta | El encharcamiento daña el cultivo y la bomba se daña si trabaja en seco (riesgo R-04 del LAB02 [2]). Afecta la seguridad del cultivo y del equipo. |
| NE-03 | ST-01 Agricultor familiar | Primario | Recibir un aviso oportuno de helada en la parcela, también de noche. | Alta | Las heladas nocturnas de la zona altoandina dañan el cultivo y hoy el agricultor no recibe aviso [2]. La pérdida puede ser total. |
| NE-04 | ST-01 Agricultor familiar | Primario | Conocer el estado de la parcela y del riego (humedad del suelo, clima, última decisión y alertas) en la parcela y a distancia. | Media | Da confianza en las decisiones automáticas, pero el riego y la protección funcionan aunque el agricultor no consulte. |
| NE-05 | ST-01 Agricultor familiar; ST-02 Técnico de campo | Primario | Que el sistema siga decidiendo y no pierda registros aunque falle la conexión a internet o no haya red eléctrica en la parcela. | Alta | Las parcelas no tienen conectividad estable ni red eléctrica [1], [2]. Sin esta condición el sistema no sirve en su entorno. |
| NE-06 | ST-01 Agricultor familiar | Primario | Que el sistema sea asequible para la agricultura familiar y no genere pagos mensuales. | Media | El costo es una barrera de adopción para pequeños productores [1]. Condiciona la adopción, no el funcionamiento. |
| NE-07 | ST-02 Técnico de campo | Primario | Enterarse pronto cuando una medición es dudosa o el sistema deja de reportar, para corregirlo en campo. | Media | Las mediciones del suelo se degradan con el tiempo (riesgo R-01 del LAB02 [2]); una medición falsa lleva a regar mal. |
| NE-08 | ST-03 Administrador | Primario | Configurar los parámetros de operación de cada parcela (cultivo y umbrales) de forma controlada y con registro de cambios. | Media | Cada cultivo tiene umbrales distintos [1]; un cambio no autorizado puede provocar riego excesivo o insuficiente. |
| NE-09 | ST-04 Junta de usuarios de riego | Secundario | Conocer el consumo de agua de cada parcela por periodo para planificar los turnos de riego. | Media | La asignación de turnos según la demanda medida es el comportamiento emergente del sistema de sistemas de la microcuenca [2]. |
| NE-10 | ST-05 Autoridad Local del Agua | Secundario | Disponer, cuando lo solicite, de registros verificables del volumen de agua usado en el riego. | Baja | La Ley 29338 regula el uso del agua [4]; hoy no es una exigencia directa para la parcela familiar, por eso su prioridad es baja. |
| NE-11 | ST-06 Equipo de desarrollo | Secundario | Contar con históricos de campo completos y sin duplicados para mejorar el criterio de decisión de riego. | Baja | El modelo del prototipo se entrenó con datos sintéticos y debe ajustarse con datos reales (riesgo R-03 del LAB02 [2]). Es una fase futura. |

## 3. Priorización

- **Alta (NE-01, NE-02, NE-03, NE-05):** sin ellas el sistema no cumple su propósito o pone en riesgo el cultivo y el equipo.
- **Media (NE-04, NE-06, NE-07, NE-08, NE-09):** mejoran la adopción, la operación o la gestión del agua, pero el riego y la protección siguen funcionando sin ellas.
- **Baja (NE-10, NE-11):** dependen de una solicitud externa o de una fase futura.

## 4. Correspondencia con el modelo SysML

Cada stakeholder es un `part def` con su identificador corto (`<'ST-01'>` … `<'ST-06'>`) y cada necesidad es un `requirement def` (`<'NE-01'>` … `<'NE-11'>`) que especializa `NecesidadStakeholder`, declara su `stakeholder` y su atributo `prioridad`. La vista `VW-C1` muestra el conjunto.

## Referencias

[1] F. B. Arista Sánchez, M. A. Castrejón Bringas, Y. A. Olivares Solorzano y J. D. Rojas Ruitón, «EcoRiego AI: Sistema de riego autónomo offline con TinyML para agricultura sostenible», artículo del curso Tópicos Especiales en Sistemas Inteligentes, Universidad Nacional de Cajamarca, 2026.

[2] M. B. Llanos Cerquin, F. B. Arista Sánchez, I. A. Gavidia Vargas y Y. A. Olivares Solorzano, «Laboratorio 02: Proyecto integrador grupal EcoRiego AI», Sistemas Complejos, Universidad Nacional de Cajamarca, 2026.

[3] R. G. Allen, L. S. Pereira, D. Raes y M. Smith, *Crop Evapotranspiration: Guidelines for Computing Crop Water Requirements*, FAO Irrigation and Drainage Paper 56. Roma, Italia: FAO, 1998.

[4] Congreso de la República del Perú, «Ley N.° 29338, Ley de Recursos Hídricos», *Diario Oficial El Peruano*, 2009.
