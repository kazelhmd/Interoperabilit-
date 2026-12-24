<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
   <xsl:output method="text" encoding="UTF-8" indent="yes"/>

   <!-- On démarre le parcours de l'arbre xml de la racine -->
   <xsl:template match="/"> 
      <xsl:variable name="sep" select="';'" />
      id<xsl:value-of select="$sep"/>langue<xsl:value-of select="$sep"/>titre<xsl:value-of select="$sep"/>Realisateurs<xsl:value-of select="$sep"/>Scenarios<xsl:value-of select="$sep"/>pays<xsl:value-of select="$sep"/>genre<xsl:value-of select="$sep"/>duree<xsl:value-of select="$sep"/>resumee<xsl:value-of select="$sep"/>acteurs<xsl:value-of select="$sep"/>palmares<xsl:value-of select="$sep"/>sortie<xsl:value-of select="$sep"/>image<xsl:value-of select="$sep"/>Montages<xsl:value-of select="$sep"/>musique<xsl:value-of select="$sep"/>producteur<xsl:value-of select="$sep"/>distributeur<xsl:value-of select="$sep"/>affiche<xsl:value-of select="$sep"/>critiques
          <xsl:apply-templates select="FILMS/Film"/>
    </xsl:template>

   
   <xsl:template match="Film">
   	<xsl:variable name="sep" select="';'" />
	  <xsl:value-of select="@ID"/><xsl:value-of select="$sep"/>
	  <xsl:value-of select="@Langue"/><xsl:value-of select="$sep"/>
	  <xsl:value-of select="Titre"/><xsl:value-of select="$sep"/>
	  <xsl:apply-templates select="Realisateur"/><xsl:value-of select="$sep"/>
	  <xsl:apply-templates select="Scenario"/><xsl:value-of select="$sep"/>
	  <xsl:value-of select="Pays"/><xsl:value-of select="$sep"/>
	  <xsl:value-of select="Genre"/><xsl:value-of select="$sep"/>
	  <xsl:value-of select="Duree"/><xsl:value-of select="$sep"/>
	  <xsl:text>"</xsl:text><xsl:apply-templates select="Resume"/><xsl:text>"</xsl:text><xsl:value-of select="$sep"/>
	  <xsl:apply-templates select="Acteurs/Acteur"/><xsl:value-of select="$sep"/>
	  <xsl:value-of select="Palmares"/><xsl:value-of select="$sep"/>
	  <xsl:value-of select="Sortie"/><xsl:value-of select="$sep"/>
	  <xsl:apply-templates select="Image"/><xsl:value-of select="$sep"/>
	  <xsl:apply-templates select="Montage"/><xsl:value-of select="$sep"/>
	  <xsl:value-of select="Musique"/><xsl:value-of select="$sep"/>
	  <xsl:value-of select="Producteur"/><xsl:value-of select="$sep"/>
	  <xsl:value-of select="Distributeur"/><xsl:value-of select="$sep"/>
	  <xsl:value-of select="@Affiche"/><xsl:value-of select="$sep"/>
	  <xsl:text>"</xsl:text><xsl:apply-templates select="Critique"/><xsl:text>"</xsl:text>
	  <!-- retour à la ligne après chaque film -->
	  <xsl:text>&#10;</xsl:text>
  </xsl:template>
   
   <xsl:template match="Realisateur">
     <xsl:if test="position() &gt; 1"> / </xsl:if>
     <xsl:value-of select="@ID" /> <xsl:value-of select="Nom" /> <xsl:value-of select="Prenom" /> 
   </xsl:template>
   
   <xsl:template match="Resume">
     <xsl:value-of select="Titre"/> <xsl:value-of select="translate(normalize-space(Texte), '&quot;', &quot;'&quot;)"/>
   </xsl:template>

   <xsl:template match="Scenario | Acteur | Image | Montage">
     <xsl:if test="position() &gt; 1"> / </xsl:if>
     <xsl:value-of select="Nom" /> <xsl:value-of select="Prenom" />
      
   </xsl:template>

   <xsl:template match="Critique">
      <xsl:if test="position() &gt; 1"> / </xsl:if>
	   <xsl:value-of select="Media"/>  <xsl:value-of select="Auteur"/> <xsl:value-of select="Note"/> <xsl:value-of select="Titre"/> <xsl:value-of select="translate(normalize-space(Texte), '&quot;', &quot;'&quot;)"/> 	
   </xsl:template>
  
</xsl:stylesheet>
