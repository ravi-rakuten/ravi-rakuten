#!/bin/bash

mkdir -p deploy/baseconf/tmp
mkdir -p deploy/baseconf/log
mkdir -p deploy/baseconf/var/altair/cms/solr
mkdir -p deploy/baseconf/var/altair/cms/asset
mkdir -p deploy/baseconf/var/altair/cms/usersite
mkdir -p deploy/baseconf/var/altair/cms/usersite/static
mkdir -p deploy/baseconf/var/altair/cms/usersite/uploaded
mkdir -p deploy/baseconf/var/altair/ticketing/augus
mkdir -p deploy/baseconf/var/altair/ticketing/spdb
mkdir -p deploy/baseconf/var/altair/ticketing/reservation
mkdir -p deploy/baseconf/var/altair/ticketing/performance_refund/setting_log
mkdir -p deploy/baseconf/var/altair/ticketing/sales_reports
mkdir -p deploy/baseconf/var/altair/ticketing/sej/refund
mkdir -p deploy/baseconf/var/altair/ticketing/sej/refund/staged
mkdir -p deploy/baseconf/var/altair/ticketing/sej/refund/pending
mkdir -p deploy/baseconf/var/altair/ticketing/sej/refund/sent
mkdir -p deploy/baseconf/var/altair/ticketing/cache
mkdir -p deploy/baseconf/var/altair/ticketing/ticket-preview-rpc
mkdir -p deploy/baseconf/var/altair/ticketing/sej/refund/result
mkdir -p deploy/baseconf/var/altair/famiport/shop_master/pending
mkdir -p deploy/baseconf/var/altair/famiport/shop_master/imported
mkdir -p deploy/baseconf/var/altair/famiport/shop_code_change/pending
mkdir -p deploy/baseconf/var/altair/famiport/shop_code_change/imported
mkdir -p deploy/baseconf/var/altair/famiport/refund/staged
mkdir -p deploy/baseconf/var/altair/famiport/refund/pending
mkdir -p deploy/baseconf/var/altair/famiport/refund/sent
mkdir -p deploy/baseconf/var/altair/famiport/sales/staged
mkdir -p deploy/baseconf/var/altair/famiport/sales/pending
mkdir -p deploy/baseconf/var/altair/famiport/sales/sent
mkdir -p deploy/baseconf/var/altair/newsletter

if [ "$1" == "production" ]; then
  # Build for production
  echo "Building for production..."

  buildout -c deploy/production/docker.cfg deploy:root="/srv/altair" install


elif [ "$1" == "qa" ]; then
  # Build for qa
  echo "Building for qa..."

  buildout -c deploy/qa/docker.cfg install


elif [ "$1" == "staging" ]; then
  # Build for staging
  mkdir -p deploy/staging/log

  echo "Building for staging..."

  buildout -c deploy/staging/docker.cfg \
    altair:ticketing.db_url.master="mysql+pymysql://ticketing:ticketing@dbmain.master.altr:3306/ticketing?use_unicode=true&charset=utf8" \
    altair:ticketing.db_url.slave="mysql+pymysql://ticketing:ticketing@dbmain.slave.altr:3306/ticketing?use_unicode=true&charset=utf8" \
    altair:famiport.db_url.master="mysql+pymysql://famiport:famiport@dbmain.master.altr:3306/famiport?use_unicode=true&charset=utf8" \
    altair.httpsession.persistence="altair.httpsession.redis.factory" \
    install


elif [ "$1" == "dev" ]; then
  # Build for development
  mkdir -p deploy/dev/tmp
  mkdir -p deploy/dev/log
  mkdir -p deploy/dev/var/altair/cms/solr
  mkdir -p deploy/dev/var/altair/cms/asset
  mkdir -p deploy/dev/var/altair/cms/usersite
  mkdir -p deploy/dev/var/altair/cms/usersite/static
  mkdir -p deploy/dev/var/altair/cms/usersite/uploaded
  mkdir -p deploy/dev/var/altair/ticketing/augus
  mkdir -p deploy/dev/var/altair/ticketing/spdb
  mkdir -p deploy/dev/var/altair/ticketing/reservation
  mkdir -p deploy/dev/var/altair/ticketing/performance_refund/setting_log
  mkdir -p deploy/dev/var/altair/ticketing/sales_reports
  mkdir -p deploy/dev/var/altair/ticketing/sej/refund
  mkdir -p deploy/dev/var/altair/ticketing/sej/refund/staged
  mkdir -p deploy/dev/var/altair/ticketing/sej/refund/pending
  mkdir -p deploy/dev/var/altair/ticketing/sej/refund/sent
  mkdir -p deploy/dev/var/altair/ticketing/cache
  mkdir -p deploy/dev/var/altair/ticketing/ticket-preview-rpc
  mkdir -p deploy/dev/var/altair/ticketing/sej/refund/result
  mkdir -p deploy/dev/var/altair/famiport/shop_master/pending
  mkdir -p deploy/dev/var/altair/famiport/shop_master/imported
  mkdir -p deploy/dev/var/altair/famiport/shop_code_change/pending
  mkdir -p deploy/dev/var/altair/famiport/shop_code_change/imported
  mkdir -p deploy/dev/var/altair/famiport/refund/staged
  mkdir -p deploy/dev/var/altair/famiport/refund/pending
  mkdir -p deploy/dev/var/altair/famiport/refund/sent
  mkdir -p deploy/dev/var/altair/famiport/sales/staged
  mkdir -p deploy/dev/var/altair/famiport/sales/pending
  mkdir -p deploy/dev/var/altair/famiport/sales/sent
  mkdir -p deploy/dev/var/altair/newsletter

  echo "Building for development..."

  buildout -c deploy/dev/docker.cfg solr:ignore-existing="true" install


else
  echo "Invalid build option. Please specify either 'production', 'qa', 'staging' or 'dev'."
  exit 1
fi
