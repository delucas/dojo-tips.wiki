Dejaste un espacio justo después de abrir un paréntesis `(` o justo antes de cerrarlo `)`. En este proyecto, los paréntesis van pegados a lo que encierran.

## ¿Qué hice mal?
Lo que va entre paréntesis (los argumentos de un método, la condición de un `if`, una parte de una cuenta) tiene que empezar inmediatamente después del `(` y terminar inmediatamente antes del `)`, sin espacios de relleno.

```java
// Incorrecto: espacios adentro de los paréntesis
int resultado = sumar( a, b );
```

```java
// Correcto
int resultado = sumar(a, b);
```

## ¿Por qué importa?
Los paréntesis ya marcan con claridad dónde empieza y dónde termina algo; agregarles espacios no suma claridad, solo ocupa lugar. Y como algunos escriben con espacio y otros sin, el código de un mismo proyecto termina viéndose distinto según quién lo escribió.

Con una regla única, todo el código se ve igual y nadie tiene que pensar en el tema.

## Cómo corregirlo
1. Buscá el paréntesis que marca el error.
2. Si es un `(`, borrá el espacio que tiene a la derecha.
3. Si es un `)`, borrá el espacio que tiene a la izquierda.

Recordá: el espacio va **después de las comas**, no adentro de los paréntesis. El formateador del IDE (en Eclipse, *Ctrl+Shift+F*) lo corrige solo.

## Más ejemplos
En una cuenta:

```java
// Incorrecto
return ( a + 2 ) * ( b - 1 );
```

```java
// Correcto
return (a + 2) * (b - 1);
```

En una condición:

```java
// Incorrecto
if ( edad >= 18 ) {
    habilitar();
}
```

```java
// Correcto
if (edad >= 18) {
    habilitar();
}
```

En llamadas anidadas:

```java
// Incorrecto
System.out.println( sumar(a, b) );
```

```java
// Correcto
System.out.println(sumar(a, b));
```

## Para tener en cuenta
- El espacio *entre* el nombre de un método y su `(` es otra regla: [MethodParamPad](checkstyle-MethodParamPadCheck).
- El espacio entre `if` y `(` sí va: `if (`. Eso lo pide [WhitespaceAround](checkstyle-WhitespaceAroundCheck).
