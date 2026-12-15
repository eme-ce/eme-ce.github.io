+++
date = '{{ .Date }}'
draft = true
{{- $name := replaceRE `^\d{8}-` "" .File.ContentBaseName }}
title = '{{ replace $name "-" " " | title }}'
slug = '{{ $name }}'
description = ''  # 1 línea: se usa en listados, buscadores y previews al compartir
author = '{{ site.Params.author }}'
categories = []   # una sola, amplia: p. ej. 'log', 'notas', 'proyectos'
tags = []         # específicos: p. ej. ['hugo', 'docker']
toc = false       # true para mostrar tabla de contenidos (posts largos)
+++

Introducción: qué problema se resuelve o de qué trata el post, en 2-3 líneas.

<!--more-->

## Contexto

## Paso a paso

```bash
# comando de ejemplo
```

## Resultado

## Referencias

- [Título del enlace](https://ejemplo.com)
