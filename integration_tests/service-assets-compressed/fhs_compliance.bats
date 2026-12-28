#!/usr/bin/env bats

setup_file() {
    mkdir --parents /var/spool/forte/queue
    cp -R ./integration_tests/testdata/fake_app-assets.tar.gz /var/spool/forte/queue/fake_app-assets.tar.gz

    forte deploy fake_app "www-data" || exit 1
}

@test "forte performs FHS compliant service assets installations" {
    [ -d /srv/assets/fake_app ] # See FHS-3.0 § 3.17
}
