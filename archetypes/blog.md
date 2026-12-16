+++
date = '{{ .Date }}'
draft = true
{{- $name := replaceRE `^\d{8}-` "" .File.ContentBaseName }}
title = '{{ replace $name "-" " " | title }}'
slug = '{{ $name }}'
description = ''
author = '{{ site.Params.author }}'
categories = []
tags = []
toc = false
+++

blog template: breve descripción del problema se resuelve o de qué trata el post, en 1-2 líneas, no más.

<!--more-->

## el porqué

## el qué

## el como

```bash
# comando de ejemplo
```

## resultados

## referencias

- [enlace](https://google.com)
