Si te apareció este error, significa que una línea de tu código supera los 120 caracteres, que es el máximo permitido por la configuración del proyecto.

Aunque hoy en día las pantallas pueden mostrar líneas muy largas, mantener el código dentro de un límite razonable (como 120 caracteres) mejora la legibilidad, facilita el trabajo en pantallas divididas o en editores con varias columnas, y hace que el código sea más amigable en herramientas como Git (donde los difs se ven por línea).

## 🔍 ¿Qué es una "línea larga"?
Es simplemente una línea de código (o comentario) que ocupa más de 120 caracteres. Por ejemplo:

```java
String mensaje = "Este es un mensaje muy largo que claramente supera los ciento veinte caracteres permitidos por la configuración actual del proyecto"; // ❌ muy largo
```

## 💥 ¿Qué hice mal?
El error ocurre cuando escribís una línea que tiene más de 120 caracteres sin hacer un salto de línea o sin dividir el contenido adecuadamente. Esto puede pasar en cadenas de texto, declaraciones de variables, llamadas a métodos con muchos argumentos, o comentarios demasiado extensos.

```java
System.out.println("Este mensaje es tan largo que supera los 120 caracteres permitidos por el chequeo de estilo y debería dividirse en varias líneas."); // ❌
```

✔️ En cambio, esta versión está bien:

```java
System.out.println(
  "Este mensaje es tan largo que supera los 120 caracteres permitidos "
  + "por el chequeo de estilo y debería dividirse en varias líneas."
); // ✅
```

## 🧠 ¿Y los comentarios o cadenas largas?
También cuentan. Incluso los comentarios en // o /* ... */ deben respetar el límite. En esos casos, podés cortar el comentario y continuar en la siguiente línea:

```java
// Este comentario es demasiado largo y por eso lo dividimos en dos líneas,
// para que se mantenga dentro del límite de 120 caracteres.
```

## ✅ ¿Cómo evito este error?
La solución es dividir las líneas largas en varias más cortas, ya sea:
- usando saltos de línea,
- concatenando cadenas,
- reordenando los argumentos de un método,
- o extrayendo partes del código a métodos auxiliares.

💡 Si usás un editor como IntelliJ, podés configurar el ancho máximo de línea para que te avise visualmente cuando te estás pasando.

## 👍 Buenos ejemplos:
```java
String nombreCompleto = usuario.getNombre()
  + " " + usuario.getApellido();

System.out.println(
  "Error: el valor ingresado no es válido. Por favor, verifique los datos e intente nuevamente."
);
```

## 👎 Malos ejemplos:
```java
System.out.println("Este es un mensaje muy largo que supera el límite de 120 caracteres y no debería estar escrito así porque da error."); // ❌

String resultado = servicio.calcularResultado(parametroA, parametroB, parametroC, parametroD, parametroE, parametroF, parametroG); // ❌
```