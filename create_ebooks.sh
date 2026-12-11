#!/usr/bin/env bash

create_ebook() {
    cd "$1" || return
    #name=$(date "+/tmp/ebooks/$1_%Y-%m-%d.epub")
    name="/tmp/ebooks/${1}.epub"
    rm -f "$name"
    zip -q -r "$name" ./*
    cd ..
}

rm -fr /tmp/ebooks/*
mkdir -p /tmp/ebooks
cd src || exit
for d in *
do
    create_ebook "$d"
done

open /tmp/ebooks

