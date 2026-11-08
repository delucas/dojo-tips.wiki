Dejaste un espacio (o un salto de línea) entre el nombre de un método y el paréntesis `(` que abre sus parámetros. En este proyecto, el `(` va pegado al nombre, tanto al declarar el método como al llamarlo.

## ¿Qué hice mal?
El nombre de un método y sus paréntesis forman una sola unidad: `saludar(...)`. Entre el nombre y el `(` no va nada. Esto vale cuando declarás el método, cuando lo llamás y cuando creás un objeto con `new`.

```java
// Incorrecto: espacio entre el nombre y el paréntesis
public void saludar (String nombre) {
    System.out.println("Hola " + nombre);
}
```

```java
// Correcto
public void saludar(String nombre) {
    System.out.println("Hola " + nombre);
}
```

## ¿Por qué importa?
En Java, el `(` pegado al nombre es la señal visual de "esto es un método". Así podés distinguir de un vistazo una llamada como `calcular(x)` de una palabra clave como `if (x)`, que sí lleva espacio. Si los métodos también llevan espacio, esa distinción se pierde.

Además, cuando buscás en el código todos los usos de un método, es más fácil encontrarlos si siempre están escritos igual: `saludar(`.

## Cómo corregirlo
1. Buscá el método que marca el error.
2. Borrá el espacio entre el nombre y el `(`.
3. Si el `(` quedó en la línea de abajo, subilo para que quede pegado al nombre.

El formateador del IDE (en Eclipse, *Ctrl+Shift+F*) lo corrige solo.

## Más ejemplos
Al llamar a un método:

```java
// Incorrecto
calculadora.sumar (2, 3);
```

```java
// Correcto
calculadora.sumar(2, 3);
```

Al crear un objeto:

```java
// Incorrecto
Persona persona = new Persona ("Ana", 20);
```

```java
// Correcto
Persona persona = new Persona("Ana", 20);
```

Con el paréntesis en otra línea:

```java
// Incorrecto
public void configurar
        (String nombre, int edad) {
    // ...
}
```

```java
// Correcto
public void configurar(String nombre, int edad) {
    // ...
}
```

## Para tener en cuenta
- Si un método tiene muchos parámetros, podés repartirlos en varias líneas. Lo que no podés separar es el nombre del `(`:

  ```java
  // Correcto
  public void configurar(String nombre,
          int edad,
          boolean activo) {
      // ...
  }
  ```
- Los espacios *adentro* de los paréntesis los controla [ParenPad](checkstyle-ParenPadCheck).
