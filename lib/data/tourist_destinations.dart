import '../models/tourist_destination.dart';

List<TouristDestination> createTouristDestinations() => [
  TouristDestination(
    id: 'oeschinen',
    name: 'Oeschinen Lake Campground',
    location: 'Kandersteg, Switzerland',
    description:
        'Lake Oeschinen lies at the foot of the Blüemlisalp in the '
        'Bernese Alps. Situated 1,578 meters above sea level, it '
        'is one of the larger Alpine Lakes. A gondola ride from '
        'Kandersteg, followed by a half-hour walk through pastures '
        'and pine forest, leads you to the lake, which warms to 20 '
        'degrees Celsius in the summer. Activities enjoyed here '
        'include rowing, and riding the summer toboggan run.',
    image: 'images/lake.jpg',
    isFavorited: true,
    otherFavoriteCount: 40,
  ),
  TouristDestination(
    id: 'cotopaxi',
    name: 'Parque Nacional Cotopaxi',
    location: 'Cotopaxi, Ecuador',
    description: 'El parque protege paisajes de páramo alrededor del volcán Cotopaxi. La laguna de Limpiopungo es uno de los lugares desde los que se puede apreciar el entorno volcánico.',
    image: 'images/destinations/cotopaxi.jpg',
  ),
  TouristDestination(
    id: 'quilotoa',
    name: 'Laguna del Quilotoa',
    location: 'Zumbahua, Cotopaxi, Ecuador',
    description: 'La laguna ocupa una caldera volcánica. Desde el borde del cráter se observa el agua de tonos verdes y un sendero permite descender hasta la orilla.',
    image: 'images/destinations/quilotoa.jpg',
  ),
  TouristDestination(
    id: 'pailon',
    name: 'Pailón del Diablo',
    location: 'Río Verde, Tungurahua, Ecuador',
    description: 'Esta cascada del río Verde se encuentra cerca de Baños de Agua Santa. El sendero y las escaleras permiten acercarse a la caída de agua entre paredes rocosas.',
    image: 'images/destinations/pailon.jpg',
  ),
  TouristDestination(
    id: 'quito',
    name: 'Centro Histórico de Quito',
    location: 'Quito, Pichincha, Ecuador',
    description: 'El centro histórico, inscrito en la Lista del Patrimonio Mundial de la UNESCO, reúne plazas, iglesias y conventos. La plaza de San Francisco es uno de sus espacios más reconocibles.',
    image: 'images/destinations/quito.jpg',
  ),
  TouristDestination(
    id: 'mitad-del-mundo',
    name: 'Mitad del Mundo',
    location: 'San Antonio de Pichincha, Ecuador',
    description: 'La Ciudad Mitad del Mundo alberga un monumento dedicado a la línea ecuatorial. El complejo ofrece espacios culturales y exposiciones sobre Ecuador.',
    image: 'images/destinations/mitad-del-mundo.jpg',
  ),
  TouristDestination(
    id: 'mindo',
    name: 'Mindo',
    location: 'San Miguel de los Bancos, Pichincha, Ecuador',
    description: 'Mindo se encuentra en una zona de bosque nublado. La observación de aves y las caminatas hacia cascadas permiten conocer el paisaje del bosque protector Mindo-Nambillo.',
    image: 'images/destinations/mindo.jpg',
  ),
  TouristDestination(
    id: 'cuenca',
    name: 'Centro Histórico de Cuenca',
    location: 'Cuenca, Azuay, Ecuador',
    description: 'El centro histórico de Santa Ana de los Ríos de Cuenca conserva el trazado urbano en cuadrícula y forma parte del Patrimonio Mundial. La Catedral de la Inmaculada Concepción destaca por sus cúpulas.',
    image: 'images/destinations/cuenca.jpg',
  ),
  TouristDestination(
    id: 'tortuga-bay',
    name: 'Tortuga Bay',
    location: 'Isla Santa Cruz, Galápagos, Ecuador',
    description: 'Tortuga Bay es una playa de arena blanca a la que se llega a pie desde Puerto Ayora. Es un sitio de anidación de tortugas marinas y en la costa se pueden observar iguanas marinas.',
    image: 'images/destinations/tortuga-bay.jpg',
  ),
  TouristDestination(
    id: 'chimborazo',
    name: 'Reserva de Producción de Fauna Chimborazo',
    location: 'Chimborazo, Bolívar y Tungurahua, Ecuador',
    description: 'La reserva protege páramos alrededor del Chimborazo y el Carihuairazo. Las vicuñas habitan estos paisajes altoandinos.',
    image: 'images/destinations/chimborazo.jpg',
  ),
  TouristDestination(
    id: 'cajas',
    name: 'Parque Nacional Cajas',
    location: 'Azuay, Ecuador',
    description: 'Al oeste de Cuenca, el parque protege un paisaje de páramo con numerosas lagunas. Sus humedales forman parte de un sitio Ramsar.',
    image: 'images/destinations/cajas.jpg',
  ),
];
