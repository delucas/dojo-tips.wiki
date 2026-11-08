El nombre de un método no respeta el formato del proyecto. Los métodos se escriben en *lowerCamelCase*: empiezan con minúscula, no llevan guiones bajos, y cada palabra nueva empieza con mayúscula (`calcularTotal`).

## ¿Qué hice mal?
Checkstyle compara el nombre de cada método con un patrón. En este proyecto es `^[a-z][a-z0-9][a-zA-Z0-9]*$`, que quiere decir: el nombre tiene al menos dos caracteres, los dos primeros en minúscula (o el segundo, un número), y después solo letras y números (nada de `_`, `-` ni tildes).

```java
// Incorrecto: empieza con mayúscula
public void CalcularTotal() {
    // ...
}
```

```java
// Correcto
public void calcularTotal() {
    // ...
}
```

## ¿Por qué importa?
En Java, la forma de escribir un nombre te dice qué es: si empieza con mayúscula es una clase (`Calculadora`), si empieza con minúscula es un método o una variable (`calcularTotal`). Un método llamado `CalcularTotal` se confunde con una clase, y quien lo lee tiene que detenerse a pensar qué es.

Los guiones bajos (`calcular_total`) son la convención de otros lenguajes, como Python o C. En Java no se usan, y verlos en un método llama la atención como algo fuera de lugar.

## Cómo corregirlo
1. Pasá la primera letra a minúscula.
2. Si el nombre tiene varias palabras, juntalas y poné en mayúscula la primera letra de cada palabra a partir de la segunda: `imprimir_resultado` pasa a `imprimirResultado`.
3. Usá la opción de renombrar del IDE (en Eclipse, *Alt+Shift+R* sobre el nombre), así se actualizan también todas las llamadas al método.

## Más ejemplos
Con guion bajo:

```java
// Incorrecto
private void imprimir_resultado(int valor) {
    System.out.println("Resultado: " + valor);
}
```

```java
// Correcto
private void imprimirResultado(int valor) {
    System.out.println("Resultado: " + valor);
}
```

Con tilde:

```java
// Incorrecto
public boolean esVálido() {
    return true;
}
```

```java
// Correcto
public boolean esValido() {
    return true;
}
```

## Para tener en cuenta
- Por la regla del segundo carácter, un nombre como `xMover()` da error aunque esté en camelCase: elegí un nombre más descriptivo, como `moverEnX()`.
- Los métodos de prueba (los que tienen `@Test`) son la excepción: pueden usar `_` para separar partes del nombre, como `sumar_dosPositivos_devuelveLaSuma()`.
- Un buen nombre de método suele empezar con un verbo, porque un método *hace* algo: `calcularTotal`, `mostrarMensaje`, `esValido`.
- Si el nombre tiene una sigla (`ID`, `URL`), ver [AbbreviationAsWordInName](checkstyle-AbbreviationAsWordInNameCheck).
