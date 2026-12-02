<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:marc="http://www.loc.gov/MARC21/slim"
  exclude-result-prefixes="marc">

<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes"/>

<xsl:template match="marc:record">

<div class="record">

  <!-- ========================= -->
  <!-- 245 - TÍTULO -->
  <!-- ========================= -->
  <xsl:if test="marc:datafield[@tag='245']">
    <h1 class="title">
      <xsl:for-each select="marc:datafield[@tag='245']">
        <xsl:value-of select="marc:subfield[@code='a']"/>
        <xsl:if test="marc:subfield[@code='b']">
          <xsl:text> : </xsl:text>
          <xsl:value-of select="marc:subfield[@code='b']"/>
        </xsl:if>
      </xsl:for-each>

      <!-- MOD: 351 $c replicado junto al título -->
      <xsl:if test="marc:datafield[@tag='351']/marc:subfield[@code='c']">
        <xsl:text> [</xsl:text>
        <xsl:value-of select="marc:datafield[@tag='351']/marc:subfield[@code='c']"/>
        <xsl:text>]</xsl:text>
      </xsl:if>
      <!-- FIN MOD -->

    </h1>
  </xsl:if>

<!-- ========================= -->
<!-- Tipo de material (desde 942 $c repetible) -->
<!-- ========================= -->

<xsl:if test="marc:datafield[@tag='942']/marc:subfield[@code='c']">

  <span class="results_summary type">

    <xsl:for-each select="marc:datafield[@tag='942']/marc:subfield[@code='c']">

      <!-- Texto limpio -->
      <xsl:variable name="materialTypeText" select="normalize-space(.)"/>

      <!-- Código famfamfam -->
      <xsl:variable name="materialTypeIcon">
        <xsl:choose>
          <xsl:when test="$materialTypeText='Libros, folletos y hojas impresas'">BK</xsl:when>
          <xsl:when test="$materialTypeText='Publicaciones seriadas'">SE</xsl:when>
          <xsl:when test="$materialTypeText='Material cartográfico'">MP</xsl:when>
          <xsl:when test="$materialTypeText='Grabaciones sonoras'">MU</xsl:when>
          <xsl:when test="$materialTypeText='Películas y videograbaciones'">VM</xsl:when>
          <xsl:when test="$materialTypeText='Soportes de computadora'">CF</xsl:when>
          <xsl:when test="$materialTypeText='Material de archivo'">MX</xsl:when>
          <xsl:otherwise>BK</xsl:otherwise>
        </xsl:choose>
      </xsl:variable>

      <xsl:choose>

        <!-- Primera línea -->
        <xsl:when test="position()=1">

          <span style="display:block;">
            <span class="label" style="display:inline-block; width:8.6em;">
  Tipo de material:
