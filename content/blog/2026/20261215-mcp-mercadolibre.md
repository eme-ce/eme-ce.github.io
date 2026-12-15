+++
date = '2026-12-15T20:52:47-03:00'
draft = true
title = 'mcp-mercadolibre: gestionar una cuenta de vendedor desde Claude'
slug = 'mcp-mercadolibre'
description = 'Un servidor MCP en Python para manejar publicaciones, pedidos y envíos de MercadoLibre con lenguaje natural.'
author = 'emeCe'
categories = ['proyectos']
tags = ['mcp', 'python', 'mercadolibre', 'claude']
toc = false
+++

[mcp-mercadolibre](https://github.com/eme-ce/mcp-mercadolibre) es un servidor [MCP (Model Context Protocol)](https://modelcontextprotocol.io) que conecta a Claude con una cuenta de vendedor de MercadoLibre. En vez de entrar al panel, se le pide en lenguaje natural: *"listame mis publicaciones activas"* o *"conseguime la etiqueta del envío 12345678"*.

<!--more-->

## Qué hace

Expone 13 herramientas sobre la API de MercadoLibre:

- **Publicaciones:** listar, ver, crear, editar y pausar/reactivar/cerrar.
- **Pedidos:** listar (con filtro de estado) y ver el detalle.
- **Envíos:** ver un despacho y descargar la etiqueta (PDF o ZPL2).
- **Categorías:** predecir la categoría de un producto y ver sus atributos obligatorios.

Apunta a Argentina (`MLA`) por defecto; con `ML_SITE` se cambia a Brasil, México, Chile, etc.

## Cómo está armado

Todo vive en un único `server.py` (Python 3.11+), sobre `FastMCP` del SDK oficial de MCP, con `httpx` para la API y transporte `streamable-http` para usarlo como conector remoto desde Claude.ai.

- **OAuth con MercadoLibre:** `/auth/url` arranca el flujo y `/auth/callback` recibe los tokens. El access token dura 6 horas y se renueva solo con el refresh token.
- **Protección del endpoint:** el endpoint `/mcp` exige `Authorization: Bearer <token>`, comparado en tiempo constante.
- **Límites:** tiene rate limit por IP y un tope al tamaño del body.
- **Validación:** pydantic valida las entradas, y el texto se sanitiza con `nh3`.
- **Docker:** incluye un `Dockerfile` (usuario sin privilegios, healthcheck en `/health`) listo para desplegar en Railway o similar.

## Probarlo

```bash
git clone https://github.com/eme-ce/mcp-mercadolibre.git
cd mcp-mercadolibre
pip install -r requirements.txt
cp env.example .env   # completar ML_CLIENT_ID, ML_CLIENT_SECRET, ML_REDIRECT_URI, BEARER_TOKEN
python server.py
```

Después: abrir `http://localhost:8000/auth/url`, autorizar la app y pegar los tokens que aparecen en consola en el `.env`. Para usarlo desde Claude.ai hay que desplegarlo con URL pública y agregarlo como integración apuntando a `https://<host>/mcp`.

## Pendientes

MercadoLibre rota el refresh token en cada renovación, y hoy el servidor solo lo guarda en memoria y lo escribe en el log. Tras un reinicio hay que actualizar `ML_REFRESH_TOKEN` a mano. El próximo paso natural es persistirlo (archivo, base o secret manager) y dejar de loguearlo.

El detalle completo de variables y despliegue está en el [README del repo](https://github.com/eme-ce/mcp-mercadolibre#readme).
