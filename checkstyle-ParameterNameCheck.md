El nombre de un parámetro de un método no respeta el formato del proyecto. Los parámetros se escriben en *lowerCamelCase*: empiezan con minúscula, no llevan guiones bajos, y cada palabra nueva empieza con mayúscula (`saldoActual`).

## ¿Qué hice mal?
Los parámetros son las variables que un método recibe entre paréntesis: en `registrar(String nombre, int edad)`, los parámetros son `nombre` y `edad`. Su nombre sigue las mismas reglas que cualquier otra variable.

```java
// Incorrecto: empiezan con mayúscula
public void registrar(String Nombre, int Edad) {
    // ...
}
```

```java
// Correcto
public void registrar(String nombre, int edad) {
    // ...
}
```

## ¿Por qué importa?
En Java, la forma de escribir un nombre te dice qué es: si empieza con mayúscula es una clase (`String`), si empieza con minúscula es una variable (`nombre`). En `String Nombre`, las dos palabras parecen clases, y quien lee tiene que detenerse a pensar cuál es cuál.

Además, los parámetros son lo primero que alguien lee para entender qué hace un método. Un buen nombre (`saldoActual`, `monto`) explica el método sin necesidad de leer su cuerpo.

## Cómo corregirlo
1. Pasá la primera letra a minúscula.
2. Si el nombre tiene varias palabras, juntalas y poné en mayúscula la primera letra de cada palabra a partir de la segunda: `saldo_actual` pasa a `saldoActual`.
3. Usá la opción de renombrar del IDE (en Eclipse, *Alt+Shift+R* sobre el nombre), así se actualizan todos los usos del parámetro dentro del método.

## Más ejemplos
```java
// Incorrecto: guiones bajos
public void actualizarSaldo(double saldo_actual, double monto_) {
    // ...
}
```

```java
// Correcto
public void actualizarSaldo(double saldoActual, double monto) {
    // ...
}
```

```java
// Incorrecto: mayúscula y nombres que no dicen nada
public void moverPunto(int D, int dx1_) {
    // ...
}
```

```java
// Correcto
public void moverPunto(int distancia, int desplazamientoX) {
    // ...
}
```

## Para tener en cuenta
- Un parámetro de una sola letra, como `a` o `x`, está permitido. Pero si tiene dos o más caracteres, el segundo no puede ser mayúscula: `xInicial` da error. Y aunque una sola letra no se marque, un nombre descriptivo casi siempre es mejor.
- Si el nombre tiene una sigla (`ID`, `URL`), ver [AbbreviationAsWordInName](checkstyle-AbbreviationAsWordInNameCheck).
