Declaraste varias variables en una misma instrucción, separadas por comas (`int x, y;`). En este proyecto, cada variable se declara por separado, en su propia línea.

## ¿Qué hice mal?
Java te permite declarar varias variables del mismo tipo de una sola vez, separándolas con comas. En este proyecto eso no está permitido: cada variable lleva su propia declaración, con su tipo, en una línea aparte.

```java
// Incorrecto: tres variables en una sola declaración
int minimo = 0, maximo = 10, paso = 1;
```

```java
// Correcto: una declaración por variable
int minimo = 0;
int maximo = 10;
int paso = 1;
```

## ¿Por qué importa?
Las declaraciones múltiples son una trampa clásica. Mirá esta línea:

```java
// Incorrecto
int[] notas, promedio;
```

¿`promedio` es un `int` o un arreglo? Es un arreglo, igual que `notas`. Pero con `int notas[], promedio;` sería un `int`. Y con `String nombre, apellido = "López";`, solo `apellido` tiene valor inicial, aunque a simple vista parezca que los dos lo tienen. Con una variable por línea, estas dudas no existen: el tipo y el valor de cada una están a la vista.

Además, es más fácil de modificar: si querés borrar, comentar o cambiar el tipo de una variable, tocás solo su línea.

## Cómo corregirlo
1. Buscá la declaración con comas.
2. Separala en tantas líneas como variables tenga.
3. Repetí el tipo en cada línea y, si corresponde, el valor inicial.

## Más ejemplos
Con valores iniciales:

```java
// Incorrecto
String nombre = "Ana", apellido = "López";
```

```java
// Correcto
String nombre = "Ana";
String apellido = "López";
```

En los atributos de una clase:

```java
// Incorrecto
public class Persona {
    private String nombre, apellido;
    private int edad, altura;
}
```

```java
// Correcto
public class Persona {
    private String nombre;
    private String apellido;
    private int edad;
    private int altura;
}
```

## Para tener en cuenta
- También se marca si escribís dos declaraciones completas en la misma línea: `int x = 0; int y = 1;`. Ver [OneStatementPerLine](checkstyle-OneStatementPerLineCheck).
- Para los arreglos, el `[]` va pegado al tipo (`int[] notas`), no al nombre. Ver [ArrayTypeStyle](checkstyle-ArrayTypeStyleCheck).
