// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'DomainDeck';

  @override
  String get cancel => 'Annuler';

  @override
  String get homeHint => 'Un domaine ou un lien';

  @override
  String get homeCheck => 'Vérifier';

  @override
  String get homeInvalid =>
      'Ce n’est pas un domaine. Essayez par exemple exemple.fr.';

  @override
  String get homeWatched => 'Sites surveillés';

  @override
  String get homeEmptyTitle => 'Comment va votre site web ?';

  @override
  String get homeEmpty =>
      'Saisissez un domaine et voyez en quelques secondes s’il est rapide, si son certificat et sa sécurité sont en ordre, et si d’autres peuvent envoyer des e-mails en son nom. Surveillez les sites importants et recevez une notification si l’un d’eux tombe.';

  @override
  String get homeTry => 'Ou essayez l’un de ceux-ci';

  @override
  String get refresh => 'Vérifier à nouveau';

  @override
  String get share => 'Partager en PDF';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get statusDown => 'En panne';

  @override
  String milliseconds(int ms) {
    return '$ms ms';
  }

  @override
  String get agoNow => 'à l’instant';

  @override
  String agoMinutes(int n) {
    return 'il y a $n min';
  }

  @override
  String agoHours(int n) {
    return 'il y a $n h';
  }

  @override
  String agoDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'il y a $n jours',
      one: 'hier',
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
    return '$d j $h h';
  }

  @override
  String scanning(String host) {
    return 'Vérification de $host';
  }

  @override
  String get scanningHint => 'Cela prend quelques secondes.';

  @override
  String get offlineTitle => 'Pas de connexion';

  @override
  String get offline =>
      'Le téléphone est hors ligne, le site ne peut donc pas être vérifié. Connectez-vous et réessayez.';

  @override
  String get scanFailed => 'La vérification n’a pas pu aboutir. Réessayez.';

  @override
  String get retry => 'Réessayer';

  @override
  String get unreachableTitle => 'Le site est inaccessible';

  @override
  String get watch => 'Surveiller ce site';

  @override
  String get watchHint =>
      'Recevez une notification quand il tombe et quand il revient.';

  @override
  String get watched => 'Surveillé';

  @override
  String get watchedOff =>
      'Surveillé, mais les vérifications en arrière-plan sont désactivées dans les paramètres';

  @override
  String get unwatch => 'Ne plus surveiller';

  @override
  String unwatchTitle(String host) {
    return 'Ne plus surveiller $host ?';
  }

  @override
  String get unwatchMessage => 'Son historique sera aussi supprimé.';

  @override
  String get watchAdded =>
      'Site surveillé. Vous recevrez une notification s’il tombe.';

  @override
  String get watchAddedOff =>
      'Ajouté à vos sites. Les vérifications en arrière-plan sont désactivées dans les paramètres.';

  @override
  String verdict(String grade) {
    String _temp0 = intl.Intl.selectLogic(grade, {
      'a': 'En excellent état',
      'b': 'En bon état',
      'c': 'Correct, mais à améliorer',
      'd': 'Des corrections s’imposent',
      'e': 'En mauvais état',
      'other': 'Problèmes graves',
    });
    return '$_temp0';
  }

  @override
  String toFix(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n points à corriger',
      one: '1 point à corriger',
      zero: 'Rien à corriger',
    );
    return '$_temp0';
  }

  @override
  String scoreOf(int score) {
    return '$score points sur 100';
  }

  @override
  String checkedAt(String when) {
    return 'Vérifié $when';
  }

  @override
  String areaName(String area) {
    String _temp0 = intl.Intl.selectLogic(area, {
      'speed': 'Vitesse',
      'certificate': 'Certificat',
      'security': 'Sécurité',
      'mail': 'Protection des e-mails',
      'dns': 'DNS',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String areaAbout(String area) {
    String _temp0 = intl.Intl.selectLogic(area, {
      'speed': 'Le temps qu’un visiteur attend le premier octet de la page. Il est mesuré depuis ce téléphone, sa connexion compte donc aussi.',
      'certificate': 'Il prouve que les visiteurs sont sur le vrai site et chiffre ce qu’ils envoient.',
      'security':
          'Comment le site demande aux navigateurs de protéger ses visiteurs.',
      'mail': 'Si d’autres peuvent envoyer des e-mails qui semblent venir de ce domaine.',
      'dns': 'Les enregistrements qui mènent les visiteurs et les e-mails au bon endroit.',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get areaUnknown => 'Vérification impossible';

  @override
  String get timingTitle => 'Où passe le temps';

  @override
  String timingPart(String part) {
    String _temp0 = intl.Intl.selectLogic(part, {
      'dns': 'Requête DNS',
      'connect': 'Connexion',
      'tls': 'Chiffrement',
      'server': 'Serveur',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get hopsTitle => 'Le chemin jusqu’à la page';

  @override
  String get certTitle => 'Détails';

  @override
  String get certSubject => 'Délivré à';

  @override
  String get certIssuer => 'Délivré par';

  @override
  String get certFrom => 'Valable à partir du';

  @override
  String get certUntil => 'Valable jusqu’au';

  @override
  String get certKey => 'Clé';

  @override
  String get certNames => 'Valable pour';

  @override
  String get addressLabel => 'Adresse du serveur';

  @override
  String get historyTitle => 'Historique';

  @override
  String get historySpeed => 'Temps de réponse, ms';

  @override
  String get historyWaiting =>
      'Le graphique apparaît après quelques vérifications en arrière-plan.';

  @override
  String get uptimeDay => '24 heures';

  @override
  String get uptimeWeek => '7 jours';

  @override
  String get uptimeMonth => '30 jours';

  @override
  String get uptimeLabel => 'Disponibilité';

  @override
  String get outagesTitle => 'Pannes';

  @override
  String get outagesNone => 'Aucune ces 30 derniers jours';

  @override
  String get outageOngoing => 'en cours';

  @override
  String problem(String problem) {
    String _temp0 = intl.Intl.selectLogic(problem, {
      'noSuchName': 'Le domaine n’existe pas ou n’a pas d’adresse.',
      'refused': 'Le serveur refuse la connexion.',
      'timeout': 'Le serveur ne répond pas à temps.',
      'tls': 'Aucune connexion sécurisée n’a pu être établie.',
      'notHttp': 'Quelque chose répond, mais ce n’est pas un site web.',
      'dropped': 'Le serveur a coupé sans répondre.',
      'serverError': 'Le serveur répond par une erreur.',
      'certificate': 'Les navigateurs refusent le certificat.',
      'other': 'Il ne fonctionne pas.',
    });
    return '$_temp0';
  }

  @override
  String get notifyChannel => 'Surveillance des sites';

  @override
  String get notifyChannelHint =>
      'Un site surveillé est tombé ou revenu, ou son certificat expire';

  @override
  String notifyDown(String host) {
    return '$host est hors service';
  }

  @override
  String notifyUp(String host) {
    return '$host est de nouveau en ligne';
  }

  @override
  String notifyUpBody(String time) {
    return 'Durée de la panne : $time';
  }

  @override
  String notifyCert(String host) {
    return '$host : le certificat expire';
  }

  @override
  String notifyCertBody(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'Il reste $days jours. Ensuite, les navigateurs mettront les visiteurs en garde.',
      one: 'Il reste 1 jour. Ensuite, les navigateurs mettront les visiteurs en garde.',
      zero: 'Il reste moins d’un jour. Ensuite, les navigateurs mettront les visiteurs en garde.',
    );
    return '$_temp0';
  }

  @override
  String get widgetEmpty =>
      'Surveillez un site dans DomainDeck pour le voir ici.';

  @override
  String get themeTitle => 'Apparence';

  @override
  String get themeSystem => 'Système';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get languageTitle => 'Langue';

  @override
  String get languageSystem => 'Langue du téléphone';

  @override
  String get monitorTitle => 'Vérifications en arrière-plan';

  @override
  String monitorEvery(String every) {
    String _temp0 = intl.Intl.selectLogic(every, {
      'off': 'Désactivées',
      'm15': 'Toutes les 15 minutes',
      'm30': 'Toutes les 30 minutes',
      'm60': 'Toutes les heures',
      'm180': 'Toutes les 3 heures',
      'm360': 'Toutes les 6 heures',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get monitorHint =>
      'Android choisit le moment exact et peut retarder les vérifications pour économiser la batterie.';

  @override
  String get aboutTitle => 'À propos';

  @override
  String get aboutText =>
      'Un site web est-il en bonne santé ? Une note le dit.';

  @override
  String get aboutSource => 'Code source';

  @override
  String get aboutPrivacy => 'Politique de confidentialité';

  @override
  String get aboutScore => 'Comment la note est calculée';

  @override
  String get aboutScoreText =>
      'Chaque critère part de 100 points et en perd pour ce qui ne va pas. La note est leur moyenne pondérée : sécurité 30 %, certificat 25 %, vitesse 20 %, protection des e-mails 15 %, DNS 10 %. Un site sans HTTPS, avec un certificat refusé par les navigateurs ou avec une erreur du serveur obtient un F, quel que soit le reste.';

  @override
  String get pdfTitle => 'Rapport du site web';

  @override
  String get pdfFix => 'Ce qu’il faut corriger';

  @override
  String get pdfGood => 'Ce qui est en ordre';

  @override
  String get pdfFooter => 'Créé avec DomainDeck';

  @override
  String responseTimeTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Temps de réponse'});
    return '$_temp0';
  }

  @override
  String responseTimeText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'fast': 'Rapide : les visiteurs remarquent à peine l’attente.',
      'fair': 'Perceptible, mais supportable. Regardez quelle partie prend le plus de temps.',
      'slow': 'Lent : certains visiteurs partent avant que la page s’affiche. Un cache ou un serveur plus proche d’eux aide le plus.',
      'other': 'Très lent. Vérifiez la charge du serveur et ajoutez un cache.',
    });
    return '$_temp0';
  }

  @override
  String serverErrorTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'server': 'Erreur du serveur',
      'other': 'La page a refusé la vérification',
    });
    return '$_temp0';
  }

  @override
  String serverErrorText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'server': 'Les visiteurs voient une erreur au lieu de la page. Le journal du serveur dit pourquoi.',
      'other': 'Le serveur fonctionne, mais il a répondu par ce code. Beaucoup de sites font ainsi avec les programmes qui ne sont pas des navigateurs.',
    });
    return '$_temp0';
  }

  @override
  String redirectsTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Redirections'});
    return '$_temp0';
  }

  @override
  String redirectsText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'many': 'Le visiteur est redirigé plusieurs fois et attend à chaque fois. Menez-le directement à l’adresse finale.',
      'other': 'Assez peu pour ne pas ralentir le visiteur.',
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
      'missing': 'Le site utilise l’ancien HTTP/1.1, qui charge les images et les scripts plus lentement. Sur la plupart des serveurs, c’est un simple réglage.',
      'other': 'Toute la page peut se charger en même temps par une seule connexion.',
    });
    return '$_temp0';
  }

  @override
  String compressionTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Compression'});
    return '$_temp0';
  }

  @override
  String compressionText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'La page est envoyée sans compression. Avec gzip ou Brotli, elle serait bien plus légère.',
      'other': 'La page est envoyée compressée, elle arrive donc plus vite.',
    });
    return '$_temp0';
  }

  @override
  String certificateTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Certificat'});
    return '$_temp0';
  }

  @override
  String certificateText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'ok': 'Valable, et les navigateurs lui font confiance.',
      'missing': 'Il n’y en a pas : tout circule sans chiffrement et les navigateurs signalent le site comme non sécurisé. Let\'s Encrypt en fournit un gratuitement.',
      'expired': 'Il a expiré. Les navigateurs mettent les visiteurs en garde jusqu’à son renouvellement.',
      'notYetValid': 'Il n’est pas encore valable. Vérifiez sa date de début et l’heure de ce téléphone.',
      'wrongName': 'Il a été délivré à un autre nom, les navigateurs mettent donc les visiteurs en garde.',
      'selfSigned': 'Le serveur se l’est délivré lui-même, personne ne s’en porte donc garant. Les navigateurs mettent les visiteurs en garde.',
      'other': 'Aucune autorité connue ne s’en porte garante. Souvent, il manque simplement le certificat intermédiaire sur le serveur.',
    });
    return '$_temp0';
  }

  @override
  String expiryTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Expiration'});
    return '$_temp0';
  }

  @override
  String expiryText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'soon': 'Il aurait déjà dû être renouvelé. Vérifiez que le renouvellement automatique fonctionne.',
      'verySoon': 'Il expire d’un jour à l’autre. Renouvelez-le tout de suite.',
      'other': 'Il reste largement assez de temps.',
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
      'missing': 'Le serveur ne connaît que des chiffrements plus anciens. TLS 1.3 est plus sûr et se connecte plus vite.',
      'other': 'Le chiffrement le plus récent et le plus rapide est utilisé.',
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
      'missing': 'La page n’existe que sans chiffrement : n’importe qui sur le trajet peut la lire ou la modifier.',
      'other': 'La page arrive chiffrée.',
    });
    return '$_temp0';
  }

  @override
  String httpsRedirectTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'other': 'Redirection vers HTTPS',
    });
    return '$_temp0';
  }

  @override
  String httpsRedirectText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Qui tape l’adresse sans https:// reste sur la page non chiffrée. Redirigez tout vers HTTPS.',
      'other': 'Les visiteurs arrivent sur la page chiffrée, quelle que soit la façon dont ils tapent l’adresse.',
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
      'missing': 'Rien ne dit aux navigateurs de toujours utiliser HTTPS, la première visite peut donc être interceptée. Envoyez l’en-tête Strict-Transport-Security.',
      'short': 'Activé, mais les navigateurs l’oublient en moins de six mois. Un an est l’usage.',
      'other':
          'Les navigateurs retiennent qu’il faut utiliser uniquement HTTPS.',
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
      'missing': 'Rien ne limite l’origine des scripts. Un en-tête Content-Security-Policy freine le code injecté.',
      'reportOnly': 'Elle est seulement à l’essai : les infractions sont signalées, pas bloquées.',
      'other': 'Le navigateur n’exécute que ce que le site autorise.',
    });
    return '$_temp0';
  }

  @override
  String framingTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'other': 'Protection contre le clickjacking',
    });
    return '$_temp0';
  }

  @override
  String framingText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Un autre site peut placer celui-ci dans un cadre invisible et voler des clics. Envoyez X-Frame-Options, ou frame-ancestors dans la CSP.',
      'other': 'Un site étranger ne peut pas le placer dans un cadre.',
    });
    return '$_temp0';
  }

  @override
  String sniffingTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'other': 'Protection du type de contenu',
    });
    return '$_temp0';
  }

  @override
  String sniffingText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Le navigateur peut prendre un fichier téléversé pour un script. Envoyez X-Content-Type-Options: nosniff.',
      'other': 'Le navigateur ne devine pas le type des fichiers.',
    });
    return '$_temp0';
  }

  @override
  String referrerTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'other': 'Politique de référent',
    });
    return '$_temp0';
  }

  @override
  String referrerText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Le site ne dit pas ce que les autres sites peuvent voir de ses adresses. Envoyez l’en-tête Referrer-Policy.',
      'other': 'Le site décide de ce que les autres voient de ses adresses.',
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
      'missing': 'Il manque à ces cookies l’attribut Secure, ils peuvent donc aussi circuler sans chiffrement.',
      'other': 'Tous les cookies circulent uniquement chiffrés.',
    });
    return '$_temp0';
  }

  @override
  String versionLeakTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'other': 'Version du logiciel',
    });
    return '$_temp0';
  }

  @override
  String versionLeakText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Le serveur donne sa version exacte à tout le monde, ce qui aide les attaquants à choisir une faille connue. Désactivez-le.',
      'other': 'Le serveur ne révèle pas sa version.',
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
      'missing': 'Rien ne dit quels serveurs peuvent envoyer des e-mails pour le domaine, n’importe qui le peut donc. Ajoutez un enregistrement SPF.',
      'several': 'Il y en a plusieurs, ce qui les annule tous. Fusionnez-les en un seul.',
      'open': 'Il permet à n’importe qui d’envoyer des e-mails pour le domaine. Terminez-le par -all ou ~all.',
      'neutral': 'Il ne se prononce pas sur les serveurs non cités. Terminez-le par -all ou ~all.',
      'other': 'Il cite les serveurs qui peuvent envoyer des e-mails pour le domaine.',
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
      'missing': 'Rien ne dit aux serveurs de messagerie quoi faire des faux e-mails, ils peuvent donc très bien arriver. Ajoutez un enregistrement DMARC.',
      'none': 'Il ne fait qu’observer : les faux e-mails arrivent quand même. Quand les rapports sont bons, remplacez p=none par quarantine ou reject.',
      'other': 'Les faux e-mails vont dans les indésirables ou sont refusés.',
    });
    return '$_temp0';
  }

  @override
  String mxTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'other': 'Serveurs de messagerie',
    });
    return '$_temp0';
  }

  @override
  String mxText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing': 'Le domaine ne reçoit pas d’e-mails. Son nom peut quand même être usurpé, les deux enregistrements ci-dessous comptent donc tout autant.',
      'other': 'Le domaine peut recevoir des e-mails.',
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
      'missing': 'Les enregistrements ne sont pas signés, une fausse réponse pourrait donc mener les visiteurs ailleurs. Cela s’active chez le fournisseur DNS.',
      'other': 'Les enregistrements sont signés, ils ne peuvent donc pas être falsifiés en route.',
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
      'missing': 'N’importe quelle autorité peut délivrer un certificat pour le domaine. Un enregistrement CAA limite cela à celle que vous utilisez.',
      'other': 'Seules les autorités citées peuvent délivrer des certificats.',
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
      'missing': 'Le site n’a pas d’adresse IPv6. Il fonctionne sans, mais certains réseaux mobiles l’atteignent par un détour.',
      'other':
          'Le site est aussi accessible par le protocole internet plus récent.',
    });
    return '$_temp0';
  }

  @override
  String nameServersTitle(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {'other': 'Serveurs de noms'});
    return '$_temp0';
  }

  @override
  String nameServersText(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'missing':
          'Il n’y en a qu’un : s’il s’arrête, le domaine s’arrête avec lui.',
      'other': 'Si l’un s’arrête, un autre répond.',
    });
    return '$_temp0';
  }

  @override
  String daysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n jours restants',
      one: '1 jour restant',
      zero: 'moins d’un jour restant',
    );
    return '$_temp0';
  }
}
