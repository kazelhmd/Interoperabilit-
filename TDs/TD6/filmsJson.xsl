<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
   <xsl:output method="text" encoding="UTF-8" indent="yes"/>

   <!-- On démarre le parcours de l'arbre xml de la racine -->
   <xsl:template match="/"> 
      	{
        "films": [
          <xsl:apply-templates select="FILMS/Film"/> 
        ]
	}
    </xsl:template>

   
   <xsl:template match="Film">
   	 <xsl:if test="position() &gt; 1">,</xsl:if>
      {
	      "id": "<xsl:value-of select="@ID" />",
	      "langue": "<xsl:value-of select="@Langue"/>",
	      "titre": "<xsl:value-of select="Titre"/>",
	      "Realisateurs": [
		<xsl:apply-templates select="Realisateur"/>
	      ],
	      "Scenarios": [
		<xsl:apply-templates select="Scenario"/>
	      ],
	      "pays": 	"<xsl:value-of select="Pays"/>",
	      "genre": "<xsl:value-of select="Genre"/>",
	      "duree": "<xsl:value-of select="Duree"/>",
	      "resume": { 
		      "titre" :"<xsl:value-of select="Resume/Titre"/>",
		      "texte": "<xsl:value-of select="translate(normalize-space(Texte), '&quot;', &quot;'&quot;)"/>"
		},
	      "Acteurs": [
		<xsl:apply-templates select="Acteurs/Acteur"/>
	      ],
	      "palmares": "<xsl:value-of select="Palmares"/>",
	      "sortie": "<xsl:value-of select="Sortie"/>",
	      "Images": [
		<xsl:apply-templates select="Image"/>
	      ],
	      "Montages": [
		<xsl:apply-templates select="Montage"/>
	      ],
	      "musique": "<xsl:value-of select="Musique"/>",
	      "producteur": "<xsl:value-of select="Producteur"/>",
	      "distributeur": "<xsl:value-of select="Distributeur"/>",
	      "affiche": "<xsl:value-of select="@Affiche"/>",
	      "critiques" : [
	     	 <xsl:apply-templates select="Critique"/>
		]
	}
   </xsl:template>
   
   <xsl:template match="Realisateur">
     <xsl:if test="position() &gt; 1">,</xsl:if>
     {
      "id": "<xsl:value-of select="@ID" />",
      "nom": "<xsl:value-of select="Nom" />",
      "prenom": "<xsl:value-of select="Prenom" />"
     }
      
   </xsl:template>

   <xsl:template match="Scenario | Acteur | Image | Montage">
     <xsl:if test="position() &gt; 1">,</xsl:if>
     {
      "nom": "<xsl:value-of select="Nom" />",
      "prenom": "<xsl:value-of select="Prenom" />"
     }
      
   </xsl:template>

   <xsl:template match="Critique">
      <xsl:if test="position() &gt; 1">,</xsl:if>
	  {
	    "media": "<xsl:value-of select="Media"/>",
	    "auteur": "<xsl:value-of select="Auteur"/>",
	    "note": "<xsl:value-of select="Note"/>",
	    "titre": "<xsl:value-of select="Titre"/>",
	    "texte": "<xsl:value-of select="translate(normalize-space(Texte), '&quot;', &quot;'&quot;)"/>"
	  }
   </xsl:template>
  
</xsl:stylesheet>
