(: 
  10. lekérdezés
  A ládák besorolása magassági zónákba sortöréssel formázva.
:)

xquery version "3.1";

declare namespace output = "http://www.w3.org/2010/xslt-xquery-serialization";
declare option output:method "text";

let $doc := doc("adatok.xml")
let $caches := $doc//*:cache

let $alfoldi := $caches[*:coordinates/*:altitude < 200]
let $dombsagi := $caches[*:coordinates/*:altitude >= 200 and *:coordinates/*:altitude < 500]
let $hegyi := $caches[*:coordinates/*:altitude >= 500]

let $atlag_magassag := fn:avg($caches/*:coordinates/*:altitude)

let $eredmeny_lista := (
    "GEOLÁDA MAGASSÁGI STATISZTIKA",
    "=============================",
    fn:concat("Összes elemzett láda: ", count($caches), " db"),
    fn:concat("Átlagos tengerszint feletti magasság: ", fn:round($atlag_magassag, 1), " m"),
    "",
    "ZÓNÁK SZERINTI ELOSZLÁS:",
    fn:concat("- Alföldi (0-199m): ", count($alfoldi), " db"),
    fn:concat("- Dombsági (200-499m): ", count($dombsagi), " db"),
    fn:concat("- Hegyi (500m+): ", count($hegyi), " db"),
    "",
    "PÉLDÁK A HEGYI LÁDÁKRA (TOP 3):",
    for $h in $hegyi[position() <= 3]
    return fn:concat("  * ", $h/*:name, " (", $h/*:coordinates/*:altitude, " m)")
)

return fn:string-join($eredmeny_lista, "&#10;")