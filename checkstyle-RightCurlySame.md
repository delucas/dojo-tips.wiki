Si te apareció este error, significa que la llave de cierre (}) no está ubicada correctamente en relación con el bloque de código que cierra.

La posición de las llaves es clave para que el código sea claro y fácil de leer. Cuando seguimos una convención consistente para abrir y cerrar bloques, evitamos confusiones y hacemos que la estructura del código sea evidente a simple vista.

## 🔍 ¿Qué significa “RightCurlySame”?
Esta regla indica que la llave de cierre } debe estar en una línea aparte.

## 💥 ¿Qué hice mal?
Este error aparece cuando la llave de cierre está en una línea incorrecta o mal posicionada.

Estos ejemplos están mal:

```java
if (condicion) {
    hacerAlgo(); } // Incorrecto: llave en la misma línea

if (condicion) {
    hacerAlgo();
}  // ✔️ correcta: llave en nueva línea
```

## ✅ ¿Cómo evito este error?
- Revisá la convención de tu proyecto para saber si la llave de cierre debe ir en la misma línea que la última instrucción o en una línea aparte.
- Siempre respetá esa regla de forma consistente en todo tu código.
- Usá el formateador automático del IDE para que te coloque las llaves donde corresponda.

## 👍 Buenos ejemplos:
```java
if (condicion) {
    hacerAlgo();
}
```

## 👎 Malos ejemplos:
```java
if (condicion) {
    hacerAlgo(); }
```