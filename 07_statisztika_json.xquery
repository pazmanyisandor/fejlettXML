(: 
  7. lekérdezés
  Összefoglaló statisztika a geoládákról JSON formátumban.
:)

xquery version "3.1";

declare namespace output = "http://www.w3.org/2010/xslt-xquery-serialization";
declare option output:method "text";

let $adatok := doc("adatok.xml")//*:cache

let $statisztika_objektum := map {
    "lekerdezes_ideje": string(current-dateTime()),
    "osszes_lada_szama": count($adatok),
    "magassagi_statisztika": map {
        "atlagos_magassag": round(avg($adatok//*:altitude), 2),
        "legmagasabb_pont": max($adatok//*:altitude)
    },
    "foldrajzi_szelsoertekek": map {
        "legeszakibb_pont": max($adatok//*:lat),
        "legdelibb_pont": min($adatok//*:lat)
    },
    "allapot_szerinti_megoszlas": map {
        "keresheto_ladak": count($adatok[*:status/@id = "1"]),
        "beteg_vagy_megszunt": count($adatok[*:status/@id != "1"])
    }
}

return serialize($statisztika_objektum, map { "method": "json", "indent": true() })