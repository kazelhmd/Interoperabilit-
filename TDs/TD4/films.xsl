<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
   <xsl:output method="html" encoding="UTF-8" indent="yes"/>

   <!-- On démarre le parcours de l'arbre xml de la racine -->
   <xsl:template match="/"> 
    <h1>Liste des films de ma base</h1>
     <!-- On parcourt le sous-arbre dans l'ordre 'normal' -->
     <ul>
      <xsl:apply-templates select="FILMS/Film/Titre"/> 
     </ul>
   </xsl:template>
   
   <xsl:template match="Film/Titre">
    <li>
    <xsl:value-of select="."/>
    </li>
   </xsl:template>
   
   <xsl:template match="text()"/>
  
</xsl:stylesheet>
