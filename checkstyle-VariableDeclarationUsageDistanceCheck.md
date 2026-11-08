Declaraste una variable muchas líneas antes de usarla por primera vez. En este proyecto, las variables se declaran cerca del lugar donde se usan: entre la declaración y el primer uso no puede haber más de 3 instrucciones.

## ¿Qué hice mal?
Es común declarar todas las variables al principio del método, "por las dudas", y usarlas recién mucho más abajo. En Java no hace falta: podés declarar cada variable justo en el momento en que la necesitás, y eso es lo que pide esta regla.

```java
// Incorrecto: total se declara arriba pero se usa cinco instrucciones después
public void procesarPedido() {
    double total = 0;
    validarCliente();
    validarStock();
    calcularEnvio();
    reservarProductos();
    total = calcularTotal();
    cobrar(total);
}
```

```java
// Correcto: total se declara justo cuando se necesita
public void procesarPedido() {
    validarCliente();
    validarStock();
    calcularEnvio();
    reservarProductos();
    double total = calcularTotal();
    cobrar(total);
}
```

## ¿Por qué importa?
Cuando leés `double total = 0;` al principio del método, tu cabeza empieza a "seguir" esa variable: ¿dónde se usa?, ¿cambia en el medio? Si recién aparece diez líneas más abajo, tuviste que tenerla en mente todo ese tiempo para nada.

Declarar cerca del uso tiene otras ventajas:
- La variable nace con su valor real (`= calcularTotal()`), en lugar de un valor de relleno como `0` o `null` que nadie usa.
- Si más adelante movés o borrás ese bloque de código, la variable se va con él, y no queda una declaración huérfana arriba.

## Cómo corregirlo
1. Buscá la variable que marca el error.
2. Encontrá la primera línea donde se usa.
3. Mové la declaración justo antes de esa línea. Si podés, uní la declaración con la primera asignación: `double total = calcularTotal();`.

## Más ejemplos
Varias variables declaradas al principio:

```java
// Incorrecto
public void imprimirResumen(Curso curso) {
    String titulo = curso.getNombre();
    int inscriptos = curso.getCantidadInscriptos();
    mostrarEncabezado();
    mostrarFecha();
    mostrarDocente(curso);
    mostrarSeparador();
    System.out.println(titulo + ": " + inscriptos + " inscriptos");
}
```

```java
// Correcto
public void imprimirResumen(Curso curso) {
    mostrarEncabezado();
    mostrarFecha();
    mostrarDocente(curso);
    mostrarSeparador();
    String titulo = curso.getNombre();
    int inscriptos = curso.getCantidadInscriptos();
    System.out.println(titulo + ": " + inscriptos + " inscriptos");
}
```

## Para tener en cuenta
- A veces mover la declaración cambia el resultado, si las instrucciones del medio modifican algo que la variable usa (por ejemplo, si `calcularEnvio()` cambia el pedido antes de `calcularTotal()`). Antes de mover, fijate que el valor sea el mismo.
- La distancia máxima permitida (3) es la que usa Checkstyle por defecto; puede variar según la configuración del proyecto.
- Aunque esta regla no lo exige, una variable que solo se usa dentro de un ciclo conviene declararla adentro del ciclo.
- Si una variable no se usa en ningún lado, borrala.