</span>
            <span style="display:inline-block;">

              <img>
                <xsl:attribute name="src">
                  <xsl:choose>
                    <xsl:when test="$materialTypeText='Biblioteca'">
                      <xsl:text>https://biblioteca.fundacionazara.org.ar/cgi-bin/koha/opac-retrieve-file.pl?id=c14ccd37e1f67794cd636ded67a1f5fb</xsl:text>
                    </xsl:when>
                    <xsl:when test="$materialTypeText='Manuscritos'">
                      <xsl:text>https://biblioteca.fundacionazara.org.ar/cgi-bin/koha/opac-retrieve-file.pl?id=50c9f122b32c54e4e3aff5041b066a4c</xsl:text>
                    </xsl:when>
                    <xsl:when test="$materialTypeText='Referencia'">
                      <xsl:text>https://biblioteca.fundacionazara.org.ar/cgi-bin/koha/opac-retrieve-file.pl?id=db878c4a2552dcfc07fad37b054255bc</xsl:text>
                    </xsl:when>
                    <xsl:when test="$materialTypeText='Tesis inéditas'">
                      <xsl:text>https://biblioteca.fundacionazara.org.ar/cgi-bin/koha/opac-retrieve-file.pl?id=c863c6bbd303ec29f1cac88fb583b596</xsl:text>
                    </xsl:when>
                    <xsl:otherwise>
                      <xsl:value-of select="concat('/opac-tmpl/lib/famfamfam/',$materialTypeIcon,'.png')"/>
                    </xsl:otherwise>
                  </xsl:choose>
                </xsl:attribute>

                <xsl:attribute name="alt">
                  <xsl:value-of select="$materialTypeText"/>
                </xsl:attribute>

                <xsl:attribute name="class">materialtype</xsl:attribute>
                <xsl:attribute name="style">vertical-align:middle; margin-right:4px;</xsl:attribute>
              </img>

              <span style="vertical-align:middle;">
                <xsl:value-of select="$materialTypeText"/>
              </span>

            </span>
          </span>

        </xsl:when>

        <!-- Líneas siguientes -->
        <xsl:otherwise>

          <span style="display:block;">
  <span class="label" style="display:inline-block; width:8.6em;"></span>

            <img>
              <xsl:attribute name="src">
                <xsl:choose>
                  <xsl:when test="$materialTypeText='Biblioteca'">
                    <xsl:text>https://kohaescolar.wordpress.com/wp-content/uploads/2026/02/library16x16.png</xsl:text>
                  </xsl:when>
                  <xsl:when test="$materialTypeText='Manuscritos'">
                    <xsl:text>https://kohaescolar.wordpress.com/wp-content/uploads/2026/02/manuscrito16x16.png</xsl:text>
                  </xsl:when>
                  <xsl:when test="$materialTypeText='Referencia'">
                    <xsl:text>https://kohaescolar.wordpress.com/wp-content/uploads/2026/02/reference16x16.png</xsl:text>
                  </xsl:when>
                  <xsl:when test="$materialTypeText='Tesis inéditas'">
                    <xsl:text>https://kohaescolar.wordpress.com/wp-content/uploads/2026/02/tesis16x16.png</xsl:text>
                  </xsl:when>
                  <xsl:otherwise>
                    <xsl:value-of select="concat('/opac-tmpl/lib/famfamfam/',$materialTypeIcon,'.png')"/>
                  </xsl:otherwise>
                </xsl:choose>
              </xsl:attribute>

              <xsl:attribute name="alt">
                <xsl:value-of select="$materialTypeText"/>
              </xsl:attribute>

              <xsl:attribute name="class">materialtype</xsl:attribute>
              <xsl:attribute name="style">vertical-align:middle; margin-right:4px;</xsl:attribute>
            </img>

            <span style="vertical-align:middle;">
              <xsl:value-of select="$materialTypeText"/>
            </span>

          </span>

        </xsl:otherwise>

      </xsl:choose>

    </xsl:for-each>

  </span>

</xsl:if>

<!-- ========================= -->
<!-- 100 / 110 - AUTOR PRINCIPAL -->
<!-- ========================= -->
<xsl:if test="marc:datafield[@tag='100'] or marc:datafield[@tag='110']">
  <span class="results_summary author h3">
    <span class="byAuthor">Por: </span>

    <xsl:for-each select="marc:datafield[@tag='100'] | marc:datafield[@tag='110']">

      <a>
        <xsl:attribute name="href">
          <xsl:text>/cgi-bin/koha/opac-search.pl?q=au:</xsl:text>
          <xsl:value-of select="marc:subfield[@code='a']"/>
        </xsl:attribute>
        <xsl:value-of select="marc:subfield[@code='a']"/>
      </a>

      <xsl:if test="marc:subfield[@code='e']">
        <xsl:text> [</xsl:text>
        <xsl:value-of select="marc:subfield[@code='e']"/>
        <xsl:text>]</xsl:text>
      </xsl:if>

      <xsl:if test="position() != last()"> ; </xsl:if>

    </xsl:for-each>

  </span>
