(: 
  6. lekérdezés
  A geoládák listáját állítja elő JSON formátumban.
:)

xquery version "3.1";

declare namespace output = "http://www.w3.org/2010/xslt-xquery-serialization";
declare option output:method "text";

let $json_objektum := array {
    for $cache in doc("adatok.xml")//*:cache
    return map {
        "nev": string($cache/*:name),
        "koordinatak": map {
            "lat": number($cache/*:coordinates/*:lat),
            "lon": number($cache/*:coordinates/*:lon)
        },
        "tipus": string($cache/*:type)
    }
}

return serialize($json_objektum, map { "method": "json", "indent": true() })