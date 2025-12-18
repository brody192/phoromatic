FROM phoronix/pts

RUN apt-get update && apt-get install -y php-sqlite3 && rm -rf /var/lib/apt/lists/*

COPY phoronix-test-suite.xml /etc/phoronix-test-suite.xml

CMD ["/phoronix-test-suite/phoronix-test-suite", "start-phoromatic-server"]