(: 
  2. lekérdezés: 
  Szűrés Nyugat-Magyarországra (lon < 19.0) a geoládák között és rendezés nyugatról keletre.
  Az eredményt a nyugat_magyarorszag.xsd alapján validált.
:)

xquery version "3.1";

import schema default element namespace "" at "nyugat_magyarorszag.xsd";

let $source := doc("adatok.xml")/geocaching_data
let $filtered_and_sorted := 
    <geocaching_data>
        <generated_at>{current-dateTime()}</generated_at>
        <caches>
            {
                for $c in $source//cache
                let $lon_val := xs:decimal($c/coordinates/lon)
                
                where $lon_val < 19.0
                
                order by $lon_val ascending
                return 
                <cache id="{$c/@id}">
                    <name>{string($c/name)}</name>
                    <type>{string($c/type)}</type>
                    <status>{string($c/status)}</status>
                    <owner>{string($c/owner)}</owner>
                    <coordinates>
                        <lat>{$c/coordinates/lat/text()}</lat>
                        <lon>{$c/coordinates/lon/text()}</lon>
                        <altitude>{$c/coordinates/altitude/text()}</altitude>
                    </coordinates>
                </cache>
            }
        </caches>
    </geocaching_data>

return validate { $filtered_and_sorted }