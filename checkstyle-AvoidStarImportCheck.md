Usaste un `import` con asterisco, como `import java.util.*;`. En este proyecto, cada clase que usás se importa por su nombre: `import java.util.List;`.

## ¿Qué hice mal?
El asterisco en un `import` quiere decir "traé todas las clases de este paquete". Es cómodo, pero en este proyecto se pide importar una por una solo las clases que realmente usás.

```java
// Incorrecto: importa todo el paquete java.util
import java.util.*;

public class Agenda {
    private List<String> contactos = new ArrayList<>();
}
```

```java
// Correcto: importa solo lo que usa
import java.util.ArrayList;
import java.util.List;

public class Agenda {
    private List<String> contactos = new ArrayList<>();
}
```

## ¿Por qué importa?
Los `import` son como la lista de ingredientes de una clase: con mirarlos, sabés de qué depende. Con `import java.util.*;` esa lista desaparece, y para saber qué se usa tenés que leer todo el archivo.

También hay un problema real: dos paquetes pueden tener clases con el mismo nombre. `java.util` y `java.awt` tienen las dos una clase `List`. Si importás los dos paquetes con `*`, Java no sabe cuál querés y el código deja de compilar, a veces sin que hayas tocado nada (por ejemplo, porque una biblioteca agregó una clase nueva).

## Cómo corregirlo
La forma más rápida es dejar que el IDE lo haga: en Eclipse, presioná *Ctrl+Shift+O* (*Organize Imports*). Reemplaza el `*` por los imports exactos que tu clase usa.

Si lo hacés a mano:
1. Borrá la línea con el `*`.
2. Mirá qué clases de ese paquete usa tu código.
3. Agregá un `import` por cada una.

## Más ejemplos
Con paquetes propios:

```java
// Incorrecto
import com.miapp.modelo.*;
```

```java
// Correcto
import com.miapp.modelo.Orden;
import com.miapp.modelo.Usuario;
```

Con imports estáticos:

```java
// Incorrecto
import static java.lang.Math.*;
```

```java
// Correcto
import static java.lang.Math.max;
import static java.lang.Math.sqrt;
```

## Para tener en cuenta
- Algunos IDE reemplazan solos varios imports por un `*` cuando son muchos del mismo paquete. Para evitarlo:
  - En Eclipse: *Window > Preferences > Java > Code Style > Organize Imports*, y poné un número alto (por ejemplo, 999) en *Number of imports needed for .\** y en *Number of static imports needed for .\**.
  - En IntelliJ IDEA: *Settings > Editor > Code Style > Java > Imports*, y poné 999 en *Class count to use import with '\*'* y en *Names count to use static import with '\*'*.
- No hace falta importar las clases de `java.lang` (como `String` o `Math`): están siempre disponibles.