</xsl:if>

  <!-- ========================= -->
  <!-- 700 - COLABORADORES -->
  <!-- ========================= -->
  <xsl:if test="marc:datafield[@tag='700']">
    <span class="results_summary author h3">
      Colaborador(es):
      <xsl:for-each select="marc:datafield[@tag='700']">
        <xsl:text> </xsl:text>
        <a>
          <xsl:attribute name="href">
            <xsl:text>/cgi-bin/koha/opac-search.pl?q=au:</xsl:text>
            <xsl:value-of select="marc:subfield[@code='a']"/>
          </xsl:attribute>
          <xsl:value-of select="marc:subfield[@code='a']"/>
        </a>
        <xsl:if test="marc:subfield[@code='e']">
          <xsl:text> [</xsl:text>
          <xsl:value-of select="marc:subfield[@code='e']"/>
          <xsl:text>]</xsl:text>
        </xsl:if>
        <xsl:if test="position() != last()">; </xsl:if>
      </xsl:for-each>
    </span>
  </xsl:if>

  <!-- ========================= -->
  <!-- 255 - CARTOGRAPHIC DATA -->
  <!-- ========================= -->
  <xsl:if test="marc:datafield[@tag='255']">
    <span class="results_summary cartographic_data">
      <span class="label">Datos cartográficos: </span>
      <xsl:for-each select="marc:datafield[@tag='255']">
        <xsl:value-of select="marc:subfield[@code='a']"/>
        <xsl:if test="marc:subfield[@code='b']">
          <xsl:text> </xsl:text>
          <xsl:value-of select="marc:subfield[@code='b']"/>
        </xsl:if>
        <xsl:if test="marc:subfield[@code='c']">
          <xsl:text> </xsl:text>
          <xsl:value-of select="marc:subfield[@code='c']"/>
        </xsl:if>
      </xsl:for-each>
    </span>
  </xsl:if>

  <!-- ========================= -->
  <!-- 260 - PUBLICACIÓN -->
  <!-- ========================= -->
  <xsl:if test="marc:datafield[@tag='260']">
    <span class="results_summary publication">
      <span class="label">Publicación: </span>
      <xsl:for-each select="marc:datafield[@tag='260']">

        <xsl:if test="marc:subfield[@code='a']">
          <xsl:value-of select="marc:subfield[@code='a']"/>
        </xsl:if>

        <xsl:if test="marc:subfield[@code='b']">
          <xsl:text> : </xsl:text>
          <xsl:value-of select="marc:subfield[@code='b']"/>
        </xsl:if>

        <xsl:if test="marc:subfield[@code='c']">
          <xsl:text>, </xsl:text>
          <xsl:value-of select="marc:subfield[@code='c']"/>
        </xsl:if>

        <xsl:if test="position() != last()"> ; </xsl:if>

      </xsl:for-each>
    </span>
  </xsl:if>

<!-- ========================= -->
<!-- 264 - PUBLICACIÓN / PRODUCCIÓN / DISTRIBUCIÓN -->
<!-- ========================= -->
<xsl:if test="marc:datafield[@tag='264']">
  <span class="results_summary publication">
    <span class="label">Publicación: </span>
    <xsl:for-each select="marc:datafield[@tag='264']">

      <xsl:if test="marc:subfield[@code='a']">
        <xsl:value-of select="marc:subfield[@code='a']"/>
      </xsl:if>

      <xsl:if test="marc:subfield[@code='b']">
        <xsl:if test="marc:subfield[@code='a']">
          <xsl:text> : </xsl:text>
        </xsl:if>
        <xsl:value-of select="marc:subfield[@code='b']"/>
      </xsl:if>

      <xsl:if test="marc:subfield[@code='c']">
        <xsl:choose>
          <xsl:when test="marc:subfield[@code='a'] or marc:subfield[@code='b']">
            <xsl:text>, </xsl:text>
          </xsl:when>
          <!-- si no hay a ni b, no se imprime coma -->
        </xsl:choose>
        <xsl:value-of select="marc:subfield[@code='c']"/>
      </xsl:if>

      <xsl:if test="position() != last()"> ; </xsl:if>

    </xsl:for-each>
  </span>
