# Acta 01 – Definición del sistema (Hito 1)

- Redacta: Llanos Cerquin, Melanie Brizeth (Líder de Sistemas y Requisitos)
- Fecha: FECHA_DE_LA_REUNION
- Asistentes: Llanos Cerquin, Arista Sánchez, Gavidia Vargas, Olivares Solorzano

## Agenda

1. Elección del sistema de interés.
2. Límites de la Caja Negra.
3. Distribución de responsabilidades y revisiones.
4. Organización del repositorio y forma de trabajo en GitHub.

## Acuerdos

1. El sistema de interés es **EcoRiego AI**, el mismo del proyecto integrador del LAB02, modelado ahora solo desde fuera (Caja Negra).
2. Quedan fuera del SoI la parcela y el cultivo, el ambiente, la fuente de agua con la bomba, la red de conectividad, el servicio meteorológico y todas las personas u organizaciones. No se modelan sensores, microcontrolador, protocolos ni base de datos.
3. Responsabilidades: Llanos, definición del sistema y C1; Gavidia, etiquetas e Issues del repositorio y C2; Arista, C3 y etiquetas de versión v0.1 y v0.2; Olivares, organización y repositorio, C4, trazabilidad e integración.
4. Revisiones cruzadas: Arista revisa la definición del sistema, Olivares revisa C1, Llanos revisa C2 y la trazabilidad, Gavidia revisa C3 y Arista revisa C4.
5. Repositorio `UNC_EcoRiegoAI` en la organización `UNC-EcoRiegoAI`, creado por Olivares; `main` protegida para que todo cambio entre por Pull Request aprobado. Cada artefacto se trabaja en su rama `feature/...`, con su Issue y un Pull Request que revisa otro integrante.
6. El modelo SysML v2 se divide en seis archivos, uno por artefacto, para que cada integrante trabaje el suyo sin pisar el de otro.

## Pendientes

| Pendiente | Responsable |
|---|---|
| Subir la definición del sistema y el SoI en SysML | Llanos |
| Subir C1 | Llanos |
| Empezar C2 y C3 cuando C1 esté en `main` | Gavidia y Arista |
