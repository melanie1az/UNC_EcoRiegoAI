# EcoRiego AI

## 1. Información del proyecto

- Curso: UNC 11Q265 – Sistemas Complejos
- Unidad: 1
- Equipo: Llanos Cerquin, Melanie Brizeth · Arista Sánchez, Fanuel Benjamín · Gavidia Vargas, Islany Aracely · Olivares Solorzano, Yover Adan
- Semestre: 2026-II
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

Seis stakeholders (ST-01 a ST-06) y once necesidades priorizadas (NE-01 a NE-11). El usuario principal es el agricultor familiar.
Matriz: [02_stakeholders_needs/C1_stakeholders_necesidades.md](02_stakeholders_needs/C1_stakeholders_necesidades.md) · Vista: [08_exportaciones/VW-C1_stakeholders_necesidades.png](08_exportaciones/VW-C1_stakeholders_necesidades.png)

## 7. Casos de uso
Nueve casos de uso (UC-01 a UC-09), cada uno con su objetivo, actores, precondiciones, 
flujo principal, flujos alternativos, postcondiciones y la necesidad que satisface. 
UC-09 es de fase futura.
Catálogo: [03_use_cases/C2_catalogo_casos_uso.md]
(03_use_cases/C2_catalogo_casos_uso.md) · Escenarios: 
[03_use_cases/C2_especificaciones_casos_uso.md]
(03_use_cases/C2_especificaciones_casos_uso.md) · Vista: [08_exportaciones/VW
C2_casos_uso.png](08_exportaciones/VW-C2_casos_uso.png)

## 8. Contexto del sistema

El SoI aparece como una sola entidad con 11 puertos lógicos y 20 flujos de información, materia o energía (FL-01 a FL-20) con el entorno físico, los sistemas externos y los actores.
Contexto: [04_system_context/C3_contexto_sistema.md](04_system_context/C3_contexto_sistema.md) · Vista: [08_exportaciones/VW-C3_contexto.png](08_exportaciones/VW-C3_contexto.png)

## 9. Measures of Effectiveness (MoE)

Doce medidas de efectividad (MOE-01 a MOE-12) con unidad, criterio objetivo, método de medición y justificación. Todas se miden desde fuera del sistema y se relacionan con una necesidad de C1.
Matriz: [05_moe/C4_medidas_efectividad.md](05_moe/C4_medidas_efectividad.md) · Vista: [08_exportaciones/VW-C4_medidas_efectividad.png](08_exportaciones/VW-C4_medidas_efectividad.png)

## 10. Trazabilidad

Matriz stakeholder, necesidad, caso de uso, interacción externa y MoE, con la justificación de cada relación, los elementos sin correspondencia y las verificaciones de consistencia: [06_trazabilidad/matriz_trazabilidad.md](06_trazabilidad/matriz_trazabilidad.md) · Vista: [08_exportaciones/VW-TR_trazabilidad.png](08_exportaciones/VW-TR_trazabilidad.png)

## 11. Modelos SysML

- Archivos fuente (carpeta `07_sysml/`):

  | Archivo | Paquete | Contenido | Vista |
  |---|---|---|---|
  | `01_SistemaDeInteres.sysml` | `EcoRiego_SistemaDeInteres` | SoI y entidades externas | — |
  | `02_StakeholdersNecesidades.sysml` | `EcoRiego_StakeholdersNecesidades` | C1 | `VW-C1` |
  | `03_CasosDeUso.sysml` | `EcoRiego_CasosDeUso` | C2 | `VW-C2` |
  | `04_ContextoSistema.sysml` | `EcoRiego_ContextoSistema` | C3 | `VW-C3` |
  | `05_MedidasEfectividad.sysml` | `EcoRiego_MedidasEfectividad` | C4 | `VW-C4` |
  | `06_Trazabilidad.sysml` | `EcoRiego_Trazabilidad` | Dependencias entre C1, C2, C3 y C4 | `VW-TR` |

