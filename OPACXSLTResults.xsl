<?xml version="1.0" encoding="UTF-8"?>
<!--
  =========================================================
  OPACXSLTResultsDisplay – Fundación Azara (Koha 25.05)

  Usa la hoja de resultados estándar de Koha (la que ya usa el
  OPAC en español) y solo reemplaza "Tipo de material:" para que
  muestre el mismo término e ícono que la ficha
  (OPACXSLTDetailsDisplay): el texto del 942 $c, repetible.

  Además:
  - 264 con el mismo formato y rótulo que la ficha
    ("Fecha:" para AR-BaFAA, "Publicación:" para el resto).
  - No muestra "Recursos en línea:" (856).

  Todo lo demás (autores, disponibilidad, etc.) sale igual que
  con la opción "default", y se actualiza solo con Koha.

  >>> Si Koha está instalado en otra ruta o con otro idioma,
  >>> corregir la ruta del xsl:import de abajo.
  =========================================================
-->
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:marc="http://www.loc.gov/MARC21/slim"
  xmlns:items="http://www.koha-community.org/items"
  xmlns:exsl="http://exslt.org/common"
  exclude-result-prefixes="marc items exsl"
  extension-element-prefixes="exsl">

  <xsl:import href="/usr/share/koha/opac/htdocs/opac-tmpl/bootstrap/es-ES/xslt/MARC21slim2OPACResults.xsl"/>

  <xsl:output method="html" indent="yes" omit-xml-declaration="yes" encoding="UTF-8"/>

  <!-- =========================================================
       Cada resultado: se genera con la hoja estándar y luego se
       recorre copiando todo, salvo "Tipo de material".
       ========================================================= -->
  <xsl:template match="marc:record">
    <xsl:variable name="rec" select="."/>
    <xsl:variable name="original">
      <xsl:apply-imports/>
    </xsl:variable>
    <xsl:apply-templates select="exsl:node-set($original)/node()" mode="azara">
      <xsl:with-param name="rec" select="$rec"/>
    </xsl:apply-templates>
  </xsl:template>

  <!-- Copia sin cambios -->
  <xsl:template match="@*|node()" mode="azara">
    <xsl:param name="rec"/>
    <xsl:copy>
      <xsl:apply-templates select="@*|node()" mode="azara">
        <xsl:with-param name="rec" select="$rec"/>
      </xsl:apply-templates>
    </xsl:copy>
  </xsl:template>

  <!-- "Recursos en línea:" (856): no se muestra en resultados,
       para ningún registro (sigue visible en la ficha) -->
  <xsl:template mode="azara"
    match="*[contains(concat(' ', normalize-space(@class), ' '), ' online_resources ')]"/>

  <!-- 264: mismo formato y rótulo que la ficha.
       Koha genera un bloque rda264 por cada 264; se reemplazan
       todos por uno solo, en el lugar del primero.
       Rótulo: "Fecha:" si el 003 es AR-BaFAA, si no "Publicación:" -->
  <xsl:template mode="azara"
    match="*[contains(concat(' ', normalize-space(@class), ' '), ' rda264 ')]">
    <xsl:param name="rec"/>
    <xsl:if test="not(preceding-sibling::*[contains(concat(' ', normalize-space(@class), ' '), ' rda264 ')])">
      <span class="results_summary rda264 publication">
        <span class="label">
          <xsl:choose>
            <xsl:when test="normalize-space($rec/marc:controlfield[@tag='003'])='AR-BaFAA'">Fecha: </xsl:when>
            <xsl:otherwise>Publicación: </xsl:otherwise>
          </xsl:choose>
        </span>
        <xsl:for-each select="$rec/marc:datafield[@tag='264']">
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
            <xsl:if test="marc:subfield[@code='a'] or marc:subfield[@code='b']">
              <xsl:text>, </xsl:text>
            </xsl:if>
            <xsl:value-of select="marc:subfield[@code='c']"/>
          </xsl:if>
          <xsl:if test="position() != last()"> ; </xsl:if>
        </xsl:for-each>
      </span>
    </xsl:if>
  </xsl:template>

  <!-- "Tipo de material:" con el criterio de la ficha (942 $c) -->
  <xsl:template mode="azara"
    match="*[contains(concat(' ', normalize-space(@class), ' '), ' results_material_type ')]">
    <xsl:param name="rec"/>
    <xsl:choose>
      <xsl:when test="$rec/marc:datafield[@tag='942']/marc:subfield[@code='c'][normalize-space(.)!='']">
        <span class="results_material_type">
          <span class="label">Tipo de material: </span>
          <xsl:for-each select="$rec/marc:datafield[@tag='942']/marc:subfield[@code='c'][normalize-space(.)!='']">
            <xsl:if test="position() &gt; 1">
              <xsl:text> ; </xsl:text>
            </xsl:if>
            <xsl:call-template name="azara-tipo">
              <xsl:with-param name="texto" select="normalize-space(.)"/>
            </xsl:call-template>
          </xsl:for-each>
        </span>
      </xsl:when>
      <!-- Sin 942 $c: queda lo que pone Koha -->
      <xsl:otherwise>
        <xsl:copy-of select="."/>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <!-- Ícono + término: mismas reglas que OPACXSLTDetail_Azara.xsl (ficha) -->
  <xsl:template name="azara-tipo">
    <xsl:param name="texto"/>

    <!-- Clave de comparación: el texto sin un " (A)" final, si lo trae -->
    <xsl:variable name="clave" select="normalize-space(substring-before(concat($texto,' (A)'),' (A)'))"/>

    <!-- Código famfamfam (íconos en /opac-tmpl/lib/famfamfam/) -->
    <xsl:variable name="icono">
      <xsl:choose>
        <xsl:when test="$clave='Libros, folletos y hojas impresas'">BK</xsl:when>
        <xsl:when test="$clave='Publicaciones seriadas'">SE</xsl:when>
        <xsl:when test="$clave='Materiales mixtos'">MM</xsl:when>
        <xsl:when test="$clave='Recursos electrónicos'">CF</xsl:when>
        <xsl:when test="$clave='Material cartográfico'">MP</xsl:when>
        <xsl:when test="$clave='Películas y videograbaciones'">VM</xsl:when>
        <xsl:when test="$clave='Material iconográfico'">GR</xsl:when>
        <xsl:when test="$clave='Objetos tridimensionales y realia'">OB</xsl:when>
        <xsl:when test="$clave='Grabaciones sonoras'">MU</xsl:when>
        <xsl:otherwise>BK</xsl:otherwise>
      </xsl:choose>
    </xsl:variable>

    <!-- URL final del ícono: imagen propia (Herramientas > Cargar) o ícono famfamfam -->
    <xsl:variable name="src">
      <xsl:choose>
        <xsl:when test="$clave='Manuscritos [no epistolares]'">https://biblioteca.fundacionazara.org.ar/cgi-bin/koha/opac-retrieve-file.pl?id=8781469057e9f963378662a56b4af682</xsl:when>
        <xsl:otherwise>
          <xsl:value-of select="concat('https://biblioteca.fundacionazara.org.ar/opac-tmpl/lib/famfamfam/', $icono, '.png')"/>
        </xsl:otherwise>
      </xsl:choose>
    </xsl:variable>

    <img class="materialtype" alt="{$texto}" src="{$src}"/>
    <xsl:text> </xsl:text>
    <xsl:value-of select="$texto"/>
  </xsl:template>

</xsl:stylesheet>
