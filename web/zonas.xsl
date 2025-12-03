<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="2.0">
  <xsl:output method="html" doctype-system="about:legacy-compat" />
  <xsl:template match='zonas'>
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
          <h1>ZONAS</h1>
          <table>
            <tr>
              <th>ZONA</th>
              <th>Ubicación</th>
              <th>Horario</th>
            </tr>
            <!-- Seleccionamos las zonas que queremos mostrar y les aplicamos la plantilla -->
            <!-- No podemos usar <= 10 porque las fechas nos dan problemas hay una con formato H:MM y el resto es HH:MM extraemos lo que tenemos a la izquierda de : -->
            <xsl:apply-templates select="zona[
                number(substring-before(horarioapertura, ':')) &lt;= 10 
              ]" />
          </table>			
        </main>
        <footer>
          <address>&#169; Desarrollado por info@birt.eus</address>
        </footer>
      </body>
    </html>
  </xsl:template>
  <!-- Formateamos las zonas -->
  <xsl:template match="zona">
    <tr>
      <td><xsl:value-of select='nombre'/></td>
      <td>
        <!--Mostramos la ubicación y utilizamos choose para darle la clase azul a las ubicaciones que contengan Exterior -->
        <xsl:choose>
          <xsl:when test = "contains(ubicacion,'Exterior')">
            <span class="azul">
              <xsl:value-of select='ubicacion' />
            </span>
          </xsl:when>
          <xsl:otherwise>
            <xsl:value-of select='ubicacion' />
          </xsl:otherwise>
        </xsl:choose>
      </td>
      <td><xsl:value-of select='horarioapertura'/>-<xsl:value-of select='horariocierre'/></td>
    </tr>
  </xsl:template>
  <xsl:template match="text()"/> <!--Eliminamos ruidos textuales no deseados provinientes del xml-->
</xsl:stylesheet>
