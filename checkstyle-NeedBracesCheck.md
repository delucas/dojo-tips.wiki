Escribiste un `if`, `else`, `for`, `while` o `do` sin llaves `{ }`. En este proyecto, el cuerpo de estas estructuras siempre va entre llaves, aunque tenga una sola instrucción.

## ¿Qué hice mal?
Java te deja omitir las llaves cuando el cuerpo de un `if` o de un ciclo es una sola instrucción. Que el lenguaje lo permita no quiere decir que sea buena idea, y en este proyecto no está permitido.

```java
// Incorrecto: el if no tiene llaves
if (edad >= 18)
    System.out.println("Es mayor de edad");
```

```java
// Correcto: el cuerpo va entre llaves, aunque sea una sola línea
if (edad >= 18) {
    System.out.println("Es mayor de edad");
}
```

## ¿Por qué importa?
Porque es una fuente clásica de errores que **no dan error de compilación**. Imaginate que más adelante querés agregar una segunda instrucción al `if` de arriba:

```java
// Incorrecto: parece que las dos líneas están dentro del if, pero no
if (edad >= 18)
    System.out.println("Es mayor de edad");
    System.out.println("Puede votar"); // se ejecuta SIEMPRE, sea cual sea la edad
```

Sin llaves, el `if` solo abarca la primera instrucción. La sangría engaña: la segunda línea *parece* estar adentro, pero Java ignora la sangría. El programa compila, corre, y muestra "Puede votar" para alguien de 10 años. Con llaves, este error es imposible:

```java
// Correcto
if (edad >= 18) {
    System.out.println("Es mayor de edad");
    System.out.println("Puede votar");
}
```

## Cómo corregirlo
1. Buscá la estructura que marca el error.
2. Agregá `{` al final de la línea del `if`, `for`, etc.
3. Agregá `}` en una línea nueva, después de la instrucción del cuerpo.

## Más ejemplos
Un ciclo `for`:

```java
// Incorrecto
for (int i = 0; i < 10; i++)
    System.out.println(i);
```

```java
// Correcto
for (int i = 0; i < 10; i++) {
    System.out.println(i);
}
```

Un `if` con `else`, ambos necesitan llaves:

```java
// Incorrecto
if (activo)
    procesar();
else
    mostrarMensaje();
```

```java
// Correcto
if (activo) {
    procesar();
} else {
    mostrarMensaje();
}
```

Un `if` escrito en una sola línea:

```java
// Incorrecto
if (lista.isEmpty()) return;
```

```java
// Correcto
if (lista.isEmpty()) {
    return;
}
```

## Para tener en cuenta
- La excepción es `else if`: no hace falta escribir `else { if (...) { } }`. El `if` que sigue al `else` ya cuenta como su cuerpo.
- Sobre dónde ubicar las llaves, ver [LeftCurlyEol](checkstyle-LeftCurlyEol) y [RightCurlySame](checkstyle-RightCurlySame).
