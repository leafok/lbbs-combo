# Solr connection settings for /var/www/html/scripts/export_xml_to_solr.sh.
# Keep them in sync with conf/solr.conf.php, which the PHP search uses.
# The Solr service in this stack has authentication disabled, but the script
# refuses to run unless both credentials are set.
SOLR_URL="http://solr:8983/solr"
SOLR_CORE="lbbs"
SOLR_USER="username"
SOLR_PASS="password"
