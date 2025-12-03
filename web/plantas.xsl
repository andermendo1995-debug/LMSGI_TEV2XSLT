<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="2.0">
  <xsl:output method="html" doctype-system="about:legacy-compat" />
  <xsl:template match='plantas'>
    <html lang="es">
      
      <head>
        <link href="../css/estilo.css" rel="stylesheet" type="text/css" />
        <meta charset="utf-8"/>
        <meta name="description" content="Página principal" />
        <title>titulo de la web</title>
      </head>
      
      <body>
        <header>
          <img src= "../img/logotipo.png" alt= "Reservas" />
          <a href="zonas.xml">Zonas</a>
          <a href="plantas.xml">Plantas</a>
          <a href="actividades.xml">Actividades</a>
        </header>
        
        <main id="jardinbotanico">
          <h1>PLANTAS</h1>
          <xsl:apply-templates select= "planta"/>
        </main>
            
        <footer>
          <address>&#169; Desarrollado por info@birt.eus</address>
        </footer>
      </body>
    </html>
  </xsl:template>
  
  <xsl:template match="planta">
    <article class="articulo">
      <img class="imagen" 
           src="{concat('../img/', translate(translate(nombreComun, ' ', ''), 'í', 'i'), '.jpg')}" 
           alt="{nombre}"/> <!--Utilizamos el nombreComun para extraer las imagenes, pero debemos modificarlo, retiramos espacios y sustiuimos í por i (sino no nos encuentra el de la orquidea) -->
      <xsl:if test="luminosidad = 'Alta'"> <!--Creamos una condición para que muestre la imagen del sol cuando la luminosidad sea alta -->
        <img src="../img/Alta.png" class="alta-icono"/> 
        </xsl:if>
      <h2>
        <a href="{concat('https://es.wikipedia.org/wiki/', @familia)}" target="_blank">
          <xsl:value-of select="nombreComun"/>
        </a> 
        </h2> 
      <h3><xsl:value-of select="luminosidad"/></h3>
      </article>
    </xsl:template>
  <xsl:template match="text()"/> <!--Eliminamos ruidos textuales no deseados provinientes del xml-->
  </xsl:stylesheet>
