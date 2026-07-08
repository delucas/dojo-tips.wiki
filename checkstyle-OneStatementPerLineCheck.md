Si te apareció este error, significa que escribiste más de una sentencia de Java en la misma línea.

Aunque Java permite hacerlo en muchos casos, escribir una sola sentencia por línea hace que el código sea mucho más fácil de leer, depurar y modificar. Además, cuando usás herramientas como Git, los cambios son más claros porque cada línea representa una única acción.

## 🔍 ¿Qué es una "sentencia"?
Una sentencia es una instrucción completa de Java. Generalmente termina con un punto y coma (;). Por ejemplo, estas son dos sentencias distintas:

```java
int x = 10;
int y = 20;
```

Si las escribís en la misma línea, Checkstyle marcará un error:

```java
int x = 10; int y = 20; // ❌
```

## 💥 ¿Qué hice mal?
El error aparece cuando colocás dos o más sentencias en una misma línea. Por ejemplo:

```java
contador++; total += contador; // ❌
```

o también:

```java
String nombre = "Ana"; System.out.println(nombre); // ❌
```

En cambio, estas versiones están bien:

```java
contador++;
total += contador;
String nombre = "Ana";
System.out.println(nombre);
```

## 🧠 ¿Por qué existe esta regla?
Cuando cada sentencia ocupa su propia línea:
- el código es más fácil de leer
- resulta más sencillo encontrar errores
- los cambios en Git son más claros
- agregar, eliminar o comentar una instrucción no afecta a las demás

Aunque ahorrar líneas pueda parecer una buena idea, normalmente termina perjudicando la legibilidad.

## ✅ ¿Cómo evito este error?
La solución consiste simplemente en escribir cada sentencia en una línea distinta. En lugar de esto:

```java
abrirArchivo(); leerDatos(); cerrarArchivo(); // ❌
```

hacé esto:

```java
abrirArchivo();
leerDatos();
cerrarArchivo();
```

Si usás Eclipse, al formatear el código muchas veces este tipo de problemas se corrigen automáticamente.

## 👍 Buenos ejemplos

```java
int suma = a + b;
System.out.println(suma);
lista.add("Ana");
lista.add("Luis");
lista.add("María");
if (edad >= 18) {
    habilitado = true;
}
```

## 👎 Malos ejemplos

```java
int x = 5; int y = 10; // ❌
procesar(); guardar(); notificar(); // ❌
String nombre = "Juan"; System.out.println(nombre); // ❌
```

> **Nota:** Esta regla se refiere a las sentencias terminadas con `;`. No significa que todas las estructuras deban ocupar una sola línea. Por ejemplo, un `if` con su bloque o un `for` correctamente formateado no generan este error por sí mismos; lo que se controla es que no haya varias sentencias independientes compartiendo la misma línea.