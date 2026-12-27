<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
   <xsl:output method="xml" encoding="UTF-8" indent="yes" doctype-system="filmsNonRedondant.dtd"/>

   <!-- On démarre le parcours de l'arbre xml de la racine -->
   <xsl:template match="/"> 
      <FILMS>
        <Realisateurs>
          <xsl:for-each select="FILMS/Film/Realisateur">
            <xsl:if test="not(@ID = ../preceding-sibling::*/Realisateur/@ID)">
              <xsl:copy-of select="."/>
            </xsl:if>
          </xsl:for-each>
        </Realisateurs>
        <Acteurs>
          <xsl:for-each select="FILMS/Film/Acteurs/Acteur">
            <xsl:if test="not(@ID = ../../preceding-sibling::*/Acteurs/Acteur/@ID)">
              <xsl:copy-of select="."/>
            </xsl:if>
          </xsl:for-each>
        </Acteurs>
        <Films>
          <xsl:apply-templates select="FILMS/Film"/>
        </Films>
      </FILMS>
      
    </xsl:template>

   
   <xsl:template match="Film">
    <xsl:copy>
      <!-- garde ID, Langue, Affiche -->
      <xsl:copy-of select="@*"/>

      <xsl:attribute name="Realisateurs">
        <xsl:for-each select="Realisateur">
          <xsl:if test="position() &gt; 1"><xsl:text> </xsl:text></xsl:if>
          <xsl:value-of select="@ID"/>
        </xsl:for-each>
      </xsl:attribute>

      <xsl:if test="Acteurs/Acteur">
        <xsl:attribute name="Acteurs">
          <xsl:for-each select="Acteurs/Acteur">
            <xsl:if test="position() &gt; 1"><xsl:text> </xsl:text></xsl:if>
            <xsl:value-of select="@ID"/>
          </xsl:for-each>
        </xsl:attribute>
      </xsl:if>

      <!-- tout sauf Realisateur et Acteurs -->
      <xsl:copy-of select="*[not(self::Realisateur) and not(self::Acteurs)]"/>
    </xsl:copy>
  </xsl:template>
  
  
</xsl:stylesheet>
