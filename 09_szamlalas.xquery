(: 
  9. lekérzdezés
  A ládák száma, külön kiemelve a legfrissebbeket.
  Ez lényegében a $hatar_datum változóban deklarált dátumnál újabbakat jelenti. 
:)

xquery version "3.1";

declare namespace output = "http://www.w3.org/2010/xslt-xquery-serialization";
declare option output:method "text";

let $adatok := doc("adatok.xml")//*:cache
let $osszes := count($adatok)

(: Határdátum :)
let $hatar_datum := xs:date("2010-01-01")

let $friss_ladak := $adatok[
    let $datum_szoveg := substring(normalize-space(string(*:dates/*:rejtve)), 1, 10)
    return 
        if ($datum_szoveg castable as xs:date) 
        then xs:date($datum_szoveg) >= $hatar_datum 
        else false()
]
let $friss_db := count($friss_ladak)

let $eredmeny := (
    "LÁDA SZÁMLÁLÁSI JELENTÉS",
    "------------------------",
    concat("Összes geoláda a fájlban: ", $osszes, " db"),
    concat("Ebből ", $hatar_datum, " után rejtett: ", $friss_db, " db"),
    concat("Az új ládák aránya: ", round(($friss_db div $osszes) * 100, 2), "%")
)

return string-join($eredmeny, "&#10;")