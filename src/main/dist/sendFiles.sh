#!/usr/bin/env bash
#
# Europe PMC pipeline: send files to Europe PMC (EBI LabsLink ftp)
#
APPDIR=/home/rgddata/pipelines/europe-pmc-pipeline
SERVER=`hostname -s | tr '[a-z]' '[A-Z]'`

# files are sent to Europe PMC only from the production server
if [ "$SERVER" != "REED" ]; then
  echo "[$SERVER] files are sent to Europe PMC only from REED -- nothing sent"
  exit 0
fi

# ftp credentials are kept outside of git, in a netrc file with one line:
#   machine labslink.ebi.ac.uk login <user> password <password>
NETRC=$APPDIR/../properties/europepmc.netrc
if [ ! -f "$NETRC" ]; then
  echo "ERROR: ftp credentials file $NETRC not found -- nothing sent"
  exit 1
fi

cd $APPDIR/data
for f in RGDdiseaseOntologies RGDgeneOntology RGDgenes RGDhumanPhenotype RGDmammalianPhenotype \
         RGDpathwayOntology RGDqtls RGDReferences RGDstrains; do
  curl --netrc-file "$NETRC" -T "$f.xml.gz" ftp://labslink.ebi.ac.uk/zh9o7yp6/
done
