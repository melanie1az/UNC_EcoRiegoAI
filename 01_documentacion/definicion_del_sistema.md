# Definición del sistema – EcoRiego AI

Ficha de definición del Hito 1. Responsable: Llanos Cerquin, Melanie Brizeth (Líder de Sistemas y Requisitos). Revisión: Arista Sánchez, Fanuel Benjamín.

## 1. Descripción del sistema de interés

EcoRiego AI es un sistema de riego inteligente para parcelas de agricultura familiar altoandina de Cajamarca. Observa la humedad del suelo, las condiciones del aire (temperatura, humedad relativa y radiación solar) y el caudal de la línea de riego; decide cuándo y cuánto regar; detiene el riego ante una condición de riesgo; avisa de las heladas en la parcela, y conserva un histórico verificable del riego aunque no haya conexión a internet ni red eléctrica.

El sistema parte del prototipo EcoRiego AI desarrollado en el curso Tópicos Especiales en Sistemas Inteligentes [1], validado en hardware real, y de la propuesta conceptual del Laboratorio 02 de este curso [2]. En esta unidad se modela solo su comportamiento externo (Caja Negra).

| Dato | Descripción |
|---|---|
| Sistema de interés (SoI) | EcoRiego AI |
| Dominio | Agricultura familiar con riego por bombeo en zona altoandina |
| Ámbito del piloto | Una parcela de cultivo de papa en Cajamarca (por validar, AV-01) |
| Usuario principal | Agricultor familiar |
| Tipo de sistema | Sistema ciberfísico: actúa sobre un proceso físico (el riego) a partir de mediciones |

## 2. Problema que aborda

En la agricultura familiar altoandina de Cajamarca el riego es mayoritariamente manual o por temporizador, sin considerar la humedad del suelo ni el clima [1]. Eso trae cuatro problemas:

1. Se desperdicia agua cuando el suelo no la necesita y el cultivo sufre déficit cuando la evapotranspiración es alta [1], [3].
2. Nadie detiene la bomba a tiempo si el suelo se satura o si deja de llegar agua por la línea, con riesgo de encharcamiento y de daño a la bomba [2].
3. El agricultor no recibe aviso de las heladas nocturnas, que dañan el cultivo [2].
4. Las parcelas no tienen conectividad estable ni red eléctrica, así que una solución que dependa de internet o de la red no sirve [1].

Además, la junta de usuarios de riego reparte los turnos de agua sin datos del consumo real de cada parcela, y la autoridad del agua no dispone de registros verificables del uso [4].

## 3. Objetivos del sistema

**Objetivo general.** Mantener la parcela regada según lo que el suelo y el cultivo necesitan, proteger el cultivo y la bomba ante condiciones de riesgo y heladas, y entregar información confiable del riego a sus stakeholders, aun sin conexión a internet.

**Objetivos específicos.**

1. Decidir el riego según el estado del suelo y del clima, y no por horario fijo (NE-01).
2. Detener el riego ante saturación del suelo o falta de caudal y avisar al agricultor (NE-02).
3. Avisar de manera oportuna las heladas en la parcela (NE-03).
4. Informar el estado de la parcela y del riego en la parcela y a distancia (NE-04).
5. Seguir operando y conservar los registros sin conexión ni red eléctrica (NE-05).
6. Entregar el consumo de agua por parcela y registros verificables (NE-09, NE-10).

## 4. Alcance: Caja Negra

El sistema se trata como una unidad cuyo funcionamiento interno todavía no se especifica. El modelo responde las preguntas de la guía [5]:

| Pregunta | Respuesta | Dónde se desarrolla |
|---|---|---|
| ¿Qué problema resuelve y por qué es necesario? | Riego sin criterio, sin protección ante riesgos ni aviso de heladas, en parcelas sin conectividad. | Sección 2 |
| ¿Quiénes interactúan con él? | Agricultor, técnico de campo, administrador, junta de usuarios, autoridad del agua, equipo de desarrollo; parcela, ambiente, bomba, red de conectividad y servicio meteorológico. | C1 y C3 |
| ¿Qué necesidades debe satisfacer? | NE-01 a NE-11. | C1 |
| ¿Qué funciones debe proporcionar? | Las que se observan en los casos de uso UC-01 a UC-09. | C2 |
| ¿Qué información, materia o energía recibe y qué entrega? | Flujos FL-01 a FL-20. | C3 |
| ¿Cómo se determina si cumple su propósito? | Medidas de efectividad MOE-01 a MOE-12. | C4 |

