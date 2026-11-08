Declaraste un arreglo con los corchetes `[]` pegados al nombre de la variable (`int numeros[]`). En este proyecto, los corchetes van pegados al tipo: `int[] numeros`.

## ¿Qué hice mal?
Java acepta dos formas de declarar un arreglo: con los corchetes después del tipo o después del nombre. La segunda existe por herencia del lenguaje C, pero en Java la convención es la primera.

```java
// Incorrecto: estilo C, corchetes en el nombre
int numeros[];
String nombres[];
```

```java
// Correcto: estilo Java, corchetes en el tipo
int[] numeros;
String[] nombres;
```

## ¿Por qué importa?
En Java, "arreglo de enteros" es un tipo en sí mismo: `int[]`. Escribir `int[] numeros` se lee tal cual es: "`numeros` es un arreglo de enteros". En cambio, `int numeros[]` se lee como "`numeros` es un entero"... hasta que llegás al final y ves los corchetes.

Además, la forma de C puede llevar a confusiones: en `int notas[], promedio;`, `notas` es un arreglo pero `promedio` es un `int` común, y no es fácil darse cuenta a simple vista.

## Cómo corregirlo
1. Buscá la declaración que marca el error.
2. Mové los `[]` del nombre al tipo: `int numeros[]` pasa a `int[] numeros`.

## Más ejemplos
En los atributos de una clase:

```java
// Incorrecto
public class Curso {
    private String alumnos[];
    private double notas[];
}
```

```java
// Correcto
public class Curso {
    private String[] alumnos;
    private double[] notas;
}
```

En un parámetro, incluido el clásico `main`:

```java
// Incorrecto
public static void main(String args[]) {
    // ...
}
```

```java
// Correcto
public static void main(String[] args) {
    // ...
}
```

Con valores iniciales:

```java
// Incorrecto
int dias[] = {31, 28, 31};
```

```java
// Correcto
int[] dias = {31, 28, 31};
```

## Para tener en cuenta
- Declarar varias variables en una línea (`int[] notas, promedios;`) también es un error en este proyecto: ver [MultipleVariableDeclarations](checkstyle-MultipleVariableDeclarationsCheck).
