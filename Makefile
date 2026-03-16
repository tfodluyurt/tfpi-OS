.PHONY: ssh-keys rauc-keys

ssh-keys:
	mkdir -p build/conf
	mkdir -p layers/meta-tfpi/recipes-core/custom-user/files
	ssh-keygen -t ed25519 -f build/conf/tfpi_ed25519 -q -N ""
	cp build/conf/tfpi_ed25519.pub build/conf/authorized_keys
	cp build/conf/authorized_keys layers/meta-tfpi/recipes-core/custom-user/files/authorized_keys

rauc-keys:
	mkdir -p layers/meta-tfpi/recipes-core/rauc/files
	openssl req -x509 -newkey rsa:4096 -nodes -keyout layers/meta-tfpi/recipes-core/rauc/files/development-1.key.pem -out layers/meta-tfpi/recipes-core/rauc/files/development-1.cert.pem -subj "/O=TFPi/CN=TFPi-Development" -days 3650