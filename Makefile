# Liquibase executable and MySQL JDBC driver.
LIQUIBASE := liquibase
ifeq ($(strip $(MYSQL_CONNECTOR_JAR)),) # get from .env in first instance, otherwise use default path
	MYSQL_CONNECTOR_JAR := ./mysql-connector-j-9.2.0.jar
endif


define liquibase_update
$(LIQUIBASE) \
	--driver=com.mysql.cj.jdbc.Driver \
	--classpath="$(MYSQL_CONNECTOR_JAR)" \
	--url="jdbc:mysql://$(MYSQL_HOSTNAME):$(MYSQL_PORT)/CVSBNOP?createDatabaseIfNotExist=true" \
	--username="$(MYSQL_USER)" \
	--password="$(MYSQL_ROOT_PASSWORD)" \
	--changeLogFile="./changelog-master.xml" \
	update
endef

# Deploy Liquibase changes for NOP.
deploy:
	$(call liquibase_update,CVSBNOP)