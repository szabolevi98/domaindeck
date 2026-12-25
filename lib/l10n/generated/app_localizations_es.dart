// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'DomainDeck';

  @override
  String get cancel => 'Cancelar';

  @override
  String get homeHint => 'Un dominio o un enlace';

  @override
  String get homeCheck => 'Comprobar';

  @override
  String get homeInvalid =>
      'Eso no es un dominio. Prueba algo como ejemplo.es.';

  @override
  String get homeWatched => 'Sitios vigilados';

  @override
  String get homeEmptyTitle => '¿Cómo está tu sitio web?';

  @override
  String get homeEmpty =>
      'Escribe un dominio y en unos segundos verás si es rápido, si su certificado y su seguridad están bien y si otros pueden enviar correo en su nombre. Vigila los sitios que te importan y recibe un aviso si alguno se cae.';

  @override
  String get homeTry => 'O prueba con uno de estos';

  @override
  String get refresh => 'Comprobar de nuevo';

  @override
  String get share => 'Compartir como PDF';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get statusDown => 'No funciona';

  @override
  String milliseconds(int ms) {
    return '$ms ms';
  }

  @override
  String get agoNow => 'ahora mismo';

  @override
  String agoMinutes(int n) {
    return 'hace $n min';
  }

  @override
  String agoHours(int n) {
    return 'hace $n h';
  }

  @override
  String agoDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'hace $n días',
      one: 'ayer',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int m) {
    return '$m min';
  }

  @override
  String durationHours(int h, int m) {
    return '$h h $m min';
  }

  @override
  String durationDays(int d, int h) {
    return '$d d $h h';
  }

  @override
  String scanning(String host) {
    return 'Comprobando $host';
  }

  @override
  String get scanningHint => 'Tarda unos segundos.';

  @override
  String get offlineTitle => 'Sin conexión';

  @override
  String get offline =>
      'El teléfono no tiene conexión, así que no se puede comprobar el sitio. Conéctate e inténtalo de nuevo.';

  @override
  String get scanFailed =>
      'No se pudo terminar la comprobación. Inténtalo de nuevo.';

  @override
  String get retry => 'Reintentar';

  @override
  String get unreachableTitle => 'No se puede acceder al sitio';

  @override
  String get watch => 'Vigilar este sitio';

  @override
  String get watchHint =>
      'Recibe un aviso cuando se caiga y cuando vuelva a funcionar.';

  @override
  String get watched => 'Vigilado';

  @override
  String get watchedOff =>
      'Vigilado, pero las comprobaciones en segundo plano están desactivadas en los ajustes';

  @override
  String get unwatch => 'Dejar de vigilar';

  @override
  String unwatchTitle(String host) {
    return '¿Dejar de vigilar $host?';
  }

  @override
  String get unwatchMessage => 'También se borra su historial.';

  @override
  String get watchAdded => 'Sitio vigilado. Recibirás un aviso si se cae.';

  @override
  String get watchAddedOff =>
      'Añadido a tus sitios. Las comprobaciones en segundo plano están desactivadas en los ajustes.';

  @override
  String verdict(String grade) {
    String _temp0 = intl.Intl.selectLogic(grade, {
      'a': 'En un estado excelente',
      'b': 'En buen estado',
      'c': 'Aceptable, con cosas que mejorar',
      'd': 'Necesita arreglos',
      'e': 'En mal estado',
      'other': 'Problemas graves',
    });
    return '$_temp0';
  }

  @override
  String toFix(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n cosas que arreglar',
      one: '1 cosa que arreglar',
      zero: 'Nada que arreglar',
    );
    return '$_temp0';
  }

  @override
  String scoreOf(int score) {
    return '$score de 100 puntos';
  }

  @override
  String checkedAt(String when) {
    return 'Comprobado $when';
  }

  @override
  String areaName(String area) {
    String _temp0 = intl.Intl.selectLogic(area, {
      'speed': 'Velocidad',
      'certificate': 'Certificado',
      'security': 'Seguridad',
      'mail': 'Protección del correo',
      'dns': 'DNS',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String areaAbout(String area) {
    String _temp0 = intl.Intl.selectLogic(area, {
      'speed': 'Cuánto espera un visitante el primer byte de la página. Se mide desde este teléfono, así que su conexión también cuenta.',
      'certificate': 'Demuestra que los visitantes están en el sitio auténtico y cifra lo que envían.',
      'security':
          'Cómo pide el sitio a los navegadores que protejan a sus visitantes.',
      'mail':
          'Si otros pueden enviar correo que parezca venir de este dominio.',
      'dns': 'Los registros que llevan a los visitantes y el correo al lugar correcto.',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get areaUnknown => 'No se pudo comprobar';

  @override
  String get timingTitle => 'En qué se va el tiempo';

  @override
  String timingPart(String part) {
    String _temp0 = intl.Intl.selectLogic(part, {
      'dns': 'Consulta DNS',
      'connect': 'Conexión',
      'tls': 'Cifrado',
      'server': 'Servidor',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get hopsTitle => 'El camino hasta la página';

  @override
  String get certTitle => 'Detalles';

  @override
  String get certSubject => 'Emitido para';

  @override
  String get certIssuer => 'Emitido por';

  @override
  String get certFrom => 'Válido desde';

  @override
  String get certUntil => 'Válido hasta';

  @override
  String get certKey => 'Clave';

  @override
  String get certNames => 'Sirve para';

  @override
  String get addressLabel => 'Dirección del servidor';

  @override
  String get historyTitle => 'Historial';

  @override
  String get historySpeed => 'Tiempo de respuesta, ms';

  @override
  String get historyWaiting =>
      'El gráfico aparece después de unas cuantas comprobaciones en segundo plano.';

  @override
  String get uptimeDay => '24 horas';

  @override
  String get uptimeWeek => '7 días';

  @override
  String get uptimeMonth => '30 días';

  @override
  String get uptimeLabel => 'Disponibilidad';

  @override
  String get outagesTitle => 'Caídas';

  @override
  String get outagesNone => 'Ninguna en los últimos 30 días';

  @override
  String get outageOngoing => 'en curso';

  @override
  String problem(String problem) {
    String _temp0 = intl.Intl.selectLogic(problem, {
      'noSuchName': 'El dominio no existe o no tiene dirección.',
      'refused': 'El servidor rechaza la conexión.',
      'timeout': 'El servidor no responde a tiempo.',
      'tls': 'No se pudo establecer una conexión segura.',
      'notHttp': 'Algo responde, pero no es un sitio web.',
      'dropped': 'El servidor cortó sin responder.',
      'serverError': 'El servidor responde con un error.',
      'certificate': 'Los navegadores rechazan el certificado.',
      'other': 'No funciona.',
    });
    return '$_temp0';
  }

  @override
  String get notifyChannel => 'Vigilancia de sitios';

  @override
  String get notifyChannelHint =>
      'Un sitio vigilado se ha caído o ha vuelto, o su certificado caduca';

  @override
  String notifyDown(String host) {
    return '$host está caído';
  }

  @override
  String notifyUp(String host) {
    return '$host vuelve a funcionar';
  }

  @override
  String notifyUpBody(String time) {
    return 'Duración de la caída: $time';
  }

  @override
  String notifyCert(String host) {
    return '$host: el certificado caduca';
  }

  @override
  String notifyCertBody(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'Quedan $days días. Después, los navegadores alertarán a los visitantes.',
      one: 'Queda 1 día. Después, los navegadores alertarán a los visitantes.',
      zero: 'Queda menos de un día. Después, los navegadores alertarán a los visitantes.',
    );
    return '$_temp0';
  }

  @override
  String get widgetEmpty => 'Vigila un sitio en DomainDeck para verlo aquí.';

  @override
  String get themeTitle => 'Apariencia';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languageSystem => 'Idioma del teléfono';

  @override
  String get monitorTitle => 'Comprobaciones en segundo plano';

  @override
  String monitorEvery(String every) {
    String _temp0 = intl.Intl.selectLogic(every, {
      'off': 'Desactivadas',
      'm15': 'Cada 15 minutos',
      'm30': 'Cada 30 minutos',
      'm60': 'Cada hora',
      'm180': 'Cada 3 horas',
      'm360': 'Cada 6 horas',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get monitorHint =>
      'Android decide el momento exacto y puede retrasar las comprobaciones para ahorrar batería.';

  @override
  String get aboutTitle => 'Acerca de';

  @override
  String get aboutText => '¿Está sano un sitio web? Una nota lo dice.';

  @override
  String get aboutSource => 'Código fuente';

  @override
  String get aboutPrivacy => 'Política de privacidad';

  @override
  String get aboutScore => 'Cómo se calcula la nota';

  @override
  String get aboutScoreText =>
      'Cada área empieza con 100 puntos y pierde algunos por lo que está mal. La nota es su media ponderada: seguridad 30 %, certificado 25 %, velocidad 20 %, protección del correo 15 %, DNS 10 %. Un sitio sin HTTPS, con un certificado que los navegadores rechazan o con un error del servidor recibe una F, aunque todo lo demás esté bien.';

  @override
  String get pdfTitle => 'Informe del sitio web';

  @override
  String get pdfFix => 'Qué hay que arreglar';

  @override
  String get pdfGood => 'Qué está bien';

  @override
  String get pdfFooter => 'Hecho con DomainDeck';

  @override
  String responseTimeTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'other': 'Tiempo de respuesta',
    });
    return '$_temp0';
  }

  @override
  String responseTimeText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'fast': 'Rápido: los visitantes apenas notan la espera.',
      'fair': 'Se nota, pero es soportable. Mira qué parte tarda más.',
      'slow': 'Lento: algunos visitantes se van antes de que aparezca la página. Lo que más ayuda es una caché o un servidor más cercano.',
      'other': 'Muy lento. Revisa la carga del servidor y añade una caché.',
    });
    return '$_temp0';
  }

  @override
  String serverErrorTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'server': 'Error del servidor',
      'other': 'La página rechazó la comprobación',
    });
    return '$_temp0';
  }

  @override
  String serverErrorText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'server': 'Los visitantes ven un error en lugar de la página. El registro del servidor dice por qué.',
      'other': 'El servidor funciona, pero respondió con este código. Muchos sitios lo hacen con los programas que no son navegadores.',
    });
    return '$_temp0';
  }

  @override
  String redirectsTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Redirecciones'});
    return '$_temp0';
  }

  @override
  String redirectsText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'many': 'Al visitante se le redirige varias veces, y espera cada vez. Llévalo directamente a la dirección final.',
      'other': 'Tan pocas que no retrasan al visitante.',
    });
    return '$_temp0';
  }

  @override
  String http2Title(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'HTTP/2'});
    return '$_temp0';
  }

  @override
  String http2Text(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'El sitio usa el antiguo HTTP/1.1, que carga las imágenes y los scripts más despacio. En la mayoría de los servidores es un solo ajuste.',
      'other': 'Toda la página puede cargarse a la vez por una sola conexión.',
    });
    return '$_temp0';
  }

  @override
  String compressionTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Compresión'});
    return '$_temp0';
  }

  @override
  String compressionText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'La página se envía sin comprimir. Con gzip o Brotli ocuparía una fracción.',
      'other': 'La página se envía comprimida, así que llega antes.',
    });
    return '$_temp0';
  }

  @override
  String certificateTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Certificado'});
    return '$_temp0';
  }

  @override
  String certificateText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'ok': 'Válido, y los navegadores confían en él.',
      'missing': 'No hay ninguno, así que todo viaja sin cifrar y los navegadores marcan el sitio como no seguro. Let\'s Encrypt da uno gratis.',
      'expired': 'Ha caducado. Los navegadores alertan a los visitantes hasta que se renueve.',
      'notYetValid': 'Todavía no es válido. Revisa la fecha desde la que vale y el reloj de este teléfono.',
      'wrongName': 'Se emitió para otro nombre, así que los navegadores alertan a los visitantes.',
      'selfSigned': 'El servidor se lo emitió a sí mismo, así que nadie responde por él. Los navegadores alertan a los visitantes.',
      'other': 'Ninguna autoridad conocida responde por él. A menudo solo falta el certificado intermedio en el servidor.',
    });
    return '$_temp0';
  }

  @override
  String expiryTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Caducidad'});
    return '$_temp0';
  }

  @override
  String expiryText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'soon': 'Ya debería haberse renovado. Comprueba que la renovación automática funciona.',
      'verySoon': 'Caduca en cualquier momento. Renuévalo ya.',
      'other': 'Queda tiempo de sobra.',
    });
    return '$_temp0';
  }

  @override
  String tls13Title(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'TLS 1.3'});
    return '$_temp0';
  }

  @override
  String tls13Text(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'El servidor solo conoce cifrados antiguos. TLS 1.3 es más seguro y conecta más rápido.',
      'other': 'Se usa el cifrado más nuevo y más rápido.',
    });
    return '$_temp0';
  }

  @override
  String httpsTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'HTTPS'});
    return '$_temp0';
  }

  @override
  String httpsText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'La página solo existe sin cifrar: cualquiera en el camino puede leerla o cambiarla.',
      'other': 'La página llega cifrada.',
    });
    return '$_temp0';
  }

  @override
  String httpsRedirectTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'other': 'Redirección a HTTPS',
    });
    return '$_temp0';
  }

  @override
  String httpsRedirectText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Quien escribe la dirección sin https:// se queda en la página sin cifrar. Redirige todo a HTTPS.',
      'other': 'Los visitantes llegan a la página cifrada, escriban como escriban la dirección.',
    });
    return '$_temp0';
  }

  @override
  String hstsTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'HSTS'});
    return '$_temp0';
  }

  @override
  String hstsText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Nada indica a los navegadores que usen siempre HTTPS, así que la primera visita se puede interceptar. Envía la cabecera Strict-Transport-Security.',
      'short': 'Está activado, pero los navegadores lo olvidan en menos de medio año. Lo habitual es un año.',
      'other': 'Los navegadores recuerdan que solo deben usar HTTPS.',
    });
    return '$_temp0';
  }

  @override
  String cspTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'other': 'Content Security Policy',
    });
    return '$_temp0';
  }

  @override
  String cspText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Nada limita de dónde pueden venir los scripts. Una cabecera Content-Security-Policy frena el código inyectado.',
      'reportOnly':
          'Solo está a prueba: las infracciones se notifican, no se bloquean.',
      'other': 'El navegador solo ejecuta lo que el sitio permite.',
    });
    return '$_temp0';
  }

  @override
  String framingTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'other': 'Protección contra clickjacking',
    });
    return '$_temp0';
  }

  @override
  String framingText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Otro sitio puede poner este en un marco invisible y robar clics. Envía X-Frame-Options, o frame-ancestors en la CSP.',
      'other': 'Un sitio ajeno no puede ponerlo en un marco.',
    });
    return '$_temp0';
  }

  @override
  String sniffingTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'other': 'Protección del tipo de contenido',
    });
    return '$_temp0';
  }

  @override
  String sniffingText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'El navegador puede tomar un archivo subido por un script. Envía X-Content-Type-Options: nosniff.',
      'other': 'El navegador no adivina el tipo de los archivos.',
    });
    return '$_temp0';
  }

  @override
  String referrerTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'other': 'Política de referencia',
    });
    return '$_temp0';
  }

  @override
  String referrerText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'El sitio no dice cuánto pueden ver otros sitios de sus direcciones. Envía la cabecera Referrer-Policy.',
      'other': 'El sitio decide qué ven otros de sus direcciones.',
    });
    return '$_temp0';
  }

  @override
  String cookiesTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Cookies'});
    return '$_temp0';
  }

  @override
  String cookiesText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'A estas cookies les falta el atributo Secure, así que también pueden viajar sin cifrar.',
      'other': 'Todas las cookies viajan solo cifradas.',
    });
    return '$_temp0';
  }

  @override
  String versionLeakTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'other': 'Versión del software',
    });
    return '$_temp0';
  }

  @override
  String versionLeakText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'El servidor dice a todos su versión exacta, lo que ayuda a los atacantes a elegir un fallo conocido. Desactívalo.',
      'other': 'El servidor no revela su versión.',
    });
    return '$_temp0';
  }

  @override
  String spfTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'SPF'});
    return '$_temp0';
  }

  @override
  String spfText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Nada dice qué servidores pueden enviar correo del dominio, así que puede hacerlo cualquiera. Añade un registro SPF.',
      'several': 'Hay más de uno, y eso los anula todos. Únelos en uno solo.',
      'open': 'Permite que cualquiera envíe correo del dominio. Termínalo con -all o ~all.',
      'neutral': 'No se pronuncia sobre los servidores que no aparecen. Termínalo con -all o ~all.',
      'other': 'Indica qué servidores pueden enviar correo del dominio.',
    });
    return '$_temp0';
  }

  @override
  String dmarcTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'DMARC'});
    return '$_temp0';
  }

  @override
  String dmarcText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Los servidores de correo no saben qué hacer con el correo falsificado, así que bien puede llegar. Añade un registro DMARC.',
      'none': 'Solo observa: el correo falsificado llega igualmente. Cuando los informes estén bien, cambia p=none por quarantine o reject.',
      'other': 'El correo falsificado va a spam o se rechaza.',
    });
    return '$_temp0';
  }

  @override
  String mxTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'other': 'Servidores de correo',
    });
    return '$_temp0';
  }

  @override
  String mxText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'El dominio no recibe correo. Aun así se puede falsificar su nombre, por lo que los dos registros de abajo importan igual.',
      'other': 'El dominio puede recibir correo.',
    });
    return '$_temp0';
  }

  @override
  String dnssecTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'DNSSEC'});
    return '$_temp0';
  }

  @override
  String dnssecText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Los registros no están firmados, así que una respuesta falsa podría llevar a los visitantes a otro lugar. Se activa en el proveedor de DNS.',
      'other': 'Los registros están firmados, así que no se pueden falsificar por el camino.',
    });
    return '$_temp0';
  }

  @override
  String caaTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'CAA'});
    return '$_temp0';
  }

  @override
  String caaText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Cualquier autoridad puede emitir un certificado para el dominio. Un registro CAA lo limita a la que usas.',
      'other': 'Solo las autoridades indicadas pueden emitir certificados.',
    });
    return '$_temp0';
  }

  @override
  String ipv6Title(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'IPv6'});
    return '$_temp0';
  }

  @override
  String ipv6Text(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'El sitio no tiene dirección IPv6. Funciona sin ella, pero algunas redes móviles llegan dando un rodeo.',
      'other': 'También se puede acceder al sitio por el protocolo de internet más nuevo.',
    });
    return '$_temp0';
  }

  @override
  String nameServersTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'other': 'Servidores de nombres',
    });
    return '$_temp0';
  }

  @override
  String nameServersText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Solo hay uno: si se detiene, el dominio se detiene con él.',
      'other': 'Si uno se detiene, responde otro.',
    });
    return '$_temp0';
  }

  @override
  String daysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'quedan $n días',
      one: 'queda 1 día',
      zero: 'queda menos de un día',
    );
    return '$_temp0';
  }
}
