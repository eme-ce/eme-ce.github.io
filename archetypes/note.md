+++
date = '{{ .Date }}'
draft = true
{{- $name := replaceRE `^\d{8}-` "" .File.ContentBaseName }}
title = '{{ replace $name "-" " " | title }}'
slug = '{{ $name }}'
description = ''
author = '{{ site.Params.author }}'
categories = ['notas']
tags = []
+++

Nota corta o enlace comentado.

- Fuente: [título](https://ejemplo.com)
