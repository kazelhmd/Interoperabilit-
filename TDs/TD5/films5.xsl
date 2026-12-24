<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
   <xsl:output method="html" encoding="UTF-8" indent="yes"/>

   <!-- On démarre le parcours de l'arbre xml de la racine -->
   <xsl:template match="/"> 
    <html>
        <head>
            <meta charset="utf-8"/>
            <title>Films</title>
            <style>
                .aimee {color: red} .lire {text-align:right; text-decoration: none;}
            </style>
        </head>
        <body>

            <h1>Liste des <xsl:value-of select="count(FILMS/Film)"/> films de ma base</h1>
            <!-- On parcourt le sous-arbre dans l'ordre 'normal' -->
            <table >
             <xsl:attribute name="border">1</xsl:attribute>
             <tr>
                <td><strong>N°</strong></td>
                <td><strong>Titre</strong></td>
                <td><strong>Réalisateur</strong></td>
                <td><strong>Pays</strong></td>
                <td><strong>Genre</strong></td>
                <td><strong>Durée</strong></td>
                <td><strong>Affiche</strong></td>
                <td><strong>Critique<span class="aimee">(Ils ont aimé)</span></strong></td>
             </tr>
             <xsl:apply-templates select="FILMS/Film"/> 
            </table>
       
        </body>
    </html>
    </xsl:template>

   
   <xsl:template match="Film">
    <tr>
    	<td><strong><xsl:value-of select="position()"/></strong></td>
    	<td><strong><xsl:value-of select="Titre"/></strong></td>

      <xsl:if test="count(Realisateur) &gt; 2" >
       <td><em>Film collectif</em></td>
      </xsl:if>
      <xsl:if test="count(Realisateur) &lt;= 2" >
       <td><xsl:apply-templates select="Realisateur"/></td>
      </xsl:if>

    	<td><xsl:value-of select="Pays"/></td>
    	<td><xsl:value-of select="Genre"/></td>
    	<td><xsl:value-of select="Duree"/></td>
    	<td>
    	  <img>
    	    <xsl:attribute name="width"> 70</xsl:attribute>
    	    <xsl:attribute name="src">
    		<xsl:value-of select="@Affiche"/>
    	    </xsl:attribute>
    	  </img>
    	</td>
        <td>
            <xsl:apply-templates select="Critique"/>
            <a class="lire">
                <xsl:attribute name="href">critiques.html#<xsl:value-of select="@ID"/></xsl:attribute>
                Lire les critiques
            </a>
        </td>
    </tr>
   </xsl:template>

   <xsl:template match="Realisateur">
     <b><xsl:value-of select="Nom" /></b>
     <xsl:value-of select="Prenom" /><br/>
   </xsl:template>

   <xsl:template match="Critique">
   <xsl:if test="Note &gt; 2">
    <span class="aimee"><strong><xsl:value-of select="Media"/></strong></span><br/>
  </xsl:if>
   </xsl:template>

   
   
   <xsl:template match="text()"/>
  
</xsl:stylesheet>