- Herramienta utilizada: Visual Studio Code con la extensión Syside (Sensmetry) para escribir el modelo. Como la licencia de Syside quedó suspendida y no permite exportar diagramas, las imágenes de `08_exportaciones/` se dibujan con Graphviz mediante `08_exportaciones/generar_vistas.py`, que lee los archivos de `07_sysml/` y muestra solo lo que expone cada vista.
- Versión de SysML: OMG SysML v2 (notación textual).
- Instrucciones para abrir el proyecto:
  1. Instalar Visual Studio Code y la extensión Syside, y activar la licencia.
  2. Clonar el repositorio y abrir la carpeta `UNC_EcoRiegoAI` en VS Code (Archivo, Abrir carpeta). Syside carga juntos los seis archivos de `07_sysml/`, que se importan entre sí.
  3. Revisar el panel Problemas (Ctrl + Shift + M): no debe haber errores.
  4. Abrir una vista (`VW-C1` a `VW-C4` y `VW-TR`) con el comando de Syside para ver diagramas.
  5. Para volver a dibujar las imágenes de `08_exportaciones/` sin Syside, ejecutar desde la raíz del repositorio `python3 08_exportaciones/generar_vistas.py` (requiere Python 3 y Graphviz).

## 12. Integrantes y responsabilidades

| Integrante | Rol | Responsabilidad principal | Revisión asignada |
|---|---|---|---|
| Llanos Cerquin, Melanie Brizeth | Líder de Sistemas y Requisitos | Repositorio, definición del sistema, C1 Stakeholders y necesidades, acta 01 | C2 Casos de uso y trazabilidad |
| Gavidia Vargas, Islany Aracely | Redes, IoT y Persistencia | Etiquetas e Issues, C2 Casos de uso | C3 Contexto |
| Arista Sánchez, Fanuel Benjamín | Hardware y Borde | C3 Contexto del sistema, versiones v0.1 y v0.2 | Definición del sistema y C4 MoE |
| Olivares Solorzano, Yover Adan | Visualización, Verificación e IA | C4 MoE, trazabilidad, integración del README y versión v1.0 | C1 Stakeholders |

Todos participaron en la definición del sistema y en la revisión final del modelo completo. Bitácoras: [10_contribuciones_individuales/](10_contribuciones_individuales/).

## 13. Historial de versiones

| Versión | Hito | Contenido |
|---|---|---|
| v0.1 | Hito 1 – Definición del sistema | Estructura del repositorio, definición del sistema y SoI en SysML |
| v0.2 | Hito 2 – Modelado conceptual | C1, C2 y C3 con sus modelos SysML |
| v1.0 | Hito 3 – Integración y validación | C4, trazabilidad, revisión cruzada y versión final (se publica al integrar todos los Pull Requests) |

Cada versión es una etiqueta (tag) del repositorio; el detalle de los cambios está en el historial de commits y en los Pull Requests.

## 14. Referencias

[1] F. B. Arista Sánchez, M. A. Castrejón Bringas, Y. A. Olivares Solorzano y J. D. Rojas Ruitón, «EcoRiego AI: Sistema de riego autónomo offline con TinyML para agricultura sostenible», artículo del curso Tópicos Especiales en Sistemas Inteligentes, Universidad Nacional de Cajamarca, Cajamarca, Perú, 2026.

[2] M. B. Llanos Cerquin, F. B. Arista Sánchez, I. A. Gavidia Vargas y Y. A. Olivares Solorzano, «Laboratorio 02: Proyecto integrador grupal EcoRiego AI», informe técnico, Sistemas Complejos, Universidad Nacional de Cajamarca, Cajamarca, Perú, 2026.

[3] R. G. Allen, L. S. Pereira, D. Raes y M. Smith, *Crop Evapotranspiration: Guidelines for Computing Crop Water Requirements*, FAO Irrigation and Drainage Paper 56. Roma, Italia: FAO, 1998.

[4] Congreso de la República del Perú, «Ley N.° 29338, Ley de Recursos Hídricos», *Diario Oficial El Peruano*, Lima, Perú, 2009.

[5] A. Aleksandravičienė y A. Morkevičius, *MagicGrid Book of Knowledge: A Practical Guide to Systems Modeling Using MagicGrid from No Magic, Inc.* Kaunas, Lituania: Vitae Litera, 2018.

[6] Object Management Group, *OMG Systems Modeling Language (SysML), Version 2.0*. Milford, MA, EE. UU.: OMG, 2025.

[7] E. Valencia Castillo, «Guía de trabajo y entrega de proyecto de primera unidad: Modelado conceptual de un sistema complejo mediante MagicGrid: Perspectiva de Caja Negra», Sistemas Complejos, Universidad Nacional de Cajamarca, Cajamarca, Perú, 2025.
