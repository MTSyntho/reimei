#!/bin/bash

lupdate6 $( find . -type f | grep "\.qml$" ) -ts i18n/reimei_jp.ts
# very cool and efficient workflow
