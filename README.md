# EcoRiego AI

## 1. Información del proyecto

- Curso: UNC 11Q265 – Sistemas Complejos
- Unidad: 1
- Equipo: Llanos Cerquin, Melanie Brizeth · Arista Sánchez, Fanuel Benjamín · Gavidia Vargas, Islany Aracely · Olivares Solorzano, Yover Adan
- Docente: Edwin Valencia Castillo

## 2. Descripción del sistema

EcoRiego AI es un sistema de riego inteligente para parcelas de agricultura familiar altoandina de Cajamarca. Observa la humedad del suelo, el clima y el caudal de riego; decide cuándo y cuánto regar; detiene el riego ante una condición de riesgo; avisa de las heladas, y conserva un histórico verificable aunque no haya internet ni red eléctrica. Ficha completa: [01_documentacion/definicion_del_sistema.md](01_documentacion/definicion_del_sistema.md).

## 3. Problema que aborda

El riego en la agricultura familiar altoandina es manual o por temporizador: desperdicia agua cuando el suelo no la necesita y deja al cultivo con déficit cuando la necesita. Nadie detiene la bomba si el suelo se satura o falta agua en la línea, el agricultor no recibe aviso de heladas y las parcelas no tienen conectividad estable ni red eléctrica.

## 4. Objetivo del sistema

Mantener la parcela regada según lo que el suelo y el cultivo necesitan, proteger el cultivo y la bomba ante condiciones de riesgo y heladas, y entregar información confiable del riego a sus stakeholders, aun sin conexión a internet.

## 5. Alcance: Caja Negra

El sistema se modela como una unidad: solo lo que recibe, lo que entrega y para quién. No se incluyen sensores, microcontroladores, protocolos, servidores, bases de datos, algoritmos ni código; eso corresponde a la etapa de Caja Blanca.

## 6. Stakeholders y necesidades

Seis stakeholders (ST-01 a ST-06) y once necesidades priorizadas (NE-01 a NE-11). El 
usuario principal es el agricultor familiar.
Matriz: [02_stakeholders_needs/C1_stakeholders_necesidades.md]
(02_stakeholders_needs/C1_stakeholders_necesidades.md) · Vista: [08_exportaciones/VW
C1_stakeholders_necesidades.png](08_exportaciones/VW-C1_stakeholders_necesidades.png)

## 7. Casos de uso

Pendiente: se completa en el Hito 2.

## 8. Contexto del sistema

El SoI aparece como una sola entidad con 11 puertos lógicos y 20 flujos de
información, materia o energía (FL-01 a FL-20) con el entorno físico, los sistemas
externos y los actores.
Contexto: [04_system_context/C3_contexto_sistema.md]
(04_system_context/C3_contexto_sistema.md) · Vista: Pendiente de exportación (`08_exportaciones/VW-C3_contexto.png`)

## 9. Measures of Effectiveness (MoE)

Doce medidas de efectividad (MOE-01 a MOE-12) con unidad, criterio objetivo, método de medición y justificación. Todas se miden desde fuera del sistema y se relacionan con una necesidad de C1.
Matriz: [05_moe/C4_medidas_efectividad.md](05_moe/C4_medidas_efectividad.md) · Vista: pendiente de exportación desde Syside (`08_exportaciones/VW-C4_medidas_efectividad.png`)

## 10. Trazabilidad

Pendiente: se completa en el Hito 3.

## 11. Modelos SysML

- Archivos fuente: carpeta `07_sysml/`
- Herramienta utilizada: Visual Studio Code con la extensión Syside
- Versión de SysML: SysML v2
- Instrucciones para abrir el proyecto: pendiente, se completa en el Hito 3.

## 12. Integrantes y responsabilidades

| Integrante | Rol | Responsabilidad principal |
|---|---|---|
| Llanos Cerquin, Melanie Brizeth | Líder de Sistemas y Requisitos | Definición del sistema y C1 |
| Gavidia Vargas, Islany Aracely | Redes, IoT y Persistencia | C2 Casos de uso |
| Arista Sánchez, Fanuel Benjamín | Hardware y Borde | C3 Contexto del sistema |
| Olivares Solorzano, Yover Adan | Visualización, Verificación e IA | C4 MoE y trazabilidad |

## 13. Historial de versiones

Pendiente: se completa en el Hito 3.

## 14. Referencias

Pendiente: se completa en el Hito 3 (formato IEEE).