</xsl:if>

  <!-- ========================= -->
  <!-- 362 - FECHAS DE PUBLICACIÓN / DESIGNACIÓN DE SECUENCIA -->
  <!-- ========================= -->
  <xsl:if test="marc:datafield[@tag='362']">
    <span class="results_summary dates_of_publication">
      <span class="label">Fechas de publicación: </span>
      <xsl:for-each select="marc:datafield[@tag='362']">

        <!-- Se usa $a si existe (formateado); si no, $z (nota sin formato) -->
        <xsl:choose>
          <xsl:when test="marc:subfield[@code='a']">
            <xsl:value-of select="marc:subfield[@code='a']"/>
          </xsl:when>
          <xsl:otherwise>
            <xsl:value-of select="marc:subfield[@code='z']"/>
          </xsl:otherwise>
        </xsl:choose>

        <xsl:if test="position() != last()"> ; </xsl:if>

      </xsl:for-each>
    </span>
  </xsl:if>

  <!-- ========================= -->
  <!-- 310 - PERIODICIDAD ACTUAL -->
  <!-- ========================= -->
  <xsl:if test="marc:datafield[@tag='310']/marc:subfield[@code='a']">
    <span class="results_summary current_frequency">
      <span class="label">Periodicidad: </span>
      <xsl:for-each select="marc:datafield[@tag='310']">
        <xsl:value-of select="marc:subfield[@code='a']"/>
        <xsl:if test="marc:subfield[@code='b']">
          <xsl:text> </xsl:text>
          <xsl:value-of select="marc:subfield[@code='b']"/>
        </xsl:if>
        <xsl:if test="position() != last()"> ; </xsl:if>
      </xsl:for-each>
    </span>
  </xsl:if>

  <!-- ========================= -->
  <!-- 022 - ISSN -->
  <!-- ========================= -->
  <xsl:if test="marc:datafield[@tag='022']/marc:subfield[@code='a']">
    <span class="results_summary issn">
      <span class="label">ISSN: </span>
      <xsl:for-each select="marc:datafield[@tag='022']/marc:subfield[@code='a']">
        <xsl:value-of select="."/>
        <xsl:if test="position() != last()"> ; </xsl:if>
      </xsl:for-each>
    </span>
  </xsl:if>

  <!-- 022 $z - ISSN cancelado -->
  <xsl:if test="marc:datafield[@tag='022']/marc:subfield[@code='z']">
    <span class="results_summary issn_cancelled">
      <span class="label">ISSN cancelado: </span>
      <xsl:for-each select="marc:datafield[@tag='022']/marc:subfield[@code='z']">
        <xsl:value-of select="."/>
        <xsl:if test="position() != last()"> ; </xsl:if>
      </xsl:for-each>
    </span>
  </xsl:if>

  <!-- ========================= -->
  <!-- 300 - DESCRIPCIÓN -->
  <!-- ========================= -->
  <xsl:if test="marc:datafield[@tag='300']">
    <span class="results_summary description">
      <span class="label">Descripción: </span>
      <xsl:for-each select="marc:datafield[@tag='300']">
        <xsl:value-of select="marc:subfield[@code='a']"/>
        <xsl:if test="marc:subfield[@code='b']">
          <xsl:text> </xsl:text>
          <xsl:value-of select="marc:subfield[@code='b']"/>
        </xsl:if>
        <xsl:if test="marc:subfield[@code='c']">
          <xsl:text> </xsl:text>
          <xsl:value-of select="marc:subfield[@code='c']"/>
        </xsl:if>
        <xsl:if test="marc:subfield[@code='e']">
          <xsl:text> </xsl:text>
          <xsl:value-of select="marc:subfield[@code='e']"/>
        </xsl:if>
        <xsl:if test="marc:subfield[@code='f']">
          <xsl:text> </xsl:text>
          <xsl:value-of select="marc:subfield[@code='f']"/>
        </xsl:if>
      </xsl:for-each>
    </span>
  </xsl:if>

  <!-- ========================= -->
  <!-- 490 - MENCIÓN DE SERIE -->
  <!-- Formato ISBD: Título de la serie, ISSN ; numeración -->
  <!-- Varias ocurrencias separadas por " | " -->
  <!-- ========================= -->
  <xsl:if test="marc:datafield[@tag='490']/marc:subfield[@code='a']">
    <span class="results_summary series">
      <span class="label">Serie: </span>
      <xsl:for-each select="marc:datafield[@tag='490'][marc:subfield[@code='a']]">

        <xsl:for-each select="marc:subfield[@code='a']">
          <xsl:value-of select="."/>
          <xsl:if test="position() != last()"><xsl:text>. </xsl:text></xsl:if>
        </xsl:for-each>

        <!-- $x ISSN de la serie -->
        <xsl:if test="marc:subfield[@code='x']">
          <xsl:text>, ISSN </xsl:text>
          <xsl:value-of select="marc:subfield[@code='x'][1]"/>
        </xsl:if>

        <!-- $v numeración -->
        <xsl:if test="marc:subfield[@code='v']">
          <xsl:text> ; </xsl:text>
          <xsl:value-of select="marc:subfield[@code='v'][1]"/>
        </xsl:if>

        <xsl:if test="position() != last()"><xsl:text> | </xsl:text></xsl:if>
      </xsl:for-each>
    </span>
  </xsl:if>

  <!-- ========================= -->
  <!-- CAMPOS ARCHIVÍSTICOS -->
  <!-- ========================= -->

  <!-- 351 $a - Organización archivística -->
  <xsl:if test="marc:datafield[@tag='351']/marc:subfield[@code='a']">
    <span class="results_summary archival_organization">
      <span class="label">Organización archivística: </span>
      <xsl:for-each select="marc:datafield[@tag='351']/marc:subfield[@code='a']">
        <xsl:value-of select="."/>
        <xsl:if test="position() != last()"> ; </xsl:if>
      </xsl:for-each>
    </span>
  </xsl:if>

  <!-- 351 $c - Nivel de descripción -->
  <xsl:if test="marc:datafield[@tag='351']/marc:subfield[@code='c']">
    <span class="results_summary archival_level">
      <span class="label">Nivel de descripción: </span>
      <xsl:for-each select="marc:datafield[@tag='351']/marc:subfield[@code='c']">
        <xsl:value-of select="."/>
        <xsl:if test="position() != last()"> ; </xsl:if>
      </xsl:for-each>
    </span>
  </xsl:if>

  <!-- 500 $a - Notas -->
  <xsl:if test="marc:datafield[@tag='500']/marc:subfield[@code='a']">
    <span class="results_summary notes">
      <span class="label">Notas: </span>
      <xsl:for-each select="marc:datafield[@tag='500']/marc:subfield[@code='a']">
        <xsl:value-of select="."/>
        <xsl:if test="position() != last()"> ; </xsl:if>
      </xsl:for-each>
    </span>
  </xsl:if>

  <!-- ========================= -->
  <!-- 505 - NOTA DE CONTENIDO -->
  <!-- ========================= -->
  <xsl:if test="marc:datafield[@tag='505']/marc:subfield">
    <span class="results_summary contents">
      <span class="label">Contenido: </span>
      <xsl:for-each select="marc:datafield[@tag='505']">
        <xsl:for-each select="marc:subfield">
          <xsl:value-of select="."/>
          <xsl:if test="position() != last()">
            <xsl:text> </xsl:text>
          </xsl:if>
        </xsl:for-each>
        <xsl:if test="position() != last()"> ; </xsl:if>
      </xsl:for-each>
    </span>
  </xsl:if>

  <!-- 520 $a - Resumen -->
  <xsl:if test="marc:datafield[@tag='520']/marc:subfield[@code='a']">
    <span class="results_summary scopecontent">
      <span class="label">Resumen: </span>
      <xsl:for-each select="marc:datafield[@tag='520']/marc:subfield[@code='a']">
        <xsl:value-of select="."/>
        <xsl:if test="position() != last()"> ; </xsl:if>
      </xsl:for-each>
    </span>
  </xsl:if>

  <!-- 540 $a - Condiciones de acceso y reproducción -->
  <xsl:if test="marc:datafield[@tag='540']/marc:subfield[@code='a']">
    <span class="results_summary access_conditions">
      <span class="label">Condiciones de acceso y reproducción: </span>
      <xsl:for-each select="marc:datafield[@tag='540']/marc:subfield[@code='a']">
        <xsl:value-of select="."/>
        <xsl:if test="position() != last()"> ; </xsl:if>
      </xsl:for-each>
    </span>
  </xsl:if>

  <!-- 545 $a - Historia institucional / Reseña biográfica -->
  <xsl:if test="marc:datafield[@tag='545']/marc:subfield[@code='a']">
    <span class="results_summary bioghist">
      <span class="label">Historia institucional / Reseña biográfica: </span>
      <xsl:for-each select="marc:datafield[@tag='545']/marc:subfield[@code='a']">
        <xsl:value-of select="."/>
        <xsl:if test="position() != last()"> ; </xsl:if>
      </xsl:for-each>
    </span>
  </xsl:if>

  <!-- 546 $a - Lengua(s) y escritura(s) de los documentos -->
  <xsl:if test="marc:datafield[@tag='546']/marc:subfield[@code='a']">
    <span class="results_summary language_notes">
      <span class="label">Lengua(s) y escritura(s) de los documentos: </span>
      <xsl:for-each select="marc:datafield[@tag='546']/marc:subfield[@code='a']">
        <xsl:value-of select="."/>
        <xsl:if test="position() != last()"> ; </xsl:if>
      </xsl:for-each>
    </span>
  </xsl:if>

  <!-- 561 $a - Historia archivística -->
  <xsl:if test="marc:datafield[@tag='561']/marc:subfield[@code='a']">
    <span class="results_summary custodial_history">
      <span class="label">Historia archivística: </span>
      <xsl:for-each select="marc:datafield[@tag='561']/marc:subfield[@code='a']">
        <xsl:value-of select="."/>
        <xsl:if test="position() != last()"> ; </xsl:if>
      </xsl:for-each>
    </span>
  </xsl:if>

  <!-- 583 $l - Condiciones físicas del material -->
  <xsl:if test="marc:datafield[@tag='583']/marc:subfield[@code='l']">
    <span class="results_summary physical_condition">
      <span class="label">Condiciones físicas del material: </span>
      <xsl:for-each select="marc:datafield[@tag='583']/marc:subfield[@code='l']">
        <xsl:value-of select="."/>
        <xsl:if test="position() != last()"> ; </xsl:if>
      </xsl:for-each>
    </span>
  </xsl:if>

  <!-- ========================= -->
  <!-- 6XX - MATERIAS -->
  <!-- ========================= -->
  <xsl:if test="marc:datafield[starts-with(@tag,'6') and not(@tag='655')]">
    <span class="results_summary subjects">
      <span class="label">Tema(s): </span>
      <xsl:for-each select="marc:datafield[starts-with(@tag,'6') and not(@tag='655')]">
        <a>
          <xsl:attribute name="href">
            <xsl:text>/cgi-bin/koha/opac-search.pl?q=su:</xsl:text>
            <xsl:value-of select="marc:subfield[@code='a']"/>
          </xsl:attribute>
          <xsl:value-of select="marc:subfield[@code='a']"/>
        </a>
        <xsl:if test="position() != last()"> ; </xsl:if>
      </xsl:for-each>
    </span>
  </xsl:if>

  <!-- ========================= -->
  <!-- 655 - GÉNERO / FORMA -->
  <!-- ========================= -->
  <xsl:if test="marc:datafield[@tag='655']">
    <span class="results_summary genre">
      <span class="label">Género/Forma: </span>
      <xsl:for-each select="marc:datafield[@tag='655']">
        <xsl:value-of select="marc:subfield[@code='a']"/>
        <xsl:if test="position() != last()"> ; </xsl:if>
      </xsl:for-each>
    </span>
  </xsl:if>

