<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
   <xsl:output method="html" encoding="UTF-8" indent="yes"/>

   <!-- On démarre le parcours de l'arbre xml de la racine -->
   <xsl:template match="/"> 
      <xsl:apply-templates select="FILMS/Film"/> 
   </xsl:template>
   
   <xsl:template match="Film">
        <h1>
            <xsl:attribute name="id"><xsl:value-of select="@ID"/></xsl:attribute>
            <xsl:value-of select="Titre"/>
        </h1>
        <xsl:apply-templates select="Critique"/>
   </xsl:template>

   <xsl:template match="Critique">
        <p>
            <b><xsl:value-of select="Media" /></b> 
            (<xsl:value-of select="Auteur" />)
        </p>

        <xsl:value-of select="Texte"/>
   </xsl:template>

   
   <xsl:template match="text()"/>
  
</xsl:stylesheet>
