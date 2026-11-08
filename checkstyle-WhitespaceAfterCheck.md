Falta un espacio después de una coma, de un punto y coma, de una palabra clave como `if` o `for`, o de un *cast*. En este proyecto, después de esos elementos siempre va un espacio.

## ¿Qué hice mal?
Algunos elementos del código funcionan como separadores: la coma separa parámetros, el punto y coma separa las partes de un `for`, y palabras como `if` o `while` separan la instrucción de su condición. Después de cada uno de ellos tiene que haber un espacio, igual que cuando escribís en castellano dejás un espacio después de una coma.

```java
// Incorrecto: faltan espacios después del for, de los ; y de la coma
for(int i = 0;i < 10;i++) {
    sumar(total,i);
}
```

```java
// Correcto
for (int i = 0; i < 10; i++) {
    sumar(total, i);
}
```

## ¿Por qué importa?
Leemos código mucho más de lo que lo escribimos, y los espacios son lo que nos permite separar las partes de un vistazo. En `sumar(total,i)` las palabras se pegan; en `sumar(total, i)` ves enseguida que hay dos argumentos. Con un `for` largo la diferencia es todavía más notoria.

Es el mismo motivo por el que un texto sin espacios después de las comas cuesta más de leer, aunque se entienda.

## Cómo corregirlo
Agregá un espacio después de:
- cada **coma**: `sumar(a, b)`, `int[] numeros = {1, 2, 3};`
- cada **punto y coma** dentro de un `for`: `for (int i = 0; i < n; i++)`
- las **palabras clave** `if`, `else`, `for`, `while`, `do`, `switch`, `try`, `catch`, `return`, etc.: `if (activo)`
- un **cast**: `(int) promedio`

El formateador del IDE (en Eclipse, *Ctrl+Shift+F*) agrega estos espacios solo.

## Más ejemplos
Una condición:

```java
// Incorrecto
if(saldo > 0) {
    pagar();
}
```

```java
// Correcto
if (saldo > 0) {
    pagar();
}
```

Un cast:

```java
// Incorrecto
int entero = (int)promedio;
```

```java
// Correcto
int entero = (int) promedio;
```

Una lista de valores:

```java
// Incorrecto
int[] notas = {7,8,10};
```

```java
// Correcto
int[] notas = {7, 8, 10};
```

## Para tener en cuenta
- Los espacios alrededor de operadores como `=`, `+` o `==` los controla otra regla: [WhitespaceAround](checkstyle-WhitespaceAroundCheck).
- Que no haya espacios *antes* de la coma o del punto y coma lo controla [NoWhitespaceBefore](checkstyle-NoWhitespaceBeforeCheck).
