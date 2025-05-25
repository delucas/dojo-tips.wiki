Si te apareció este error, significa que te olvidaste de usar llaves {} en una estructura de control como if, for, while, else, entre otros.

Aunque Java permite omitir las llaves si el bloque tiene una sola línea, muchas guías de estilo (y Checkstyle, si está configurado así) exigen siempre ponerlas. Esto no es por capricho: agregar llaves mejora la legibilidad y previene errores difíciles de detectar, especialmente cuando más adelante alguien modifica el código.

## 🔍 ¿Qué es una estructura de control?
Son instrucciones como if, else, for, while, do-while, switch, etc., que controlan el flujo del programa.

```java
if (condicion) {
  // bloque de código que se ejecuta si la condición es verdadera
}
```

## 💥 ¿Qué hice mal?
Este error aparece cuando usás una estructura de control sin llaves, incluso si el cuerpo tiene solo una línea:

```java
if (edad > 18)
  System.out.println("Es mayor de edad"); // ❌ Falta de llaves
```

✔️ En cambio, esto está bien:

```java
if (edad > 18) {
  System.out.println("Es mayor de edad"); // ✅ Con llaves
}
```

## 🧠 ¿Y por qué es importante?
Porque agregar una segunda línea sin llaves rompe el comportamiento esperado, ¡y no da error de compilación! Mirá este ejemplo:

```java
if (edad > 18)
  System.out.println("Mayor de edad");
  System.out.println("Puede votar"); // ❗ Siempre se ejecuta, aunque edad <= 18
```

Con llaves, eso no pasa:

```java
if (edad > 18) {
  System.out.println("Mayor de edad");
  System.out.println("Puede votar"); // ✅ Ambas dentro del if
}
```

## ✅ ¿Cómo evito este error?
Simple: usá llaves siempre, incluso si el bloque tiene una sola línea. Es una buena práctica que mejora la claridad y evita errores futuros.

👍 Buenos ejemplos:
```java
if (activo) {
  procesar();
}

for (int i = 0; i < 10; i++) {
  System.out.println(i);
}

else {
  mostrarMensaje();
}
```

## 👎 Malos ejemplos:
```java
if (activo)
  procesar();         // ❌ sin llaves

for (int i = 0; i < 10; i++)
  System.out.println(i); // ❌ sin llaves

else
  mostrarMensaje();   // ❌ sin llaves
```