<!-- ========================= -->
<!-- 773 - EN (documento contenedor) -->
<!-- ========================= -->
<xsl:if test="marc:datafield[@tag='773']">
  <span class="results_summary host_item">

    <xsl:for-each select="marc:datafield[@tag='773']">

      <!-- Rótulo -->
      <span class="label">En: </span>

      <!-- AUTOR ($a) -->
      <xsl:if test="marc:subfield[@code='a']">
        <a>
          <xsl:attribute name="href">
            <xsl:text>/cgi-bin/koha/opac-search.pl?q=au:"</xsl:text>
            <xsl:value-of select="marc:subfield[@code='a']"/>
            <xsl:text>"</xsl:text>
          </xsl:attribute>
          <xsl:value-of select="marc:subfield[@code='a']"/>
        </a>
      </xsl:if>

      <!-- separador -->
      <xsl:if test="marc:subfield[@code='a'] and marc:subfield[@code='t']">
        <xsl:text> — </xsl:text>
      </xsl:if>

      <!-- TÍTULO ($t) -->
      <xsl:choose>

        <!-- con enlace si hay $w -->
        <xsl:when test="marc:subfield[@code='w'] and marc:subfield[@code='t']">
          <a>
            <xsl:attribute name="href">
              <xsl:text>/cgi-bin/koha/opac-search.pl?q=Control-number:</xsl:text>

              <xsl:choose>
                <xsl:when test="contains(marc:subfield[@code='w'],')')">
                  <xsl:value-of select="substring-after(marc:subfield[@code='w'],')')"/>
                </xsl:when>
                <xsl:otherwise>
                  <xsl:value-of select="marc:subfield[@code='w']"/>
                </xsl:otherwise>
              </xsl:choose>

            </xsl:attribute>

            <xsl:value-of select="marc:subfield[@code='t']"/>
          </a>
        </xsl:when>

        <!-- sin enlace -->
        <xsl:otherwise>
          <xsl:if test="marc:subfield[@code='t']">
            <xsl:value-of select="marc:subfield[@code='t']"/>
          </xsl:if>
        </xsl:otherwise>

      </xsl:choose>

      <!-- $d fuera del enlace -->
      <xsl:if test="marc:subfield[@code='d']">
        <xsl:text> (</xsl:text>
        <xsl:value-of select="marc:subfield[@code='d']"/>
        <xsl:text>)</xsl:text>
      </xsl:if>

      <xsl:if test="position() != last()"> ; </xsl:if>

    </xsl:for-each>

  </span>
