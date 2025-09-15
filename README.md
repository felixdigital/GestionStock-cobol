# GestionStock-cobol

Este proyecto contiene dos programas COBOL (`PROGRA01` y `PROGRA02`) que 
trabajan sobre ficheros de **ventas** y **productos**. 
 
El objetivo es validar registros de ventas, 
actualizar el stock de productos y generar informes de incidencias.

## 📂 Programas incluidos

### 1️⃣ PROGRA01 - Validación y actualización de ventas

**Descripción**  
`PROGRA01` procesa un fichero secuencial de ventas y actualiza el fichero de
productos (indexado). Valida la integridad de los datos y realiza un
 **corte de control** para acumular ventas por producto.

**Entradas**
- `VENTAS-FILE` (secuencial): contiene registros de ventas.  
- `PRODUCTO-FILE` (indexado): contiene los productos con sus datos, 
   incluido stock y fechas.

**Validaciones realizadas en VENTAS**
- ID de venta debe ser numérico y en orden creciente.  
- Dígito de control válido.  
- Precio numérico con formato correcto.  
- Unidades vendidas numéricas.  
- Fecha válida (validación mediante el módulo externo `DATEOK`).  

**Procesamiento**
- Acumula unidades vendidas por producto (corte de control).  
- Muestra por pantalla cada venta y los totales por producto.  
- Comprueba si el ID de producto existe en `PRODUCTO-FILE`.  
  - Si no existe: muestra una alerta.  
  - Si existe: actualiza stock, precio y fecha de última venta.  

**Salidas**
- Mensajes de validación en consola.  
- Informe en pantalla con ventas procesadas y totales por producto.  
- Actualización del fichero de productos (`PRODUCTO-FILE`).  

---

### 2️⃣ PROGRA02 - Informe de incidencias de productos

**Descripción**  
`PROGRA02` genera un informe de **productos en estado crítico**: 
bajo stock o próximos a caducar.  

**Entradas**
- `PRODUCTO-FILE` (indexado, recorrido en modo secuencial).  

**Procesamiento**
- Obtiene la fecha actual (`FUNCTION CURRENT-DATE`).  
- Llama al módulo externo `ADDDAYS` para calcular la fecha de vencimiento
  límite (+30 días).  
- Recorre todos los productos y valida:  
  - Si el stock ≤ stock crítico → alerta de bajo stock.  
  - Si la fecha de caducidad está dentro de los próximos 
    30 días → alerta de caducidad próxima.  

**Salidas**
- Informe en consola con:  
  - Fecha de generación del reporte.  
  - Listado de productos en alerta, indicando motivo
   (stock bajo o caducidad cercana).  
  - Mensaje de fin de reporte.  

---

## ⚙️ Dependencias externas

Los programas requieren la existencia de los siguientes módulos externos:
- `DATEOK` → Valida si una fecha es correcta (utilizado en `PROGRA01`).  
- `ADDDAYS` → Suma días a una fecha (utilizado en `PROGRA02`).  

## ⚙️ Componentes Técnicos

Lenguaje: COBOL.
Entorno: Mainframe (z/OS).
Gestión de ficheros: Sequencial y VSAM




