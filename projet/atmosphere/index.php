<?php
    //Definition du contexte comme webetu utilise un proxy
    // $opts = array('http' => array('proxy'=> 'tcp://127.0.0.1:8080', 'request_fulluri'=> true), 'ssl' => array( 'verify_peer' => false, 'verify_peer_name' => false));
    // $context = stream_context_create($opts);

    $ip = $_SERVER['REMOTE_ADDR'];

    //localisation de l'ip ou de l'iut si l'ip n'est pas sur Nancy
    $loc = file_get_contents("https://ipapi.co/$ip/xml");
    $localisation = simplexml_load_string($loc);
    if($localisation->city != 'Nancy') {    //on recupere la position de l'iut car l'ip n'est pas sur nancy
        $locIut = file_get_contents("https://data.geopf.fr/geocodage/search?q=2+ter+boulevard+Charlemagne+54000+Nancy");
        $localisation = json_decode($locIut);
        $lat   = $localisation->features[0]->geometry->coordinates[1];
        $longi = $localisation->features[0]->geometry->coordinates[0];
        
    }else {     //Ip bien sur nancy on regarde la meteo par rapport à sa position
        $lat = $localisation->latitude;
        $longi = $localisation->longitude;
    }

    $urlMeteo = "https://www.infoclimat.fr/public-api/gfs/xml?_ll=".$lat.",".$longi."&_auth=ARsDFFIsBCZRfFtsD3lSe1Q8ADUPeVRzBHgFZgtuAH1UMQNgUTNcPlU5VClSfVZkUn8AYVxmVW0Eb1I2WylSLgFgA25SNwRuUT1bPw83UnlUeAB9DzFUcwR4BWMLYwBhVCkDb1EzXCBVOFQoUmNWZlJnAH9cfFVsBGRSPVs1UjEBZwNkUjIEYVE6WyYPIFJjVGUAZg9mVD4EbwVhCzMAMFQzA2JRMlw5VThUKFJiVmtSZQBpXGtVbwRlUjVbKVIuARsDFFIsBCZRfFtsD3lSe1QyAD4PZA%3D%3D&_c=19f3aa7d766b6ba91191c8be71dd1ab2";
    $meteoXML = simplexml_load_string(file_get_contents($urlMeteo));
    $meteoXSL = new DOMDocument();
    $meteoXSL->load('meteo.xsl');


    $xslt = new XSLTProcessor();
    $xslt->importStylesheet($meteoXSL);
    $fragment = $xslt->transformToXML($meteoXML);
    

?>

<!DOCTYPE html>
<html lang="fr">
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Atmosphere</title>
    </head>
    <body>
        <?php echo $fragment?>
        
    </body>
</html>