#!/usr/bin/env bash

. /etc/profile

APPNAME=europe-pmc-pipeline
APPDIR=/home/rgddata/pipelines/$APPNAME

cd $APPDIR

sh ./createAllFiles.sh

sleep 5m

sh ./sendFiles.sh
