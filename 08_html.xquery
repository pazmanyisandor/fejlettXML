(: 
  8. lekérdezés
  HTML5 táblázat generálása a Pest megyei geoládákról.
  Bootstrapot használ a szebb megjelenítés céljából, illetve a Google Mapssel megnyitható linket biztosít.
:)

xquery version "3.1";

declare namespace output = "http://www.w3.org/2010/xslt-xquery-serialization";

declare option output:method "html";
declare option output:html-version "5.0";
declare option output:indent "yes";

let $doc := doc("adatok.xml"),
    $caches := $doc//cache
return
    <html lang="hu">
        <head>
            <title>Pest megyei Geoládák</title>
            <meta charset="UTF-8"/>
            <link rel="stylesheet" 
                  href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"></link>
        </head>
        
        <body class="container mt-5">
            <h1 class="mb-4">Geoládák listája (Pest megye)</h1>
            
            <table class="table table-striped table-hover table-bordered">
                <thead class="table-dark">
                    <tr>
                        <th>#</th>
                        <th>Név</th>
                        <th>Típus</th>
                        <th>Státusz</th>
                        <th>Tulajdonos</th>
                        <th>Térkép</th>
                    </tr>
                </thead>
                <tbody>
                    {
                        for $cache in $caches
                        let $lat := $cache/coordinates/lat,
                            $lon := $cache/coordinates/lon,
                            $status := $cache/status
                        order by $cache/name => fn:lower-case()
                        count $i
                        return
                            <tr>
                                <td>{$i}</td>
                                <td>{string($cache/name)}</td>
                                <td>{string($cache/type)}</td>
                                <td>
                                    <span class="badge {if ($status/@id = '1') then 'bg-success' else 'bg-danger'}">
                                        {string($status)}
                                    </span>
                                </td>
                                <td>{string($cache/owner)}</td>
                                <td>
                                    <a href="{fn:concat('https://www.google.com/maps?q=', $lat, ',', $lon)}" 
                                       target="_blank" 
                                       class="btn btn-sm btn-outline-primary">
                                        Megnyitás
                                    </a>
                                </td>
                            </tr>
                    }
                </tbody>
            </table>
            
            <footer class="mt-4 text-muted">
                Generálva: {current-dateTime()}
            </footer>
        </body>
    </html>