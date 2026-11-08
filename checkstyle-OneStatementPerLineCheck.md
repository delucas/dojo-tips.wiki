Escribiste dos o más instrucciones en la misma línea. En este proyecto, cada instrucción va en su propia línea.

## ¿Qué hice mal?
Una instrucción (o *sentencia*) es una orden completa de Java, y casi siempre termina con punto y coma: `int x = 10;`, `contador++;`, `System.out.println(x);`. Java te deja escribir varias en la misma línea, pero en este proyecto cada una tiene que ir en una línea distinta.

```java
// Incorrecto: dos instrucciones en la misma línea
String nombre = "Ana"; System.out.println(nombre);
```

```java
// Correcto: una instrucción por línea
String nombre = "Ana";
System.out.println(nombre);
```

## ¿Por qué importa?
Leemos el código de arriba hacia abajo, una línea a la vez. Si en una línea hay varias instrucciones, es fácil leer la primera y pasar por alto las demás.

También importa cuando algo falla. Si el programa da un error en "la línea 12" y en esa línea hay tres instrucciones, no sabés cuál de las tres fue. Lo mismo pasa con el depurador: avanza línea por línea, así que no podés frenar entre dos instrucciones que están juntas.

## Cómo corregirlo
1. Buscá la línea que marca el error.
2. Después de cada punto y coma, pasá lo que sigue a una línea nueva.

## Más ejemplos
```java
// Incorrecto
contador++; total += contador;
```

```java
// Correcto
contador++;
total += contador;
```

```java
// Incorrecto
abrirArchivo(); leerDatos(); cerrarArchivo();
```

```java
// Correcto
abrirArchivo();
leerDatos();
cerrarArchivo();
```

## Para tener en cuenta
- Los punto y coma dentro de un `for` no cuentan: `for (int i = 0; i < 10; i++)` es una sola instrucción y está bien.
- Declarar varias variables separadas por comas (`int x, y;`) es otra regla: [MultipleVariableDeclarations](checkstyle-MultipleVariableDeclarationsCheck).
- Un `if` con su cuerpo en la misma línea (`if (x > 0) contar();`) también es un problema, pero lo marca otra regla: [NeedBraces](checkstyle-NeedBracesCheck).
