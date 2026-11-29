package EcoRiego_AI_Arquitectura {

    private import ScalarValues::*;
    private import Views::*;

    // ===========================================================
    // 0. ENUMERADOS
    // ===========================================================
    // Bandera de calidad de cada lectura (RF-02)
    enum def CalidadLectura {
        enum OK;
        enum SOSPECHOSA;
        enum FALLA;
    }

    // Estados de la maquina de estados del ESP32 (S2)
    enum def EstadoNodo {
        enum Inicializando;
        enum Monitoreo;
        enum Riego;
        enum Emergencia;
    }

    // ===========================================================
    // 1. DOMINIO DE DATOS E ITEMS
    // ===========================================================
    item def DatoSuelo {
        attribute humedadSueloPorcentaje : Real;
        attribute calidad : CalidadLectura;
    }

    item def DatoClima {
        attribute temperaturaCelsius : Real;
        attribute humedadRelativaPorcentaje : Real;
        attribute calidadTemperatura : CalidadLectura;
        attribute calidadHumedadRelativa : CalidadLectura;
    }

    item def DatoLuz {
        attribute luminosidadPorcentaje : Real;
        attribute calidad : CalidadLectura;
    }

    item def DatoCaudal {
        attribute caudalLitrosMin : Real;
        attribute calidad : CalidadLectura;
    }

    // Registro de 5 min (RF-05) enviado por MQTT con marca de tiempo ISO 8601 (RF-06)
    item def TramaTelemetriaJSON {
        attribute idNodo : String;
        attribute timestampISO : String;
        attribute humedadSueloPorcentaje : Real;
        attribute temperaturaCelsius : Real;
        attribute humedadRelativaPorcentaje : Real;
        attribute luminosidadPorcentaje : Real;
        attribute caudalLitrosMin : Real;
        attribute volumenRegadoLitros : Real;
        attribute calidad : CalidadLectura;
        attribute decisionRiego : String;
        attribute versionModelo : String;
        attribute estadoOperativo : EstadoNodo;
    }

    item def ComandoRiego {
        attribute activarRele : Boolean;
        attribute duracionRiegoSeg : Real;
    }

    item def ComandoAlerta {
        attribute activarBalizaLED : Boolean;
        attribute activarBuzzer : Boolean;
        attribute mensajePantalla : String;
    }

    item def PrediccionRiesgoIA {
        attribute horizonteMinutos : Integer;
        attribute riesgoHeladaAlto : Boolean;
        attribute evapotranspiracionMmDia : Real;
        attribute recomendacionRiego : String;
    }

    // Modelo reentrenado por S7 que baja al nodo con firma (RNF-06)
    item def ModeloTinyML {
        attribute versionModelo : String;
        attribute tamanoFlashBytes : Integer;
        attribute firmaDigital : String;
    }

    item def EnergiaDC {
        attribute voltajeVolts : Real;
    }

    // ===========================================================
    // 2. PUERTOS (contratos de interfaz)
    // ===========================================================
    port def PuertoSuelo { out item suelo : DatoSuelo; }
    port def PuertoClima { out item clima : DatoClima; }
    port def PuertoLuz { out item luz : DatoLuz; }
    port def PuertoCaudal { out item caudal : DatoCaudal; }
    port def PuertoRedJSON { out item trama : TramaTelemetriaJSON; }
    port def PuertoComandoRiego { out item comando : ComandoRiego; }
    port def PuertoAlertaLocal { out item alerta : ComandoAlerta; }
    port def PuertoDatosHistoricosIA { out item dataset : TramaTelemetriaJSON; }
    port def PuertoPrediccionIA { out item prediccion : PrediccionRiesgoIA; }
    port def PuertoModeloIA { out item modelo : ModeloTinyML; }
    port def PuertoAlimentacionDC { out item energia : EnergiaDC; }

    // ===========================================================
    // 3. SENSORES: ESPECIALIZACION (:>) Y REDEFINICION (:>>)
    //    Consumos = valores de referencia para planificar (ajustar con hoja de datos)
    // ===========================================================
    part def SensorBase {
        attribute fabricante : String;
        attribute consumoWatts : Real;
        attribute tipoSenal : String;
        attribute periodoMuestreoSeg : Real = 2.0;
    }

    // Humedad del suelo
    part def SensorHumedadSueloFC28 :> SensorBase {
        attribute :>> fabricante = "Generico";
        attribute :>> consumoWatts = 0.15;
        attribute :>> tipoSenal = "Analogica (ADC1)";
        port salidaSuelo : PuertoSuelo;
    }

    // Temperatura y humedad relativa
    part def SensorDHT22 :> SensorBase {
        attribute :>> fabricante = "Aosong";
        attribute :>> consumoWatts = 0.015;
        attribute :>> tipoSenal = "Digital (un hilo)";
        port salidaClima : PuertoClima;
    }

    // Luminosidad
    part def SensorLuminosidadLDR :> SensorBase {
        attribute :>> fabricante = "Generico";
        attribute :>> consumoWatts = 0.005;
        attribute :>> tipoSenal = "Analogica (ADC1)";
        port salidaLuz : PuertoLuz;
    }

    // Caudal de riego
    part def SensorCaudalYFS201 :> SensorBase {
        attribute :>> fabricante = "Generico";
        attribute :>> consumoWatts = 0.075;
        attribute :>> tipoSenal = "Pulsos digitales (interrupcion)";
        port salidaCaudal : PuertoCaudal;
    }

    // ===========================================================
    // 4. ACTUADORES DE S6
    //    La bomba y la hidraulica quedan fuera de la frontera del SoI
    // ===========================================================
    part def ActuadorReleBomba {
        attribute tipo : String = "Rele para bomba de riego";
        port inComando : ~PuertoComandoRiego;
    }

    part def BalizaLED {
        attribute tipo : String = "LED de alta intensidad";
        port inAlerta : ~PuertoAlertaLocal;
    }

    part def BuzzerAlarma {
        attribute tipo : String = "Zumbador";
        port inAlerta : ~PuertoAlertaLocal;
    }

    // ===========================================================
    // 5. LOS 7 SUBSISTEMAS
    // ===========================================================

    // S1: Adquisicion de datos (dominio fisico / borde)
    part def SubsistemaAdquisicionDatos {
        part fc28 : SensorHumedadSueloFC28;
        part dht22 : SensorDHT22;
        part ldr : SensorLuminosidadLDR;
        part caudalimetro : SensorCaudalYFS201;

        port outSuelo : PuertoSuelo;
        port outClima : PuertoClima;
        port outLuz : PuertoLuz;
        port outCaudal : PuertoCaudal;

        connect fc28.salidaSuelo to outSuelo;
        connect dht22.salidaClima to outClima;
        connect ldr.salidaLuz to outLuz;
        connect caudalimetro.salidaCaudal to outCaudal;
    }

    // S2: Procesamiento local (ESP32 + TinyML)
    part def SubsistemaProcesamientoLocal {
        attribute microcontrolador : String = "ESP32-DevKit-V1";
        attribute relojTiempoReal : String = "DS3231";
        attribute modeloTinyML : String = "Dense 16-8-1 (EloquentTinyML)";

        // Ciclos de trabajo (RF-01, RF-05)
        attribute cicloMuestreoSeg : Real = 2.0;
        attribute periodoRegistroSeg : Real = 300.0;
        attribute capacidadBufferOffline : Integer = 288;

        // Regla de respaldo (RF-03)
        attribute humedadSueloRespaldoPorcentaje : Real = 40.0;
        attribute tiempoRiegoRespaldoSeg : Real = 10.0;

        // Lazo cerrado de emergencia (RF-04)
        attribute umbralSaturacionSueloPorcentaje : Real = 80.0;
        attribute caudalMinimoLitrosMin : Real = 1.0;
        attribute tiempoCaudalBajoSeg : Real = 10.0;
        attribute umbralHeladaCelsius : Real = 2.0;
        attribute umbralFinHeladaCelsius : Real = 3.0;
        attribute tiempoRespuestaMaxMs : Real = 500.0;

        // Modelo TinyML (RNF-01)
        attribute inferenciaMaxMs : Real = 5.0;
        attribute modeloFlashBytes : Integer = 2856;
        attribute flashMaxBytes : Integer = 4096;
        attribute ramMaxKB : Real = 10.0;
        attribute maeMaxMinutos : Real = 0.35;

        // Energia (RNF-02)
        attribute consumoMaxWatts : Real = 0.5;

        port inSuelo : ~PuertoSuelo;
        port inClima : ~PuertoClima;
        port inLuz : ~PuertoLuz;
        port inCaudal : ~PuertoCaudal;
        port inAlimentacion : ~PuertoAlimentacionDC;
        port inModelo : ~PuertoModeloIA;

        port outTelemetria : PuertoRedJSON;
        port outComandoRiego : PuertoComandoRiego;
        port outAlertaLocal : PuertoAlertaLocal;
        port outDisplayLocal : PuertoRedJSON;
    }

    // S3: Comunicacion (borde - backend)
    part def SubsistemaComunicacion {
        attribute transporte : String = "Wi-Fi";
        attribute protocolo : String = "MQTT sobre TLS 1.2+";
        attribute formatoTrama : String = "JSON con marca de tiempo ISO 8601";
        attribute modoOperacion : String = "offline-first";
        attribute ordenEnvio : String = "Cronologico, sin duplicados ni perdidas";

        port inNodo : ~PuertoRedJSON;
        port outCloud : PuertoRedJSON;
        port inModeloCloud : ~PuertoModeloIA;
        port outModeloNodo : PuertoModeloIA;
    }

    // S4: Almacenamiento (backend, preparado para IA)
    part def SubsistemaAlmacenamiento {
        attribute motorBaseDatos : String = "PostgreSQL";
        attribute backend : String = "Python con API REST";
        attribute formatoTemporal : String = "ISO-8601";
        attribute completitudDiariaMinPorcentaje : Real = 99.0;
        attribute duplicadosMaxPorcentaje : Real = 0.0;

        port inDatos : ~PuertoRedJSON;
        port outVisualizacion : PuertoRedJSON;
        port outExportacionIA : PuertoDatosHistoricosIA;
        port inModeloIA : ~PuertoModeloIA;
        port outModelo : PuertoModeloIA;
    }

    // S5: Visualizacion (LCD local + dashboard web)
    part def SubsistemaVisualizacion {
        attribute pantallaLocal : String = "LCD 20x4 I2C";
        attribute dashboard : String = "Web (Python)";

        port inDatosLocalesLCD : ~PuertoRedJSON;
        port inDatosCentralesWeb : ~PuertoRedJSON;
        port inPrediccionesIA : ~PuertoPrediccionIA;
    }

    // S6: Alertas y actuacion (rele, baliza y buzzer en el nodo + notificacion del backend)
    part def SubsistemaAlertasActuacion {
        attribute latenciaMaximaMs : Real = 500.0;
        attribute notificacionRemota : String = "Notificacion al agricultor desde el backend";

        part rele : ActuadorReleBomba;
        part baliza : BalizaLED;
        part buzzer : BuzzerAlarma;

        port inComandoRiego : ~PuertoComandoRiego;
        port inAlertaFisica : ~PuertoAlertaLocal;
        port inAlertaPredictivaIA : ~PuertoPrediccionIA;

        connect rele.inComando to inComandoRiego;
        connect baliza.inAlerta to inAlertaFisica;
        connect buzzer.inAlerta to inAlertaFisica;
    }

    // S7: Analitica predictiva e IA (modulo extensible)
    part def SubsistemaAnaliticaIA {
        attribute horizontePrediccionMin : Integer = 360;
        attribute funcion : String = "Reentrenar el modelo TinyML y predecir heladas y evapotranspiracion";

        port inHistorico : ~PuertoDatosHistoricosIA;
        port outPrediccionVis : PuertoPrediccionIA;
        port outPrediccionAlerta : PuertoPrediccionIA;
        port outModelo : PuertoModeloIA;
    }

    // Subsistema de apoyo (reto de la guia): panel solar y bateria
    part def SubsistemaEnergiaSolar {
        attribute capacidadBateriaMah : Real = 5000.0;
        attribute potenciaPanelWatts : Real = 6.0;

        port salidaDC : PuertoAlimentacionDC;
    }

    // ===========================================================
    // 6. ENSAMBLAJE DE LA PLATAFORMA
    // ===========================================================
    part def PlataformaEcoRiegoAI {
        part s1_adquisicion : SubsistemaAdquisicionDatos;
        part s2_procesamiento : SubsistemaProcesamientoLocal;
        part s3_comunicacion : SubsistemaComunicacion;
        part s4_almacenamiento : SubsistemaAlmacenamiento;
        part s5_visualizacion : SubsistemaVisualizacion;
        part s6_alertas : SubsistemaAlertasActuacion;

        // Multiplicidad [0..1]: el nodo decide aunque S7 no exista
        part s7_inteligenciaArtificial : SubsistemaAnaliticaIA [0..1];

        part s8_energia : SubsistemaEnergiaSolar;

        // S1 -> S2
        connect s1_adquisicion.outSuelo to s2_procesamiento.inSuelo;
        connect s1_adquisicion.outClima to s2_procesamiento.inClima;
        connect s1_adquisicion.outLuz to s2_procesamiento.inLuz;
        connect s1_adquisicion.outCaudal to s2_procesamiento.inCaudal;

        // Energia -> S2
        connect s8_energia.salidaDC to s2_procesamiento.inAlimentacion;

        // S2 -> actuacion, alerta local y pantalla (lazo cerrado local)
        connect s2_procesamiento.outComandoRiego to s6_alertas.inComandoRiego;
        connect s2_procesamiento.outAlertaLocal to s6_alertas.inAlertaFisica;
        connect s2_procesamiento.outDisplayLocal to s5_visualizacion.inDatosLocalesLCD;

        // S2 -> S3 -> S4 -> S5
        connect s2_procesamiento.outTelemetria to s3_comunicacion.inNodo;
        connect s3_comunicacion.outCloud to s4_almacenamiento.inDatos;
        connect s4_almacenamiento.outVisualizacion to s5_visualizacion.inDatosCentralesWeb;

        // Acoplamiento evolutivo con S7 (IA)
        connect s4_almacenamiento.outExportacionIA to s7_inteligenciaArtificial.inHistorico;
        connect s7_inteligenciaArtificial.outPrediccionVis to s5_visualizacion.inPrediccionesIA;
        connect s7_inteligenciaArtificial.outPrediccionAlerta to s6_alertas.inAlertaPredictivaIA;

        // Modelo reentrenado: S7 -> S4 -> S3 -> S2
        connect s7_inteligenciaArtificial.outModelo to s4_almacenamiento.inModeloIA;
        connect s4_almacenamiento.outModelo to s3_comunicacion.inModeloCloud;
        connect s3_comunicacion.outModeloNodo to s2_procesamiento.inModelo;
    }

    // ===========================================================
    // 7. REQUISITOS DEL INFORME (8 RF y 6 RNF)
    // ===========================================================
    package Requisitos_EcoRiego {
        requirement def <'RF-01'> RF01_Muestreo {
            doc /* El nodo debe medir humedad del suelo, temperatura, humedad relativa, luminosidad y caudal de riego cada 2 s. */
        }
        requirement def <'RF-02'> RF02_ValidacionLecturas {
            doc /* El nodo debe validar cada lectura por rango fisico y filtro de mediana, y marcarla como OK, SOSPECHOSA o FALLA. */
        }
        requirement def <'RF-03'> RF03_DecisionDeRiego {
            doc /* El nodo debe calcular el tiempo de riego con el modelo TinyML. Si el modelo no carga o la lectura de T o HR es FALLA, aplica la regla de respaldo (humedad del suelo < 40 % -> riego de 10 s); si la humedad del suelo es FALLA, no riega y registra la falla. */
        }
        requirement def <'RF-04'> RF04_CorteYAlarma {
            doc /* Durante el riego, cortar la bomba si la humedad del suelo llega a 80 % (configurable) o si el caudal es menor de 1 L/min durante 10 s. Con T < 2 C activar baliza y buzzer hasta T >= 3 C. En todos los casos en menos de 500 ms desde la lectura que detecta la condicion. */
        }
        requirement def <'RF-05'> RF05_BufferNoVolatil {
            doc /* Cada 5 min guardar un registro (node_id, marca de tiempo, cinco variables, volumen regado, calidad, decision y version del modelo) en un buffer circular no volatil de 288 registros que sobrescribe el mas antiguo. */
        }
        requirement def <'RF-06'> RF06_SincronizacionMQTT {
            doc /* Al recuperar la red, enviar por MQTT los registros del buffer en orden cronologico, sin duplicados ni perdidas. */
        }
        requirement def <'RF-07'> RF07_Visualizacion {
            doc /* La LCD muestra las cinco variables, el estado y la ultima decision; el dashboard, las series historicas, el consumo de agua y las alertas. */
        }
        requirement def <'RF-08'> RF08_IntegracionIA {
            doc /* El backend exporta el historico limpio por API REST y recibe del modulo de IA el modelo reentrenado y las predicciones de helada. */
        }

        requirement def <'RNF-01'> RNF01_ModeloTinyML {
            doc /* Inferencia en menos de 5 ms, Flash <= 4 KB y RAM <= 10 KB en el ESP32; MAE < 0.35 min en el conjunto de prueba. */
        }
        requirement def <'RNF-02'> RNF02_Energia {
            doc /* Consumo promedio de la electronica del nodo (sin bomba) <= 0.5 W, con Wi-Fi activo solo al sincronizar, y autonomia >= 72 h sin radiacion solar. */
        }
        requirement def <'RNF-03'> RNF03_Disponibilidad {
            doc /* El nodo debe decidir y actuar sin red; disponibilidad local >= 99 % mensual. */
        }
        requirement def <'RNF-04'> RNF04_CalidadDatos {
            doc /* Completitud diaria >= 99 %, cero duplicados y marcas de tiempo UTC con desfase <= 1 s con NTP y deriva <= 1 s por dia sin red. */
        }
        requirement def <'RNF-05'> RNF05_Precision {
            doc /* Temperatura +-0.5 C, humedad relativa +-5 %, humedad del suelo +-5 % tras calibracion y caudal +-10 %. */
        }
        requirement def <'RNF-06'> RNF06_Seguridad {
            doc /* MQTT sobre TLS 1.2 o superior con credenciales por nodo; el nodo solo acepta un modelo o firmware con firma valida. */
        }
    }

    // ===========================================================
    // 8. VISTAS PARA DIAGRAMAS EN SYSIDE
    // ===========================================================

    // Vista 1: jerarquia de sensores y su herencia (:>)
    view Vista_1_JerarquiaSensores {
        expose SensorBase;
        expose SensorHumedadSueloFC28;
        expose SensorDHT22;
        expose SensorLuminosidadLDR;
        expose SensorCaudalYFS201;
    }

    // Vista 2: arquitectura interna de S1
    view Vista_2_SubsistemaAdquisicion {
        expose SubsistemaAdquisicionDatos::**;
    }

    // Vista 3: datos (items) y puertos
    view Vista_3_DatosYPuertos {
        expose CalidadLectura;
        expose EstadoNodo;
        expose DatoSuelo;
        expose DatoClima;
        expose DatoLuz;
        expose DatoCaudal;
        expose TramaTelemetriaJSON;
        expose ComandoRiego;
        expose ComandoAlerta;
        expose PrediccionRiesgoIA;
        expose ModeloTinyML;
        expose EnergiaDC;
        expose PuertoSuelo;
        expose PuertoClima;
        expose PuertoLuz;
        expose PuertoCaudal;
        expose PuertoRedJSON;
        expose PuertoComandoRiego;
        expose PuertoAlertaLocal;
        expose PuertoDatosHistoricosIA;
        expose PuertoPrediccionIA;
        expose PuertoModeloIA;
        expose PuertoAlimentacionDC;
    }

    // Vista 4: ensamblaje completo y sus conexiones
    view Vista_4_EnsamblajePlataforma {
        expose PlataformaEcoRiegoAI::**;
    }

    // Vista 5: solo los bloques de los subsistemas
    view Vista_5_Subsistemas_Bloques {
        expose SubsistemaAdquisicionDatos;
        expose SubsistemaProcesamientoLocal;
        expose SubsistemaComunicacion;
        expose SubsistemaAlmacenamiento;
        expose SubsistemaVisualizacion;
        expose SubsistemaAlertasActuacion;
        expose SubsistemaAnaliticaIA;
        expose SubsistemaEnergiaSolar;
    }

    // Vista 6: subsistemas ensamblados y conectados (sin sensores internos)
    view Vista_6_Subsistemas_Conectados {
        expose PlataformaEcoRiegoAI::*;
    }

    // Vista 7: requisitos
    view Vista_7_Requisitos {
        expose Requisitos_EcoRiego::*;
    }
}
