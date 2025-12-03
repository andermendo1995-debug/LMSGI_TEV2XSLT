<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="2.0">
<xsl:output method="html" doctype-system="about:legacy-compat" />
<xsl:template match='actividades'>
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
        
        <main>
          <xsl:variable name="mesVigente" select="substring(actividad/fechaHora, 6, 2)"/> <!--Alacenamos el valor del mes del elemento fechaHora en la variable que nombraremos con el nombre mesVigente-->
          <h1>Actividades del mes <xsl:value-of select="$mesVigente"/></h1> <!--Mostramos la variable generada -->
          <xsl:apply-templates select="actividad[substring(fechaHora, 6, 2)='11']"> <!--Filtramos para que solo nos devuelva los registros de Noviembre -->
          <xsl:sort select="fechaHora" order="descending"/>
          </xsl:apply-templates>
        </main>
        
        <footer>
          <address>&#169; Desarrollado por info@birt.eus</address>
        </footer>
      </body>
    </html>
</xsl:template>
  <xsl:template match="actividad">
    <xsl:variable name="numresp" select="count( responsables/responsable)"/> <!--Generamos una variable donde almacenaremos el conteo de los responsables por cada actividad-->
    <article class="actividades">
      <h4><xsl:value-of select="titulo"/> - <xsl:value-of select="$numresp"/> RESPONSABLES</h4> <!--Utilizamos la variable y mostramos su valor -->
      <h2>Fecha: <xsl:value-of select="substring(fechaHora, 1, 10)"/> </h2>
      <h2>Hora: <xsl:value-of select="substring(fechaHora, 12, 10)"/></h2>
      <h2>Lugar: <xsl:value-of select="@sala"/></h2>
      <ul>
        <xsl:apply-templates select="responsables/responsable"/> <!--Existe la posibilidad de que exista más de un responsable por actividad, tenemos que generar una plantilla para resolver este problema -->
      </ul>
    </article>
  </xsl:template>
  <xsl:template match="responsables/responsable">
    <li>
      <xsl:value-of select="nomresponsable"/> - <xsl:value-of select="email"/>
    </li>
  </xsl:template>
  <xsl:template match="text()"/> <!--Eliminamos ruidos textuales no deseados provinientes del xml-->
</xsl:stylesheet>