### 4.1. Lo que está dentro y fuera de la frontera

- **Dentro (el SoI como unidad):** todo lo necesario para observar, decidir, avisar, actuar sobre la orden de la bomba y conservar el histórico. No se detalla cómo.
- **Fuera:** la parcela y su cultivo, el ambiente atmosférico, la fuente de agua con la bomba y la línea de riego, la red de conectividad, el servicio meteorológico y las personas u organizaciones que usan o supervisan el sistema. La justificación de cada elemento está en `04_system_context/C3_contexto_sistema.md`.

### 4.2. Restricciones del alcance

No se desarrolla la arquitectura interna, la descomposición en componentes, la selección de sensores, actuadores, microcontroladores o servidores, el diseño de la base de datos, los algoritmos (incluido el criterio de decisión), los protocolos de comunicación ni el código. Esos temas se abordaron como propuesta en el Laboratorio 02 [2] y se modelarán en la siguiente etapa (Caja Blanca).

## 5. Justificación

- **Social y económica:** la agricultura familiar no puede pagar sistemas costosos ni servicios mensuales; un sistema asequible que ahorre agua y proteja el cultivo mejora su producción [1].
- **Ambiental:** el riego por necesidad reduce el agua aplicada y la que se pierde por escorrentía o percolación [3].
- **Normativa:** la Ley de Recursos Hídricos promueve el uso eficiente del agua y reconoce a las organizaciones de usuarios en la gestión del riego [4].
- **Técnica:** el prototipo previo ya demostró que la decisión de riego puede tomarse en la parcela, sin internet [1]; falta definir de manera formal qué debe lograr el sistema completo para sus stakeholders, que es el objeto de este modelo.

## 6. Supuestos y asuntos por validar

| ID | Asunto | Responsable de validar |
|---|---|---|
| SU-01 | El agricultor dispone de una bomba eléctrica o a combustible con arranque controlable. | Equipo, con el agricultor |
| SU-02 | La parcela recibe radiación solar suficiente para operar con energía solar. | Equipo |
| AV-01 | Ubicación exacta de la parcela piloto y cultivo (se asume papa). | Equipo y docente |
| AV-02 | Rango objetivo de humedad del suelo por cultivo (40 % a 80 % para papa, según el prototipo [1]). | Equipo |
| AV-03 | Si se usarán los avisos oficiales de helada del servicio meteorológico como entrada adicional. | Equipo |
| AV-04 | Política de acceso de la junta de usuarios y de la autoridad del agua a los datos de cada parcela. | Equipo, junta y agricultor |
| AV-05 | Costo del kit de energía solar para cerrar la meta de costo por parcela. | Equipo |

## Referencias

[1] F. B. Arista Sánchez, M. A. Castrejón Bringas, Y. A. Olivares Solorzano y J. D. Rojas Ruitón, «EcoRiego AI: Sistema de riego autónomo offline con TinyML para agricultura sostenible», artículo del curso Tópicos Especiales en Sistemas Inteligentes, Universidad Nacional de Cajamarca, Cajamarca, Perú, 2026.

[2] M. B. Llanos Cerquin, F. B. Arista Sánchez, I. A. Gavidia Vargas y Y. A. Olivares Solorzano, «Laboratorio 02: Proyecto integrador grupal EcoRiego AI», informe técnico, Sistemas Complejos, Universidad Nacional de Cajamarca, Cajamarca, Perú, 2026.

[3] R. G. Allen, L. S. Pereira, D. Raes y M. Smith, *Crop Evapotranspiration: Guidelines for Computing Crop Water Requirements*, FAO Irrigation and Drainage Paper 56. Roma, Italia: FAO, 1998.

[4] Congreso de la República del Perú, «Ley N.° 29338, Ley de Recursos Hídricos», *Diario Oficial El Peruano*, Lima, Perú, 31 de marzo de 2009.

[5] E. Valencia Castillo, «Guía de trabajo y entrega de proyecto de primera unidad: Modelado conceptual de un sistema complejo mediante MagicGrid: Perspectiva de Caja Negra», Sistemas Complejos, Universidad Nacional de Cajamarca, Cajamarca, Perú, 2025.
