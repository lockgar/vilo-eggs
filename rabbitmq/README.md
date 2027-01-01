# RabbitMQ

## HU

AMQP üzenetsorok webes felügyelettel. Importáld az egg-rabbitmq.json fájlt, és válassz 1024 feletti elsődleges portot.

Állítsd be ezeket a változókat — SERVER_PORT, SERVICE_PASSWORD. A SERVICE_PASSWORD legyen egyedi, 32 véletlen betűből és számjegyből álló jelszó.

Az elsődleges port AMQP. Az app fiókkal lépj be. A kezelőfelület külön 15672/TCP kiosztást igényel.

Először privát hálózaton teszteld. Frissítés előtt leállított állapotban mentsd a /home/container tartalmát és a kapcsolódó adatbázisokat.

## EN

Import egg-rabbitmq.json and allocate a primary port above 1023. Configure SERVER_PORT, SERVICE_PASSWORD. Use 32 random alphanumeric characters for SERVICE_PASSWORD.

Primary AMQP listener, user app. Allocate private TCP 15672 for management.

Test on a private network. Stop the service and back up /home/container and any external databases before upgrades.
