# Alterra — El mundo por descubrir

Alterra es una aplicación académica para Android que reúne once destinos turísticos de Ecuador y Suiza. Desde el catálogo se puede abrir la ficha de cada lugar, consultar su ubicación y descripción, ver una fotografía y marcarlo como favorito.

| **Tecnologías** | Flutter 3.50.2 y Dart 3.14.2 |

## Objetivo académico

Aplicar la composición de interfaces y la gestión de estado en Flutter. El proyecto partió del ejemplo de Oeschinen Lake Campground y lo amplió con un catálogo local, navegación entre pantallas y un control de favoritos reutilizable.

- [Guía oficial de diseño de interfaces en Flutter](https://docs.flutter.dev/ui/layout/tutorial)
- [Guía oficial de interactividad en Flutter](https://docs.flutter.dev/ui/interactivity)

## Funcionalidades

- Catálogo desplazable con tarjetas de los once destinos y fotografías incluidas en la aplicación.
- Navegación con `Navigator` entre el catálogo y las fichas de detalle.
- Favoritos independientes por destino, con una estrella y un contador que se actualizan al tocarla. Oeschinen comienza marcado con 41 favoritos. Los diez destinos ecuatorianos comienzan desmarcados con 0.
- Conservación de los favoritos al volver al catálogo y abrir de nuevo una ficha durante la sesión. Los cambios se mantienen en memoria y se pierden al reiniciar la aplicación.

Los botones **Llamar**, **Ruta** y **Compartir** son componentes visuales del tutorial. Su funcionamiento queda fuera del alcance del Deber 9.

## Destinos turísticos

| País | Destinos |
| --- | --- |
| Suiza | Oeschinen Lake Campground |
| Ecuador | Parque Nacional Cotopaxi |
| Ecuador | Laguna del Quilotoa |
| Ecuador | Pailón del Diablo |
| Ecuador | Centro Histórico de Quito |
| Ecuador | Mitad del Mundo |
| Ecuador | Mindo |
| Ecuador | Centro Histórico de Cuenca |
| Ecuador | Tortuga Bay |
| Ecuador | Reserva de Producción de Fauna Chimborazo |
| Ecuador | Parque Nacional Cajas |

## Estructura del proyecto

| Ruta | Contenido |
| --- | --- |
| `lib/main.dart` | Punto de entrada, configuración del tema y apertura del catálogo. |
| `lib/models/` | Modelo `TouristDestination`, con los datos y el estado de favorito de cada lugar. |
| `lib/data/` | Catálogo local de destinos. |
| `lib/screens/` | Pantallas del catálogo y del detalle. |
| `lib/widgets/` | Tarjetas, encabezados, marca, secciones del detalle y control de favoritos. |
| `lib/theme/` | Tema y colores de la identidad Andean Sage. |
| `images/` | Fotografía original del tutorial y fotos de los destinos ecuatorianos. |
| `test/` | Pruebas de interfaz, navegación, favoritos y carga de imágenes. |
| `android/` | Proyecto de la plataforma Android. |

### Estado de los favoritos

`StatefulWidget` permite que un widget tenga un objeto `State` asociado. En Alterra, `FavoriteWidget` recibe un `TouristDestination` y muestra su estrella y contador. Al pulsar el `IconButton`, `setState()` ejecuta el cambio en el modelo y pide a Flutter reconstruir el widget. El catálogo conserva las instancias de los destinos y pasa la misma instancia al detalle, donde se actualiza su favorito.

## Identidad visual Andean Sage

Andean Sage combina verdes botánicos con fondos claros y acentos de arcilla y dorado. La paleta está definida en [`lib/theme/alterra_theme.dart`](lib/theme/alterra_theme.dart).

| Grupo | Colores |
| --- | --- |
| Verdes | Eucalipto `#45685B`, borde de eucalipto `#38584C` y verde botánico `#304E42` |
| Neutros | Niebla `#DDE7DF`, caliza `#F6F2E9` y superficie `#FFFDF9` |
| Acentos | Arcilla `#B57554`, arcilla para texto `#8E5336` y dorado arena `#F0C674` |
| Favorito activo | Estrella `#D97706`, fondo `#FEF3D6` y borde `#E8BA5A` |
| Texto y bordes | Tinta principal `#232F2A`, tinta secundaria `#4B5951` y borde sutil `#E2DBD0` |

## Ejecutar en Android

Con Flutter 3.50.2 y el SDK de Android configurados, inicia un emulador o conecta un dispositivo con la depuración USB activada. Ejecuta estos comandos desde la raíz del repositorio:

```sh
flutter pub get
flutter devices
flutter run
```

Si hay varios dispositivos conectados, usa `flutter run -d <id-del-dispositivo>` con el identificador que muestra `flutter devices`.

## Análisis y pruebas

```sh
flutter analyze
flutter test
```

Las pruebas comprueban el contenido de las fichas, el acceso a los once destinos, la independencia de los favoritos y su conservación durante la navegación. También verifican que las fotografías incluidas puedan cargarse y decodificarse.

## Fuentes y atribuciones

Consulta [FUENTES.md](FUENTES.md) para ver las referencias turísticas y la autoría, procedencia y licencia de cada fotografía.
