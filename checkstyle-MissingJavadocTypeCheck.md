A tu clase (o interfaz, o `enum`) le falta el comentario Javadoc que explica para qué sirve. En este proyecto, cada clase pública (o protegida) tiene que estar documentada.

## ¿Qué hice mal?
Un comentario Javadoc es un comentario especial que empieza con `/**` (dos asteriscos) y va justo antes de lo que documenta. Arriba de cada clase pública o protegida tiene que haber uno que explique, en una o dos oraciones, qué representa esa clase.

```java
// Incorrecto: la clase no tiene Javadoc
public class Usuario {
    // ...
}
```

```java
// Correcto
/**
 * Representa a una persona registrada en el sistema, con sus datos de acceso.
 */
public class Usuario {
    // ...
}
```

## ¿Por qué importa?
El nombre de una clase dice mucho, pero no todo. `Usuario` podría ser cualquier cosa: ¿alguien que se registró?, ¿una cuenta de administrador?, ¿una fila de la base de datos? Una oración de documentación responde esa pregunta antes de que alguien tenga que leer todo el código.

Además, el Javadoc no es un comentario más: el IDE lo muestra cuando pasás el mouse por encima del nombre de la clase, y con él se genera la documentación oficial del proyecto (así está hecha la documentación de Java que consultás en internet).

## Cómo corregirlo
1. Ubicate en la línea anterior a `public class ...`.
2. Escribí `/**` y presioná Enter: Eclipse arma la estructura del comentario.
3. Escribí una oración que diga qué representa la clase o cuál es su responsabilidad. Terminala con punto.

No hace falta que sea largo: una oración clara alcanza.

## Más ejemplos
Un `enum`:

```java
// Incorrecto
public enum EstadoReserva {
    PENDIENTE, CONFIRMADA, CANCELADA
}
```

```java
// Correcto
/**
 * Estados por los que puede pasar una reserva desde que se crea.
 */
public enum EstadoReserva {
    PENDIENTE, CONFIRMADA, CANCELADA
}
```

Un comentario común no cuenta como Javadoc:

```java
// Incorrecto: es un comentario con //, no con /**
// Clase de servicios generales
public class Servicio {
    // ...
}
```

```java
// Correcto
/**
 * Agrupa las operaciones de alta, baja y consulta de clientes.
 */
public class Servicio {
    // ...
}
```

## Para tener en cuenta
- Evitá el Javadoc que repite el nombre: `/** Clase Usuario. */` no le dice nada nuevo a nadie. Contá qué hace o qué representa.
- Según la configuración del proyecto, algunas clases (por ejemplo, las de pruebas, como `UsuarioTest`) pueden estar exceptuadas.
- Los métodos tienen su propia regla: [MissingJavadocMethod](checkstyle-MissingJavadocMethodCheck).
