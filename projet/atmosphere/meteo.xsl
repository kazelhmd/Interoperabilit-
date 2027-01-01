<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8"/>

  <xsl:template match="/previsions">
    <div class="meteo">
      <h2>Météo de la journée</h2>
      <!-- Les 8 premières échéances = 24 heures ; on garde matin, midi et soir -->
      <xsl:apply-templates select="echeance[position() &lt;= 8][
          contains(@timestamp, '07:00:00') or contains(@timestamp, '08:00:00') or
          contains(@timestamp, '13:00:00') or contains(@timestamp, '14:00:00') or
          contains(@timestamp, '19:00:00') or contains(@timestamp, '20:00:00')]"/>
    </div>
  </xsl:template>

  <xsl:template match="echeance">
    <div>
      <p>
       <xsl:if test="contains(@timestamp, '07:00:00') or contains(@timestamp, '08:00:00')">Matin</xsl:if>
       <xsl:if test="contains(@timestamp, '13:00:00') or contains(@timestamp, '14:00:00')">Midi</xsl:if>
       <xsl:if test="contains(@timestamp, '19:00:00') or contains(@timestamp, '20:00:00')">Soir</xsl:if>
      </p>
      <div>
       <!-- Température en kelvins : 278.15 K = 5 °C -->
       <xsl:if test="temperature/level[@val='2m'] &lt; 278.15">❄️ </xsl:if>
       <xsl:if test="pluie &gt; 0">🌧️ </xsl:if>
       <xsl:if test="risque_neige = 'oui'">🌨️ </xsl:if>
       <xsl:if test="vent_moyen/level &gt; 40">💨 </xsl:if>
      </div> 
    </div>
  </xsl:template>
</xsl:stylesheet>
