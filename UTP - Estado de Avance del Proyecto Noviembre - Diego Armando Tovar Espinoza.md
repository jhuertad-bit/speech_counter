# Estado de Avance del Proyecto
## Plataforma de audio, transcripción y evaluación IA

**Preparado por** ZAT Consultora de Datos — Noviembre 2026  
**Proyecto UTP — Noviembre 2026**  
**Periodo:** 1 al 25 de noviembre de 2026  
**Responsable:** Diego Armando Tovar Espinoza  

**Estado:** Se entregó el flujo diario de Speech Analytics 125 para consumo BI; se estabilizaron corridas largas de Counter; se corrigió la fecha de atenciones y el resumen del canal escrito; se respondió el pedido de colas Speech; y quedó listo el material de nuevas pautas TLMK para implementación.

**Resultado del mes.** Noviembre se centró en dejar productos usables y corridas más confiables. En hablado se puso en marcha Speech Analytics 125. En Counter se evitó que un fallo a mitad de día obligue a empezar de cero. En escrito se corrigió la zona horaria de Lima en atenciones, se avanzó el reproceso de atenciones pendientes y se endureció la descarga cuando el proveedor falla temporalmente. También se inventariaron las colas pedidas por el negocio y se recibió el paquete de nuevas pautas de calidad Telemarketing.

---

## 1. Resumen ejecutivo

Cuatro focos: (1) Speech Analytics 125 operativo; (2) pipelines que se pueden retomar si se caen; (3) canal escrito más confiable — **atenciones y fecha Lima**; (4) colas Speech + material TLMK.

### Principales avances
- Speech Analytics 125 diario, tabla para BI y reanudación si se corta.
- Counter: transcripción por bloques; se continúa desde donde quedó.
- Canal escrito: fecha Lima en atenciones; reproceso de atenciones atrasadas; resumen por asesor; descarga más tolerante a fallos del proveedor.
- Colas Speech: qué ya entra, qué se agregó en Admisión, qué va por escritos.
- Mentores: reproceso de varios días.
- Pautas TLMK: material recibido; implementación pendiente.

### Estado por frente

| Frente | Estado | Observación |
|---|---|---|
| Canal Counter | ESTABILIZADO | Corridas más seguras; resumen por asesor. |
| Canal escrito | AVANCE CLAVE | Atenciones (fecha Lima + reproceso), resumen, descarga tolerante. |
| Canal hablado - pauta | OPERATIVO | Sin nueva calibración. |
| Speech Analytics 125 | ENTREGADO | Listo para análisis; backfill reanudable. |
| Colas Speech | RESPONDIDO / EN CURSO | Voz en evaluación; Admisión con colas nuevas en filtro. |
| Promotores | OPERATIVO | Sin cambio de alcance. |
| Mentores | OPERATIVO + BACKFILL | Reproceso multi-día; IA fuera de alcance. |
| Pautas TLMK | MATERIAL RECIBIDO | Falta implementar y calibrar con Calidad. |

---

## 2. Canal Counter
Corridas por bloques y continuación si se corta el día. Pauta v9 sin cambios. Resumen diario por asesor.

## 3. Canal escrito
### 3.1 Atenciones y fecha de negocio
Corrección a hora Lima (GMT-05) y mecanismo para reprocesar atenciones atrasadas / lead vacío.

### 3.2 Flujo diario y descarga
Resumen final en el pipeline. Reintentos ante 502 del proveedor; si fallan medios, no se pierde el día de chats.

## 4. Hablado / SA-125 / colas / TLMK
SA-125 entregado para BI. Catálogo de colas del mail. Pauta calidad previa vigente. Nuevas pautas TLMK: material listo, implementación por iniciar (recomendado empezar por Voz).

## 5. Prospección
Promotores estable. Mentores con backfill multi-día.

## 6. Qué sigue
- Terminar backfill SA-125 y validar con usuarios.
- Publicar endurecimiento OneMarketer y completar atenciones/medios de días fallidos.
- Iniciar TLMK Voz con muestra de Calidad.
- Confirmar volumen diario de colas Admisión nuevas.
- Alertas por correo cuando haya permiso Monitoring.
