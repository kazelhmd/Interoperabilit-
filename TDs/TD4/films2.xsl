<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
   <xsl:output method="html" encoding="UTF-8" indent="yes"/>

   <!-- On démarre le parcours de l'arbre xml de la racine -->
   <xsl:template match="/"> 
    <h1>Liste des films de ma base</h1>
     <!-- On parcourt le sous-arbre dans l'ordre 'normal' -->
     <table border="1">
     <tr>
      <td><strong>Titre</strong></td>
      <td><strong>Réalisateur</strong></td>
      <td><strong>Pays</strong></td>
      <td><strong>Genre</strong></td>
      <td><strong>Durée</strong></td>
    </tr>
      <xsl:apply-templates select="FILMS/Film"/> 
     </table>
   </xsl:template>
   
   <xsl:template match="Film">
    <tr>
    	<td><strong><xsl:value-of select="Titre"/></strong></td>
    	<td><xsl:value-of select="Realisateur/Nom"/></td>
    	<td><xsl:value-of select="Pays"/></td>
    	<td><xsl:value-of select="Genre"/></td>
    	<td><xsl:value-of select="Duree"/></td>
    </tr>
   </xsl:template>
   
   
   <xsl:template match="text()"/>
  
</xsl:stylesheet>