</xsl:if>

<!-- ========================= -->
<!-- 774 - RELACIÓN DOCUMENTAL -->
<!-- ========================= -->
<xsl:if test="marc:datafield[@tag='774'][marc:subfield[@code='a'] or marc:subfield[@code='t'] or marc:subfield[@code='d']]">
  <span class="results_summary related_document">

    <xsl:for-each select="marc:datafield[@tag='774']">

      <!-- Rótulo fijo -->
      <span class="label">
        <xsl:text>Incluye: </xsl:text>
      </span>

      <!-- AUTOR ($a) -->
      <xsl:if test="marc:subfield[@code='a']">
        <a>
          <xsl:attribute name="href">
            <xsl:text>/cgi-bin/koha/opac-search.pl?q=au:"</xsl:text>
            <xsl:value-of select="marc:subfield[@code='a']"/>
            <xsl:text>"</xsl:text>
          </xsl:attribute>
          <xsl:value-of select="marc:subfield[@code='a']"/>
        </a>
      </xsl:if>

      <!-- separador -->
      <xsl:if test="marc:subfield[@code='a'] and marc:subfield[@code='t']">
        <xsl:text> — </xsl:text>
      </xsl:if>

      <!-- TÍTULO ($t) -->
      <xsl:choose>

        <!-- con enlace si hay $w -->
        <xsl:when test="marc:subfield[@code='w'] and marc:subfield[@code='t']">
          <a>
            <xsl:attribute name="href">
              <xsl:text>/cgi-bin/koha/opac-search.pl?q=Control-number:</xsl:text>
              <xsl:choose>
                <xsl:when test="contains(marc:subfield[@code='w'],')')">
                  <xsl:value-of select="substring-after(marc:subfield[@code='w'],')')"/>
                </xsl:when>
                <xsl:otherwise>
                  <xsl:value-of select="marc:subfield[@code='w']"/>
                </xsl:otherwise>
              </xsl:choose>
            </xsl:attribute>

            <xsl:value-of select="marc:subfield[@code='t']"/>
          </a>
        </xsl:when>

        <!-- sin enlace -->
        <xsl:otherwise>
          <xsl:if test="marc:subfield[@code='t']">
            <xsl:value-of select="marc:subfield[@code='t']"/>
          </xsl:if>
        </xsl:otherwise>

      </xsl:choose>

      <!-- 🔥 NUEVO: $d fuera del enlace -->
      <xsl:if test="marc:subfield[@code='d']">
        <xsl:text> (</xsl:text>
        <xsl:value-of select="marc:subfield[@code='d']"/>
        <xsl:text>)</xsl:text>
      </xsl:if>

      <xsl:if test="position() != last()"> ; </xsl:if>

    </xsl:for-each>

  </span>
