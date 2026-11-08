Hay un espacio de más antes de una coma, de un punto y coma, de un punto o de un `++`/`--`. En este proyecto, esos símbolos van pegados a lo que tienen antes.

## ¿Qué hice mal?
Algunos símbolos "se apoyan" en lo que viene antes: la coma y el punto y coma cierran lo anterior, el punto une un objeto con su método (`lista.add`), y `++` incrementa la variable que tiene a su izquierda. Por eso no llevan espacio adelante.

```java
// Incorrecto: espacios antes de la coma, del punto y del punto y coma
lista .add(nombre , edad) ;
```

```java
// Correcto
lista.add(nombre, edad);
```

## ¿Por qué importa?
Un espacio en un lugar inesperado hace que el ojo "corte" donde no corresponde. `lista .add(...)` parece dos cosas separadas, cuando en realidad es una sola: el método `add` de `lista`. Y `nombre , edad` se ve desprolijo, como un texto con espacio antes de la coma.

Es una regla chiquita, pero es de las que hacen que el código se vea cuidado y uniforme.

## Cómo corregirlo
Borrá el espacio que hay justo antes de:
- una **coma**: `sumar(a, b)`
- un **punto y coma**: `return total;`
- un **punto**: `persona.getNombre()`
- un **`++` o `--`** que va después de la variable: `i++`

El formateador del IDE (en Eclipse, *Ctrl+Shift+F*) los borra solo.

## Más ejemplos
```java
// Incorrecto
System.out .println("Hola") ;
```

```java
// Correcto
System.out.println("Hola");
```

```java
// Incorrecto
for (int i = 0 ; i < 10 ; i ++) {
    procesar(i);
}
```

```java
// Correcto
for (int i = 0; i < 10; i++) {
    procesar(i);
}
```

## Para tener en cuenta
- Cuando encadenás muchas llamadas, sí podés cortar la línea antes del punto. Esto está permitido, porque es un salto de línea y no un espacio:

  ```java
  // Correcto
  String resultado = texto
          .trim()
          .toUpperCase();
  ```
- El espacio entre el nombre de un método y su `(` lo controla [MethodParamPad](checkstyle-MethodParamPadCheck).
