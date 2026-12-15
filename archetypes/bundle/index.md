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

Post con recursos propios: dejar imágenes y archivos en esta misma carpeta
y referenciarlos con ruta relativa.

<!--more-->

![Descripción de la imagen](imagen.png)

[Descargar archivo](archivo.zip)
