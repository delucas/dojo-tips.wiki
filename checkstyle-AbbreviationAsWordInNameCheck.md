Un nombre tiene dos o más letras mayúsculas seguidas, casi siempre por una sigla como `ID`, `URL` o `XML`. En este proyecto, las siglas se escriben como una palabra más: `userId`, `XmlParser`.

## ¿Qué hice mal?
En los nombres de Java se marca dónde empieza cada palabra con una mayúscula: `cantidadDeHijos`. Cuando metemos una sigla con todas sus letras en mayúscula (`userID`), ese sistema deja de funcionar, porque ya no se sabe dónde empieza cada palabra. Por eso la sigla se escribe como cualquier otra palabra: solo la primera letra en mayúscula.

```java
// Incorrecto: la sigla está toda en mayúsculas
private int userID;
public class XMLParser {
    // ...
}
```

```java
// Correcto: la sigla se escribe como una palabra
private int userId;
public class XmlParser {
    // ...
}
```

## ¿Por qué importa?
Mirá `XMLHTTPRequest`: ¿dónde termina una sigla y empieza la otra? Ahora mirá `XmlHttpRequest`: se lee enseguida que son tres palabras. Cuando las mayúsculas se acumulan, el nombre se vuelve difícil de leer.

Además, tratar las siglas como palabras evita dudas: no hace falta pensar si es `userID`, `userId` o `UserID`. Hay una sola forma de escribirlo.

## Cómo corregirlo
1. Encontrá la sigla dentro del nombre.
2. Dejá en mayúscula solo su primera letra: `ID` pasa a `Id`, `URL` a `Url`, `API` a `Api`.
3. Si la sigla está al principio de un nombre de variable o método, va toda en minúscula: `apiKey`, `urlBase`.
4. Usá la opción de renombrar del IDE (en Eclipse, *Alt+Shift+R* sobre el nombre), así se actualizan todos los usos.

## Más ejemplos
```java
// Incorrecto
private String APIKey;
public String getURL() {
    return url;
}
```

```java
// Correcto
private String apiKey;
public String getUrl() {
    return url;
}
```

```java
// Incorrecto
public class HTMLExporter {
    // ...
}
```

```java
// Correcto
public class HtmlExporter {
    // ...
}
```

## Para tener en cuenta
- Las **constantes** (`static final`) son la excepción: van todas en mayúsculas con guiones bajos, por ejemplo `MAXIMO_REINTENTOS` o `URL_BASE`.
- Al principio puede parecer raro escribir `Url` en vez de `URL`. Es solo costumbre: la propia biblioteca de Java lo hace en clases más nuevas, como `HttpClient`.