</xsl:if>

<!-- ========================= -->
<!-- 856 - RECURSOS EN LÍNEA -->
<!-- ========================= -->
<xsl:if test="marc:datafield[@tag='856']">
  <span class="results_summary online_resources">
    <span class="label">Recurso en línea: </span>
    <xsl:for-each select="marc:datafield[@tag='856']">
      <a>
        <xsl:attribute name="href">
          <xsl:value-of select="marc:subfield[@code='u']"/>
        </xsl:attribute>
        <xsl:choose>
          <xsl:when test="marc:subfield[@code='y']">
            <xsl:value-of select="marc:subfield[@code='y']"/>
          </xsl:when>
          <xsl:otherwise>Acceso en línea</xsl:otherwise>
        </xsl:choose>
      </a>

      <!-- agregado: 856 $q -->
      <xsl:if test="marc:subfield[@code='q']">
        <xsl:text> (</xsl:text>
        <xsl:value-of select="marc:subfield[@code='q']"/>
        <xsl:text>)</xsl:text>
      </xsl:if>

<!-- agregado: 856 $z - nota pública, entre paréntesis a la derecha del enlace -->
<xsl:if test="marc:subfield[@code='z']">
  <xsl:text> (</xsl:text>
  <xsl:for-each select="marc:subfield[@code='z']">
    <xsl:value-of select="."/>
    <xsl:if test="position() != last()"><xsl:text>; </xsl:text></xsl:if>
  </xsl:for-each>
  <xsl:text>)</xsl:text>
</xsl:if>

      <xsl:if test="position() != last()"> ; </xsl:if>
    </xsl:for-each>
  </span>
</xsl:if>

  <!-- ========================= -->
  <!-- 024 $a - Código de referencia -->
  <!-- ========================= -->
  <xsl:if test="marc:datafield[@tag='024']/marc:subfield[@code='a']">
    <span class="results_summary reference_code">
      <span class="label">Código de referencia: </span>
      <xsl:for-each select="marc:datafield[@tag='024']/marc:subfield[@code='a']">
        <xsl:value-of select="."/>
        <xsl:if test="position() != last()"> ; </xsl:if>
      </xsl:for-each>
    </span>
  </xsl:if>

</div>

<!-- Campo 003: Identificador del número de control -->
<xsl:if test="marc:controlfield[@tag='003']">
  <span id="azara-control-003" style="display:none;">
    <span class="label">003: </span>
    <xsl:value-of select="marc:controlfield[@tag='003']"/>
  </span>
</xsl:if>

</xsl:template>
</xsl:stylesheet>
