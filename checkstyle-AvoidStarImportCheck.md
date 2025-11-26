Si te apareció este error, significa que estás usando imports con asterisco (como `import java.util.*;`), y Checkstyle te pide que importes solo las clases que realmente usás.

Aunque parezca una comodidad inofensiva, evitar los imports con `*` mejora bastante la claridad del código y evita problemas futuros con clases que tengan el mismo nombre en distintos paquetes.

## 🔍 ¿Qué es “Avoid Star Import”?

Es la regla que prohíbe este tipo de importación:

```java
import java.util.*;
```

Los imports con `*` incluyen todas las clases del paquete, incluso las que no necesitás. Esto puede generar ambigüedades, dificulta la lectura, y oculta dependencias reales del código.

En cambio, se recomienda importar solo las clases necesarias:

```java
import java.util.List;
import java.util.Map;
```

## 💥 ¿Qué hice mal?

Este error aparece cuando escribís un import con asterisco. Por ejemplo:

```java
import java.util.*;  // ❌ import con '*'
import com.miapp.modelo.*; // ❌ import con '*'
```

✔️ En cambio, estos imports son correctos:

```java
import java.util.List;
import com.miapp.modelo.Usuario;
import com.miapp.modelo.Orden;
```

## ✅ ¿Cómo evito este error?
- Importá solamente las clases que realmente usás.
- Si usás muchas clases del mismo paquete, importalas una por una igual — Checkstyle prefiere eso antes que un `*`.
- Configurá tu IDE para que nunca reemplace los imports por `*`.

### ¿Cómo configurarlo?

Eclipse:
Preferences → Java → Code Style → Organize Imports →
"Number of imports needed for ."* → ponelo en un valor muy alto (por ejemplo, 999).

IntelliJ IDEA:
Settings → Editor → Code Style → Java → Imports →
"Class count to use import with '*'" → ponelo en 999.

## 👍 Buenos ejemplos:
```java
import java.util.List;
import java.util.ArrayList;

public class Ejemplo {
  private List<String> nombres = new ArrayList<>();
}
```

## 👎 Malos ejemplos:
```java
import java.util.*; // ❌ oculta qué clases se usan realmente

public class Ejemplo {
  private List<String> nombres = new ArrayList<>();
}
```